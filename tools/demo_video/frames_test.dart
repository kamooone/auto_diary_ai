// ignore_for_file: unused_element, unused_import, unused_element_parameter
// 紹介動画のコマを、アプリの画面部品を動かして作る(見本のデータ。個人情報なし)
//   sh tools/demo_video/make_page_images.sh (ポイントのページの画像)
//   flutter test tools/demo_video/frames_test.dart
//   swift tools/demo_video/encode.swift
// 画面を作る部品は、tools/store_images/store_images_test.dart から写したもの
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/location/domain/entities/timeline_item.dart';
import 'package:auto_diary_ai/features/location/domain/entities/transport_mode.dart';
import 'package:auto_diary_ai/features/memo/domain/entities/memo.dart';
import 'package:auto_diary_ai/features/share/domain/entities/shared_post.dart';
import 'package:auto_diary_ai/features/diary/presentation/ui/diary_detail_screen.dart';
import 'package:auto_diary_ai/features/memo/presentation/ui/memo_edit_dialog.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/widgets/month_header.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/widgets/style_texts.dart';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:auto_diary_ai/app/theme/theme_util.dart';
import 'package:auto_diary_ai/common/constants/app_colors.dart';
import 'package:auto_diary_ai/common/widgets/month_bar.dart';
import 'package:auto_diary_ai/core/app_info/app_version_provider.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/core/language/app_language_provider.dart';
import 'package:auto_diary_ai/core/language/language_quality_notice.dart';
import 'package:auto_diary_ai/features/calendar/presentation/ui/calendar_screen.dart';
import 'package:auto_diary_ai/features/diary/application/providers/diary_providers.dart';
import 'package:auto_diary_ai/features/diary_create/application/providers/diary_usecase_providers.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/diary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/photo.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/summary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/usecases/get_photo_thumbnail_usecase.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/providers/diary_create_provider.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_ai_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_result_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_diary_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/viewmodel/diary_create_view_model.dart';
import 'package:auto_diary_ai/features/home/domain/services/timeline_entries.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/diary_timeline_view.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/home_fab.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/home_scaffold.dart';
import 'package:auto_diary_ai/features/location/application/providers/location_providers.dart';
import 'package:auto_diary_ai/features/map/presentation/ui/widgets/timeline_sheet.dart';
import 'package:auto_diary_ai/features/memo/application/providers/memo_providers.dart';
import 'package:auto_diary_ai/features/memo/presentation/ui/memo_list_view.dart';
import 'package:auto_diary_ai/features/plan/application/providers/plan_provider.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/plan_type.dart';
import 'package:auto_diary_ai/features/plan/domain/entities/usage_info.dart';
import 'package:auto_diary_ai/features/share/application/providers/share_providers.dart';
import 'package:auto_diary_ai/features/setting/presentation/providers/recording_settings_provider.dart';
import 'package:auto_diary_ai/features/tutorial/application/tutorial_providers.dart';
import 'package:auto_diary_ai/features/x_archive/application/providers/x_archive_providers.dart';
import 'package:auto_diary_ai/features/x_archive/domain/entities/x_archive_post_filter.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_post_list_page.dart';
import 'package:auto_diary_ai/features/x_archive/presentation/ui/x_archive_recall_page.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../store_images/demo_data.dart';
import '../store_images/fakes.dart';
import '../store_images/texts.dart';

late AppLanguage _language;
String get _out => 'build/store_screenshots/listing/${texts.folder}';
const _assets = 'tools/store_images/assets';
const _font = 'Shot';

// 英字のフォントにない文字を描くフォント(前から順に使う)
const _fontFiles = {
  'ShotZhHans': '/System/Library/Fonts/Hiragino Sans GB.ttc',
  'ShotZhHant': '/System/Library/Fonts/STHeiti Medium.ttc',
  'ShotKo': '/System/Library/Fonts/AppleSDGothicNeo.ttc',
  'ShotHi': '/System/Library/Fonts/Kohinoor.ttc',
};

List<String> get _fallback => [
      if (_language == AppLanguage.zhHans) 'ShotZhHans',
      if (_language == AppLanguage.zhHant) 'ShotZhHant',
      if (_language == AppLanguage.ko) 'ShotKo',
      if (_language == AppLanguage.hi) 'ShotHi',
      'ShotOther',
    ];

String get _appName => lookupAppLocalizations(_language.locale).appTitle;

// 2〜8枚目の画面の高さ(px)。スマホの下端が、画像の外になる
const _bigHeight = 1520.0;

// ---------- 準備 ----------

Future<void> _loadFonts() async {
  // Flutterの場所は、PCによって違う
  final dir = ['/opt/homebrew/share/flutter', '/usr/local/share/flutter'].map((d) => '$d/bin/cache/artifacts/material_fonts').firstWhere((d) => Directory(d).existsSync());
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
      diariesProvider.overrideWith((ref) => Stream.value(_diaryList ?? diaries)),
      allMemosProvider.overrideWith((ref) async => memos),
      appVersionProvider.overrideWith((ref) async => '1.1.0'),
      recordingSettingsProvider.overrideWith(FakeRecording.new),
      xArchiveRepositoryProvider.overrideWithValue(_XRepo()),
      ...extra,
    ];

// 画像の読み込みは、本物の時間が要る。読み込みの完了は、テストの中の時間で届くので、
// 完了を待ち合わせずに(待つと止まる)、本物の時間と画面の更新を交互に進める
Future<void> _loadImages(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(() async {
      for (final element in find.byType(Image).evaluate()) {
        precacheImage((element.widget as Image).image, element);
      }
      await Future<void>.delayed(const Duration(milliseconds: 150));
    });
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pumpAndSettle();
}

