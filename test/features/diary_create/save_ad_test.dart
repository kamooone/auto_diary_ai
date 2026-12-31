import 'dart:async';
import 'package:auto_diary_ai/features/ads/application/ads_provider.dart';
import 'package:auto_diary_ai/features/ads/domain/ad_gateway.dart';
import 'package:auto_diary_ai/features/ai/application/providers/ai_model_provider.dart';
import 'package:auto_diary_ai/features/ai/application/providers/ai_provider.dart';
import 'package:auto_diary_ai/features/ai/domain/entities/ai_message_request.dart';
import 'package:auto_diary_ai/features/ai/domain/entities/ai_reply.dart';
import 'package:auto_diary_ai/features/ai/domain/repositories/ai_repository.dart';
import 'package:auto_diary_ai/features/diary/application/providers/diary_providers.dart';
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary/domain/repositories/diary_repository.dart';
import 'package:auto_diary_ai/features/diary_create/application/providers/diary_usecase_providers.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/summary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/repositories/summary_style_repository.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/providers/diary_create_provider.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_result_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/generate_flow.dart';
import 'package:auto_diary_ai/features/plan/application/providers/plan_provider.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/usage_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

UsageInfo _usage(int used) => UsageInfo(
  usedTokens: used,
  limitTokens: 50000,
  resetsAt: DateTime(2027, 2, 1),
);

class _Ai implements AiRepository {
  _Ai(this.usage);

  final UsageInfo usage;

  @override
  Future<AiReply> sendMessage(AiMessageRequest request) async =>
      AiReply(answer: 'タイトル: 秋の一日\n本文:\nゆっくり過ごした。', usage: usage);
}

class _Styles implements SummaryStyleRepository {
  @override
  Future<SummaryStyle> load() async => SummaryStyle.reading;

  @override
  Future<void> save(SummaryStyle style) async {}
}

class _Diaries implements DiaryRepository {
  final saved = <Diary>[];
  bool fails = false;

  @override
  Future<void> save(Diary diary) async {
    if (fails) throw StateError('failed');
    saved.add(diary);
  }

  @override
  Future<void> delete(int id) async {}

  @override
  Stream<List<Diary>> watchAll() => const Stream.empty();
}

/// 広告を閉じるまで待たせ、出した時点で保存されていた日記の数を覚える
class _Ads extends NoAdGateway {
  _Ads(this.diaries);

  final _Diaries diaries;
  final closed = Completer<void>();
  final savedWhenShown = <int>[];

  @override
  Future<void> showInterstitial() {
    savedWhenShown.add(diaries.saved.length);
    return closed.future;
  }
}

Diary _diary(int day) => Diary(
  date: DateTime(2026, 1, day),
  title: 't$day',
  content: 'c$day',
  isAiGenerated: false,
  createdAt: DateTime(2026, 1, day),
);

void main() {
  // [before] まで使っている状態から、AIに書いてもらって [after] になった確認画面を開く
  Future<(_Diaries, _Ads)> open(
    WidgetTester tester, {
    int? before,
    required int after,
  }) async {
    final diaries = _Diaries();
    final ads = _Ads(diaries);
    final container = ProviderContainer(
      overrides: [
        aiRepositoryProvider.overrideWithValue(_Ai(_usage(after))),
        summaryStyleRepositoryProvider.overrideWithValue(_Styles()),
        diaryRepositoryProvider.overrideWithValue(diaries),
        adGatewayProvider.overrideWithValue(ads),
      ],
    );
    addTearDown(container.dispose);
    container.listen(diaryCreateProvider, (_, __) {});
    container.read(aiModelProvider);
    if (before != null) {
      container.read(usageProvider.notifier).update(_usage(before));
    }

    final viewModel = container.read(diaryCreateProvider.notifier);
    viewModel.setSummaryDiaries([_diary(1), _diary(2)]);
    await viewModel.generateSummaryDiary();

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const DiaryResultScreen()),
                ),
                child: const Text('ホーム'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('ホーム'));
    await tester.pumpAndSettle();
    return (diaries, ads);
  }

  final save = find.byIcon(Icons.save_outlined);

  testWidgets('15,000を超えて使ったら、保存が終わってから広告を出し、閉じたらホームに戻る', (
    tester,
  ) async {
    final (diaries, ads) = await open(tester, before: 1000, after: 16001);

    await tester.tap(save);
    await tester.pumpAndSettle();

    // 広告が出た時点で、日記は保存されている。まだホームには戻らない
    expect(ads.savedWhenShown, [1]);
    expect(find.text('AI日記の確認'), findsOneWidget);

    // 広告を待つ間に、もう一度押しても、二重に保存しない
    await tester.tap(save, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(diaries.saved.length, 1);

    ads.closed.complete();
    await tester.pumpAndSettle();
    expect(find.text('ホーム'), findsOneWidget);
    expect(find.text('AI日記の確認'), findsNothing);
  });

  testWidgets('15,000以下なら、広告を出さずにホームに戻る', (tester) async {
    final (diaries, ads) = await open(tester, before: 1000, after: 16000);

    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(diaries.saved.length, 1);
    expect(ads.savedWhenShown, isEmpty);
    expect(find.text('ホーム'), findsOneWidget);
  });

  testWidgets('書く前の使用量が分からないときは、広告を出さない', (tester) async {
    final (_, ads) = await open(tester, after: 30000);

    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(ads.savedWhenShown, isEmpty);
    expect(find.text('ホーム'), findsOneWidget);
  });

  testWidgets('保存に失敗したら、広告を出さず、もう一度保存できる', (tester) async {
    final (diaries, ads) = await open(tester, before: 0, after: 20000);
    diaries.fails = true;

    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(ads.savedWhenShown, isEmpty);
    expect(find.text('AI日記の確認'), findsOneWidget);

    diaries.fails = false;
    await tester.tap(save, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(ads.savedWhenShown, [1]);
  });

  for (final (estimate, shown) in [(11000, false), (11001, true)]) {
    testWidgets('見積もりが$estimateのとき、保存のあとの広告の案内: $shown', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Consumer(
              builder: (context, ref, _) => TextButton(
                onPressed: () => confirmBeforeGenerate(
                  context,
                  ref,
                  estimatedTokens: estimate,
                ),
                child: const Text('開く'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('開く'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('同意して送信'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('同意して送信'));
      await tester.pumpAndSettle();

      expect(find.text('広告を見ますか？'), findsOneWidget);
      expect(
        find.textContaining('消費トークンが15,000を超えたときは'),
        shown ? findsOneWidget : findsNothing,
      );
    });
  }
}
