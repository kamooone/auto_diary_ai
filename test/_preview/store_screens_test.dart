// 一時的な、ストア掲載用に、アプリの画面を画像にするテスト(コミットしない)
//
//   flutter test --update-goldens test/_preview/store_screens_test.dart
//
// 画像は、build/store_screenshots/ に出る(1080×2400。縦長のスマートフォンの画面)。
// 画面の中身は、デモ用のデータ(個人情報なし)。フォントは、テスト用(実機とは、少し違う)。
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:auto_diary_ai/app/theme/theme_util.dart';
import 'package:auto_diary_ai/features/calendar/presentation/ui/calendar_screen.dart';
import 'package:auto_diary_ai/features/diary/application/providers/diary_providers.dart';
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary_create/application/providers/diary_usecase_providers.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/diary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/summary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/photo.dart';
import 'package:auto_diary_ai/features/diary_create/domain/usecases/get_photo_thumbnail_usecase.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/providers/diary_create_provider.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_ai_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_create_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_result_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_diary_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/viewmodel/diary_create_view_model.dart';
import 'package:auto_diary_ai/features/home/domain/services/timeline_entries.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/diary_timeline_view.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/home_fab.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/home_scaffold.dart';
import 'package:auto_diary_ai/common/widgets/month_bar.dart';
import 'package:auto_diary_ai/features/location/domain/entities/timeline_item.dart';
import 'package:auto_diary_ai/features/location/domain/entities/transport_mode.dart';
import 'package:auto_diary_ai/features/location/application/providers/location_providers.dart';
import 'package:auto_diary_ai/features/location/domain/usecases/get_timeline_by_date_usecase.dart';
import 'package:auto_diary_ai/features/memo/application/providers/memo_providers.dart';
import 'package:auto_diary_ai/features/memo/domain/entities/memo.dart';
import 'package:auto_diary_ai/features/memo/domain/repositories/memo_repository.dart';
import 'package:auto_diary_ai/features/memo/presentation/ui/memo_list_view.dart';
import 'package:auto_diary_ai/features/plan/application/providers/plan_provider.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/plan_type.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/usage_info.dart';
import 'package:auto_diary_ai/features/plan/domain/repositories/plan_repository.dart';
import 'package:auto_diary_ai/features/plan/domain/repositories/usage_repository.dart';
import 'package:auto_diary_ai/features/share/application/providers/share_providers.dart';
import 'package:auto_diary_ai/features/share/domain/entities/shared_post.dart';
import 'package:auto_diary_ai/features/share/domain/usecases/get_shared_posts_usecase.dart';
import 'package:auto_diary_ai/features/tutorial/application/tutorial_providers.dart';
import 'package:auto_diary_ai/features/tutorial/data/tutorial_seen_store.dart';
import 'package:auto_diary_ai/core/app_info/app_version_provider.dart';
import 'package:auto_diary_ai/features/ai/application/providers/ai_provider.dart';
import 'package:auto_diary_ai/features/ai/domain/entities/ai_message_request.dart';
import 'package:auto_diary_ai/features/ai/domain/entities/ai_reply.dart';
import 'package:auto_diary_ai/features/ai/domain/repositories/ai_repository.dart';
import 'package:auto_diary_ai/features/diary/presentation/ui/diary_detail_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/memo_select_page.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/post_select_page.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_consult_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/timeline_select_page.dart';
import 'package:auto_diary_ai/features/inquiry/application/providers/inquiry_providers.dart';
import 'package:auto_diary_ai/features/points/application/providers/device_link_provider.dart';
import 'package:auto_diary_ai/features/points/presentation/ui/points_page.dart';
import 'package:auto_diary_ai/features/inquiry/domain/entities/inquiry_message.dart';
import 'package:auto_diary_ai/features/inquiry/presentation/ui/inquiry_page.dart';
import 'package:auto_diary_ai/features/privacy/presentation/ui/privacy_policy_page.dart';
import 'package:auto_diary_ai/features/setting/presentation/providers/recording_settings_provider.dart';
import 'package:auto_diary_ai/features/setting/presentation/ui/settings_page.dart';
import 'package:auto_diary_ai/features/x_archive/application/providers/x_archive_providers.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post_filter.dart';
import 'package:auto_diary_ai/features/x_archive/domain/repositories/x_archive_repository.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_import_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_post_list_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_recall_page.dart';
import 'package:cross_file/cross_file.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _dir = '../../build/store_screenshots';