/// アプリの画面を、幅360の端末として描き、横[width]pxの画像にする
Future<ui.Image> _screen(
  WidgetTester tester,
  Widget home, {
  required double width,
  required double height,
  List<Override> extra = const [],
  Future<void> Function()? before,
}) async {
  final ratio = width / 360;
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = ratio;

  final key = GlobalKey();
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: ProviderScope(
        key: UniqueKey(),
        overrides: _overrides(extra),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: _theme(),
          locale: _language.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle(const Duration(seconds: 1));
  if (before != null) await before();
  await _loadImages(tester);

  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return (await tester.runAsync(() => boundary.toImage(pixelRatio: ratio)))!;
}

/// 組み立てた画像を、1pxを1として描いて、ファイルに書き出す
Future<void> _save(WidgetTester tester, String name, Size size, Widget child) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;

  final key = GlobalKey();
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: DefaultTextStyle(
          style: TextStyle(fontFamily: _font, fontFamilyFallback: _fallback, color: AppColors.navyDark),
          child: SizedBox.fromSize(size: size, child: child),
        ),
      ),
    ),
  );
  await _loadImages(tester);
  debugPrint('save $name');

  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage();
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$_out/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());

    // Google Playは透明の情報がある画像を受け付けないので、JPEGにする
    final result = await Process.run('sips', ['-s', 'format', 'jpeg', '-s', 'formatOptions', '95', '$_out/$name.png', '--out', '$_out/$name.jpg']);
    expect(result.exitCode, 0, reason: '${result.stderr}');
    File('$_out/$name.png').deleteSync();
  });
}

// ---------- 組み立ての部品 ----------

class _Dots extends CustomPainter {
  _Dots(this.color, this.path);
  final Color color;
  final Path Function(Size) path;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (final metric in path(size).computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 22) {
        canvas.drawCircle(metric.getTangentForOffset(d)!.position, 3.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_Dots oldDelegate) => false;
}

/// 見出し。長いときは、幅に収まるまで小さくする
Widget _line(String text, double top, double fontSize, Color color, {FontWeight weight = FontWeight.w400, double? height}) =>
    Positioned(
      left: 60,
      right: 60,
      top: top,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: fontSize, color: color, fontWeight: weight, height: height),
        ),
      ),
    );

/// スマホの枠。[screen]は画面の大きさ(px)の画像
Widget _phone({required double left, required double top, required ui.Image screen, required double bezel, required double radius}) {
  return Positioned(
    left: left,
    top: top,
    child: Container(
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: const Color(0xFF202330),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 50, offset: Offset(0, 20))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - bezel),
        child: RawImage(image: screen, width: screen.width.toDouble(), height: screen.height.toDouble()),
      ),
    ),
  );
}

/// 2〜8枚目: 薄いピンクの背景に、見出しと、大きなスマホ(下は画面の外)
Future<void> _single(WidgetTester tester, String number, ui.Image screen) {
  final copy = texts.copies[int.parse(number) - 1];
  return _save(
    tester,
    number,
    const Size(1080, 1920),
    ColoredBox(
      color: AppColors.pageBackground,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _Dots(
                AppColors.timelineDots,
                (size) => Path()
                  ..moveTo(0, 1165)
                  ..cubicTo(150, 1075, 260, 1170, 420, 1200)
                  ..moveTo(940, 985)
                  ..quadraticBezierTo(1020, 925, 1080, 950),
              ),
            ),
          ),
          _line(copy.$1, 150, 76, AppColors.navyDark, weight: FontWeight.w700, height: 1.42),
          _line(copy.$2, 396, 38, AppColors.textSub),
          _phone(left: 160, top: 560, screen: screen, bezel: 23, radius: 98),
        ],
      ),
    ),
  );
}

Widget _icon(double size) => ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.22),
      child: Image.file(File('assets/icon/png/play_store_512.png'), width: size, height: size),
    );

Widget _pill(String text, double center) => Positioned(
      left: center - 150,
      width: 300,
      top: 1725,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 12),
          decoration: BoxDecoration(color: const Color(0x26FFFFFF), borderRadius: BorderRadius.circular(40)),
          child: Text(text, style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700, color: Colors.white)),
        ),
      ),
    );

// ---------- ホームの画面 ----------

Widget _home({required bool memoTab}) => Builder(
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return HomeScaffold(
          title: l10n.appTitle,
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month_outlined)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.map_outlined)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.menu)),
          ],
          body: Stack(
            children: [
              if (memoTab)
                const MemoListView()
              else
                Column(
                  children: [
                    MonthBar(
                      months: const ['2026-11', '2026-10'],
                      selectedMonth: '2026-11',
                      recordedDays: countRecordedDays(diaries),
                      onChanged: (_) {},
                    ),
                    Expanded(
                      child: DiaryTimelineView(
                        months: const ['2026-11'],
                        itemsPerMonth: {'2026-11': diaries},
                        pageController: PageController(),
                        onPageChanged: (_) {},
                      ),
                    ),
                  ],
                ),
              Positioned(
                right: 16,
                bottom: 16,
                child: HomeFab(heroTag: 'x', tooltip: 't', label: memoTab ? l10n.homeTabMemo : l10n.homeWriteDiary, onPressed: () {}),
              ),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: memoTab ? 1 : 0,
            destinations: [
              NavigationDestination(icon: const Icon(Icons.menu_book_outlined), selectedIcon: const Icon(Icons.menu_book), label: l10n.homeTabDiary),
              NavigationDestination(icon: const Icon(Icons.edit_note_outlined), selectedIcon: const Icon(Icons.edit_note), label: l10n.homeTabMemo),
            ],
          ),
        );
      },
    );

