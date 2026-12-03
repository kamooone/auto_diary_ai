import 'package:flutter/material.dart';

/// 1行の文字。入りきらないときは、途切れさせずに、小さくする
///
/// 言語によって長くなる文言(上の見出し、ボタンの文字)に使う。
class FitText extends StatelessWidget {
  const FitText(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(text, style: style, maxLines: 1, softWrap: false),
    );
  }
}