// ---------- Xのアーカイブ(デモ) ----------

const _xTexts = [
  '朝から雨。コーヒーを淹れて、ゆっくり読書の日。',
  '駅前のパン屋さんで、焼きたてのメロンパンを買った。',
  '久しぶりに、友達とランチ。話が尽きなかった。',
  '夕焼けがきれいで、思わず足を止めた。',
  '新しいイヤホンが届いた。音がすごくいい。',
  '週末は、近くの公園を散歩。紅葉が見頃だった。',
  '映画を観てきた。ラストシーンで、少し泣いた。',
  '今日は早起きして、朝の散歩。空気が気持ちいい。',
];

final _xPosts = <XArchivePost>[
  for (var i = 0; i < 80; i++)
    XArchivePost(
      tweetId: '${1000 + i}',
      text: _xTexts[i % _xTexts.length],
      // 2021〜2026年の、さまざまな日(UTC)
      createdAt: DateTime.utc(2021 + (i % 6), 1 + (i * 5) % 12, 1 + (i * 7) % 27, 1 + i % 20, (i * 13) % 60),
      kind: XArchivePostKind.post,
    ),
  // 「N年前の今日」(11月20日)の投稿
  XArchivePost(tweetId: '2001', text: '紅葉の公園で、のんびり過ごした一日。', createdAt: DateTime.utc(2023, 11, 20, 3, 10), kind: XArchivePostKind.post),
  XArchivePost(tweetId: '2002', text: '今日は雨。家で映画を観て過ごした。', createdAt: DateTime.utc(2024, 11, 20, 11, 40), kind: XArchivePostKind.post),
  XArchivePost(tweetId: '2003', text: '駅前のカフェで、新しい本を読み始めた。', createdAt: DateTime.utc(2025, 11, 20, 5, 25), kind: XArchivePostKind.post),
]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

class _XRepo implements XArchiveRepository {
  bool _match(XArchivePost p, XArchivePostFilter f) {
    final jst = p.createdAt.add(const Duration(hours: 9));
    if (f.year != null && jst.year != f.year) return false;
    if (f.month != null && jst.month != f.month) return false;
    if (f.day != null && jst.day != f.day) return false;
    if (f.query.trim().isNotEmpty && !p.text.contains(f.query.trim())) return false;
    return true;
  }

  @override
  Future<int> count() async => _xPosts.length;

  @override
  Future<Map<int, int>> countByYear() async {
    final result = <int, int>{};
    for (final p in _xPosts) {
      final year = p.createdAt.add(const Duration(hours: 9)).year;
      result[year] = (result[year] ?? 0) + 1;
    }
    return result;
  }

  @override
  Future<int> countMatching(XArchivePostFilter filter) async =>
      _xPosts.where((p) => _match(p, filter)).length;

  @override
  Future<List<XArchivePost>> findPage({
    required int offset,
    required int limit,
    XArchivePostFilter filter = XArchivePostFilter.none,
  }) async =>
      _xPosts.where((p) => _match(p, filter)).skip(offset).take(limit).toList();

  @override
  Future<int> countOriginals() async => _xPosts.length;

  @override
  Future<List<XArchivePost>> findOriginals({required int offset, required int limit}) async =>
      _xPosts.skip(offset).take(limit).toList();

  @override
  Future<XArchivePost?> find(String tweetId) async =>
      _xPosts.where((p) => p.tweetId == tweetId).firstOrNull;

