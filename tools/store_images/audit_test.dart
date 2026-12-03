// 全画面を12言語で描いて、はみ出し・省略(…)・文字の切れを調べる
//
//   flutter test tools/store_images/audit_test.dart
//
// 結果は build/store_screenshots/audit.txt。幅360と330で描く(実機のフォントは少し幅が広いので、狭いほうでも調べる)。
// 見本のデータ(日記の題など)の省略は、通常の表示なので数えない。
import 'dart:io';
import 'demo_data.dart';
import 'fakes.dart';
import 'package:auto_diary_ai/app/theme/theme_util.dart';
import 'package:auto_diary_ai/common/widgets/confirm_dialog.dart';
import 'package:auto_diary_ai/common/widgets/month_picker_sheet.dart';
import 'package:auto_diary_ai/core/app_info/app_version_provider.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/core/language/app_language_provider.dart';
import 'package:auto_diary_ai/core/language/language_picker.dart';
import 'package:auto_diary_ai/core/language/language_quality_notice.dart';
import 'package:auto_diary_ai/features/calendar/presentation/ui/calendar_screen.dart';
import 'package:auto_diary_ai/features/diary/application/providers/diary_providers.dart';
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary/presentation/ui/diary_detail_screen.dart';
import 'package:auto_diary_ai/features/diary/presentation/ui/diary_edit_screen.dart';
import 'package:auto_diary_ai/features/diary_create/application/providers/diary_usecase_providers.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/diary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/photo.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/summary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/usecases/get_photo_thumbnail_usecase.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/providers/diary_create_provider.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_ai_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_create_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_result_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_select_page.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/memo_select_page.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/post_select_page.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_consult_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_diary_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/timeline_select_page.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/widgets/token_shortage_dialog.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/viewmodel/diary_create_view_model.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/home_screen.dart';
import 'package:auto_diary_ai/features/inquiry/application/providers/inquiry_providers.dart';
import 'package:auto_diary_ai/features/inquiry/domain/entities/inquiry_message.dart';
import 'package:auto_diary_ai/features/inquiry/presentation/ui/inquiry_page.dart';
import 'package:auto_diary_ai/features/location/application/providers/location_providers.dart';
import 'package:auto_diary_ai/features/location/presentation/ui/activity_permission_explanation.dart';
import 'package:auto_diary_ai/features/location/presentation/ui/location_permission_explanation.dart';
import 'package:auto_diary_ai/features/location/presentation/ui/recording_start_explanation.dart';
import 'package:auto_diary_ai/features/map/presentation/ui/widgets/timeline_sheet.dart';
import 'package:auto_diary_ai/features/memo/application/providers/memo_providers.dart';
import 'package:auto_diary_ai/features/memo/presentation/ui/memo_edit_dialog.dart';
import 'package:auto_diary_ai/features/memo/presentation/ui/memo_list_view.dart';
import 'package:auto_diary_ai/features/plan/application/providers/plan_provider.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/plan_type.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/usage_info.dart';
import 'package:auto_diary_ai/features/plan/presentation/ui/plan_page.dart';
import 'package:auto_diary_ai/features/points/application/providers/device_link_provider.dart';
import 'package:auto_diary_ai/features/points/presentation/ui/points_guide_page.dart';
import 'package:auto_diary_ai/features/points/presentation/ui/points_page.dart';
import 'package:auto_diary_ai/features/privacy/presentation/ui/privacy_policy_page.dart';
import 'package:auto_diary_ai/features/setting/presentation/providers/recording_settings_provider.dart';
import 'package:auto_diary_ai/features/setting/presentation/ui/settings_page.dart';
import 'package:auto_diary_ai/features/share/application/providers/share_providers.dart';
import 'package:auto_diary_ai/features/share/domain/entities/shared_post.dart';
import 'package:auto_diary_ai/features/share/presentation/ui/share_preview_dialog.dart';
import 'package:auto_diary_ai/features/share/presentation/ui/shared_post_edit_screen.dart';
import 'package:auto_diary_ai/features/share/presentation/ui/shared_post_list_screen.dart';
import 'package:auto_diary_ai/features/share/presentation/ui/x_share_guide_page.dart';
import 'package:auto_diary_ai/features/tutorial/application/tutorial_providers.dart';
import 'package:auto_diary_ai/features/x_archive/application/providers/x_archive_providers.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post_filter.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_guide_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_import_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_post_detail_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_post_edit_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_post_list_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_recall_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_recall_settings_page.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'texts.dart';

