import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'app_language.dart';

/// 設定で選んだ言語(nullは「端末の設定に合わせる」。初めはnull)
final appLanguageSettingProvider =
    NotifierProvider<AppLanguageSettingNotifier, AppLanguage?>(
      AppLanguageSettingNotifier.new,
    );

/// 端末の言語(テストで差し替える)
final deviceLocaleProvider = Provider<Locale>(
  (ref) => PlatformDispatcher.instance.locale,
);

/// 実際に使う言語(画面の言語と、AIに書いてもらう言語)
final appLanguageProvider = Provider<AppLanguage>((ref) {
  return ref.watch(appLanguageSettingProvider) ??
      AppLanguage.fromLocale(ref.watch(deviceLocaleProvider));
});

class AppLanguageSettingNotifier extends Notifier<AppLanguage?> {
  var _isDisposed = false;

  // 読み込みが終わる前に選んだ場合は、遅れて届いた読み込み結果で上書きしない
  var _isChanged = false;

  @override
  AppLanguage? build() {
    ref.onDispose(() => _isDisposed = true);
    _load();
    return null;
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}/app_language.json');
  }

  Future<void> _load() async {
    try {
      final file = await _file();
      if (!await file.exists()) return;

      final data = jsonDecode(await file.readAsString());
      final language = AppLanguage.fromName(data is Map ? data['language'] : null);

      if (language != null && !_isDisposed && !_isChanged) state = language;
    } catch (_) {
      // 読めない場合は、端末の設定に合わせる
    }
  }

  /// [language]がnullなら、端末の設定に合わせる
  Future<void> select(AppLanguage? language) async {
    _isChanged = true;
    state = language;

    try {
      final file = await _file();
      await file.parent.create(recursive: true);
      await file.writeAsString(jsonEncode({'language': language?.name}));
    } catch (_) {
      // 保存できなくても、このあいだは選んだ内容を使う
    }
  }
}