  @override
  Future<List<XArchivePost>> findBetween(DateTime from, DateTime to) async =>
      _xPosts.where((p) => !p.createdAt.isBefore(from) && p.createdAt.isBefore(to)).toList().reversed.toList();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// tweets.js の形の、デモのファイル(取り込みの画面で、選んだことにする)
String _demoTweetsJs() {
  final list = [
    for (final p in _xPosts)
      {
        'tweet': {
          'id_str': p.tweetId,
          'full_text': p.text,
          'created_at': _xDate(p.createdAt),
          'entities': {'urls': []},
        },
      },
  ];
  return 'window.YTD.tweets.part0 = ${jsonEncode(list)}';
}

String _xDate(DateTime t) {
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  String two(int n) => n.toString().padLeft(2, '0');
  return '${days[t.weekday - 1]} ${months[t.month - 1]} ${two(t.day)} ${two(t.hour)}:${two(t.minute)}:00 +0000 ${t.year}';
}

final class _FakeFile extends PlatformFile {
  _FakeFile(this._path);
  final String _path;

  @override
  String get name => 'tweets.js';
  @override
  Uri get uri => Uri.file(_path);
  @override
  XFile get xFile => XFile(_path);
  @override
  int? lengthSync() => File(_path).lengthSync();
  @override
  Future<int?> length() async => File(_path).lengthSync();
  @override
  Future<Uint8List> readAsBytes() async => File(_path).readAsBytesSync();
  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(File(_path).readAsBytesSync());
}

class _FakePicker extends FilePickerPlatform {
  _FakePicker(this.path);
  final String path;