late AppLanguage _language;
const _assets = 'tools/store_images/assets';
const _font = 'Shot';

// 英字のフォントにない文字を描くフォント(前から順に使う)
const _fontFiles = {
  'ShotZhHans': '/System/Library/Fonts/Hiragino Sans GB.ttc',
  'ShotZhHant': '/System/Library/Fonts/STHeiti Medium.ttc',
  'ShotKo': '/System/Library/Fonts/AppleSDGothicNeo.ttc',
  'ShotHi': '/System/Library/Fonts/Kohinoor.ttc',
  'ShotOther': '/Library/Fonts/Arial Unicode.ttf',
};

List<String> get _fallback => [
      if (_language == AppLanguage.zhHans) 'ShotZhHans',
      if (_language == AppLanguage.zhHant) 'ShotZhHant',
      if (_language == AppLanguage.ko) 'ShotKo',
      if (_language == AppLanguage.hi) 'ShotHi',
      'ShotOther',
    ];


// 2〜8枚目の画面の高さ(px)。スマホの下端が、画像の外になる

// ---------- 準備 ----------

Future<void> _loadFonts() async {
  const dir = '/opt/homebrew/share/flutter/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String name) async => ByteData.view(File('$dir/$name').readAsBytesSync().buffer);

  await (FontLoader('MaterialIcons')..addFont(read('MaterialIcons-Regular.otf'))).load();
  final text = FontLoader(_font);
  for (final weight in ['Regular', 'Medium', 'Bold']) {
    text.addFont(read('Roboto-$weight.ttf'));
  }
  await text.load();

  for (final e in _fontFiles.entries) {
    final bytes = File(e.value).readAsBytesSync();
    await (FontLoader(e.key)..addFont(Future.value(ByteData.view(bytes.buffer)))).load();
  }
}

ThemeData _theme() {
  final base = ThemeUtil.appTheme(useGoogleFonts: false, fontFamily: _font);
  final appBar = base.appBarTheme;
  return base.copyWith(
    textTheme: base.textTheme.apply(fontFamilyFallback: _fallback),
    // 上の見出しは、別の指定なので、同じ代わりのフォントを足す
    appBarTheme: appBar.copyWith(
      titleTextStyle: appBar.titleTextStyle?.copyWith(fontFamilyFallback: _fallback),
      toolbarTextStyle: appBar.toolbarTextStyle?.copyWith(fontFamilyFallback: _fallback),
    ),
    scrollbarTheme: const ScrollbarThemeData(thumbColor: WidgetStatePropertyAll(Colors.transparent)),
  );
}

class _Thumbs implements GetPhotoThumbnailUseCase {
  @override
  Future<Uint8List?> execute(Photo photo) => Future.value(File('$_assets/${photo.id}.png').readAsBytesSync());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UsageRepo extends FakeUsage {
  @override
  Future<UsageInfo?> fetch({PlanType plan = PlanType.free}) async => _Usage().build();
}

class _Usage extends FakeUsageN {
  @override
  UsageInfo? build() => UsageInfo(usedTokens: 2600, limitTokens: 10000, resetsAt: DateTime(2027, 1, 1));
}

class _Notice implements LanguageQualityNoticeStore {
  @override
  Future<bool> hasShown() async => true;
  @override
  Future<void> markShown() async {}
}

class _XRepo extends FakeXRepo {
  @override
  Future<int> countMatching(XArchivePostFilter filter) async => 2318;
}

class _AiState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: day,
        endDate: day,
        aiStartDate: day,
        aiEndDate: day,
        timeline: stays,
        selectedTimeline: stays,
        posts: posts,
        selectedPosts: posts,
        memos: memos.take(2).toList(),
        selectedMemos: memos.take(2).toList(),
        aiPhotos: photos,
        selectedPhotos: photos,
        diaryStyle: DiaryStyle.diary,
      );

  @override
  Future<void> loadSources() async {}
}

