// App Storeの「クリエイティブ アセット」(プロダクトページの上部と、検索結果に出る画像)を作る
//
//   flutter test tools/store_images/creative_assets_test.dart
//
// 出力: build/store_screenshots/creative_assets/<言語>/
//   universal_5244x2950.png : 16:9。上部と検索結果の、両方に使える(透明なし)
//   header_3840x1646.png    : 21:9。プロダクトページの上部だけに使う(透明なし)
//
// 大事な要素(アイコン・名前・キャッチ)は、Appleの「アートのセーフエリア」の中だけに置く(端末や向きで切れないように)
//   universal: 1402×962 (x:1921, y:660)    header: 1646×661 (x:1097, y:493)
// 日本語以外の11言語の文章は texts.dart、日本語は、このファイルの中に書く。
import 'dart:io';
import 'dart:ui' as ui;

import 'package:auto_diary_ai/common/constants/app_colors.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'texts.dart';

const _font = 'Shot';

const _fontFiles = {
  'ShotZhHans': '/System/Library/Fonts/Hiragino Sans GB.ttc',
  'ShotZhHant': '/System/Library/Fonts/STHeiti Medium.ttc',
  'ShotKo': '/System/Library/Fonts/AppleSDGothicNeo.ttc',
  'ShotHi': '/System/Library/Fonts/Kohinoor.ttc',
  'ShotOther': '/Library/Fonts/Arial Unicode.ttf',
};

// 日本語の、キャッチ(App Storeのサブタイトルと同じ)
const _jaTagline = 'AIが、毎日の軌跡を日記に';

List<String> _fallback(AppLanguage language) => [
      if (language == AppLanguage.zhHans) 'ShotZhHans',
      if (language == AppLanguage.zhHant) 'ShotZhHant',
      if (language == AppLanguage.ko) 'ShotKo',
      if (language == AppLanguage.hi) 'ShotHi',
      'ShotOther',
    ];

Future<void> _loadFonts() async {
  const dir = '/opt/homebrew/share/flutter/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String name) async => ByteData.view(File('$dir/$name').readAsBytesSync().buffer);

  final text = FontLoader(_font);
  for (final weight in ['Regular', 'Medium', 'Bold']) {
    text.addFont(read('Roboto-$weight.ttf'));
  }
  await text.load();

  for (final e in _fontFiles.entries) {
    if (!File(e.value).existsSync()) continue;
    final bytes = File(e.value).readAsBytesSync();
    await (FontLoader(e.key)..addFont(Future.value(ByteData.view(bytes.buffer)))).load();
  }
}

/// 点でできた、軌跡の線(飾り。画像の下の方を横切る)
class _Trail extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(0, h * 0.86)
      ..cubicTo(w * 0.15, h * 0.80, w * 0.25, h * 0.92, w * 0.40, h * 0.89)
      ..cubicTo(w * 0.60, h * 0.84, w * 0.78, h * 0.68, w, h * 0.74);
    final paint = Paint()..color = const Color(0x40FFFFFF);
    final dot = size.width / 320;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += dot * 7) {
        canvas.drawCircle(metric.getTangentForOffset(d)!.position, dot, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_Trail oldDelegate) => false;
}

Widget _icon(double size) => ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.22),
      child: Image.file(File('assets/icon/png/play_store_512.png'), width: size, height: size),
    );

/// 地(紺)に、点の線を敷いて、[safe]の中だけに、要素を置く
Widget _canvas(Size size, Rect safe, Widget content) => ColoredBox(
      color: AppColors.navy,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _Trail())),
          Positioned.fromRect(rect: safe, child: content),
        ],
      ),
    );

Widget _name(String text, double fontSize) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, maxLines: 1, style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, color: Colors.white)),
    );

Widget _tagline(String text, double fontSize) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, maxLines: 1, style: TextStyle(fontSize: fontSize, color: const Color(0xFFE3E7EF))),
    );

// 16:9(上部と検索結果の両方)。セーフエリアの中央に、アイコン・名前・キャッチを縦に並べる
Widget _universal(String name, String tagline) => _canvas(
      const Size(5244, 2950),
      const Rect.fromLTWH(1921, 660, 1402, 962),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _icon(330),
          const SizedBox(height: 44),
          _name(name, 190),
          const SizedBox(height: 26),
          _tagline(tagline, 78),
        ],
      ),
    );

// 21:9(上部だけ)。セーフエリアの中に、アイコンの右に、名前とキャッチを並べる
Widget _header(String name, String tagline) => _canvas(
      const Size(3840, 1646),
      const Rect.fromLTWH(1097, 493, 1646, 661),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _icon(360),
          const SizedBox(width: 60),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _name(name, 170),
                const SizedBox(height: 24),
                _tagline(tagline, 66),
              ],
            ),
          ),
        ],
      ),
    );

Future<void> _save(WidgetTester tester, String dir, String file, Size size, AppLanguage language, Widget child) async {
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
          style: TextStyle(fontFamily: _font, fontFamilyFallback: _fallback(language), color: Colors.white),
          child: SizedBox.fromSize(size: size, child: child),
        ),
      ),
    ),
  );
  // 画像(アイコン)の読み込みは、本物の時間が要るので、本物の時間と画面の更新を交互に進める
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(() async {
      for (final element in find.byType(Image).evaluate()) {
        precacheImage((element.widget as Image).image, element);
      }
      await Future<void>.delayed(const Duration(milliseconds: 150));
    });
    await tester.pump(const Duration(milliseconds: 100));
  }

  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final out = File('$dir/$file')
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());

    // 透明の情報(アルファ)を取る。App Storeは、透明のある画像を受け付けない
    final result = await Process.run('magick', [out.path, '-alpha', 'off', out.path]);
    expect(result.exitCode, 0, reason: '${result.stderr}');
  });
}

void main() {
  setUpAll(_loadFonts);

  final languages = <(AppLanguage, String, String)>[
    (AppLanguage.ja, 'ja', _jaTagline),
    for (final e in storeTexts.entries) (e.key, e.value.folder, e.value.tagline),
  ];

  for (final (language, folder, tagline) in languages) {
    testWidgets('クリエイティブ アセットを作る $folder', (tester) async {
      final name = lookupAppLocalizations(language.locale).appTitle;
      final dir = 'build/store_screenshots/creative_assets/$folder';

      await _save(tester, dir, 'universal_5244x2950.png', const Size(5244, 2950), language, _universal(name, tagline));
      await _save(tester, dir, 'header_3840x1646.png', const Size(3840, 1646), language, _header(name, tagline));

      tester.view.reset();
    }, timeout: const Timeout(Duration(minutes: 3)));
  }
}
