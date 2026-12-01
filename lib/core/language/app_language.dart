import 'dart:ui';

/// アプリの言語(画面の言語と、AIに書いてもらう言語)
///
/// サーバーは、[code]に合わせて、その言語の指示文を使う
/// (server/ai_chat/diary_prompts.py の PROMPT_LANGUAGES)。
/// 言語を足すときは、サーバーの指示文、材料の言葉(material_text.dart)、arb も足す。
enum AppLanguage {
  ja('ja', '日本語', Locale('ja')),
  en('en', 'English', Locale('en')),
  zhHans(
    'zh-hans',
    '简体中文',
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ),
  zhHant(
    'zh-hant',
    '繁體中文',
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ),
  ko('ko', '한국어', Locale('ko')),
  vi('vi', 'Tiếng Việt', Locale('vi')),
  ptBr('pt-br', 'Português (Brasil)', Locale('pt', 'BR')),
  es('es', 'Español', Locale('es')),
  id('id', 'Bahasa Indonesia', Locale('id')),
  hi('hi', 'हिन्दी', Locale('hi')),
  de('de', 'Deutsch', Locale('de')),
  fr('fr', 'Français', Locale('fr'));

  const AppLanguage(this.code, this.label, this.locale);

  /// サーバーに送る言語のコード
  final String code;

  /// 設定画面に出す名前(その言語での名前)
  final String label;

  /// 画面の言語
  final Locale locale;

  /// 日付の書き方に使う、intl の言語のコード(DateFormat)
  String get intlLocale => switch (this) {
    ja => 'ja',
    en => 'en',
    zhHans => 'zh',
    zhHant => 'zh_TW',
    ko => 'ko',
    vi => 'vi',
    ptBr => 'pt_BR',
    es => 'es',
    id => 'id',
    hi => 'hi',
    de => 'de',
    fr => 'fr',
  };

  /// 文字数で長さを数える言語(中国語・韓国語・日本語)。ほかは単語数
  bool get countsChars =>
      this == ja || this == zhHans || this == zhHant || this == ko;

  /// 端末の言語に合わせるときの言語。対応していない言語の端末は、英語にする
  static AppLanguage fromLocale(Locale locale) {
    return switch (locale.languageCode) {
      'ja' => ja,
      'zh' => _isTraditionalChinese(locale) ? zhHant : zhHans,
      'ko' => ko,
      'vi' => vi,
      'pt' => ptBr,
      'es' => es,
      // Android の古い版は、インドネシア語を「in」で返す
      'id' || 'in' => id,
      'hi' => hi,
      'de' => de,
      'fr' => fr,
      _ => en,
    };
  }

  // 繁体字(台湾・香港・マカオ、または文字の指定が Hant)
  static bool _isTraditionalChinese(Locale locale) {
    if (locale.scriptCode != null) return locale.scriptCode == 'Hant';

    return const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
  }

  /// 保存した名前から戻す(分からないときはnull)
  static AppLanguage? fromName(Object? name) {
    return values.where((e) => e.name == name).firstOrNull;
  }
}