class _ResultState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: day,
        endDate: day,
        aiStartDate: day,
        aiEndDate: day,
        generatedTitle: resultTitle,
        generatedDiary: resultBody,
        generatedByAi: true,
        generatedModel: 'gemini-3.5-flash-lite',
      );
}

class _SummaryState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: day,
        endDate: day,
        aiStartDate: day,
        aiEndDate: day,
        summaryDiaries: diaries.take(8).toList(),
        summaryStyle: SummaryStyle.reading,
      );
}

List<Override> _overrides(List<Override> extra) => [
      appLanguageProvider.overrideWithValue(_language),
      languageQualityNoticeStoreProvider.overrideWithValue(_Notice()),
      getPhotoThumbnailUseCaseProvider.overrideWithValue(_Thumbs()),
      tutorialSeenStoreProvider.overrideWithValue(FakeSeen()),
      usageRepositoryProvider.overrideWithValue(_UsageRepo()),
      usageProvider.overrideWith(_Usage.new),
      planRepositoryProvider.overrideWithValue(FakePlan()),
      memoRepositoryProvider.overrideWithValue(FakeMemos()),
      getTimelineByDateUseCaseProvider.overrideWithValue(FakeTimelineFake()),
      getSharedPostsUseCaseProvider.overrideWithValue(FakePostsFake()),
      diariesProvider.overrideWith((ref) => Stream.value(diaries)),
      allMemosProvider.overrideWith((ref) async => memos),
      appVersionProvider.overrideWith((ref) async => '1.1.0'),
      recordingSettingsProvider.overrideWith(FakeRecording.new),
      xArchiveRepositoryProvider.overrideWithValue(_XRepo()),
      ...extra,
    ];

// 画像の読み込みは、本物の時間が要る。読み込みの完了は、テストの中の時間で届くので、
// 完了を待ち合わせずに(待つと止まる)、本物の時間と画面の更新を交互に進める
// 地図は日本語版の画像を使い、見出しと下の一覧は、アプリの部品で描く
class _Map extends StatefulWidget {
  const _Map();

  @override
  State<_Map> createState() => _MapState();
}

class _MapState extends State<_Map> {
  final controller = DraggableScrollableController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const Icon(Icons.arrow_back), title: Text(AppLocalizations.of(context)!.homeActivityHistory)),
      body: Stack(
        children: [
          Positioned(left: 0, right: 0, top: 0, child: Image.file(File('$_assets/map.png'), fit: BoxFit.fitWidth)),
          TimelineSheet(
            controller: controller,
            date: day,
            canGoToPreviousDay: true,
            canGoToNextDay: true,
            onPreviousDay: () {},
            onNextDay: () {},
            onDateTap: () {},
            items: stays,
            isLoading: false,
            placeCandidates: const {},
            selectedMoveStart: null,
            onStayTap: (_) {},
            onMoveTap: (_) {},
            onPlaceNameChanged: (_, __, {registerPlace = false}) {},
            onTransportChanged: (_, __, ___) {},
            onRetryPlaceSearch: () {},
            onDelete: (_) {},
          ),
        ],
      ),
    );
  }
}

final _problems = <String, Set<String>>{}; // 問題 → 起きた言語と幅

void _note(String problem, String where) => (_problems[problem] ??= {}).add(where);

