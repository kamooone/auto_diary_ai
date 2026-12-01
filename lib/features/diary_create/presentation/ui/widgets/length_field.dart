import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../common/widgets/app_text_field.dart';
import '../../../domain/entities/diary_length.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 文字数の目安(任意)を、数字で入力する欄
class LengthField extends StatefulWidget {
  const LengthField({
    super.key,
    required this.initialChars,
    required this.onChanged,
    this.hintExample = 800,
  });

  /// ヒントに出す、文字数の例(「例：400」)
  final int hintExample;

  /// 最初に表示する文字数(指定しないときは0)
  final int initialChars;

  /// 入力のたびに、文字数(指定しない・数字でないときは0)を渡す
  final ValueChanged<int> onChanged;

  @override
  State<LengthField> createState() => _LengthFieldState();
}

class _LengthFieldState extends State<LengthField> {
  late final _controller = TextEditingController(
    text: widget.initialChars > 0 ? '${widget.initialChars}' : '',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: _controller,
      label: context.l10n.lengthLabel,
      // 単語数で数える言語は、例の数も単語数にする(文字数のおよそ2.5分の1、50単位)
      hintText: context.l10n.lengthHint(
        context.language.countsChars
            ? widget.hintExample
            : (widget.hintExample / 2.5 / 50).round() * 50,
      ),
      helperText: context.l10n.lengthHelper,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(DiaryLength.maxDigits),
      ],
      onChanged: (text) {
        setState(() {});
        widget.onChanged(DiaryLength.parse(text));
      },
    );
  }
}