  @override
  Future<PlatformFile?> pickFile({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async =>
      _FakeFile(path);
}

// ---------- デモ用のデータ ----------

final _thumb = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAgAAAAIAQMAAAD+wSzIAAAAIGNIUk0AAHomAACAhAAA+gAAAIDoAAB1MAAA6mAAADqYAAAXcJy6UTwAAAAGUExURZ+wzP///2W1YuEAAAABYktHRAH/Ai3eAAAAB3RJTUUH6gsQASsELB2njQAAACV0RVh0ZGF0ZTpjcmVhdGUAMjAyNi0xMS0xNlQwMTo0MzowNCswMDowMGroENwAAAAldEVYdGRhdGU6bW9kaWZ5ADIwMjYtMTEtMTZUMDE6NDM6MDQrMDA6MDAbtahgAAAAKHRFWHRkYXRlOnRpbWVzdGFtcAAyMDI2LTExLTE2VDAxOjQzOjA0KzAwOjAwTKCJvwAAAAtJREFUCNdjYEAFAAAQAAGhxSHBAAAAAElFTkSuQmCC',
);

class _FakeThumb implements GetPhotoThumbnailUseCase {
  @override
  Future<Uint8List?> execute(Photo photo) async => _thumb;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Seen implements TutorialSeenStore {
  @override
  Future<bool> hasSeen(String id) async => true;
  @override
  Future<void> markSeen(String id) async {}
  @override
  Future<void> clearAll() async {}
}

class _Usage implements UsageRepository {
  @override
  Future<UsageInfo?> fetch({PlanType plan = PlanType.free}) async =>
      UsageInfo(usedTokens: 2600, limitTokens: 10000, resetsAt: DateTime(2026, 12, 1));
}

class _UsageN extends UsageNotifier {
  @override
  UsageInfo? build() => UsageInfo(usedTokens: 2600, limitTokens: 10000, resetsAt: DateTime(2026, 12, 1));
}

class _Linked extends DeviceLinkNotifier {
  @override
  bool build() => true;
}

class _Plan implements PlanRepository {
  @override
  Future<PlanType> load() async => PlanType.free;
  @override
  Future<void> save(PlanType plan) async {}
}

class _Memos implements MemoRepository {
  @override
  Future<List<Memo>> findBetween(DateTime start, DateTime end) async => _memos;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TimelineFake implements GetTimelineByDateUseCase {
  @override
  Future<List<TimelineItem>> execute(DateTime date, {bool estimatePlaces = true}) async =>
      _stays;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PostsFake implements GetSharedPostsUseCase {
  @override
  Future<List<SharedPost>> execute(DateTime date) async => _posts;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _memos = [
  Memo(text: '公園の紅葉が、ちょうど見頃だった。', createdAt: DateTime(2026, 11, 20, 9, 30)),
  Memo(text: '駅前のカフェで、ゆっくり本を読んだ。', createdAt: DateTime(2026, 11, 20, 12, 20)),
  Memo(text: '夜は軽く走った。風が気持ちよかった。', createdAt: DateTime(2026, 11, 15, 21, 5)),
  Memo(text: '朝のコーヒー。今日はいい天気になりそう。', createdAt: DateTime(2026, 11, 15, 8, 30)),
  Memo(text: '打ち合わせが長引いた。帰りに、少しだけ遠回りをして帰った。', createdAt: DateTime(2026, 11, 10, 19, 0)),
  Memo(text: '映画を観た。ラストシーンが良かった。', createdAt: DateTime(2026, 11, 8, 15, 40)),
];

Diary _diary(int month, int day, String title, {int hour = 9, bool ai = false, bool photo = false, String content = ''}) =>
    Diary(
      id: month * 100 + day,
      date: DateTime(2026, month, day, hour),
      title: title,
      content: content,
      isAiGenerated: ai,
      photoIds: photo ? const ['p'] : const [],
      createdAt: DateTime(2026, month, day, hour),
    );

final _diaries = [
  _diary(11, 20, '紅葉を見に、公園まで散歩', ai: true, photo: true),
  _diary(11, 19, '打ち合わせの合間に、駅前のパン屋へ', ai: true),
  _diary(11, 18, '夜は、早めに寝た', hour: 21),
  _diary(11, 17, '友人と、久しぶりのランチ', ai: true, photo: true),
  _diary(11, 16, '図書館で、一日ゆっくり読書'),
  _diary(11, 15, '朝のランニングと、夕方の買い物', ai: true),
  _diary(11, 14, '映画を観に行った', photo: true),
  _diary(11, 12, '新しいカフェを見つけた', ai: true, photo: true),
  _diary(11, 10, '雨の日は、部屋でのんびり'),
  _diary(11, 8, '日帰りで、海を見に行った', ai: true, photo: true),
  _diary(11, 5, '仕事のあとに、少し走った'),
  _diary(11, 3, '文化の日。家族で、美術館へ', ai: true, photo: true),
];

// ---------- 画面を作る道具 ----------

Future<void> _loadFont() async {
  // アイコンのフォント(テストでは、読み込まれず、四角になるため)
  final icons = File('/opt/homebrew/share/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf')
      .readAsBytesSync();
  final iconLoader = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.view(icons.buffer)));
  await iconLoader.load();

  final bytes = File('/Library/Fonts/Arial Unicode.ttf').readAsBytesSync();
  final loader = FontLoader('TestJP')..addFont(Future.value(ByteData.view(bytes.buffer)));
  await loader.load();
}

List<Override> _overrides({List<Override> extra = const []}) => [
      getPhotoThumbnailUseCaseProvider.overrideWithValue(_FakeThumb()),
      tutorialSeenStoreProvider.overrideWithValue(_Seen()),
      usageRepositoryProvider.overrideWithValue(_Usage()),
      usageProvider.overrideWith(_UsageN.new),
      planRepositoryProvider.overrideWithValue(_Plan()),
      memoRepositoryProvider.overrideWithValue(_Memos()),
      getTimelineByDateUseCaseProvider.overrideWithValue(_TimelineFake()),
      getSharedPostsUseCaseProvider.overrideWithValue(_PostsFake()),
      diariesProvider.overrideWith((ref) => Stream.value(_diaries)),
      allMemosProvider.overrideWith((ref) async => _memos),
      appVersionProvider.overrideWith((ref) async => '1.0.0'),
      hasUnreadReplyProvider.overrideWith((ref) async => false),
      recordingSettingsProvider.overrideWith(_Recording.new),
      ...extra,
    ];

Future<void> _shot(
  WidgetTester tester,
  String name,
  Widget home, {
  List<Override> extra = const [],
  double height = 2400,
  Future<void> Function(WidgetTester tester)? before,
}) async {
  tester.view.physicalSize = Size(1080, height);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(extra: extra),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeUtil.appTheme(useGoogleFonts: false, fontFamily: 'TestJP'),
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle(const Duration(seconds: 2));
  if (before != null) await before(tester);
  await expectLater(find.byType(MaterialApp), matchesGoldenFile('$_dir/$name.png'));
}

// 月ごとにたたまれている一覧の、いちばん上の月を開く
Future<void> _openFirstMonth(WidgetTester tester) async {
  final month = find.textContaining('2026年11月');
  if (month.evaluate().isEmpty) return;
  await tester.tap(month.first);
  await tester.pumpAndSettle();
}

Widget _homeScreen() {
  final month = '2026-11';
  return HomeScaffold(
    title: 'あなたの軌跡',
    actions: [
      IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month_outlined)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.map_outlined)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.menu)),
    ],
    body: Stack(
      children: [
        Column(
          children: [
            MonthBar(
              months: const ['2026-11', '2026-10'],
              selectedMonth: month,
              recordedDays: countRecordedDays(_diaries),
              onChanged: (_) {},
            ),
            Expanded(
              child: DiaryTimelineView(
                months: [month],
                itemsPerMonth: {month: _diaries},
                pageController: PageController(),
                onPageChanged: (_) {},
              ),
            ),
          ],
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: HomeFab(heroTag: 'x', tooltip: 't', label: '日記を書く', onPressed: () {}),
        ),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: '日記'),
        NavigationDestination(icon: Icon(Icons.edit_note_outlined), selectedIcon: Icon(Icons.edit_note), label: 'ひとこと'),
      ],
    ),
  );
}

