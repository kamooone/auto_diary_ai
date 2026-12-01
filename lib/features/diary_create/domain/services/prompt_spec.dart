import '../../../../core/language/app_language.dart';
import '../../../diary/domain/entities/diary.dart';
import '../../../memo/domain/entities/memo.dart';
import '../../../memo/domain/services/memo_text.dart';
import '../entities/diary_style.dart';
import '../entities/summary_style.dart';
import 'consult_message.dart';
import 'summary_text.dart';

/// AIに渡す文章の、材料と設定(サーバーに送る内容)
///
/// 指示の文章と組み立ては、サーバー(server/ai_chat/diary_prompts.py)が持つ。
/// アプリは、行動履歴・Xの投稿・日記を文章にしたものと、設定(書き方・文字数の目安など)だけを渡す。
/// キーの名前は、サーバーと合わせてある(変えるときは、サーバーも直す)。
///
/// `language` は、AIに書いてもらう言語(アプリの言語)。サーバーは、その言語の指示文を使う。
/// 材料の文章(日付など)も、同じ言語の書き方で作る。
/// `lengthChars` は、日本語では文字数、英語では単語数の目安。
class PromptSpec {
  const PromptSpec._();

  /// ふつうのAI日記
  ///
  /// [timelineText]は行動履歴、[postsText]はXの投稿を、文章にしたもの。
  /// [memos]は、選んだひとことメモ(文章にして、`memosText`で送る)
  static Map<String, Object?> diary({
    required DiaryStyle style,
    required String customInstruction,
    required int lengthChars,
    required DateTime diaryDate,
    required DateTime startDate,
    required DateTime endDate,
    required String note,
    required String timelineText,
    required String postsText,
    List<Memo> memos = const [],
    List<DateTime> photoTimes = const [],
    AppLanguage language = AppLanguage.ja,
  }) {
    return {
      'kind': 'diary',
      'language': language.code,
      'style': style.name,
      'customInstruction': customInstruction,
      'lengthChars': lengthChars,
      'diaryDate': _ymd(diaryDate),
      'startDate': _ymd(startDate),
      'endDate': _ymd(endDate),
      'note': note,
      'timelineText': timelineText,
      'postsText': postsText,
      'memosText': MemoText.format(memos),
      // 写真の撮影日時(添付した順)。撮影した場所は、送らない
      if (photoTimes.isNotEmpty)
        'photoTimes': [for (final t in photoTimes) _ymdHm(t)],
    };
  }

  /// 日記を1つにする
  static Map<String, Object?> summary({
    required SummaryStyle style,
    required List<Diary> diaries,
    required String note,
    required String customInstruction,
    required int lengthChars,
    AppLanguage language = AppLanguage.ja,
  }) {
    return {
      'kind': 'summary',
      'language': language.code,
      'style': style.name,
      'customInstruction': customInstruction,
      'lengthChars': lengthChars,
      'note': note,
      'diaryCount': diaries.length,
      'diariesText': SummaryText.formatForAi(diaries, language: language),
      'diariesChars': SummaryText.length(diaries),
    };
  }

  /// 書き方の相談(最初。日記の全文を渡す)
  static Map<String, Object?> consultFirst(
    List<Diary> diaries, {
    AppLanguage language = AppLanguage.ja,
  }) {
    return {
      'kind': 'consult_first',
      'language': language.code,
      'diaryCount': diaries.length,
      'diariesText': SummaryText.format(diaries, language: language),
    };
  }

  /// 書き方の相談(続き。日記の全文は渡さず、材料メモと会話を渡す)
  static Map<String, Object?> consultFollowUp({
    required String brief,
    required List<ConsultMessage> history,
    required String message,
    AppLanguage language = AppLanguage.ja,
  }) {
    return {
      'kind': 'consult_follow_up',
      'language': language.code,
      'brief': brief,
      'history': [
        for (final e in history)
          {
            'fromUser': e.fromUser,
            'text': e.text,
            if (e.proposal != null) 'proposal': e.proposal,
          },
      ],
      'message': message,
    };
  }

  // 「2026-01-05 09:30」の形
  static String _ymdHm(DateTime d) {
    final hour = d.hour.toString().padLeft(2, '0');
    final minute = d.minute.toString().padLeft(2, '0');

    return "${_ymd(d)} $hour:$minute";
  }

  // 「2026-01-05」の形
  static String _ymd(DateTime d) {
    final month = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');

    return "${d.year.toString().padLeft(4, '0')}-$month-$day";
  }
}
