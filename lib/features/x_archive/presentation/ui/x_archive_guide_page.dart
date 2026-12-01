import 'package:flutter/material.dart';

import '../../../../common/extensions/build_context_ext.dart';
import '../../../../core/widgets/step_guide.dart';

/// Xのアーカイブを取り込むまでの流れ(「Xのアーカイブを取り込む」の画面の右上から開く)
class XArchiveGuidePage extends StatelessWidget {
  const XArchiveGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StepGuidePage(
      title: l10n.xGuideTitle,
      intro: l10n.xGuideIntro,
      steps: [
        GuideStep(title: l10n.xGuide1Title, body: l10n.xGuide1Body),
        GuideStep(title: l10n.xGuide2Title, body: l10n.xGuide2Body),
        GuideStep(title: l10n.xGuide3Title, body: l10n.xGuide3Body),
        GuideStep(title: l10n.xGuide4Title, body: l10n.xGuide4Body),
        GuideStep(title: l10n.xGuide5Title, body: l10n.xGuide5Body),
        GuideStep(title: l10n.xGuide6Title, body: l10n.xGuide6Body),
      ],
      note: l10n.xGuideNote,
    );
  }
}
