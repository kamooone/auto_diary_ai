import 'dart:ui';

/// アプリの言語(画面の言語と、AIに書いてもらう言語)
///
/// サーバーは、[code]に合わせて、その言語の指示文を使う(server/ai_chat/diary_prompts.py)。
/// 言語を足すときは、サーバーにも、その言語の指示文を足す。
enum AppLanguage {
  ja('日本語'),
  en('English');

  const AppLanguage(this.label);

  /// 設定画面に出す名前(その言語での名前)
  final String label;

  /// サーバーに送る言語のコード
  String get code => name;

  Locale get locale => Locale(code);

  /// 端末の言語に合わせるときの言語。対応していない言語の端末は、英語にする
  static AppLanguage fromLocale(Locale locale) {
    return values.where((e) => e.code == locale.languageCode).firstOrNull ??
        AppLanguage.en;
  }

  /// 保存した名前から戻す(分からないときはnull)
  static AppLanguage? fromName(Object? name) {
    return values.where((e) => e.name == name).firstOrNull;
  }
}
