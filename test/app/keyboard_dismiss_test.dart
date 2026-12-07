import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// lib/app.dart の builder と同じ作りで、入力欄の外をタップするとフォーカス(キーボード)が外れることを確かめる
Widget _app({required Widget body}) => MaterialApp(
  builder: (context, child) => GestureDetector(
    behavior: HitTestBehavior.translucent,
    onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
    child: child,
  ),
  home: Scaffold(body: body),
);

void main() {
  testWidgets('入力欄の外(余白・文字)をタップすると、フォーカスが外れる', (tester) async {
    final focus = FocusNode();
    await tester.pumpWidget(
      _app(
        body: Column(
          children: [
            TextField(focusNode: focus),
            const SizedBox(height: 200),
            const Text('余白の文字'),
          ],
        ),
      ),
    );

    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(focus.hasFocus, isTrue);

    await tester.tap(find.text('余白の文字'));
    await tester.pump();
    expect(focus.hasFocus, isFalse);
  });

  testWidgets('入力欄をタップしても、フォーカスは外れず、ボタンは普通に押せる', (tester) async {
    final focus = FocusNode();
    var pressed = 0;
    await tester.pumpWidget(
      _app(
        body: Column(
          children: [
            TextField(focusNode: focus),
            ElevatedButton(onPressed: () => pressed++, child: const Text('押す')),
          ],
        ),
      ),
    );

    await tester.tap(find.byType(TextField));
    await tester.pump();
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(focus.hasFocus, isTrue);

    await tester.tap(find.text('押す'));
    await tester.pump();
    expect(pressed, 1);
  });
}
