import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_diary_ai/features/ai/application/providers/ai_model_provider.dart';
import 'package:auto_diary_ai/features/ai/application/providers/ai_send_consent_provider.dart';
import 'package:auto_diary_ai/features/ai/domain/entities/ai_model.dart';
import 'package:auto_diary_ai/features/ai/presentation/widgets/ai_send_consent_dialog.dart';

void main() {
  late ProviderContainer container;
  late List<bool> results;

  Future<void> open(WidgetTester tester) async {
    container = ProviderContainer();
    addTearDown(container.dispose);
    results = [];

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, _) => TextButton(
                onPressed: () async => results.add(await confirmAiSend(context, ref)),
                child: const Text('送る'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 確認の画面のボタンは、文の下にあるので、見える位置まで送ってから押す
  Future<void> choose(WidgetTester tester, String label) async {
    await tester.ensureVisible(find.text(label));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  Future<void> press(WidgetTester tester) async {
    await tester.tap(find.text('送る'));
    await tester.pumpAndSettle();
  }

  testWidgets('初めは毎回、送る内容と送り先(GoogleとOpenAI)を伝える確認が出る', (tester) async {
    await open(tester);
    await press(tester);

    expect(find.text('AIに送信する内容の確認'), findsOneWidget);
    expect(find.textContaining('選んだ写真'), findsOneWidget);
    expect(find.textContaining('Geminiを選んだとき: Google'), findsOneWidget);
    expect(find.textContaining('GPTを選んだとき: OpenAI'), findsOneWidget);
    expect(find.text('今回の送信先: Google (Gemini)'), findsOneWidget);
    expect(find.text('同意して送信'), findsOneWidget);
    expect(find.text('同意して送信(次回以降は表示しない)'), findsOneWidget);
    expect(find.text('同意しない'), findsOneWidget);
  });

  testWidgets('「同意しない」なら送らない。次に押したときも、また確認が出る', (tester) async {
    await open(tester);
    await press(tester);
    await choose(tester, '同意しない');
    expect(results, [false]);

    await press(tester);
    expect(find.text('AIに送信する内容の確認'), findsOneWidget);
  });

  testWidgets('「同意して送信」なら送る。次に押したときも、また確認が出る', (tester) async {
    await open(tester);
    await press(tester);
    await choose(tester, '同意して送信');
    expect(results, [true]);

    await press(tester);
    expect(find.text('AIに送信する内容の確認'), findsOneWidget);
  });

  testWidgets('「次回以降は表示しない」なら、次からは確認を出さずに送る。GPTに替えても出ない', (tester) async {
    await open(tester);
    await press(tester);
    await choose(tester, '同意して送信(次回以降は表示しない)');
    expect(results, [true]);
    expect(container.read(aiSendConfirmProvider), isFalse);

    unawaited(container.read(aiModelProvider.notifier).select(AiModel.gpt));
    await press(tester);
    expect(find.text('AIに送信する内容の確認'), findsNothing);
    expect(results, [true, true]);
  });

  testWidgets('設定で確認を戻すと、また確認が出る', (tester) async {
    await open(tester);
    // 端末への保存の終わりは待たない(テストでは保存先がない)
    unawaited(container.read(aiSendConfirmProvider.notifier).set(false));
    unawaited(container.read(aiSendConfirmProvider.notifier).set(true));

    await press(tester);
    expect(find.text('AIに送信する内容の確認'), findsOneWidget);
  });

  testWidgets('GPTを選んでいるときは、今回の送信先にOpenAIを出す', (tester) async {
    await open(tester);
    unawaited(container.read(aiModelProvider.notifier).select(AiModel.gpt));
    await press(tester);

    expect(find.text('今回の送信先: OpenAI (GPT)'), findsOneWidget);
  });

  testWidgets('画面の外を押して閉じたときは、送らない', (tester) async {
    await open(tester);
    await press(tester);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(find.text('AIに送信する内容の確認'), findsNothing);
    expect(results, [false]);
  });
}
