import '../../../../core/language/app_language.dart';
import '../../../ai/domain/entities/ai_message_request.dart';
import '../../../ai/domain/repositories/ai_repository.dart';
import '../../../diary/domain/entities/diary.dart';
import '../../../plan/domain/entities/plan_type.dart';
import '../../../plan/domain/entities/usage_info.dart';
import '../services/consult_message.dart';
import '../services/prompt_spec.dart';
import '../services/consult_reply_parser.dart';
import '../services/summary_text.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';

/// AIの返答と、この返答までの今月の使用量
class ConsultResult {
  const ConsultResult({required this.reply, this.usage});

  final ConsultReply reply;
  final UsageInfo? usage;
}

/// 「日記を1つにする」の書き方を、AIに相談する
class ConsultSummaryUseCase {
  final AiRepository _aiRepository;

  // AIに相談する言語(アプリの言語。送るたびに読む)
  final AppLanguage Function() _language;

  final ConsultReplyParser _parser = ConsultReplyParser();

  ConsultSummaryUseCase({
    required AiRepository aiRepository,
    AppLanguage Function()? language,
  }) : _aiRepository = aiRepository,
       _language = language ?? (() => AppLanguage.ja);

  /// 最初の相談。日記の全文を送る。返答には、これからの相談で使う材料メモが付く
  Future<ConsultResult> start({
    required List<Diary> diaries,
    PlanType plan = PlanType.free,
  }) async {
    final result = await _send(
      PromptSpec.consultFirst(diaries, language: _language()),
      plan,
    );

    // AIが材料メモを付けなかったときは、タイトルの一覧で代わりにする
    final brief = result.reply.brief ?? fallbackBrief(diaries, _language());

    return ConsultResult(
      reply: ConsultReply(
        text: result.reply.text,
        proposal: result.reply.proposal,
        brief: brief,
      ),
      usage: result.usage,
    );
  }

  /// 続けての相談。日記の全文は送らず、材料メモと会話だけを送る
  Future<ConsultResult> followUp({
    required String brief,
    required List<ConsultMessage> history,
    required String message,
    PlanType plan = PlanType.free,
  }) {
    return _send(
      PromptSpec.consultFollowUp(
        brief: brief,
        history: history,
        message: message,
        language: _language(),
      ),
      plan,
    );
  }

  Future<ConsultResult> _send(
    Map<String, Object?> prompt,
    PlanType plan,
  ) async {
    final reply = await _aiRepository.sendMessage(
      AiMessageRequest(plan: plan, prompt: prompt),
    );

    // 返答が空のときは、空の吹き出しを出さずに、失敗として扱う(画面から再送できる)
    if (reply.answer.trim().isEmpty) {
      throw StateError('AIの返答が空でした');
    }

    return ConsultResult(
      reply: _parser.parse(reply.answer),
      usage: reply.usage,
    );
  }

  /// 件数と、日付つきのタイトルの一覧([language]の言葉で。AIに送る材料メモ)
  static String fallbackBrief(
    List<Diary> diaries, [
    AppLanguage language = AppLanguage.ja,
  ]) {
    final sorted = SummaryText.sorted(diaries);
    final titles = sorted
        .map((e) => "${e.date.month}/${e.date.day} ${e.headline}")
        .join("\n");

    if (language != AppLanguage.ja) {
      return lookupAppLocalizations(language.locale)
          .csFallbackBrief(diaries.length, titles);
    }

    return "${diaries.length}件の日記。タイトルの一覧:\n$titles";
  }
}
