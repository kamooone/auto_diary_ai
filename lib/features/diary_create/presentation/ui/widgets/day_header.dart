import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';
import 'package:auto_diary_ai/common/format/app_date_format.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';

/// 選択画面の、日付ごとの見出し
/// 「この日をすべて選択」で、その日の項目をまとめて選択・解除できる
/// ([onToggle]がnullなら、日付だけを表示する)
class DayHeader extends StatelessWidget {
  const DayHeader({
    super.key,
    required this.date,
    required this.selectedCount,
    required this.totalCount,
    this.onToggle,
  });

  final DateTime date;

  /// その日の項目のうち、選択している数と、全体の数
  final int selectedCount;
  final int totalCount;

  final VoidCallback? onToggle;

  static const _weekdays = ['月', '火', '水', '木', '金', '土', '日'];

  /// 「2026年1月1日（木）」の形(日本語以外は、その言語の書き方)
  static String dateText(DateTime date, [AppLanguage language = AppLanguage.ja]) {
    if (language != AppLanguage.ja) return AppDateFormat.ymdWeekday(date, language);

    return "${date.year}年${date.month}月${date.day}日"
        "（${_weekdays[date.weekday - 1]}）";
  }

  @override
  Widget build(BuildContext context) {
    final isAllSelected = totalCount > 0 && selectedCount == totalCount;

    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      padding: EdgeInsets.only(
        left: 16,
        right: onToggle == null ? 16 : 4,
        top: onToggle == null ? 8 : 0,
        bottom: onToggle == null ? 8 : 0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              onToggle == null
                  ? dateText(date, context.language)
                  : "${dateText(date, context.language)}  $selectedCount/$totalCount",
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          if (onToggle != null)
            TextButton(
              onPressed: onToggle,
              child: Text(isAllSelected ? context.l10n.selDeselectDay : context.l10n.selSelectDay),
            ),
        ],
      ),
    );
  }
}
