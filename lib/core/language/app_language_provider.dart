import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../l10n/app_localizations.dart';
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

  /// 保存した言語(まだ選んでいないとき・読めないときは null)
  ///
  /// 起動してすぐ、画面の外で言語が要るとき(記録中の通知の文言)に使う。
  Future<AppLanguage?> loadSaved() async {
    try {
      final file = await _file();
      if (!await file.exists()) return null;

      final data = jsonDecode(await file.readAsString());
      return AppLanguage.fromName(data is Map ? data['language'] : null);
    } catch (_) {
      return null;
    }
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

  /// 言語を一度でも選んだか(「端末の設定に合わせる」を選んだときも、選んだことになる)
  ///
  /// 初めて起動したときに、言語を選んでもらうかどうかに使う。読めないときは、選んだことにする
  /// (起動のたびに出続けないようにする)。
  Future<bool> hasChosen() async {
    if (_isChanged) return true;

    try {
      return await (await _file()).exists();
    } catch (_) {
      return true;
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

/// 画面の外(ViewModel・通知など、BuildContext がない場所)で使う文言。アプリの言語のもの
final l10nProvider = Provider<AppLocalizations>(
  (ref) => lookupAppLocalizations(ref.watch(appLanguageProvider).locale),
);
