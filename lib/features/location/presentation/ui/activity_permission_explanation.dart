import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 身体活動の許可を、OSに尋ねてもらう前の、アプリの説明
///
/// OSの許可のダイアログは、文面をアプリから変えられず、「身体活動データへのアクセスを…」としか出ない。
/// 何のために使うのかが伝わるよう、その前に、アプリの説明を出す。
///
/// 「次へ」を押したら true(このあと、OSのダイアログを出す)、「あとで」なら false
Future<bool> showActivityPermissionExplanation(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.activityPermTitle),
      content: Text(context.l10n.activityPermBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.permLater),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.tutorialNext),
        ),
      ],
    ),
  );

  return result == true;
}
