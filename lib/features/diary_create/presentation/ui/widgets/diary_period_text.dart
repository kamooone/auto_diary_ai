import 'package:auto_diary_ai/common/format/app_date_format.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';

/// 日記の対象期間の表示
class DiaryPeriodText {
  DiaryPeriodText._();

  /// 1日分は「2026年1月1日」、複数日は「2026年1月1日〜1月3日(3日間)」の形にする
  ///
  /// [language]が日本語以外のときは、その言語の書き方([l10n]が要る)
  static String format(
    DateTime start,
    DateTime end, {
    AppLanguage language = AppLanguage.ja,
    AppLocalizations? l10n,
  }) {
    if (language != AppLanguage.ja && l10n != null) {
      final first = AppDateFormat.ymd(start, language);
      if (start == end) return first;
      final days = end.difference(start).inDays + 1;
      return l10n.periodDays(first, AppDateFormat.ymd(end, language), days);
    }

    final first = "${start.year}年${start.month}月${start.day}日";

    if (start == end) return first;

    final days = end.difference(start).inDays + 1;
    final last = start.year == end.year
        ? "${end.month}月${end.day}日"
        : "${end.year}年${end.month}月${end.day}日";

    return "$first〜$last（$days日間）";
  }
}

/// 「2026年11月16日（月）」の形(1日の日付の表示)。日本語以外は、その言語の書き方
String dateWithWeekday(DateTime date, [AppLanguage language = AppLanguage.ja]) {
  if (language != AppLanguage.ja) return AppDateFormat.ymdWeekday(date, language);

  const weekdays = ['月', '火', '水', '木', '金', '土', '日'];
  return "${date.year}年${date.month}月${date.day}日（${weekdays[date.weekday - 1]}）";
}
