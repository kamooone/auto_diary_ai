import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_diary_ai/features/age_signal/application/age_signal_providers.dart';
import 'package:auto_diary_ai/features/age_signal/domain/age_group.dart';
import 'package:auto_diary_ai/features/age_signal/domain/age_signal_gateway.dart';
import 'package:auto_diary_ai/features/age_signal/presentation/age_gate.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';

Widget app(AgeSignalGateway gateway) => ProviderScope(
  overrides: [ageSignalGatewayProvider.overrideWithValue(gateway)],
  child: MaterialApp(
    locale: const Locale('ja'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const AgeGate(child: Scaffold(body: Text('ホーム'))),
  ),
);

class _Slow implements AgeSignalGateway {
  @override
  Future<AgeGroup> fetch() => Future.delayed(
    const Duration(seconds: 1),
    () => AgeGroup.under13,
  );
}

void main() {
  testWidgets('13歳未満なら、使えない案内を出す', (tester) async {
    await tester.pumpWidget(app(const NoAgeSignalGateway(AgeGroup.under13)));
    await tester.pumpAndSettle();

    expect(find.text('ご利用いただけません'), findsOneWidget);
    expect(find.text('ホーム'), findsNothing);
  });

  for (final group in [AgeGroup.teen, AgeGroup.adultOrUnknown]) {
    testWidgets('$group なら、いつもどおり表示する', (tester) async {
      await tester.pumpWidget(app(NoAgeSignalGateway(group)));
      await tester.pumpAndSettle();

      expect(find.text('ホーム'), findsOneWidget);
      expect(find.text('ご利用いただけません'), findsNothing);
    });
  }

  testWidgets('区分を受け取るまでは、いつもどおり表示する', (tester) async {
    await tester.pumpWidget(app(_Slow()));
    await tester.pump();
    expect(find.text('ホーム'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('ご利用いただけません'), findsOneWidget);
  });
}
