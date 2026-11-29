import 'package:flutter/material.dart';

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
      title: const Text("行動履歴を記録しますか？"),
      content: const Text(
        "オンにすると、滞在した場所や移動の記録(行動履歴)を、端末の中に保存します。"
        "アプリを閉じていても、記録を続けます(許可で「アプリの使用時のみ」を選んだとき)。\n\n"
        "記録中は、通知に「位置情報を記録しています」と表示します。"
        "設定の「行動履歴を記録する」で、いつでもオフにできます。\n\n"
        "「あとで」を選んだときは、記録しません。設定から、いつでもオンにできます。",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text("あとで"),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text("記録をオンにする"),
        ),
      ],
    ),
  );

  return result == true;
}