// 地図は日本語版の画像を使い、見出しと下の一覧は、アプリの部品で描く
class _Map extends StatefulWidget {
  const _Map({super.key});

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

// ---------- 日本語の見本 ----------
const _ja = StoreTexts(
  folder: 'ja-JP',
  copies: [],
  tagline: '',
  x: ['駅前に新しくできたパン屋さんへ。クロワッサンが絶品だった。', '夕焼けがきれいで、思わず足を止めた。', '早起きして、朝の散歩。空気が気持ちいい。', '週末は近くの公園へ。紅葉がちょうど見頃だった。', '駅前のカフェで、新しい本を読み始めた。', '今日は雨。家で映画を観て過ごした。', '紅葉の公園で、のんびり過ごした一日。'],
  memos: ['公園の紅葉が、見頃だった。', '駅前のカフェで、ゆっくり読書。', '夜は軽く走った。風が心地いい。', '朝のコーヒー。今日は晴れ。'],
  diaries: ['紅葉を見に、公園まで散歩', '打ち合わせの合間に、駅前のパン屋へ', '夜は、早めに寝た', '友人と、久しぶりのランチ', '図書館で、一日ゆっくり読書', '朝のランニングと、買い物', '映画を観に行った', '新しいカフェを見つけた', '雨の日は、部屋でのんびり', '日帰りで、海を見に行った', '仕事のあとに、少し走った', '文化の日。家族で、美術館へ'],
  places: ['ゲストハウス「つばめ」', '中央公園'],
  shared: ['公園の紅葉がきれいだった。', 'カフェで、ほっとひと息。'],
  body: ['朝は、いつもより少しゆっくり起きて、歩いて中央公園へ向かった。', '公園では、紅葉がちょうど見頃で、写真をたくさん撮った。ベンチに座って、しばらく風に揺れる葉を眺めていた。', '昼前に、駅前のカフェへ移動した。窓際の席で、温かいコーヒーを飲みながら、ゆっくり本を読んだ。', '何もしない時間が、いちばんの贅沢だと感じた一日だった。'],
  title: '紅葉の公園と、カフェのひととき',
);

// ---------- 録画 ----------
// iOS(App Storeのアプリのプレビュー)用: --dart-define=IOS=true で、886×1920・30秒以内の短い版を作る
const _ios = bool.fromEnvironment('IOS');
// 英語の版: --dart-define=LANG=en (iOSの短い版だけ対応)
const _en = String.fromEnvironment('LANG') == 'en';
const _frames = _ios ? (_en ? 'build/demo_video/frames_ios_en' : 'build/demo_video/frames_ios') : 'build/demo_video/frames';

/// 日本語の版と英語の版で、文言を切り替える
String _t(String ja, String en) => _en ? en : ja;
const _fps = 30;
// 画面の幅(論理px。縦は640)。iOSは886/3で、横が少し狭い
const _stageWidth = _ios ? 886 / 3 : 360.0;
const _appHeight = _ios ? 780.0 : 722.0;
final _manifest = <String>[];
final _shot = GlobalKey();
final _stage = ValueNotifier<_Scene>(const _Scene('', SizedBox()));
final _finger = ValueNotifier<Offset?>(null);
var _count = 0;

class _Scene {
  const _Scene(this.caption, this.screen, {this.card, this.sub, this.bottom = false});
  final String caption;

  /// 見出しの下の、小さい文
  final String? sub;
  final Widget screen;

  /// 端末の枠を出さない、文字だけの場面
  final Widget? card;

  /// 説明の帯を、上でなく下に出す(iOS。画面の上に大事な文字があるとき)
  final bool bottom;
}

class _GenState extends DiaryCreateViewModel {
  static _GenState? last;

  @override
  DiaryCreateState build() {
    last = this;
    return DiaryCreateState(startDate: day, endDate: day, aiStartDate: day, aiEndDate: day, isLoading: true);
  }

  void finish() => state = state.copyWith(
        isLoading: false,
        generatedTitle: resultTitle,
        generatedDiary: resultBody,
        generatedByAi: true,
        generatedModel: 'gemini-3.5-flash-lite',
      );
}

Widget _app(Widget home, List<Override> extra) => ProviderScope(
      key: UniqueKey(),
      overrides: _overrides(extra),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _theme(),
        locale: _language.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: const Size(360, _appHeight - 2), padding: EdgeInsets.zero, viewPadding: EdgeInsets.zero),
          child: child!,
        ),
        home: home,
      ),
    );

TextStyle _caption(double size, Color color, {FontWeight weight = FontWeight.w700}) =>
    TextStyle(fontFamily: _font, fontFamilyFallback: _fallback, fontSize: size, color: color, fontWeight: weight, height: 1.45, decoration: TextDecoration.none);

/// iOS(App Storeのプレビュー): 端末の枠は付けず、アプリの画面を、そのまま画面いっぱいに出す。
/// 説明は、アプリのバーの下に、短い文だけを重ねる
Widget _iosStage(_Scene scene) => ColoredBox(
      color: AppColors.pageBackground,
      child: Stack(
        children: [
          Positioned.fill(child: FittedBox(fit: BoxFit.fill, child: SizedBox(width: 360, height: _appHeight, child: scene.screen))),
          if (scene.caption.isNotEmpty)
            Positioned(
              left: 14,
              right: 14,
              top: scene.bottom ? null : 54,
              bottom: scene.bottom ? 40 : null,
              // 帯は見せるだけ。下のボタンを押す操作の邪魔をしない
              child: IgnorePointer(child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: const Color(0xE62A3E5C), borderRadius: BorderRadius.circular(14)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _fit(Text(scene.caption, textAlign: TextAlign.center, style: _caption(15, Colors.white))),
                    if (scene.sub != null) _fit(Text(scene.sub!, textAlign: TextAlign.center, style: _caption(10, const Color(0xDDFFFFFF), weight: FontWeight.w400))),
                  ],
                ),
              )),
            ),
        ],
      ),
    );

Widget _fit(Widget child) => _ios ? FittedBox(fit: BoxFit.scaleDown, child: child) : child;

