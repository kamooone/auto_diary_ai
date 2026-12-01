import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 位置情報の許可を、OSに尋ねてもらう前の、アプリの説明(目立つ開示)
///
/// バックグラウンドでも位置情報を取得すること、何のために使うのか、AIにどう扱うかを、
/// OSのダイアログの前に、利用者に伝える。同意するか、あとにするかを、選べる。
///
/// 「同意して続ける」を押したら true(このあと、OSのダイアログを出す)、「あとで」なら false
Future<bool> showLocationPermissionExplanation(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.locationPermTitle),
      content: Text(context.l10n.locationPermBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.permLater),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.permAgreeContinue),
        ),
      ],
    ),
  );

  return result == true;
}
