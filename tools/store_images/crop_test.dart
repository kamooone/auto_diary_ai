// 日本語版の掲載画像から、写真と地図を切り出す(1回だけ)
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('crop', () async {
    const src = 'build/store_screenshots/release/android';
    const parts = {
      'bread': ('05', 251, 1188, 119, 119),
      'coffee': ('05', 382, 1188, 119, 119),
      'sunset': ('05', 251, 1489, 119, 119),
      'book': ('06', 534, 1017, 160, 160),
      'autumn': ('02', 251, 1527, 102, 102),
      'lunch': ('08', 429, 1574, 62, 62),
      'green': ('08', 225, 1325, 62, 62),
      'bokeh': ('08', 840, 1325, 62, 62),
      'map': ('04', 183, 701, 760, 800),
    };
    Directory('tools/store_images/assets').createSync(recursive: true);

    for (final e in parts.entries) {
      final (file, x, y, w, h) = e.value;
      final codec = await ui.instantiateImageCodec(File('$src/$file.png').readAsBytesSync());
      final image = (await codec.getNextFrame()).image;
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawImageRect(
        image,
        ui.Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()),
        ui.Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
        ui.Paint(),
      );
      final out = await recorder.endRecording().toImage(w, h);
      final png = await out.toByteData(format: ui.ImageByteFormat.png);
      File('tools/store_images/assets/${e.key}.png').writeAsBytesSync(png!.buffer.asUint8List());
    }
  });
}