// AIに日記を書いてもらう画面と、確認画面に出す、デモの材料
final _day = DateTime(2026, 11, 20);

final _stays = <TimelineItem>[
  Stay(start: DateTime(2026, 11, 20, 0, 0), end: DateTime(2026, 11, 20, 8, 20), latitude: 35.68, longitude: 139.76, placeName: '自宅', isPlaceNameEdited: true),
  Move(start: DateTime(2026, 11, 20, 8, 20), end: DateTime(2026, 11, 20, 8, 45), distanceMeters: 1800, transport: TransportMode.walk),
  Stay(start: DateTime(2026, 11, 20, 8, 45), end: DateTime(2026, 11, 20, 11, 30), latitude: 35.69, longitude: 139.77, placeName: '中央公園', estimatedPlaceName: '中央公園'),
  Move(start: DateTime(2026, 11, 20, 11, 30), end: DateTime(2026, 11, 20, 11, 50), distanceMeters: 1500, transport: TransportMode.walk),
  Stay(start: DateTime(2026, 11, 20, 11, 50), end: DateTime(2026, 11, 20, 13, 10), latitude: 35.69, longitude: 139.78, placeName: '駅前のカフェ', estimatedPlaceName: '駅前のカフェ'),
];

final _photos = [
  Photo(id: 'a', createdAt: DateTime(2026, 11, 20, 9, 10), width: 800, height: 600),
  Photo(id: 'b', createdAt: DateTime(2026, 11, 20, 10, 5), width: 800, height: 600),
  Photo(id: 'c', createdAt: DateTime(2026, 11, 20, 12, 30), width: 600, height: 800),
];

final _posts = [
  SharedPost(url: 'https://x.com/example/status/1', text: '公園の紅葉がきれいだった。', receivedAt: DateTime(2026, 11, 20, 9, 40)),
  SharedPost(url: 'https://x.com/example/status/2', text: 'カフェで、ほっとひと息。', receivedAt: DateTime(2026, 11, 20, 12, 40)),
];

