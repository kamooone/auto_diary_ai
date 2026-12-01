import '../../../../core/language/app_language.dart';

/// AIに渡す材料の、日付の書き方(言語ごと。サーバーの指示文の日付と合わせる)
class MaterialDate {
  const MaterialDate._();

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  /// 日本語は「2026年1月1日」、英語は「January 1, 2026」
  static String format(DateTime date, AppLanguage language) {
    return switch (language) {
      AppLanguage.ja => "${date.year}年${date.month}月${date.day}日",
      AppLanguage.en => "${_months[date.month - 1]} ${date.day}, ${date.year}",
    };
  }
}
