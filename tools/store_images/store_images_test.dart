// Google Playの掲載画像(スクリーンショット8枚と、フィーチャーグラフィック)を作る
//
//   flutter test tools/store_images/store_images_test.dart
//   flutter test tools/store_images/store_images_test.dart --dart-define=IOS=true   (App Store用の6.9インチ・10枚)
//
// 出力は build/store_screenshots/listing/<言語>/(iOSは listing_ios/<言語>/)。画面は、実際のアプリの部品を、見本のデータで描く。
// 写真と地図は assets/(日本語版の掲載画像から切り出したもの)を使う。日本語以外の11言語(文章は texts.dart)。
// 出力のフォルダ名は、Google Playの言語コード。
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
import 'package:auto_diary_ai/features/diary/domain/entities/diary.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/diary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/photo.dart';
import 'package:auto_diary_ai/features/diary_create/domain/entities/summary_style.dart';
import 'package:auto_diary_ai/features/diary_create/domain/services/consult_message.dart';
import 'package:auto_diary_ai/features/diary_create/domain/usecases/get_photo_thumbnail_usecase.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/providers/diary_create_provider.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_ai_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/diary_result_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_consult_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/ui/summary_diary_screen.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/viewmodel/diary_create_view_model.dart';
import 'package:auto_diary_ai/features/diary_create/presentation/viewmodel/summary_consult_view_model.dart';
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

import 'demo_data.dart';
import 'fakes.dart';
import 'ios_texts.dart';
import 'texts.dart';

late AppLanguage _language;
// iOS(App Store)用: 6.9インチ(1320×2868)・10枚。--dart-define=IOS=true で作る
const _ios = bool.fromEnvironment('IOS');
const _iosWidth = 1320.0, _iosHeight = 2868.0;
// 画像の高さ(1080を幅とした単位)。iOSは縦に長いので、そのぶん余白が増える
const _canvasWidth = 1080.0;
final _canvasHeight = _ios ? _iosHeight * _canvasWidth / _iosWidth : 1920.0;
// 画像を書き出すときの倍率(iOSは1320/1080)
final _ratio = _ios ? _iosWidth / _canvasWidth : 1.0;
// 組み立てた画像の中身を、縦に下げる量(iOSは、同じ大きさのスマホを、縦長の画像の中央寄りに置く)
final _introShift = _ios ? 254.0 : 0.0;
final _singleShift = _ios ? 121.0 : 0.0;

String get _out => 'build/store_screenshots/${_ios ? 'listing_ios' : 'listing'}/${texts.folder}';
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

String get _appName => lookupAppLocalizations(_language.locale).appTitle;

// 2〜8枚目の画面の高さ(px)。スマホの下端が、画像の外になる
final _bigHeight = _ios ? 1800.0 : 1520.0;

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

// iOSの10枚目: AIに構成を相談した画面(AIの返答と提案だけが並んだ状態)
class _ConsultState extends SummaryConsultViewModel {
  @override
  SummaryConsultState build() => SummaryConsultState(
        messages: [ConsultMessage(fromUser: false, text: iosExtraTexts[_language]!.reply, proposal: iosExtraTexts[_language]!.proposal)],
      );

  @override
  Future<void> start(List<Diary> diaries) async {}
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
  tester.view.physicalSize = size * _ratio;
  tester.view.devicePixelRatio = _ratio;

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
    final image = await boundary.toImage(pixelRatio: _ratio);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$_out/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());

    // Google Playは透明の情報がある画像を受け付けないので、JPEGにする
    final result = await Process.run('sips', ['-s', 'format', 'jpeg', '-s', 'formatOptions', '95', '$_out/$name.png', '--out', '$_out/$name.jpg']);
    expect(result.exitCode, 0, reason: '${result.stderr}');
    File('$_out/$name.png').deleteSync();
    if (_ios) {
      // 端数で1pxずれても、App Storeの決まった大きさ(1320×2868)にそろえる
      final crop = await Process.run('sips', ['--cropToHeightWidth', '${_iosHeight.toInt()}', '${_iosWidth.toInt()}', '$_out/$name.jpg']);
      expect(crop.exitCode, 0, reason: '${crop.stderr}');
    }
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

