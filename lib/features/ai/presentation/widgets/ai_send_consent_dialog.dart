import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_diary_ai/common/constants/app_colors.dart';
import 'package:auto_diary_ai/common/constants/app_sizes.dart';
import '../../../privacy/presentation/ui/privacy_policy_page.dart';
import '../../application/providers/ai_model_provider.dart';
import '../../application/providers/ai_send_consent_provider.dart';
import '../../domain/entities/ai_model.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// AIのサービスに送る前に、送る内容と送り先を伝えて、同意をもらう
///
/// 同意したら true、同意しなかったら false(何も送らない)。
/// 「次回以降は表示しない」を選んだあとは、画面を出さずに true を返す(設定で、また出すようにできる)
Future<bool> confirmAiSend(BuildContext context, WidgetRef ref) async {
  if (!ref.read(aiSendConfirmProvider)) return true;

  final choice = await showAiSendConsentDialog(context, ref.read(aiModelProvider));

  switch (choice) {
    case AiSendChoice.agreeAlways:
      // 選んだ内容はすぐに反映される(端末への保存の終わりは、待たない)
      unawaited(ref.read(aiSendConfirmProvider.notifier).set(false));
      return true;
    case AiSendChoice.agree:
      return true;
    case AiSendChoice.decline:
    case null:
      return false;
  }
}

/// 確認の画面で選んだもの(画面の外を押して閉じたときは null)
enum AiSendChoice { agree, agreeAlways, decline }

/// 確認の画面を出す([model]は、今回の送り先として出す)
Future<AiSendChoice?> showAiSendConsentDialog(BuildContext context, AiModel model) {
  return showDialog<AiSendChoice>(
    context: context,
    builder: (context) => _AiSendConsentDialog(model: model),
  );
}

/// 送り先の会社とAIの名前(例: Google(Gemini))
String aiRecipient(BuildContext context, AiModel model) => switch (model) {
  AiModel.gemini => context.l10n.aiRecipientGemini,
  AiModel.gpt => context.l10n.aiRecipientGpt,
};

class _AiSendConsentDialog extends StatelessWidget {
  const _AiSendConsentDialog({required this.model});

  /// 今選んでいるAI(今回の送り先として、目立たせて出す)
  final AiModel model;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(context.l10n.aiConsentTitle),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.aiConsentBody,
            style: const TextStyle(fontSize: 14, height: 1.7, color: AppColors.text),
          ),
          const SizedBox(height: AppSizes.space12),
          Text(
            context.l10n.aiConsentRecipient(aiRecipient(context, model)),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          // タップすると、プライバシーポリシーの画面を開く
          InkWell(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const PrivacyPolicyPage()),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.space12),
              child: Text(
                context.l10n.aiSeePrivacyPolicy,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.space8),
          // 3つのボタンは縦に並べ、文が長い言語や狭い画面では、文字を小さくせずに折り返す
          _ChoiceButton(
            label: context.l10n.aiConsentAgree,
            primary: true,
            onPressed: () => Navigator.of(context).pop(AiSendChoice.agree),
          ),
          const SizedBox(height: AppSizes.space8),
          _ChoiceButton(
            label: context.l10n.aiConsentAgreeAlways,
            onPressed: () => Navigator.of(context).pop(AiSendChoice.agreeAlways),
          ),
          const SizedBox(height: AppSizes.space8),
          TextButton(
            onPressed: () => Navigator.of(context).pop(AiSendChoice.decline),
            child: Text(context.l10n.aiConsentDecline),
          ),
        ],
      ),
    );
  }
}

/// 確認の画面のボタン(見た目は PrimaryButton・SecondaryButton と同じ。長い文は、2行に折り返す)
class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.onPressed,
    this.primary = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: primary ? AppColors.orangeDark : AppColors.white,
      shape: primary
          ? const StadiumBorder()
          : const StadiumBorder(side: BorderSide(color: AppColors.line)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.space16,
              vertical: AppSizes.space8,
            ),
            child: Center(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: primary ? AppColors.white : AppColors.navyDark,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// AIに送るボタンの下に出す、送り先の一言(確認の画面を省いた人にも、送り先が見えるように)
class AiSendNotice extends ConsumerWidget {
  const AiSendNotice({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final model = ref.watch(aiModelProvider);
    return Padding(
      padding: const EdgeInsets.only(top: AppSizes.space8),
      child: Text(
        context.l10n.aiSendNotice(aiRecipient(context, model)),
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, color: AppColors.textSub),
      ),
    );
  }
}
