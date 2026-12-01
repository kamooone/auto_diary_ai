import 'package:flutter/material.dart';

import '../../../../common/extensions/build_context_ext.dart';
import '../../../../core/widgets/step_guide.dart';

/// ポイントを貯めて、トークンに交換し、このアプリで使うまでの流れ
/// (「ポイント・ゲーム」の画面の右上から開く)
class PointsGuidePage extends StatelessWidget {
  const PointsGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StepGuidePage(
      title: l10n.pointsHowTo,
      intro: l10n.guideIntro,
      steps: [
        GuideStep(title: l10n.guideStep1Title, body: l10n.guideStep1Body),
        GuideStep(title: l10n.guideStep2Title, body: l10n.guideStep2Body),
        GuideStep(title: l10n.guideStep3Title, body: l10n.guideStep3Body),
        GuideStep(title: l10n.guideStep4Title, body: l10n.guideStep4Body),
        GuideStep(title: l10n.guideStep5Title, body: l10n.guideStep5Body),
        GuideStep(title: l10n.guideStep6Title, body: l10n.guideStep6Body),
      ],
    );
  }
}