/// 見出し。0〜7はAndroidと同じ8枚、8と9はiOSだけの2枚(ひとことメモ、AIに相談)
(String, String) _copy(int index) {
  if (index < texts.copies.length) return texts.copies[index];
  final extra = iosExtraTexts[_language]!;
  return index == 8 ? extra.memo : extra.consult;
}

/// 2枚目以降: 薄いピンクの背景に、見出しと、大きなスマホ(下は画面の外)
Future<void> _single(WidgetTester tester, String number, int copyIndex, ui.Image screen) {
  final copy = _copy(copyIndex);
  return _save(
    tester,
    number,
    Size(_canvasWidth, _canvasHeight),
    ColoredBox(
      color: AppColors.pageBackground,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _Dots(
                AppColors.timelineDots,
                (size) => Path()
                  ..moveTo(0, 1165 + _singleShift * 1.6)
                  ..cubicTo(150, 1075 + _singleShift * 1.6, 260, 1170 + _singleShift * 1.6, 420, 1200 + _singleShift * 1.6)
                  ..moveTo(940, 985 + _singleShift * 1.4)
                  ..quadraticBezierTo(1020, 925 + _singleShift * 1.4, 1080, 950 + _singleShift * 1.4),
              ),
            ),
          ),
          _line(copy.$1, 150, 76, AppColors.navyDark, weight: FontWeight.w700, height: 1.42),
          _line(copy.$2, 396, 38, AppColors.textSub),
          _phone(left: 160, top: 560 + _singleShift, screen: screen, bezel: 23, radius: 98),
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
      top: 1725 + _introShift,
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

// ---------- 作る ----------

void main() {
  setUpAll(() async {
    await _loadFonts();
    await initializeDateFormatting();
  });

  for (final entry in storeTexts.entries) {
  testWidgets('掲載画像を作る ${entry.key.name}', (tester) async {
    _language = entry.key;
    texts = entry.value;
    final onError = FlutterError.onError;
    final overflows = <String>{};
    var current = '';
    FlutterError.onError = (details) {
      final message = details.exceptionAsString();
      if (message.contains('overflowed')) {
        overflows.add('$current: ${message.split('\n').first}');
      } else {
        onError?.call(details);
      }
    };
    // テストでは影が黒い枠になるので、本物の影にする
    debugDisableShadows = false;


    Future<void> previousMonth() async {
      await tester.tap(find.byIcon(Icons.chevron_left).first);
      await tester.pumpAndSettle();
    }

    Future<ui.Image> big(Widget home, {List<Override> extra = const [], Future<void> Function()? before}) {
      current = home.runtimeType.toString();
      return _screen(tester, home, width: 760, height: _bigHeight, extra: extra, before: before);
    }

    // 1枚目: 日記とひとことの2画面
    final left = await _screen(tester, _home(memoTab: false), width: 429, height: 954);
    final right = await _screen(tester, _home(memoTab: true), width: 429, height: 954, before: previousMonth);
    await _save(
      tester,
      '01',
      Size(_canvasWidth, _canvasHeight),
      ColoredBox(
        color: AppColors.navy,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _Dots(
                  const Color(0x40FFFFFF),
                  (size) => Path()
                    ..moveTo(0, 1165 + _introShift)
                    ..cubicTo(300, 1000 + _introShift, 700, 1480 + _introShift, 1080, 950 + _introShift),
                ),
              ),
            ),
            Positioned(
              left: 60,
              right: 60,
              top: 130,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  children: [
                    _icon(120),
                    const SizedBox(width: 26),
                    Text(_appName, style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w700, color: Colors.white)),
                  ],
                ),
              ),
            ),
            _line(texts.copies[0].$1, 292, 78, Colors.white, weight: FontWeight.w700, height: 1.4),
            _line(texts.copies[0].$2, 538, 40, const Color(0xFFE3E7EF)),
            _phone(left: 57, top: 715 + _introShift, screen: left, bezel: 13, radius: 56),
            _phone(left: 568, top: 715 + _introShift, screen: right, bezel: 13, radius: 56),
            _pill(lookupAppLocalizations(_language.locale).homeTabDiary, 284),
            _pill(lookupAppLocalizations(_language.locale).homeTabMemo, 796),
          ],
        ),
      ),
    );

    final mapKey = GlobalKey<_MapState>();
    Future<ui.Image> mapScreen() => big(
          _Map(key: mapKey),
          before: () async {
            // 地図の下(画面の上から369)に、一覧を合わせる
            final body = _bigHeight * 360 / 760 - 56;
            mapKey.currentState!.controller.jumpTo((body - 369) / body);
            await tester.pumpAndSettle();
          },
        );

    // 画面ごとの見出しの番号(texts.copies の位置)と、AndroidとiOSでの順番
    //   Android: 02 AI→03 結果→04 地図→05 X→06 過去の投稿→07 振り返り→08 カレンダー
    //   iOS    : 02 AI→03 結果→04 カレンダー→05 X→06 地図→07 振り返り→08 過去の投稿→09 ひとことメモ→10 AIに相談
    final ai = await big(const DiaryAiScreen(), extra: [diaryCreateProvider.overrideWith(_AiState.new)]);
    final result = await big(const DiaryResultScreen(), extra: [diaryCreateProvider.overrideWith(_ResultState.new)]);
    await _single(tester, '02', 1, ai);
    await _single(tester, '03', 2, result);
    if (_ios) {
      await _single(tester, '04', 7, await big(const CalendarScreen(), before: previousMonth));
      await _single(tester, '05', 4, await big(const XArchivePostListPage()));
      await _single(tester, '06', 3, await mapScreen());
      await _single(tester, '07', 6, await big(const SummaryDiaryScreen(), extra: [diaryCreateProvider.overrideWith(_SummaryState.new)]));
      await _single(tester, '08', 5, await big(XArchiveRecallPage(date: day)));
      await _single(tester, '09', 8, await big(_home(memoTab: true), before: previousMonth));
      await _single(
        tester,
        '10',
        9,
        await big(const SummaryConsultScreen(diaries: <Diary>[]), extra: [summaryConsultProvider.overrideWith(_ConsultState.new)]),
      );
    } else {
      await _single(tester, '04', 3, await mapScreen());
      await _single(tester, '05', 4, await big(const XArchivePostListPage()));
      await _single(tester, '06', 5, await big(XArchiveRecallPage(date: day)));
      await _single(tester, '07', 6, await big(const SummaryDiaryScreen(), extra: [diaryCreateProvider.overrideWith(_SummaryState.new)]));
      await _single(tester, '08', 7, await big(const CalendarScreen(), before: previousMonth));
    }

    if (!_ios) await _save(
      tester,
      'feature_graphic_1024x500',
      const Size(1024, 500),
      ColoredBox(
        color: AppColors.navy,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _Dots(
                  const Color(0x40FFFFFF),
                  (size) => Path()
                    ..moveTo(0, 418)
                    ..cubicTo(150, 380, 250, 450, 400, 432)
                    ..cubicTo(600, 405, 780, 300, 1024, 336),
                ),
              ),
            ),
            Positioned(left: 120, top: 150, child: _icon(200)),
            Positioned(
              left: 366,
              right: 60,
              top: 176,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(fit: BoxFit.scaleDown, child: Text(_appName, style: const TextStyle(fontSize: 74, fontWeight: FontWeight.w700, color: Colors.white))),
                  const SizedBox(height: 14),
                  FittedBox(fit: BoxFit.scaleDown, child: Text(texts.tagline, style: const TextStyle(fontSize: 30, color: Color(0xFFE3E7EF)))),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    tester.view.reset();
    debugDisableShadows = true;
    FlutterError.onError = onError;
    for (final o in overflows) {
      debugPrint('はみ出し ${_language.name} $o');
    }
  }, timeout: const Timeout(Duration(minutes: 5)));
  }
}
