import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_diary_ai/features/ads/application/ads_provider.dart';
import 'package:auto_diary_ai/features/ads/domain/ad_gateway.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/generate_flow.dart';

class _FakeAdGateway extends NoAdGateway {
  _FakeAdGateway({this.throws = false});

  final bool throws;
  int interstitialCount = 0;

  @override
  Future<void> showInterstitial() async {
    interstitialCount++;
    if (throws) throw StateError('failed');
  }
}

/// 確認を開き、AIに送ることに同意して、[button] を押す。結果(始めてよいか)を返す
Future<bool?> _answer(
  WidgetTester tester,
  AdGateway gateway,
  String button,
) async {
  bool? result;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [adGatewayProvider.overrideWithValue(gateway)],
      child: MaterialApp(
        home: Consumer(
          builder: (context, ref, _) => TextButton(
            onPressed: () async => result =
                await confirmBeforeConsult(context, ref, estimatedTokens: 8000),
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
  await tester.tap(find.text(button));
  await tester.pumpAndSettle();
  return result;
}

void main() {
  testWidgets('「相談する」を選ぶと、広告を1回出してから始める', (tester) async {
    final gateway = _FakeAdGateway();
    expect(await _answer(tester, gateway, '相談する'), isTrue);
    expect(gateway.interstitialCount, 1);
  });

  testWidgets('やめたときは、広告を出さない', (tester) async {
    final gateway = _FakeAdGateway();
    expect(await _answer(tester, gateway, 'やめる'), isFalse);
    expect(gateway.interstitialCount, 0);
  });

  testWidgets('広告の表示に失敗しても、相談を始められる', (tester) async {
    final gateway = _FakeAdGateway(throws: true);
    expect(await _answer(tester, gateway, '相談する'), isTrue);
  });

  testWidgets('相談を始める前の確認に、続けるときの消費と、途中で足りなくなったときの案内が出る', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Consumer(
            builder: (context, ref, _) => TextButton(
              onPressed: () =>
                  confirmBeforeConsult(context, ref, estimatedTokens: 8000),
              child: const Text('開く'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('開く'));
    await tester.pumpAndSettle();

    // 先に、AIに送信する内容と送信先の確認が出る
    expect(find.text('AIに送信する内容の確認'), findsOneWidget);
    await tester.ensureVisible(find.text('同意して送信'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('同意して送信'));
    await tester.pumpAndSettle();

    expect(find.text('AIに構成を相談しますか？'), findsOneWidget);
    expect(
      find.textContaining('続けて相談するときは、日記の全文は送らないので、消費は少なくなりますが、'),
      findsOneWidget,
    );
    expect(
      find.textContaining('途中でトークンが足りなくなると、次の送信から使えなくなります。'),
      findsOneWidget,
    );
    expect(find.textContaining('広告が表示されることがあります。'), findsOneWidget);
  });
}
