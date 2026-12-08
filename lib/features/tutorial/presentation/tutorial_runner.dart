import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '../domain/tutorial_step.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// スポットライト式のチュートリアルを出して、最後まで見終わったら完了する
///
/// 画面を暗くして、[TutorialStep.target]の部品だけを明るくし、そばに吹き出しを出す。
/// 「次へ」(最後は「完了」)と「戻る」で、ページをめくるように読み進める。
/// 画面の右上の「スキップ」で、途中で終えることもできる(最後まで見たときと同じ扱い)。
Future<void> showTutorial(
  BuildContext context,
  List<TutorialStep> allSteps,
) async {
  // 画面が横からスライドして出てくる間は、部品の位置が動いているので、終わるのを待つ
  await _waitForRouteTransition(context);
  if (!context.mounted) return;

  // 条件によって画面に出ない部品(使用量が読み込めていないときなど)の説明は、飛ばす
  final steps = [
    for (final step in allSteps)
      if (step.target == null || step.target!.currentContext != null) step,
  ];
  if (steps.isEmpty) return;

  final done = Completer<void>();
  final last = steps.length - 1;
  final screen = MediaQuery.sizeOf(context);

  final targets = [
    for (var i = 0; i < steps.length; i++)
      TargetFocus(
        identify: 'step$i',
        keyTarget: steps[i].target,
        // 部品を指さないステップは、画面の中央の小さな点を指して、吹き出しを中ほどに出す
        targetPosition: steps[i].target == null
            ? TargetPosition(const Size(1, 1), screen.center(Offset.zero))
            : null,
        shape: steps[i].circle ? ShapeLightFocus.Circle : ShapeLightFocus.RRect,
        radius: 12,
        // 「次へ」の操作だけで進める(暗い部分や、明るい部分をタップしても進まない)
        enableOverlayTab: false,
        enableTargetTab: false,
        contents: [
          TargetContent(
            // 部品を指すステップは、画面全体を置き場所にして、吹き出しの位置は _fitToScreen で決める
            // (ライブラリの置き方だと、縦に長い部品や縦の短い画面で、ボタンが画面の外に出るため)
            align: ContentAlign.custom,
            padding: steps[i].target == null || steps[i].bubbleCenter
                ? const EdgeInsets.all(_contentPadding)
                : EdgeInsets.zero,
            customPosition: steps[i].target == null || steps[i].bubbleCenter
                ? CustomTargetContentPosition(
                    top: screen.height * 0.28,
                    left: 16,
                    right: 16,
                  )
                : CustomTargetContentPosition(top: 0, bottom: 0, left: 0, right: 0),
            builder: (context, controller) => _fitToScreen(
              context,
              steps[i],
              TutorialBubble(
                title: steps[i].title,
                body: steps[i].body,
                page: i + 1,
                pageCount: steps.length,
                isFirst: i == 0,
                isLast: i == last,
                onPrevious: controller.previous,
                onNext: controller.next,
              ),
            ),
          ),
        ],
      ),
  ];

  TutorialCoachMark(
    targets: targets,
    colorShadow: Colors.black,
    opacityShadow: 0.8,
    paddingFocus: _paddingFocus,
    // 万が一、吹き出しのボタンが押せない画面の形でも、先へ進めなくならないよう、
    // 吹き出しとは別に、画面の右上に「スキップ」を出す
    hideSkip: false,
    alignSkip: Alignment.topRight,
    skipWidget: Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white70),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        context.l10n.tutorialSkip,
        style: const TextStyle(color: Colors.white, fontSize: 13),
      ),
    ),
    onSkip: () {
      if (!done.isCompleted) done.complete();
      return true;
    },
    disableBackButton: true,
    // 画面を縦にスクロールできるときは、部品が見える位置まで動かしてから明るくする
    // (吹き出しを出す側に余白ができるよう、上に出すときは下寄り、下に出すときは上寄りに置く)
    beforeFocus: (target) async {
      final index = targets.indexOf(target);
      final key = index < 0 ? null : steps[index].target;
      final targetContext = key?.currentContext;
      if (targetContext == null || !targetContext.mounted) return;

      await Scrollable.ensureVisible(
        targetContext,
        alignment:
            steps[index].scrollAlignment ??
            (steps[index].bubbleAbove ? 0.75 : 0.25),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    },
    pulseEnable: false,
    onFinish: () {
      if (!done.isCompleted) done.complete();
    },
  ).show(context: context);

  return done.future;
}

// 明るくする部分の、まわりの余白(TutorialCoachMark の paddingFocus)
const double _paddingFocus = 6;