class _AiState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: _day,
        endDate: _day,
        aiStartDate: _day,
        aiEndDate: _day,
        timeline: _stays,
        selectedTimeline: _stays,
        posts: _posts,
        selectedPosts: _posts,
        memos: _memos.take(2).toList(),
        selectedMemos: _memos.take(2).toList(),
        aiPhotos: _photos,
        selectedPhotos: _photos,
        diaryStyle: DiaryStyle.diary,
      );

  // 材料は、デモのデータのまま(読み込み直さない)
  @override
  Future<void> loadSources() async {}
}

class _SummaryState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: _day,
        endDate: _day,
        aiStartDate: _day,
        aiEndDate: _day,
        summaryDiaries: _diaries.where((d) => d.date.month == 11).take(8).toList(),
        summaryStyle: SummaryStyle.reading,
      );
}

class _Recording extends RecordingSettingsNotifier {
  @override
  Future<RecordingSettingsState> build() async => const RecordingSettingsState(
        isSupported: true,
        isEnabled: true,
        isLocationGranted: true,
        isActivityGranted: true,
        isWidgetPinSupported: true,
        isWidgetPinned: false,
      );
}

class _ConsultAi implements AiRepository {
  @override
  Future<AiReply> sendMessage(AiMessageRequest request) async => const AiReply(
        answer:
            '【相談の回答】\n選んだ日記は、散歩・カフェ・読書など、穏やかな日常の出来事が中心です。繰り返しは少なく、量は中程度なので、テーマごとに章立てした読み物にするのがおすすめです。\n'
            '【書き方の指示】\n文章で、章は「散歩」「カフェ」「夜」の3章に分けてください。全体で約800文字、です・ます調で、各出来事に日付を添えてください。\n'
            '【材料メモ】\n日常の記録。',
      );
}

class _ResultState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: _day,
        endDate: _day,
        aiStartDate: _day,
        aiEndDate: _day,
        generatedTitle: '紅葉の公園と、カフェのひととき',
        generatedDiary:
            '朝は、いつもより少しゆっくり起きて、歩いて中央公園へ向かった。\n\n'
            '公園では、紅葉がちょうど見頃で、写真をたくさん撮った。ベンチに座って、しばらく風に揺れる葉を眺めていた。\n\n'
            '昼前に、駅前のカフェへ移動した。窓際の席で、温かいコーヒーを飲みながら、ゆっくり本を読んだ。\n\n'
            '何もしない時間が、いちばんの贅沢だと感じた一日だった。',
        generatedByAi: true,
        generatedModel: 'gemini-3.5-flash-lite',
      );
}