Widget _root() => RepaintBoundary(
      key: _shot,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          children: [
            Positioned.fill(
              child: ValueListenableBuilder(
                valueListenable: _stage,
                builder: (context, scene, _) {
                  if (_ios && scene.card == null) return _iosStage(scene);
                  if (scene.card != null) {
                    return ColoredBox(
                      color: AppColors.navy,
                      child: _ios ? Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: FittedBox(fit: BoxFit.scaleDown, child: scene.card)) : scene.card,
                    );
                  }
                  return ColoredBox(
                    color: AppColors.pageBackground,
                    child: Stack(
                      children: [
                        Positioned(left: 16, right: 16, top: 24, height: 100, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          // 狭い画面では、長い行を、収まる大きさまで小さくする
                          _fit(Text(scene.caption, textAlign: TextAlign.center, style: _caption(23, AppColors.navyDark))),
                          if (scene.sub != null) _fit(Text(scene.sub!, textAlign: TextAlign.center, style: _caption(13, AppColors.textSub, weight: FontWeight.w400))),
                        ])),
                        Positioned(
                          left: (_stageWidth - 260) / 2,
                          top: 132,
                          child: Container(
                            width: 260,
                            height: 508,
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(color: const Color(0xFF202330), borderRadius: BorderRadius.circular(30)),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(23),
                              child: FittedBox(child: SizedBox(width: 360, height: 722, child: scene.screen)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            ValueListenableBuilder(
              valueListenable: _finger,
              builder: (context, at, _) => at == null
                  ? const SizedBox()
                  : Positioned(
                      left: at.dx - 18,
                      top: at.dy - 18,
                      child: IgnorePointer(child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0x66202330), border: Border.all(color: Colors.white, width: 2)),
                      )),
                    ),
            ),
          ],
        ),
      ),
    );

/// 今の画面を1枚書き出して、[seconds]秒のあいだ出す
Future<void> _capture(WidgetTester tester, double seconds, {bool fade = false}) async {
  final name = 'f${(_count++).toString().padLeft(5, '0')}.png';
  final boundary = _shot.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 3);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$_frames/$name').writeAsBytesSync(png!.buffer.asUint8List());
    image.dispose();
  });
  _manifest.add('$name\t$seconds\t${fade ? 1 : 0}');
}

/// 動いているあいだを、1コマずつ書き出す
Future<void> _record(WidgetTester tester, double seconds) async {
  for (var i = 0; i < (seconds * _fps).round(); i++) {
    await tester.pump(const Duration(microseconds: 1000000 ~/ _fps));
    await _capture(tester, 1 / _fps);
  }
}

/// 場面を切り替えて、画像の読み込みを待つ
Future<void> _show(WidgetTester tester, _Scene scene) async {
  _finger.value = null;
  _stage.value = scene;
  for (var i = 0; i < 8; i++) {
    await tester.runAsync(() async {
      for (final element in find.byType(Image).evaluate()) {
        precacheImage((element.widget as Image).image, element);
      }
      await Future<void>.delayed(const Duration(milliseconds: 120));
    });
    await tester.pump(const Duration(milliseconds: 120));
  }
}

ScrollPosition _vertical(WidgetTester tester) => tester
    .stateList<ScrollableState>(find.byType(Scrollable))
    .map((s) => s.position)
    .firstWhere((p) => p.axis == Axis.vertical && p.maxScrollExtent > 0);

Future<void> _scroll(WidgetTester tester, double to, double seconds) async {
  // 画面に収まって動かせないときは、止めたまま同じ時間を出す
  final movable = tester.stateList<ScrollableState>(find.byType(Scrollable)).any((s) => s.position.axis == Axis.vertical && s.position.maxScrollExtent > 0);
  if (!movable) return _capture(tester, seconds / 2);
  final position = _vertical(tester);
  position.animateTo(to.clamp(0, position.maxScrollExtent), duration: Duration(milliseconds: (seconds * 1000).round()), curve: Curves.easeInOut);
  await _record(tester, seconds);
}

// ---------- 材料(動画の中で選ぶ) ----------
final _shared = <SharedPost>[
  for (final (i, text) in (_en
          ? [
              'The autumn leaves in the park were beautiful.',
              'The smell of fresh bread.',
              'A short break at the cafe.',
              'Found the book I had been looking for.',
              'A long chat with an old friend.',
              'Stopped to watch the sunset.',
            ]
          : [
              '公園の紅葉がきれいだった。',
              '焼きたてのパンのいい匂い。',
              'カフェで、ほっとひと息。',
              '本屋で、気になっていた一冊を見つけた。',
              '久しぶりに友人と長話。',
              '夕焼けに、思わず足を止めた。',
            ])
      .indexed)
    SharedPost(url: 'https://x.com/example/status/${i + 1}', text: text, receivedAt: DateTime(2026, 11, 20, 9 + i * 2, 10)),
];

final _memos = <Memo>[
  for (final (i, text) in (_en
          ? [
              'The cool morning air felt great.',
              'The autumn leaves were at their peak.',
              'Sat on a bench for a while.',
              'Read slowly at the cafe by the station.',
              'The sandwich for lunch was great.',
              'Bought small flowers on the way home.',
            ]
          : [
              '朝の空気がひんやりして気持ちいい。',
              '公園の紅葉が、見頃だった。',
              'ベンチで、しばらくぼんやりした。',
              '駅前のカフェで、ゆっくり読書。',
              'お昼のサンドイッチがおいしかった。',
              '帰りに、花屋で小さな花を買った。',
            ])
      .indexed)
    Memo(text: text, createdAt: DateTime(2026, 11, 20, 8 + i * 2, 20)),
];

Stay _stay(int from, int to, String name) => Stay(start: DateTime(2026, 11, 20, from, 20), end: DateTime(2026, 11, 20, to, 0), latitude: 35.71, longitude: 139.69, placeName: name, isPlaceNameEdited: true);
Move _move(int hour, double meters) => Move(start: DateTime(2026, 11, 20, hour, 0), end: DateTime(2026, 11, 20, hour, 20), distanceMeters: meters, transport: TransportMode.walk);

List<TimelineItem> get _dayItems => <TimelineItem>[
      _stay(0, 9, _t('自宅', 'Home')),
      _move(9, 1800),
      _stay(9, 11, _t('中央公園', 'Central Park')),
      _move(11, 900),
      _stay(11, 14, _t('駅前のカフェ', 'Station Cafe')),
      _move(14, 400),
      _stay(14, 15, _t('駅前の本屋', 'Station Bookstore')),
    ];

