import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 行動履歴の記録を、オンにするかどうかの確認(位置情報の許可とは、別の確認)
///
/// 位置情報の許可のあと、記録を始めてよいかを、利用者に尋ねる。
/// 「記録をオンにする」を押したら true、「あとで」なら false
Future<bool> showRecordingStartConfirmation(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.recordStartTitle),
      content: Text(context.l10n.recordStartBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.permLater),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.recordTurnOn),
        ),
      ],
    ),
  );

  return result == true;
}