// 吹き出しと画面の端の余白
const double _contentPadding = 20;

// 吹き出しに、少なくとも確保する高さ(タイトル・説明の2〜3行・ボタン)
const double _minBubbleHeight = 200;

/// 部品を指すステップの吹き出しを、部品の下(または上)に置き、画面の中に収める
///
/// 置き場所は画面全体で、ここで吹き出しの位置を決める。
/// 縦に長い部品や、縦の短い画面(iPadで動くiPhone用のアプリなど)では、部品の下(上)に置く高さが足りない。
/// そのときは、吹き出しの高さを収め(説明は中でスクロールする)、それでも足りなければ、
/// 部品に重ねてでも画面の中に置く(ボタンが画面の外に出て、先へ進めなくならないように)
Widget _fitToScreen(BuildContext context, TutorialStep step, Widget bubble) {
  final box = step.target?.currentContext?.findRenderObject() as RenderBox?;
  if (step.target == null || step.bubbleCenter || box == null || !box.hasSize) {
    return bubble;
  }

  final screen = MediaQuery.sizeOf(context);
  final safe = MediaQuery.paddingOf(context);
  final rect = box.localToGlobal(Offset.zero) & box.size;
  final minHeight = math.min(_minBubbleHeight, screen.height * 0.7);

  // 吹き出しと部品の間は、明るくした部分の外側に余白を空ける
  final gap = _paddingFocus + _contentPadding;

  if (step.bubbleAbove) {
    var bottom = screen.height - rect.top + gap;
    var maxHeight = screen.height - bottom - safe.top - _contentPadding;
    if (maxHeight < minHeight) {
      bottom = screen.height - safe.top - _contentPadding - minHeight;
      maxHeight = minHeight;
    }
    return Stack(
      children: [
        Positioned(
          left: _contentPadding,
          right: _contentPadding,
          bottom: bottom,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: bubble,
          ),
        ),
      ],
    );
  }

  var top = rect.bottom + gap;
  var maxHeight = screen.height - top - safe.bottom - _contentPadding;
  if (maxHeight < minHeight) {
    top = screen.height - safe.bottom - _contentPadding - minHeight;
    maxHeight = minHeight;
  }
  return Stack(
    children: [
      Positioned(
        left: _contentPadding,
        right: _contentPadding,
        top: top,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: bubble,
        ),
      ),
    ],
  );
}

/// この画面を開いたときの、遷移のアニメーションが終わるまで待つ(長くても2秒)
///
/// 開いた直後に部品の位置を取ると、スライドの途中の位置になり、明るくする場所がずれる
Future<void> _waitForRouteTransition(BuildContext context) async {
  final animation = ModalRoute.of(context)?.animation;
  if (animation == null || animation.isCompleted) return;

  final done = Completer<void>();
  void onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed ||
        status == AnimationStatus.dismissed) {
      if (!done.isCompleted) done.complete();
    }
  }

  animation.addStatusListener(onStatus);
  try {
    await done.future.timeout(const Duration(seconds: 2), onTimeout: () {});
  } finally {
    animation.removeStatusListener(onStatus);
  }
}

/// チュートリアルの吹き出し(白い角丸の枠に、タイトル・説明・ページ送りのボタン)
class TutorialBubble extends StatelessWidget {
  const TutorialBubble({
    super.key,
    required this.title,
    required this.body,
    required this.page,
    required this.pageCount,
    required this.isFirst,
    required this.isLast,
    required this.onPrevious,
    required this.onNext,
  });

  final String title;
  final String body;
  final int page;
  final int pageCount;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    // 文字を大きくした小さな画面では、説明が長くなり、吹き出しが画面より高くなる。
    // 高さに上限を付けて、説明だけを、中でスクロールできるようにする(ボタンは、いつも見える)
    final maxHeight = MediaQuery.sizeOf(context).height * 0.7;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: DefaultTextStyle(
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 14,
          height: 1.5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: primary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Flexible(child: SingleChildScrollView(child: Text(body))),
            const SizedBox(height: 8),
            Row(
              children: [
                // 幅が足りない小さな画面では、ページの数字を縮めて、ボタンがはみ出さないようにする
                Flexible(
                  child: Text(
                    '$page / $pageCount',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black45, fontSize: 12),
                  ),
                ),
                const Spacer(),
                if (!isFirst)
                  TextButton(onPressed: onPrevious, child: Text(context.l10n.tutorialBack)),
                FilledButton(
                  onPressed: onNext,
                  child: Text(isLast ? context.l10n.tutorialDone : context.l10n.tutorialNext),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