const _longTitleJa = '紅葉の公園と、友人と過ごした一日';
const _longBodyJa = '朝は、ひんやりとした空気が気持ちよく、歩いて中央公園へ向かった。公園の紅葉はちょうど見頃で、赤や黄色に色づいた葉がとてもきれいだった。ベンチに腰かけて、風に揺れる葉をしばらくぼんやりと眺めていた。\n\n'
    'その後は、駅前のカフェへ。焼きたてのパンのいい匂いがして、お昼はサンドイッチを選んだ。温かいコーヒーを飲みながら、ゆっくり本を読む時間は、思っていた以上にぜいたくだった。\n\n'
    '午後は駅前の本屋に寄り、ずっと気になっていた一冊を見つけた。久しぶりに友人とも会えて、近況から昔の話まで、気がつけば長話になっていた。\n\n'
    '帰り道では、夕焼けに思わず足を止めた。花屋で小さな花を買って帰り、部屋に飾ると、今日の余韻が少し長く続くような気がした。何でもないようで、何度も思い出したくなる一日だった。';

const _longTitleEn = 'Autumn leaves in the park, and a day with a friend';
const _longBodyEn = 'The cool morning air felt wonderful, so I walked to Central Park. The autumn leaves were at their peak, and the red and yellow trees were beautiful. I sat on a bench and watched the leaves sway in the wind for a while.\n\n'
    'Then I went to the cafe by the station. It smelled of fresh bread, and I chose a sandwich for lunch. Reading slowly over a warm cup of coffee felt like more of a luxury than I expected.\n\n'
    'In the afternoon, I stopped by the bookstore and found a book I had wanted for a long time. I also met an old friend for the first time in a while, and we talked about everything from recent news to old memories.\n\n'
    'On the way home, I stopped to watch the sunset. I bought some small flowers and put them in my room, and the afterglow of the day seemed to last a little longer. An ordinary day that I want to remember again and again.';
String get _longTitle => _t(_longTitleJa, _longTitleEn);
String get _longBody => _t(_longBodyJa, _longBodyEn);

// 振り返りの材料は、10月の日記も足して、2か月分にする
List<Diary>? _diaryList;
List<Diary> get _twoMonths => [
      ...diaries,
      for (final (i, title) in (_en
              ? ['A walk on a clear autumn day', 'A long walk in new shoes', 'Two movies at home', 'The scent of sweet olive', 'Helped a friend move', 'Day trip to a hot spring', 'Rearranged my room on a rainy day', 'Seasonal fruit at the morning market']
              : ['秋晴れの商店街を散歩', '新しい靴で、少し遠くまで', '家で映画を二本', '金木犀の香りに気づいた', '友人の引っ越しを手伝った', '温泉へ日帰り旅行', '雨の日に、部屋の模様替え', '朝市で旬の果物を買った'])
          .indexed)
        Diary(id: 100 + i, date: DateTime(2026, 10, 29 - i * 3, 9), title: title, content: '', isAiGenerated: i.isEven, photoIds: const [], createdAt: DateTime(2026, 10, 29 - i * 3, 9)),
    ];

/// 何も選んでいない状態から始める
class _PickState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: day,
        endDate: day,
        aiStartDate: day,
        aiEndDate: day,
        timeline: _dayItems,
        posts: _shared,
        memos: _memos,
        aiPhotos: photos,
        selectedPhotos: photos,
        diaryStyle: DiaryStyle.diary,
      );

  @override
  Future<void> loadSources() async {}
}

/// 材料を選び終えた状態(iOSの短い版で使う)
class _FilledState extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: day,
        endDate: day,
        aiStartDate: day,
        aiEndDate: day,
        timeline: _dayItems,
        selectedTimeline: _dayItems,
        posts: _shared,
        selectedPosts: _shared,
        memos: _memos,
        selectedMemos: _memos.take(3).toList(),
        aiPhotos: photos,
        selectedPhotos: photos,
        diaryStyle: DiaryStyle.diary,
      );

  @override
  Future<void> loadSources() async {}
}

class _PickSummary extends DiaryCreateViewModel {
  @override
  DiaryCreateState build() => DiaryCreateState(
        startDate: day,
        endDate: day,
        aiStartDate: day,
        aiEndDate: day,
        summaryStyle: SummaryStyle.reading,
      );

  @override
  Future<void> loadSources() async {}
}

const _summaryTitleJa = '2026年10月〜11月の振り返り';
const _summaryBodyJa = '■ 季節を歩いた2か月\n10月は、金木犀の香りに秋の訪れを感じ、秋晴れの商店街を歩いた。新しい靴で少し遠くまで出かけた日もあった。11月に入ると紅葉が進み、公園まで足を運んで、色づいた景色をゆっくり眺めた。\n\n'
    '■ 出かけた場所\n温泉への日帰り旅行、海への小さな遠出、家族と訪れた美術館。どれも遠すぎない場所だったが、気分を切り替えるきっかけになった。\n\n'
    '■ 人と食\n友人の引っ越しを手伝い、久しぶりのランチも楽しんだ。朝市では旬の果物を選び、打ち合わせの合間には駅前のパン屋へ。新しいカフェを見つけたのも、うれしい出来事だった。\n\n'
    '■ 静かな時間\n雨の日の模様替え、家で観た映画、図書館での読書。早めに眠る夜もあり、忙しさの合間に自分を整える時間が持てていた。\n\n'
    '■ これから\n外に出る日と、部屋で過ごす日のバランスがよい2か月だった。次の季節も、小さな発見を残していきたい。';

const _summaryTitleEn = 'Looking back on October and November 2026';
const _summaryBodyEn = '■ Two months through the seasons\nIn October, the scent of sweet olive told me autumn had come, and I walked through the shopping street on clear days. One day I went a little farther in my new shoes. In November, the leaves turned, and I went to the park to enjoy the colors.\n\n'
    '■ Places I went\nA day trip to a hot spring, a short trip to the sea, and a museum with my family. None of them were far, but each one gave me a fresh start.\n\n'
    '■ People and food\nI helped a friend move and enjoyed a long-awaited lunch. I picked seasonal fruit at the morning market and visited the bakery between meetings. Finding a new cafe was a happy surprise.\n\n'
    '■ Quiet time\nRearranging my room on a rainy day, movies at home, and reading at the library. Some nights I went to bed early, and I found time to take care of myself.\n\n'
    '■ Looking ahead\nThese two months had a good balance of days out and days at home. I want to keep noting small discoveries next season too.';