/// 今の画面の、省略されたり切れたりしている文字を調べる
void _inspect(WidgetTester tester, String screen, String where) {
  final demo = <String>{
    for (final d in diaries) d.title,
    for (final m in memos) m.text,
    for (final p in xPosts) p.text,
    for (final p in posts) p.text,
    resultTitle,
  };

  void visit(RenderObject node) {
    if (node is RenderParagraph && node.hasSize) {
      final text = node.text.toPlainText();
      if (text.trim().isNotEmpty && !demo.any((d) => text.contains(d))) {
        final label = text.replaceAll('\n', ' ');
        if (node.didExceedMaxLines) {
          _note('$screen | 省略 | $label', where);
        } else if (node.getMinIntrinsicHeight(node.size.width) > node.size.height + 1.5) {
          _note('$screen | 高さが足りず切れる | $label', where);
        } else if (!node.softWrap && node.getMaxIntrinsicWidth(double.infinity) > node.size.width + 1.5) {
          _note('$screen | 幅が足りず切れる | $label', where);
        }
      }
    }
    node.visitChildren(visit);
  }

  visit(tester.binding.renderViews.first);
}

class _Case {
  const _Case(this.name, this.build, {this.open, this.extra = const []});
  final String name;
  final Widget Function() build;

  /// ダイアログなどを開く
  final void Function(BuildContext context, WidgetRef ref)? open;
  final List<Override> extra;
}

class _Linked extends DeviceLinkNotifier {
  @override
  bool build() => true;
}

class _Opener extends ConsumerWidget {
  const _Opener(this.open);
  final void Function(BuildContext, WidgetRef) open;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        body: TextButton(onPressed: () => open(context, ref), child: const Text('open')),
      );
}

_Case _dialog(String name, void Function(BuildContext, WidgetRef) open) => _Case(name, () => const SizedBox(), open: open);

List<_Case> _cases() {
  final diary = Diary(id: 1, date: day, title: resultTitle, content: resultBody, isAiGenerated: true, photoIds: const ['autumn'], createdAt: day);
  final shared = SharedPost(id: 1, url: 'https://x.com/example/status/1', text: posts.first.text, receivedAt: day);
  final summary = [diaryCreateProvider.overrideWith(_SummaryState.new)];

  return [
    _Case('ホーム', () => const HomeScreen()),
    _Case('カレンダー', () => const CalendarScreen()),
    _Case('ひとことメモ', () => const Scaffold(body: MemoListView())),
    _Case('日記の詳細', () => DiaryDetailScreen(diary: diary)),
    _Case('日記の編集', () => DiaryEditScreen(diary: diary)),
    _Case('日記を作る', () => const DiaryCreateScreen()),
    _Case('AIに書いてもらう', () => const DiaryAiScreen(), extra: [diaryCreateProvider.overrideWith(_AiState.new)]),
    _Case('AI日記の確認', () => const DiaryResultScreen(), extra: [diaryCreateProvider.overrideWith(_ResultState.new)]),
    _Case('振り返り作成', () => const SummaryDiaryScreen(), extra: summary),
    _Case('相談', () => SummaryConsultScreen(diaries: diaries.take(6).toList())),
    _Case('日記を選ぶ', () => DiarySelectPage(diaries: diaries, initialSelection: diaries.take(3).toList())),
    _Case('行動履歴を選ぶ', () => TimelineSelectPage(items: stays, initialSelection: stays)),
    _Case('投稿を選ぶ', () => PostSelectPage(posts: posts, initialSelection: posts)),
    _Case('メモを選ぶ', () => MemoSelectPage(memos: memos, initialSelection: memos.take(2).toList())),
    _Case('行動履歴の一覧', () => const _Map()),
    _Case('設定', () => const SettingsPage()),
    _Case('使用量', () => const PlanPage()),
    _Case('ポイント(未連携)', () => const PointsPage()),
    _Case('ポイント(連携済み)', () => const PointsPage(), extra: [deviceLinkProvider.overrideWith(_Linked.new)]),
    _Case('ポイントの説明', () => const PointsGuidePage()),
    _Case('お問い合わせ', () => const InquiryPage(), extra: [inquiryMessagesProvider.overrideWith((ref) async => const <InquiryMessage>[])]),
    _Case('プライバシーポリシー', () => const PrivacyPolicyPage()),
    _Case('Xの投稿(共有)一覧', () => const SharedPostListScreen()),
    _Case('Xの投稿(共有)編集', () => SharedPostEditScreen(post: shared)),
    _Case('共有の説明', () => const XShareGuidePage()),
    _Case('アーカイブの説明', () => const XArchiveGuidePage()),
    _Case('アーカイブの取り込み', () => const XArchiveImportPage()),
    _Case('アーカイブ一覧', () => const XArchivePostListPage()),
    _Case('アーカイブ詳細', () => XArchivePostDetailPage(post: xPosts.first)),
    _Case('アーカイブ編集', () => XArchivePostEditPage(post: xPosts.first)),
    _Case('過去のポスト', () => XArchiveRecallPage(date: day)),
    _Case('過去のポストの通知設定', () => const XArchiveRecallSettingsPage()),
    _dialog('言語の選択', (c, r) => showLanguagePicker(c, r)),
    _dialog('位置情報の説明', (c, r) => showLocationPermissionExplanation(c)),
    _dialog('記録開始の確認', (c, r) => showRecordingStartConfirmation(c)),
    _dialog('身体活動の説明', (c, r) => showActivityPermissionExplanation(c)),
    _dialog('トークン不足', (c, r) => showTokenShortageDialog(c, estimated: 12000, remaining: 3000, photoTokens: 5000)),
    _dialog('月の選択', (c, r) => showMonthPickerSheet(c, months: const ['2026-11', '2026-10'], selectedMonth: '2026-11')),
    _dialog('メモの追加', (c, r) => showMemoEditDialog(c)),
    _dialog('共有の確認', (c, r) => showDialog(context: c, builder: (_) => const SharePreviewDialog(url: 'https://x.com/a/status/1', text: 'abc'))),
    _dialog('戻る前の確認', (c, r) {
      final l10n = AppLocalizations.of(c)!;
      showConfirmDialog(c, icon: Icons.arrow_back, title: l10n.rsBackTitle, message: l10n.rsBackMessage, cancelLabel: l10n.rsStay, confirmLabel: l10n.commonBack);
    }),
  ];
}

