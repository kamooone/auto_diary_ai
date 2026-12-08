import 'package:auto_diary_ai/features/tutorial/domain/tutorial_step.dart';
import 'package:auto_diary_ai/features/tutorial/presentation/tutorial_runner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('次へ・戻るで読み進め、最後の完了で終わる', (tester) async {
    final a = GlobalKey();
    final b = GlobalKey();
    var finished = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Container(key: a, width: 80, height: 40, color: Colors.red),
              Container(key: b, width: 80, height: 40, color: Colors.blue),
              Builder(
                builder: (context) => TextButton(
                  onPressed: () async {
                    await showTutorial(context, [
                      TutorialStep(target: a, title: '一つ目', body: '説明A'),
                      TutorialStep(target: b, title: '二つ目', body: '説明B'),
                    ]);
                    finished = true;
                  },
                  child: const Text('開始'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('開始'));
    await tester.pumpAndSettle();

    expect(find.text('一つ目'), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.text('戻る'), findsNothing);
    expect(find.text('スキップ'), findsOneWidget);

    await tester.tap(find.text('次へ'));
    await tester.pumpAndSettle();

    expect(find.text('二つ目'), findsOneWidget);
    expect(find.text('完了'), findsOneWidget);

    await tester.tap(find.text('戻る'));
    await tester.pumpAndSettle();
    expect(find.text('一つ目'), findsOneWidget);

    await tester.tap(find.text('次へ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('完了'));
    await tester.pumpAndSettle();

    expect(finished, isTrue);
    expect(find.text('二つ目'), findsNothing);
  });

  testWidgets('画面の右上の「スキップ」で、途中で終えられる(最後まで見たときと同じく、終わったことになる)', (tester) async {
    final a = GlobalKey();
    final b = GlobalKey();
    var finished = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Container(key: a, width: 80, height: 40, color: Colors.red),
              Container(key: b, width: 80, height: 40, color: Colors.blue),
              Builder(
                builder: (context) => TextButton(
                  onPressed: () async {
                    await showTutorial(context, [
                      TutorialStep(target: a, title: '一つ目', body: '説明A'),
                      TutorialStep(target: b, title: '二つ目', body: '説明B'),
                    ]);
                    finished = true;
                  },
                  child: const Text('開始'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('開始'));
    await tester.pumpAndSettle();
    expect(find.text('一つ目'), findsOneWidget);

    final skip = tester.getRect(find.text('スキップ'));
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(skip.center.dx > screen.width / 2 && skip.center.dy < screen.height / 2, isTrue,
        reason: '画面の右上にある: $skip');

    await tester.tap(find.text('スキップ'));
    await tester.pumpAndSettle();

    expect(finished, isTrue);
    expect(find.text('一つ目'), findsNothing);
    expect(find.text('二つ目'), findsNothing);
  });

  testWidgets('部品を指さない紹介のステップも、1ページとして出せる', (tester) async {
    final a = GlobalKey();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Container(key: a, width: 80, height: 40, color: Colors.red),
              Builder(
                builder: (context) => TextButton(
                  onPressed: () => showTutorial(context, [
                    const TutorialStep.intro(title: '紹介', body: 'こんなアプリです'),
                    TutorialStep(target: a, title: '部品', body: '説明'),
                  ]),
                  child: const Text('開始'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('開始'));
    await tester.pumpAndSettle();

    expect(find.text('紹介'), findsOneWidget);
    expect(find.text('こんなアプリです'), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);

    await tester.tap(find.text('次へ'));
    await tester.pumpAndSettle();
    expect(find.text('部品'), findsOneWidget);
  });

  testWidgets('画面がスライドして出てくる間は待ち、終わってから明るくする場所を決める', (tester) async {
    final a = GlobalKey();
    var started = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => Scaffold(
                  body: Builder(
                    builder: (context) {
                      // 画面を開いた直後に、チュートリアルを始める
                      if (!started) {
                        started = true;
                        WidgetsBinding.instance.addPostFrameCallback(
                          (_) => showTutorial(context, [
                            TutorialStep(target: a, title: '部品', body: '説明'),
                          ]),
                        );
                      }
                      return Container(
                        key: a,
                        width: 80,
                        height: 40,
                        color: Colors.red,
                      );
                    },
                  ),
                ),
              ),
            ),
            child: const Text('開く'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('開く'));
    // 遷移の途中(300msのうちの100ms)では、まだ出ない
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('1 / 1'), findsNothing);

    await tester.pumpAndSettle();
    expect(find.text('1 / 1'), findsOneWidget);
  });

  for (final above in [false, true]) {
    testWidgets(
        '縦の短い画面で、縦に長い部品を明るくしても、ボタンが画面の中にあり、押せる'
        '(吹き出しを${above ? '上' : '下'}に出すとき)', (tester) async {
      // iPadで動くiPhone用のアプリのような、縦の短い画面
      tester.view.physicalSize = const Size(375, 560);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final tall = GlobalKey();
      final small = GlobalKey();
      var finished = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                if (!above)
                  Container(key: tall, height: 400, color: Colors.red),
                Builder(
                  builder: (context) => TextButton(
                    onPressed: () async {
                      await showTutorial(context, [
                        TutorialStep(
                          target: tall,
                          title: '大きい部品',
                          body: '説明の文。' * 30,
                          bubbleAbove: above,
                        ),
                        TutorialStep(target: small, title: '小さい部品', body: '説明'),
                      ]);
                      finished = true;
                    },
                    child: const Text('開始'),
                  ),
                ),
                Container(key: small, width: 40, height: 20, color: Colors.blue),
                if (above) ...[
                  const Spacer(),
                  Container(key: tall, height: 400, color: Colors.red),
                ],
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('開始'));
      await tester.pumpAndSettle();

      expect(find.text('大きい部品'), findsOneWidget);
      final next = tester.getRect(find.text('次へ'));
      expect(next.top, greaterThanOrEqualTo(0));
      expect(next.bottom, lessThanOrEqualTo(560));

      await tester.tap(find.text('次へ'));
      await tester.pumpAndSettle();
      expect(find.text('小さい部品'), findsOneWidget);

      await tester.tap(find.text('完了'));
      await tester.pumpAndSettle();
      expect(finished, isTrue);
    });
  }

  // Androidで「書き方」の場面を確かめた組み合わせ(端末の大きさ × 文字の大きさ)と同じもの
  const sizes = [
    Size(320, 568),
    Size(360, 640),
    Size(360, 800),
    Size(412, 915),
    Size(600, 960),
    Size(800, 1280),
  ];
  const scales = [1.0, 1.3, 2.0];

  for (final size in sizes) {
    for (final scale in scales) {
      for (final above in [false, true]) {
        testWidgets(
            '${size.width.toInt()}×${size.height.toInt()}・文字$scale倍・'
            '吹き出しを${above ? '上' : '下'}に出しても、画面の7割の高さの部品を明るくしたとき、'
            '「次へ」が押せる', (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);

          final tall = GlobalKey();
          final other = GlobalKey();

          await tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
              child: MaterialApp(
                home: Scaffold(
                  body: Column(
                    children: [
                      if (!above) Container(key: tall, height: size.height * 0.7, color: Colors.red),
                      Builder(
                        builder: (context) => TextButton(
                          onPressed: () => showTutorial(context, [
                            TutorialStep(
                              target: tall,
                              title: '書き方',
                              body: 'AIが日記を書くときの書き方を選べます。' * 4,
                              bubbleAbove: above,
                            ),
                            TutorialStep(target: other, title: '次の説明', body: '説明'),
                          ]),
                          child: const Text('開始'),
                        ),
                      ),
                      SizedBox(key: other, width: 40, height: 10),
                      if (above) ...[
                        const Spacer(),
                        Container(key: tall, height: size.height * 0.7, color: Colors.red),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('開始'));
          await tester.pumpAndSettle();

          final next = find.text('次へ').hitTestable();
          expect(next, findsOneWidget, reason: '「次へ」が押せる位置にある');
          final rect = tester.getRect(next);
          expect(rect.top >= 0 && rect.bottom <= size.height, isTrue,
              reason: '「次へ」が画面の中にある: $rect');

          await tester.tap(next);
          await tester.pumpAndSettle();
          expect(find.text('次の説明'), findsOneWidget);
        });
      }
    }
  }
}