String get _summaryTitle => _t(_summaryTitleJa, _summaryTitleEn);
String get _summaryBody => _t(_summaryBodyJa, _summaryBodyEn);

class _SummaryGen extends DiaryCreateViewModel {
  static _SummaryGen? last;

  @override
  DiaryCreateState build() {
    last = this;
    return DiaryCreateState(startDate: day, endDate: day, aiStartDate: day, aiEndDate: day, isLoading: true);
  }
}

Diary _saved(String title, String content, List<String> photoIds) => Diary(
      id: 999,
      date: day,
      title: title,
      content: content,
      isAiGenerated: true,
      photoIds: photoIds,
      createdAt: day,
    );

// ---------- 操作 ----------

void _caption2(String caption) => _stage.value = _Scene(caption, _stage.value.screen, sub: _stage.value.sub);

/// 指の印を出して、押す
Future<void> _tap(WidgetTester tester, Finder finder, {double after = 0.6}) async {
  _finger.value = tester.getCenter(finder);
  await tester.pump();
  await _capture(tester, 0.45);
  await tester.tap(finder);
  _finger.value = null;
  await _record(tester, after);
}

/// [finder]が見える位置まで、なめらかに動かす
Future<void> _reveal(WidgetTester tester, Finder finder, {double alignment = 0.5, double seconds = 1.0}) async {
  Scrollable.ensureVisible(tester.element(finder), alignment: alignment, duration: Duration(milliseconds: (seconds * 1000).round()), curve: Curves.easeInOut);
  await _record(tester, seconds + 0.1);
}

/// 選ぶ画面を開いて、月を開き、いくつか選んで決定する
Future<void> _pick(WidgetTester tester, String row, List<int> indexes) async {
  await _tap(tester, find.text(row));
  await _capture(tester, 0.4);
  if (find.byType(CheckboxListTile).evaluate().isEmpty) {
    await _tap(tester, find.byType(MonthHeader).first, after: 0.4);
  }
  for (final i in indexes) {
    await _tap(tester, find.byType(CheckboxListTile).at(i), after: 0.25);
  }
  await _capture(tester, 0.4);
  await _tap(tester, find.byType(ElevatedButton).last, after: 0.6);
  await _capture(tester, 0.6);
}

Widget _card(String title, String sub) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title, textAlign: TextAlign.center, style: _caption(31, Colors.white)),
        const SizedBox(height: 28),
        Text(sub, textAlign: TextAlign.center, style: _caption(17, const Color(0xDDFFFFFF), weight: FontWeight.w400)),
      ],
    );

Future<void> _showCard(WidgetTester tester, String title, String sub) async {
  await _show(tester, _Scene('', const SizedBox(), card: _card(title, sub)));
  await _capture(tester, 2.5, fade: true);
}

/// ポイントのページの画像(見本の残高で撮ったもの)
Widget _page(String name) => ColoredBox(
      color: AppColors.pageBackground,
      child: Align(alignment: Alignment.topCenter, child: Image.file(File('build/demo_video/assets/$name.png'), width: 360, fit: BoxFit.fitWidth)),
    );

Widget _flowCard() => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final (i, step) in ['アカウント登録', 'ゲームで遊ぶ', 'ポイントが貯まる', 'トークンに交換', 'AIの日記に使える'].indexed) ...[
          if (i > 0) Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Text('▼', style: _caption(18, const Color(0xAAFFFFFF)))),
          Text(step, textAlign: TextAlign.center, style: _caption(25, Colors.white)),
        ],
      ],
    );

Widget _titleCard() => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('AIが、\n日記を書いてくれる', textAlign: TextAlign.center, style: _caption(33, Colors.white)),
        const SizedBox(height: 28),
        Text('写真・行動履歴・Xの投稿から', style: _caption(17, const Color(0xDDFFFFFF), weight: FontWeight.w400)),
      ],
    );

Widget _endCard({bool store = true}) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _icon(120),
        const SizedBox(height: 28),
        Text('あなたの軌跡', style: _caption(34, Colors.white)),
        Text('サクッと記録・日記・振り返り', style: _caption(16, const Color(0xDDFFFFFF), weight: FontWeight.w400)),
        if (store) ...[
          const SizedBox(height: 40),
          Text('Google Playで\n「あなたの軌跡」を検索', textAlign: TextAlign.center, style: _caption(19, Colors.white)),
        ],
      ],
    );


// ---------- iOS(App Storeのアプリのプレビュー): 30秒以内 ----------
// 15〜30秒の決まり。ポイントやトークンの場面は入れない。ストアの名前も出さない

