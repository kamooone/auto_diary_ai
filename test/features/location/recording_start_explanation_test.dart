import 'package:auto_diary_ai/features/location/presentation/ui/recording_start_explanation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<Future<bool> Function()> open(WidgetTester tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) {
            context = c;
            return const Scaffold(body: SizedBox.expand());
          },
        ),
      ),
    );
    return () => showRecordingStartConfirmation(context);
  }

  testWidgets('記録を始めてよいかを、位置情報の許可とは別に尋ねる', (tester) async {
    final show = await open(tester);
    show();
    await tester.pumpAndSettle();

    expect(find.text('行動履歴を記録しますか？'), findsOneWidget);
    expect(find.textContaining('アプリを閉じていても、記録を続けます'), findsOneWidget);
    expect(find.textContaining('いつでもオフにできます'), findsOneWidget);
  });

  testWidgets('「記録をオンにする」を押すと true', (tester) async {
    final show = await open(tester);
    final result = show();
    await tester.pumpAndSettle();

    await tester.tap(find.text('記録をオンにする'));
    await tester.pumpAndSettle();

    expect(await result, isTrue);
  });

  testWidgets('「あとで」を押すと false(記録しない)', (tester) async {
    final show = await open(tester);
    final result = show();
    await tester.pumpAndSettle();

    await tester.tap(find.text('あとで'));
    await tester.pumpAndSettle();

    expect(await result, isFalse);
  });

  testWidgets('ダイアログの外を押しても、閉じない', (tester) async {
    final show = await open(tester);
    show();
    await tester.pumpAndSettle();

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(find.text('行動履歴を記録しますか？'), findsOneWidget);
  });
}
