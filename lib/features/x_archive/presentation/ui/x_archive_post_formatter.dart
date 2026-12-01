import '../../domain/entities/x_archive_post.dart';
import 'dart:ui';
import 'package:auto_diary_ai/common/format/app_date_format.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';

/// 投稿の日時や種類を、画面に出す文字にする
class XArchivePostFormatter {
  const XArchivePostFormatter._();

  static AppLocalizations _ja() => lookupAppLocalizations(const Locale('ja'));

  /// 投稿の種類([l10n]を渡さなければ日本語)
  static String kindLabel(XArchivePost post, [AppLocalizations? l10n]) {
    final t = l10n ?? _ja();
    switch (post.kind) {
      case XArchivePostKind.post:
        return '';
      case XArchivePostKind.reply:
        final to = post.replyToScreenName;
        return to == null ? t.xReply : t.xReplyTo(to);
      case XArchivePostKind.retweet:
        return t.xRetweet;
      case XArchivePostKind.quote:
        return t.xQuote;
    }
  }

  /// 日本時間の日時
  static String date(DateTime utc) {
    final t = utc.add(const Duration(hours: 9));
    String two(int n) => n.toString().padLeft(2, '0');
    return '${t.year}/${two(t.month)}/${two(t.day)} ${two(t.hour)}:${two(t.minute)}';
  }

  /// 日本時間の時刻だけ(「08:58」の形)
  static String time(DateTime utc) {
    final t = utc.add(const Duration(hours: 9));
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}';
  }

  static const _weekdays = ['月', '火', '水', '木', '金', '土', '日'];

  /// 日本時間の日付と曜日(「2024年9月11日（水）」の形。ほかの言語は、その言語の書き方)
  static String dateWithWeekday(
    DateTime utc, [
    AppLanguage language = AppLanguage.ja,
  ]) {
    final t = utc.add(const Duration(hours: 9));
    if (language != AppLanguage.ja) {
      return AppDateFormat.ymdWeekday(DateTime(t.year, t.month, t.day), language);
    }
    return '${t.year}年${t.month}月${t.day}日（${_weekdays[t.weekday - 1]}）';
  }

  /// 種類・画像の枚数・動画の有無
  static List<String> notes(XArchivePost post, [AppLocalizations? l10n]) {
    final t = l10n ?? _ja();
    final kind = kindLabel(post, t);
    return [
      if (kind.isNotEmpty) kind,
      if (post.kind != XArchivePostKind.retweet &&
          post.imageFileNames.isNotEmpty)
        t.xImages(post.imageFileNames.length),
      if (post.hasVideo) t.xHasVideo,
    ];
  }
}