Future<void> _storyIos(WidgetTester tester) async {
  final l10n = lookupAppLocalizations(_language.locale);

  // 材料を選んだ状態から、AIにおまかせ(最初のコマは、代表の1コマにもなる)
  await _show(tester, _Scene(_t('材料を選んで、\nAIにおまかせ', 'Pick your material,\nlet the AI write'), _app(const DiaryAiScreen(), [diaryCreateProvider.overrideWith(_FilledState.new)])));
  await _capture(tester, 1.6);
  final button = find.text(l10n.dcGenerateWith('Gemini'), skipOffstage: false);
  await _reveal(tester, button, alignment: 0.9, seconds: 1.6);
  _finger.value = tester.getCenter(button);
  await tester.pump();
  await _capture(tester, 0.7);

  await _show(tester, _Scene(_t('AIが、\n日記を書きます', 'The AI writes\nyour diary'), _app(const DiaryResultScreen(), [diaryCreateProvider.overrideWith(_GenState.new)])));
  await _record(tester, 2.2);

  await _show(tester, _Scene(_t('日記の\nできあがり', 'Your diary\nis ready'), _app(DiaryDetailScreen(diary: _saved(_longTitle, _longBody, const ['autumn', 'coffee', 'bread'])), const []), bottom: true));
  await _capture(tester, 1.6, fade: true);
  await _scroll(tester, 2000, 3.0);

  // たまった日記から、振り返り日記
  await _show(tester, _Scene(_t('たまった日記から、\n振り返り日記も', 'Turn your diaries\ninto a recap'), _app(DiaryDetailScreen(diary: _saved(_summaryTitle, _summaryBody, const ['autumn', 'lunch', 'book'])), const []), bottom: true));
  await _capture(tester, 1.8, fade: true);
  await _scroll(tester, 2000, 2.4);

  // そのほかの材料と、見返し
  final map = GlobalKey<_MapState>();
  await _show(tester, _Scene(_t('行動履歴\n行った場所や移動を記録', 'Activity history\nRecords places and moves'), _app(_Map(key: map), const [])));
  final sheet = map.currentState!.controller;
  sheet.jumpTo((_appHeight - 56 - 369) / (_appHeight - 56));
  await tester.pump(const Duration(milliseconds: 300));
  await _capture(tester, 1.4, fade: true);
  sheet.animateTo(0.85, duration: const Duration(milliseconds: 1200), curve: Curves.easeInOut);
  await _record(tester, 1.3);

  await _show(tester, _Scene(_t('ひとことメモ\n思いついたときに、サッと', 'Quick notes\nJot down ideas anytime'), _app(_home(memoTab: true), const [])));
  await tester.tap(find.byIcon(Icons.chevron_left).first);
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
  await _show(tester, _Scene(_stage.value.caption, _stage.value.screen, sub: _stage.value.sub));
  await _capture(tester, 2.0, fade: true);

  await _show(tester, _Scene(_t('Xの過去の投稿も、\n取り込んで見返せる', 'Import your past X posts\nand revisit them'), _app(const XArchivePostListPage(), const []), sub: _t('Xのアーカイブを選ぶだけで、かんたん取り込み', 'Just choose your X archive file')));
  await _capture(tester, 1.2, fade: true);
  await _scroll(tester, 380, 1.4);

  await _show(tester, _Scene(_t('カレンダーで、\nあの日をかんたんに振り返れる', 'Jump back to any day\nwith the calendar'), _app(const CalendarScreen(), const []), bottom: true));
  await tester.tap(find.byIcon(Icons.chevron_left).first);
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
  await _show(tester, _Scene(_stage.value.caption, _stage.value.screen, sub: _stage.value.sub, bottom: true));
  await _capture(tester, 2.4, fade: true);

}

