import 'package:auto_diary_ai/features/age_signal/application/age_signal_providers.dart';
import 'package:auto_diary_ai/features/age_signal/domain/age_group.dart';
import 'package:auto_diary_ai/features/age_signal/domain/age_signal_gateway.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/summary_style.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_create_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_diary_screen.dart';
import 'package:auto_diary_ai/features/tutorial/application/tutorial_providers.dart';
import 'package:auto_diary_ai/features/tutorial/data/tutorial_seen_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../diary_create/summary_screens_test.dart' as summary;

class _SeenStore implements TutorialSeenStore {
  @override
  Future<bool> hasSeen(String id) async => true;

  @override
  Future<void> markSeen(String id) async {}

  @override
  Future<void> clearAll() async {}
}

Override age(AgeGroup group) =>
    ageSignalGatewayProvider.overrideWithValue(NoAgeSignalGateway(group));

void main() {
  group('aiAvailableProvider', () {
    Future<bool> check(AgeGroup group) async {
      final container = ProviderContainer(overrides: [age(group)]);
      addTearDown(container.dispose);
      await container.read(ageGroupProvider.future);
      return container.read(aiAvailableProvider);
    }

    test('18歳以上・分からないときは、AIを使える', () async {
      expect(await check(AgeGroup.adultOrUnknown), isTrue);
    });

    test('13〜17歳・13歳未満は、AIを使えない', () async {
      expect(await check(AgeGroup.teen), isFalse);
      expect(await check(AgeGroup.under13), isFalse);
    });

    test('区分を受け取るまでは、AIを使える', () {
      final container = ProviderContainer(overrides: [age(AgeGroup.teen)]);
      addTearDown(container.dispose);
      expect(container.read(aiAvailableProvider), isTrue);
    });
  });

  group('日記を作る画面', () {
    Future<void> open(WidgetTester tester, AgeGroup group) async {
      // 下のほうの項目まで、画面に出す(出ていないと、見つからない)
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tutorialSeenStoreProvider.overrideWithValue(_SeenStore()),
            age(group),
          ],
          child: const MaterialApp(home: DiaryCreateScreen()),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('18歳以上は、AIに書いてもらうボタンが出る', (tester) async {
      await open(tester, AgeGroup.adultOrUnknown);
      expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
    });

    testWidgets('13〜17歳は、AIのボタンが出ない(振り返りは出る)', (tester) async {
      await open(tester, AgeGroup.teen);
      expect(find.byIcon(Icons.auto_awesome), findsNothing);
      expect(find.byIcon(Icons.menu_book_outlined), findsOneWidget);
    });
  });

  group('振り返り作成画面', () {
    Future<void> open(WidgetTester tester, AgeGroup group) async {
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...summary.overrides([
              summary.diary(1, 1),
              summary.diary(2, 2),
              summary.diary(3, 3),
            ]),
            age(group),
          ],
          child: const MaterialApp(home: SummaryDiaryScreen()),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('18歳以上は、書き方の選択と相談が出る', (tester) async {
      await open(tester, AgeGroup.adultOrUnknown);

      for (final style in SummaryStyle.values) {
        expect(find.text(style.label), findsOneWidget);
      }
      expect(find.text('Geminiに構成を相談する'), findsOneWidget);
    });

    testWidgets('13〜17歳は、AIの機能(書き方・相談・追加で伝えたいこと)が出ず、連結だけ作れる', (tester) async {
      await open(tester, AgeGroup.teen);

      expect(find.text('読み物(ブログ風)'), findsNothing);
      expect(find.text('Geminiに構成を相談する'), findsNothing);
      expect(find.text('Geminiに追加で伝えたいこと'), findsNothing);
      expect(find.textContaining('Gemini'), findsNothing);
      expect(find.text('振り返りを作成する'), findsWidgets);
    });
  });
}