void main() {
  setUpAll(_loadFont);

  testWidgets('01_home', (tester) => _shot(tester, '01_home', _homeScreen()));

  testWidgets('02_calendar', (tester) async {
    await _shot(tester, '02_calendar', const CalendarScreen());
  });

  testWidgets('03_memo', (tester) async {
    await _shot(
      tester,
      '03_memo',
      Scaffold(
        appBar: AppBar(title: const Text('あなたの軌跡')),
        body: const MemoListView(),
      ),
    );
  });

  testWidgets('04_write', (tester) => _shot(tester, '04_write', const DiaryCreateScreen()));

  testWidgets('05_write_ai', (tester) async {
    await _shot(
      tester,
      '05_write_ai',
      const DiaryAiScreen(),
      extra: [diaryCreateProvider.overrideWith(_AiState.new)],
      height: 5200,
    );
  });

  testWidgets('06_ai_result', (tester) async {
    await _shot(
      tester,
      '06_ai_result',
      const DiaryResultScreen(),
      extra: [diaryCreateProvider.overrideWith(_ResultState.new)],
    );
  });

  testWidgets('07_review', (tester) async {
    await _shot(
      tester,
      '07_review',
      const SummaryDiaryScreen(),
      extra: [diaryCreateProvider.overrideWith(_SummaryState.new)],
      height: 4200,
    );
  });

  testWidgets('08_diary_detail', (tester) async {
    await _shot(
      tester,
      '08_diary_detail',
      DiaryDetailScreen(
        diary: Diary(
          id: 1120,
          date: DateTime(2026, 11, 20, 9),
          title: '紅葉の公園と、カフェのひととき',
          content:
              '朝は、いつもより少しゆっくり起きて、歩いて中央公園へ向かった。\n\n'
              '公園では、紅葉がちょうど見頃で、写真をたくさん撮った。ベンチに座って、しばらく風に揺れる葉を眺めていた。\n\n'
              '昼前に、駅前のカフェへ移動した。窓際の席で、温かいコーヒーを飲みながら、ゆっくり本を読んだ。',
          isAiGenerated: true,
          photoIds: const ['a', 'b', 'c'],
          createdAt: DateTime(2026, 11, 20, 9),
        ),
      ),
    );
  });

  testWidgets('09_consult', (tester) async {
    await _shot(
      tester,
      '09_consult',
      SummaryConsultScreen(diaries: _diaries.take(6).toList()),
      extra: [aiRepositoryProvider.overrideWithValue(_ConsultAi())],
    );
  });

  testWidgets('10_settings', (tester) async {
    await _shot(tester, '10_settings', const SettingsPage(), height: 3400);
  });

  testWidgets('12_select_timeline', (tester) async {
    await _shot(
      tester,
      '12_select_timeline',
      TimelineSelectPage(items: _stays, initialSelection: _stays),
      before: _openFirstMonth,
    );
  });

  testWidgets('13_select_posts', (tester) async {
    await _shot(
      tester,
      '13_select_posts',
      PostSelectPage(posts: _posts, initialSelection: _posts),
      before: _openFirstMonth,
    );
  });

  testWidgets('14_select_memos', (tester) async {
    await _shot(
      tester,
      '14_select_memos',
      MemoSelectPage(memos: _memos, initialSelection: _memos.take(2).toList()),
      before: _openFirstMonth,
    );
  });

  testWidgets('15_points', (tester) async {
    await _shot(
      tester,
      '15_points',
      const PointsPage(),
      extra: [deviceLinkProvider.overrideWith(_Linked.new)],
    );
  });

  testWidgets('16_inquiry', (tester) async {
    await _shot(
      tester,
      '16_inquiry',
      const InquiryPage(),
      extra: [inquiryMessagesProvider.overrideWith((ref) async => const <InquiryMessage>[])],
    );
  });

  testWidgets('17_x_archive_import', (tester) async {
    final dir = Directory.systemTemp.createTempSync('xarchive');
    final file = File('${dir.path}/tweets.js')..writeAsStringSync(_demoTweetsJs());
    FilePickerPlatform.instance = _FakePicker(file.path);

    await _shot(
      tester,
      '17_x_archive_import',
      const XArchiveImportPage(),
      extra: [xArchiveRepositoryProvider.overrideWithValue(_XRepo())],
      before: (tester) async {
        await tester.tap(find.text('tweets.js を選ぶ'));
        await tester.pump();
        // 別のIsolateで読むので、本物の時間を進める
        await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 2)));
        await tester.pumpAndSettle();
      },
    );
  });

  testWidgets('18_x_archive_posts', (tester) async {
    await _shot(
      tester,
      '18_x_archive_posts',
      const XArchivePostListPage(),
      extra: [xArchiveRepositoryProvider.overrideWithValue(_XRepo())],
    );
  });

  testWidgets('19_x_archive_recall', (tester) async {
    await _shot(
      tester,
      '19_x_archive_recall',
      XArchiveRecallPage(date: DateTime(2026, 11, 20)),
      extra: [xArchiveRepositoryProvider.overrideWithValue(_XRepo())],
    );
  });

  testWidgets('11_privacy', (tester) async {
    await _shot(tester, '11_privacy', const PrivacyPolicyPage(), height: 3000);
  });
}
