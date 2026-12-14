import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

/// AIに送る前に、送る内容と送り先を確認するか(初めは true。毎回確認する)
///
/// 確認の画面で「同意して送信(次回以降は表示しない)」を選ぶと false になる。
/// 設定の画面で、また true に戻せる。Gemini と GPT で共通(確認の画面に、両方の送り先を書いている)
final aiSendConfirmProvider =
    NotifierProvider<AiSendConfirmNotifier, bool>(AiSendConfirmNotifier.new);

class AiSendConfirmNotifier extends Notifier<bool> {
  var _isDisposed = false;

  // 読み込みが終わる前に変えた場合は、遅れて届いた読み込み結果で上書きしない
  var _isChanged = false;

  @override
  bool build() {
    ref.onDispose(() => _isDisposed = true);
    _load();
    // 読み込みが終わるまでは、確認する(確認なしで送ることがないように)
    return true;
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}/ai_send_consent.json');
  }

  Future<void> _load() async {
    try {
      final file = await _file();
      if (!await file.exists()) return;

      final data = jsonDecode(await file.readAsString());
      final confirm = data is Map ? data['confirm'] : null;

      if (confirm is bool && !_isDisposed && !_isChanged) state = confirm;
    } catch (_) {
      // 読めない場合は、確認するままにする
    }
  }

  Future<void> set(bool confirm) async {
    _isChanged = true;
    state = confirm;

    try {
      final file = await _file();
      await file.parent.create(recursive: true);
      await file.writeAsString(jsonEncode({'confirm': confirm}));
    } catch (_) {
      // 保存できなくても、このあいだは選んだ内容を使う
    }
  }
}
