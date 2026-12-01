import 'package:flutter/material.dart';

import '../../../../common/extensions/build_context_ext.dart';
import '../../../../core/widgets/step_guide.dart';

/// Xの投稿を、このアプリに共有して保存するまでの流れ(「Xの投稿一覧」の画面の右上から開く)
class XShareGuidePage extends StatelessWidget {
  const XShareGuidePage({super.key});

  /// 端末の共有先の一覧に出る、このアプリの名前(AndroidManifest.xml の android:label)
  static const osAppName = 'あなたの軌跡';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StepGuidePage(
      title: l10n.shareHowTo,
      intro: l10n.shareGuideIntro,
      steps: [
        GuideStep(title: l10n.shareGuide1Title, body: l10n.shareGuide1Body),
        GuideStep(
          title: l10n.shareGuide2Title,
          body: l10n.shareGuide2Body,
          // Xのアプリの共有ボタン(3つの点がつながった形)
          icon: Icons.share,
        ),
        GuideStep(
          title: l10n.shareGuide3Title,
          body: l10n.shareGuide3Body(osAppName),
        ),
        GuideStep(title: l10n.shareGuide4Title, body: l10n.shareGuide4Body),
        GuideStep(title: l10n.shareGuide5Title, body: l10n.shareGuide5Body),
        GuideStep(title: l10n.shareGuide6Title, body: l10n.shareGuide6Body),
      ],
    );
  }
}
