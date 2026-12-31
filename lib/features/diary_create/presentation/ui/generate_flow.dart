import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../ads/application/ads_provider.dart';
import '../../../ads/domain/ad_policy.dart';
import '../../../age_signal/application/age_signal_providers.dart';
import '../../../ai/application/providers/ai_model_provider.dart';
import '../../../ai/presentation/widgets/ai_send_consent_dialog.dart';
import '../../domain/services/token_estimator.dart';
import '../../../plan/application/providers/plan_provider.dart';
import 'widgets/token_shortage_dialog.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// AIに日記を書いてもらう前の確認(トークン不足の案内 → AIに送ることへの同意 → 広告の許可 → 広告)
///
/// 続けてよければtrueを返す。やめた場合や、広告を最後まで見なかった場合はfalse
Future<bool> confirmBeforeGenerate(
  BuildContext context,
  WidgetRef ref, {
  required int estimatedTokens,
}) async {
  // 18歳未満と分かった端末では、AIに送らない(画面の入口でも出さないが、念のため)
  if (!ref.read(aiAvailableProvider)) return false;

  if (!await _passShortage(context, ref, estimatedTokens)) return false;
  if (!context.mounted) return false;

  // 送る内容と送り先を伝えて、同意をもらう(同意しなければ、広告も出さずに終わる)
  if (!await confirmAiSend(context, ref)) return false;
  if (!context.mounted) return false;

  // 広告を見る必要があることを伝えて、許可をもらう
  final agreed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.gfAdTitle),
      content: Text([
        context.l10n.gfAdBody,
        // トークンを多く使いそうなときは、保存のあとの広告も、先に知らせる
        if (estimatedTokens > AdPolicy.heavyUseNoticeTokens)
          context.l10n.gfAdHeavyNote(formatTokens(AdPolicy.heavyUseTokens)),
      ].join('\n\n')),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.pointsCancelAction),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.gfWatchAd),
        ),
      ],
    ),
  );

  if (agreed != true || !context.mounted) return false;

  final allowed = await ref.read(adPolicyProvider).beforeGenerate();

  if (!context.mounted) return false;

  if (!allowed) {
    // 広告を最後まで見ないと、日記を書いてもらえない
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.gfAdIncomplete)));
    return false;
  }

  return true;
}

/// 今月の残りでは足りない見込みなら、知らせて、先へ進ませない
/// 足りていればtrueを返す。足りない場合は、必ずfalseを返す
/// (ポイント・トークンの画面を開く選択をしたときは、その画面へ進む)
Future<bool> _passShortage(
  BuildContext context,
  WidgetRef ref,
  int estimatedTokens,
) async {
  final usage = ref.read(usageProvider);
  if (usage == null || estimatedTokens <= usage.remainingTokens) return true;

  final choice = await showTokenShortageDialog(
    context,
    estimated: estimatedTokens,
    remaining: usage.remainingTokens,
    photoTokens: TokenEstimator.photoTokens(ref.read(aiModelProvider)),
  );
  if (!context.mounted) return false;

  if (choice == TokenShortageChoice.openPoints) {
    context.push(AppRoutes.points);
  }

  return false;
}

/// 書き方の相談を始める前の確認(日記の全文をAIに送るので、消費トークンの目安を知らせる)
///
/// 「相談する」を選んだら、インタースティシャル広告を出す(用意できないときは、そのまま始める)。
/// 始めてよければtrueを返す
Future<bool> confirmBeforeConsult(
  BuildContext context,
  WidgetRef ref, {
  required int estimatedTokens,
}) async {
  // 18歳未満と分かった端末では、AIに送らない(画面の入口でも出さないが、念のため)
  if (!ref.read(aiAvailableProvider)) return false;

  if (!await _passShortage(context, ref, estimatedTokens)) return false;
  if (!context.mounted) return false;

  // 送る内容と送り先を伝えて、同意をもらう
  if (!await confirmAiSend(context, ref)) return false;
  if (!context.mounted) return false;

  final usage = ref.read(usageProvider);
  final remaining = usage == null
      ? ""
      : context.l10n.gfRemaining(formatTokens(usage.remainingTokens));

  final agreed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.gfConsultTitle),
      content: Text(
        context.l10n.gfConsultBody(formatTokens(estimatedTokens), remaining),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.pointsCancelAction),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.gfConsult),
        ),
      ],
    ),
  );

  if (agreed != true || !context.mounted) return false;

  // 相談を始める直前に、広告を表示する
  await ref.read(adPolicyProvider).beforeConsult();

  return context.mounted;
}
