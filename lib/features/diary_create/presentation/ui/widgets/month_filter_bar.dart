import 'package:flutter/material.dart';
import '../../../../../common/constants/app_sizes.dart';
import '../../../../../common/widgets/filter_chip_field.dart';
import '../../../domain/services/month_filter.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';
import 'package:auto_diary_ai/common/format/app_date_format.dart';

/// 年と月のセレクトボックス。一覧を絞り込むのに使う
/// 項目がないときは、何も表示しない
class MonthFilterBar extends StatelessWidget {
  const MonthFilterBar({
    super.key,
    required this.times,
    required this.value,
    required this.onChanged,
    this.chipStyle = false,
  });

  /// 一覧にある項目の日時(選択肢を決めるのに使う)
  final List<DateTime> times;
  final MonthFilter value;
  final ValueChanged<MonthFilter> onChanged;

  /// true のとき、丸い札の見た目にする(押すと、選択肢のメニューが開く)
  final bool chipStyle;

  @override
  Widget build(BuildContext context) {
    if (times.isEmpty) return const SizedBox.shrink();

    final years = MonthFilter.yearsOf(times);
    final months = value.year == null
        ? <int>[]
        : MonthFilter.monthsOf(times, value.year!);

    if (chipStyle) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.space16,
          AppSizes.space4,
          AppSizes.space16,
          AppSizes.space8,
        ),
        // 幅が足りない画面(小さい端末、文字を大きくした端末)では、次の行に折り返す
        child: Wrap(
          spacing: AppSizes.space8,
          runSpacing: AppSizes.space8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilterChipField<int>(
              key: const Key('filterYear'),
              label: context.l10n.xFilterYear,
              value: value.year,
              options: [
                (null, context.l10n.xFilterAll),
                for (final year in years) (year, AppDateFormat.year(year, context.language)),
              ],
              onChanged: (year) => onChanged(value.withYear(year)),
            ),
            FilterChipField<int>(
              key: Key('filterMonth-${value.year}'),
              label: context.l10n.xFilterMonth,
              value: value.month,
              options: [
                (null, context.l10n.xFilterAll),
                for (final month in months) (month, AppDateFormat.month(month, context.language)),
              ],
              // 年を選ぶまでは、月は選べない
              onChanged: value.year == null
                  ? null
                  : (month) => onChanged(value.withMonth(month)),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonFormField<int?>(
              key: const Key('filterYear'),
              initialValue: value.year,
              decoration: InputDecoration(
                labelText: context.l10n.xFilterYear,
                isDense: true,
                border: OutlineInputBorder(),
              ),
              items: [
                DropdownMenuItem(value: null, child: Text(context.l10n.xFilterAll)),
                for (final year in years)
                  DropdownMenuItem(value: year, child: Text(AppDateFormat.year(year, context.language))),
              ],
              onChanged: (year) => onChanged(value.withYear(year)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonFormField<int?>(
              key: Key('filterMonth-${value.year}'),
              initialValue: value.month,
              decoration: InputDecoration(
                labelText: context.l10n.xFilterMonth,
                isDense: true,
                border: OutlineInputBorder(),
              ),
              items: [
                DropdownMenuItem(value: null, child: Text(context.l10n.xFilterAll)),
                for (final month in months)
                  DropdownMenuItem(value: month, child: Text(AppDateFormat.month(month, context.language))),
              ],
              // 年を選ぶまでは、月は選べない
              onChanged: value.year == null
                  ? null
                  : (month) => onChanged(value.withMonth(month)),
            ),
          ),
        ],
      ),
    );
  }
}