void main() {
  setUpAll(() async {
    await _loadFonts();
    // 日本語の字(太さ2つ)
    final loader = FontLoader('ShotOther');
    for (final file in Directory('/System/Library/Fonts').listSync().whereType<File>()) {
      if (file.path.endsWith(' W3.ttc') || file.path.endsWith(' W6.ttc')) {
        loader.addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
      }
    }
    await loader.load();
    await initializeDateFormatting();
  });

  testWidgets('紹介動画のコマを作る', (tester) async {
    _language = _en ? AppLanguage.en : AppLanguage.ja;
    texts = _en ? storeTexts[AppLanguage.en]! : _ja;
    final dir = Directory(_frames);
    if (dir.existsSync()) dir.deleteSync(recursive: true);
    dir.createSync(recursive: true);

    debugDisableShadows = false;
    tester.view.physicalSize = Size(_ios ? 886 : 1080, 1920);
    tester.view.devicePixelRatio = 3;
    await tester.pumpWidget(_root());

    if (_ios) {
      await _storyIos(tester);
      File('$_frames/list.tsv').writeAsStringSync(_manifest.join('\n'));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
      debugDisableShadows = true;
      tester.view.reset();
      return;
    }

    // 1. 題
    await _show(tester, _Scene('', const SizedBox(), card: _titleCard()));
    await _capture(tester, 2.5);

    final l10n = lookupAppLocalizations(const Locale('ja'));

    // ===== AIが日記を書く =====
    await _show(tester, _Scene('日記にしたい材料を、\n選びます', _app(const DiaryAiScreen(), [diaryCreateProvider.overrideWith(_PickState.new)])));
    await _capture(tester, 1.6, fade: true);
    await _reveal(tester, find.text(l10n.homeActivityHistory), alignment: 0.7, seconds: 1.2);
    await _capture(tester, 0.8);

    _caption2('Xで共有した投稿を\n選んで');
    await _pick(tester, l10n.settingsXSection, [0, 1, 2, 3, 4, 5]);
    _caption2('ひとことメモも\n選んで');
    await _pick(tester, l10n.dcMemos, [0, 1, 2, 3, 4, 5]);
    _caption2('行動履歴も\n選べます');
    await _pick(tester, l10n.homeActivityHistory, [0, 1, 2, 3, 4]);
    await _capture(tester, 0.8);

    _caption2('書き方を選んで、\nAIにおまかせ');
    final button = find.text(l10n.dcGenerateWith('Gemini'), skipOffstage: false);
    await _reveal(tester, button, alignment: 0.9, seconds: 2.4);
    await _capture(tester, 0.4);
    _finger.value = tester.getCenter(button);
    await tester.pump();
    await _capture(tester, 0.8);

    await _show(tester, _Scene('AIが、\n日記を書きます', _app(const DiaryResultScreen(), [diaryCreateProvider.overrideWith(_GenState.new)])));
    await _record(tester, 3.5);

    await _show(tester, _Scene('日記の\nできあがり', _app(DiaryDetailScreen(diary: _saved(_longTitle, _longBody, const ['autumn', 'coffee', 'bread'])), const [])));
    await _capture(tester, 3.0, fade: true);
    await _scroll(tester, 2000, 6.0);
    await _capture(tester, 2.0);

    // ===== 振り返り日記 =====
    await _showCard(tester, 'AIが、\n振り返り日記を\n作ってくれる', 'たまった日記から');

    _diaryList = _twoMonths;
    await _show(tester, _Scene('作成した複数の日記を使って、\n振り返り日記を作れます', _app(_home(memoTab: false), const [])));
    await _capture(tester, 1.8, fade: true);
    await _scroll(tester, 520, 2.8);
    await _capture(tester, 0.8);

    await _show(tester, _Scene('まとめたい日記を\n選んで', _app(const SummaryDiaryScreen(), [diaryCreateProvider.overrideWith(_PickSummary.new)])));
    await _capture(tester, 1.4, fade: true);
    await _tap(tester, find.text(l10n.sdChosen));
    await _capture(tester, 0.5);
    if (find.byType(CheckboxListTile).evaluate().isEmpty) {
      await _tap(tester, find.byType(MonthHeader).first, after: 0.4);
    }
    await _tap(tester, find.byType(TextButton).first, after: 0.5);
    await _capture(tester, 0.7);
    // もう1か月分も開いて、まとめて選ぶ
    await _reveal(tester, find.byType(MonthHeader).last, alignment: 0.2, seconds: 1.2);
    await _tap(tester, find.byType(MonthHeader).last, after: 0.5);
    await _tap(tester, find.byType(TextButton).at(find.byType(TextButton).evaluate().length - 1), after: 0.5);
    await _capture(tester, 1.2);
    await _tap(tester, find.byType(ElevatedButton).last, after: 0.6);
    await _capture(tester, 0.8);

    _caption2('まとめ方を\n選びます');
    final list = find.text(summaryStyleLabel(tester.element(find.byType(SummaryDiaryScreen)), SummaryStyle.reading), skipOffstage: false);
    await _reveal(tester, list, alignment: 0.55, seconds: 1.4);
    await _capture(tester, 1.0);
    await _tap(tester, list);
    final make = find.text(l10n.sdGenerateWith('Gemini'), skipOffstage: false);
    await _reveal(tester, make, alignment: 0.9, seconds: 1.8);
    _finger.value = tester.getCenter(make);
    await tester.pump();
    await _capture(tester, 0.8);

    await _show(tester, _Scene('AIが、\nまとめています', _app(const DiaryResultScreen(), [diaryCreateProvider.overrideWith(_SummaryGen.new)])));
    await _record(tester, 3.0);

    await _show(tester, _Scene('振り返り日記の\nできあがり', _app(DiaryDetailScreen(diary: _saved(_summaryTitle, _summaryBody, const ['autumn', 'lunch', 'book'])), const [])));
    await _capture(tester, 3.0, fade: true);
    await _scroll(tester, 2000, 7.0);
    await _capture(tester, 2.0);
    _diaryList = null;

    // ===== そのほかの材料 =====
    await _showCard(tester, '日記の材料は、\nほかにも\nたくさん', '行動履歴・ひとことメモ・Xの投稿など');

    final map = GlobalKey<_MapState>();
    await _show(tester, _Scene('行動履歴\n行った場所や移動を記録', _app(_Map(key: map), const [])));
    // 地図の画像の下に、一覧を合わせる(地図の画像にも一覧が写っているので、隠す)
    final sheet = map.currentState!.controller;
    sheet.jumpTo((666 - 369) / 666);
    await tester.pump(const Duration(milliseconds: 300));
    await _capture(tester, 2.0, fade: true);
    sheet.animateTo(0.85, duration: const Duration(milliseconds: 1400), curve: Curves.easeInOut);
    await _record(tester, 1.5);
    await _capture(tester, 1.8);

    await _show(tester, _Scene('ひとことメモ\n思いついたときに、サッと', _app(_home(memoTab: true), const [])));
    // 見本のメモがある月(11月)に戻す
    await tester.tap(find.byIcon(Icons.chevron_left).first);
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
    await _show(tester, _Scene(_stage.value.caption, _stage.value.screen, sub: _stage.value.sub));
    await _capture(tester, 2.2, fade: true);
    showMemoEditDialog(tester.element(find.byType(MemoListView)));
    await _record(tester, 0.6);
    const typed = '帰り道の夕焼けがきれいだった。';
    for (var i = 1; i <= typed.length; i++) {
      await tester.enterText(find.byType(TextField).last, typed.substring(0, i));
      await _record(tester, 0.1);
    }
    await _capture(tester, 1.8);

    await _show(tester, _Scene('Xの過去の投稿も、\n取り込んで見返せる', _app(const XArchivePostListPage(), const []), sub: 'Xのアーカイブを選ぶだけで、かんたん取り込み'));
    await _capture(tester, 1.4, fade: true);
    await _scroll(tester, 380, 2.4);
    await _capture(tester, 0.8);

    await _show(tester, _Scene('通知で、\n過去のXの投稿をお知らせ', _app(XArchiveRecallPage(date: day), const [])));
    await _capture(tester, 1.4, fade: true);
    await _scroll(tester, 300, 2.2);
    await _capture(tester, 0.8);

    // ===== カレンダー =====
    await _show(tester, _Scene('カレンダーで、\nあの日をかんたんに振り返れる', _app(const CalendarScreen(), const [])));
    // 見本の日記がある月(11月)に戻す
    await tester.tap(find.byIcon(Icons.chevron_left).first);
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
    await _show(tester, _Scene(_stage.value.caption, _stage.value.screen, sub: _stage.value.sub));
    await _capture(tester, 3.0, fade: true);

    // ===== ポイントとトークン =====
    await _show(tester, _Scene('', const SizedBox(), card: _flowCard()));
    await _capture(tester, 4.5, fade: true);
    await _showCard(tester, 'AIに日記を\n書いてもらうには、\nトークンを消費します', 'トークンは毎月、\n一定の無料分が付与されます');
    await _showCard(tester, 'ポイントを\n貯めるには、\nアカウント登録が\n必要です', 'メールアドレスとパスワードで、\nかんたん登録\nアカウントは、いつでも削除できます');
    await _show(tester, _Scene('ゲームで遊んで、\nポイントを貯める', _page('games')));
    await _capture(tester, 3.5, fade: true);
    await _show(tester, _Scene('ポイントは、\nトークンに交換できる', _page('exchange'), sub: '画面の数字は見本です'));
    await _capture(tester, 3.5, fade: true);

    // 9. 終わり
    await _show(tester, _Scene('', const SizedBox(), card: _endCard()));
    await _capture(tester, 4.0, fade: true);

    File('$_frames/list.tsv').writeAsStringSync(_manifest.join('\n'));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 30));
    debugDisableShadows = true;
    tester.view.reset();
  }, timeout: const Timeout(Duration(minutes: 20)));
}
