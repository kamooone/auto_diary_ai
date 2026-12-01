import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// トークンが足りないときの、ユーザーの選択(足りないときは、AIに送れない)
enum TokenShortageChoice { cancel, openPoints }

/// 日記を書いてもらう前に、今月の残りでは足りない見込みであることを知らせる。
/// 見込みが残りを超えるときは、送らせない。来月1日に毎月の枠が戻るまで待つか、
/// ゲームでポイントを貯めてトークンに交換するよう伝える
Future<TokenShortageChoice> showTokenShortageDialog(
  BuildContext context, {
  required int estimated,
  required int remaining,
  required int photoTokens,
}) async {
  final choice = await showDialog<TokenShortageChoice>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.tsTitle),
      content: Text(
        context.l10n.tsBody(
          formatTokens(estimated),
          formatTokens(remaining),
          formatTokens(photoTokens),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(TokenShortageChoice.cancel),
          child: Text(context.l10n.pointsCancelAction),
        ),
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(TokenShortageChoice.openPoints),
          child: Text(context.l10n.usageSeePoints),
        ),
      ],
    ),
  );

  return choice ?? TokenShortageChoice.cancel;
}

/// 3桁ごとにカンマで区切る
String formatTokens(int value) {
  return value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
}
