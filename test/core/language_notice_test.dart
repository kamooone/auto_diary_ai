import 'dart:io';

import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/core/language/app_language_provider.dart';
import 'package:auto_diary_ai/core/language/language_picker.dart';
import 'package:auto_diary_ai/core/language/language_quality_notice.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNoticeStore implements LanguageQualityNoticeStore {
  var shown = false;

  @override
  Future<bool> hasShown() async => shown;

  @override
  Future<void> markShown() async => shown = true;
}

// ボタンを押すと[onPressed]を呼ぶだけの画面
Widget _app({
  required AppLanguage language,
  required List<Override> overrides,
  required Future<void> Function(BuildContext, WidgetRef) onPressed,
}) {
  return ProviderScope(
    overrides: overrides,
    child: _page(language: language, onPressed: onPressed),
  );
}

Widget _page({
  required AppLanguage language,
  required Future<void> Function(BuildContext, WidgetRef) onPressed,
}) {
  return MaterialApp(
      locale: language.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Consumer(
        builder: (context, ref, _) => Scaffold(
          body: TextButton(
            onPressed: () => onPressed(context, ref),
            child: const Text('open'),
          ),
        ),
      ),
  );
}

void main() {
  group('AIの文章の品質の注意', () {
    Future<_FakeNoticeStore> open(WidgetTester tester, AppLanguage language) async {
      final store = _FakeNoticeStore();
      await tester.pumpWidget(_app(
        language: language,
        overrides: [
          appLanguageProvider.overrideWithValue(language),
          languageQualityNoticeStoreProvider.overrideWithValue(store),
        ],
        onPressed: showLanguageQualityNoticeOnce,
      ));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return store;
    }

    testWidgets('日本語以外は、その言語で一度だけ出す', (tester) async {
      final store = await open(tester, AppLanguage.en);

      expect(find.text('Please note'), findsOneWidget);
      expect(find.textContaining('the AI writes in English'), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(store.shown, isTrue);

      // 2回目は出さない
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Please note'), findsNothing);
    });

    testWidgets('日本語は出さない', (tester) async {
      final store = await open(tester, AppLanguage.ja);

      expect(find.byType(AlertDialog), findsNothing);
      expect(store.shown, isFalse);
    });

    testWidgets('どの言語も、文言がある', (tester) async {
      for (final language in AppLanguage.values) {
        final l10n = await AppLocalizations.delegate.load(language.locale);
        expect(l10n.languageQualityNoticeTitle, isNotEmpty, reason: language.name);
        // 設定の項目の名前(その言語のもの)を案内する
        expect(l10n.languageQualityNoticeBody, contains(l10n.settingsLanguage), reason: language.name);
        expect(l10n.languageQualityNoticeOk, isNotEmpty, reason: language.name);
      }
    });
  });

  group('初めて起動したときの言語の選択', () {
    testWidgets('選ぶまで閉じられず、選んだ言語になる', (tester) async {
      final container = ProviderContainer(
        overrides: [deviceLocaleProvider.overrideWithValue(const Locale('fr'))],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: _page(
          language: AppLanguage.ja,
          onPressed: (context, ref) => showLanguagePicker(context, ref, required: true),
        ),
      ));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // 「端末の設定に合わせる」は出さない。端末の言語(フランス語)に印を付ける
      expect(find.textContaining('Device setting'), findsNothing);
      expect(
        find.descendant(
          of: find.widgetWithText(ListTile, 'Français'),
          matching: find.byIcon(Icons.check),
        ),
        findsOneWidget,
      );

      // ダイアログの外をタップしても、閉じない
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byType(SimpleDialog), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Deutsch'), 100,
          scrollable: find.descendant(
            of: find.byType(SimpleDialog), matching: find.byType(Scrollable)));
      await tester.tap(find.text('Deutsch'));
      await tester.pumpAndSettle();

      expect(find.byType(SimpleDialog), findsNothing);
      expect(container.read(appLanguageSettingProvider), AppLanguage.de);
    });
  });

  group('言語を選んだことがあるか', () {
    test('選んだあとは、選んだことになる', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(appLanguageSettingProvider.notifier);
      await notifier.select(AppLanguage.en);

      expect(await notifier.hasChosen(), isTrue);
    });

    test('LanguageQualityNoticeStore は、ファイルで覚える', () async {
      final dir = await Directory.systemTemp.createTemp('notice');
      addTearDown(() => dir.delete(recursive: true));
      final store = LanguageQualityNoticeStore(
        () async => File('${dir.path}/sub/language_quality_notice'),
      );

      expect(await store.hasShown(), isFalse);
      await store.markShown();
      expect(await store.hasShown(), isTrue);
    });
  });
}
