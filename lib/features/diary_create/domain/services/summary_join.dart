import '../../../diary/domain/entities/diary.dart';
import 'summary_text.dart';
import 'package:auto_diary_ai/common/format/app_date_format.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';

/// 「日記を連結させる」。AIを使わずに、選んだ日記を日付順にそのままつなげる
class SummaryJoin {
  const SummaryJoin._();

  /// 日付・タイトル・本文を、日付の古い順に並べた本文(日付は[language]の書き方)
  static String content(
    List<Diary> diaries, [
    AppLanguage language = AppLanguage.ja,
  ]) => SummaryText.format(diaries, language: language);

  /// 期間から付けるタイトル(例: 「2026年1月の日記」「2025年12月〜2026年1月の日記」)
  ///
  /// [language]が日本語以外のときは、その言語の書き方
  static String title(
    List<Diary> diaries, [
    AppLanguage language = AppLanguage.ja,
  ]) {
    if (language != AppLanguage.ja) return _titleIn(diaries, language);

    if (diaries.isEmpty) return "日記";

    final sorted = SummaryText.sorted(diaries);
    final first = sorted.first.date;
    final last = sorted.last.date;

    if (first.year == last.year && first.month == last.month) {
      return "${first.year}年${first.month}月の日記";
    }
    if (first.year == last.year) {
      return "${first.year}年${first.month}月〜${last.month}月の日記";
    }
    return "${first.year}年${first.month}月〜${last.year}年${last.month}月の日記";
  }

  static String _titleIn(List<Diary> diaries, AppLanguage language) {
    final l10n = lookupAppLocalizations(language.locale);
    if (diaries.isEmpty) return l10n.joinDiary;

    final sorted = SummaryText.sorted(diaries);
    final first = AppDateFormat.ym(sorted.first.date, language);
    final last = AppDateFormat.ym(sorted.last.date, language);

    return first == last ? l10n.joinMonth(first) : l10n.joinRange(first, last);
  }
}
