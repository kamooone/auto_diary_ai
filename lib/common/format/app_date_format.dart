import 'package:intl/intl.dart';

import '../../core/language/app_language.dart';

/// 画面に出す日付の書き方(言語ごと)
///
/// 日本語は、今までの書き方(「2026年1月5日（月）」など)のまま。ほかの言語は、intl の書き方を使う。
/// ほかの言語の書き方を使う前に、main で initializeDateFormatting() を呼んでおく。
class AppDateFormat {
  const AppDateFormat._();

  static const _jaWeekdays = ['月', '火', '水', '木', '金', '土', '日'];

  /// 2026年1月5日 / Jan 5, 2026
  static String ymd(DateTime d, AppLanguage language) => language == AppLanguage.ja
      ? '${d.year}年${d.month}月${d.day}日'
      : DateFormat.yMMMd(language.intlLocale).format(d);

  /// 2026年1月5日（月） / Mon, Jan 5, 2026
  static String ymdWeekday(DateTime d, AppLanguage language) =>
      language == AppLanguage.ja
      ? '${d.year}年${d.month}月${d.day}日（${_jaWeekdays[d.weekday - 1]}）'
      : DateFormat.yMMMEd(language.intlLocale).format(d);

  /// 2026年1月 / Jan 2026
  static String ym(DateTime d, AppLanguage language) => language == AppLanguage.ja
      ? '${d.year}年${d.month}月'
      : DateFormat.yMMM(language.intlLocale).format(d);

  /// 1月5日 / Jan 5
  static String md(DateTime d, AppLanguage language) => language == AppLanguage.ja
      ? '${d.month}月${d.day}日'
      : DateFormat.MMMd(language.intlLocale).format(d);

  /// 2026年 / 2026
  static String y(DateTime d, AppLanguage language) => language == AppLanguage.ja
      ? '${d.year}年'
      : DateFormat.y(language.intlLocale).format(d);

  /// 時刻(09:05)。どの言語も24時間の形
  static String hm(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  /// 年だけ(2026年 / 2026)
  static String year(int year, AppLanguage language) => language == AppLanguage.ja
      ? '$year年'
      : DateFormat.y(language.intlLocale).format(DateTime(year));

  /// 月の名前(1月 / January)
  static String month(int month, AppLanguage language) => language == AppLanguage.ja
      ? '$month月'
      : DateFormat.MMMM(language.intlLocale).format(DateTime(2000, month));

  /// 短い月の名前(1月 / Jan)。並べて出すところ(月を選ぶシート)に使う
  static String monthShort(int month, AppLanguage language) =>
      language == AppLanguage.ja
      ? '$month月'
      : DateFormat.MMM(language.intlLocale).format(DateTime(2000, month));

  /// 短い曜日(月 / Mon)
  static String weekdayShort(DateTime d, AppLanguage language) =>
      language == AppLanguage.ja
      ? _jaWeekdays[d.weekday - 1]
      : DateFormat.E(language.intlLocale).format(d);
}