void main() {
  setUpAll(() async {
    await _loadFonts();
    await initializeDateFormatting();
  });

  final failed = <String, Set<String>>{};

  for (final language in AppLanguage.values) {
    testWidgets('調べる ${language.name}', (tester) async {
      _language = language;
      texts = storeTexts[language] ?? storeTexts[AppLanguage.en]!;
      final onError = FlutterError.onError;
      var screen = '';
      var where = '';
      FlutterError.onError = (details) {
        final message = details.exceptionAsString().split('\n').first;
        if (message.contains('overflowed')) {
          _note('$screen | はみ出し | $message', where);
        } else {
          (failed['$screen | $message'] ??= {}).add(where);
        }
      };

      for (final width in [360.0, 330.0]) {
        for (final c in _cases()) {
          screen = c.name;
          where = '${language.name}@${width.toInt()}';
          tester.view.physicalSize = Size(width, 2400);
          tester.view.devicePixelRatio = 1;

          await tester.pumpWidget(const SizedBox());
          await tester.pumpWidget(ProviderScope(
            key: UniqueKey(),
            overrides: _overrides(c.extra),
            child: MaterialApp(
              theme: _theme(),
              locale: language.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: c.open == null ? c.build() : _Opener(c.open!),
            ),
          ));
          for (var i = 0; i < 8; i++) {
            await tester.pump(const Duration(milliseconds: 250));
          }
          if (c.open != null) {
            await tester.tap(find.text('open'));
            for (var i = 0; i < 4; i++) {
              await tester.pump(const Duration(milliseconds: 250));
            }
          }
          _inspect(tester, c.name, where);
        }
      }

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
      tester.view.reset();
      FlutterError.onError = onError;
    });
  }

  tearDownAll(() {
    final report = StringBuffer('==== 問題 ${_problems.length}件\n');
    for (final e in _problems.entries) {
      report.writeln('${e.key}  <= ${e.value.join(' ')}');
    }
    report.writeln('==== 描くときのエラー ${failed.length}件');
    for (final e in failed.entries) {
      report.writeln('${e.key}  <= ${e.value.take(3).join(' ')} (${e.value.length})');
    }
    File('build/store_screenshots/audit.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync(report.toString());
  });
}
