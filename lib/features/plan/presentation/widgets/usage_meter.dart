import 'package:flutter/material.dart';
import '../../domain/entities/usage_info.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';
import 'package:auto_diary_ai/common/format/app_date_format.dart';

/// 今月のAIの使用量を示す
class UsageMeter extends StatelessWidget {
  /// サーバーから取得できていない場合はnull
  final UsageInfo? usage;

  const UsageMeter({super.key, required this.usage});

  @override
  Widget build(BuildContext context) {
    final usage = this.usage;
    final theme = Theme.of(context);

    if (usage == null) {
      return Text(
        context.l10n.usageNotLoaded,
        style: theme.textTheme.bodySmall,
      );
    }

    final percent = (usage.ratio * 100).floor();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(context.l10n.usageThisMonth)),
            Text(
              "$percent%",
              style: theme.textTheme.titleSmall?.copyWith(
                color: usage.isExceeded ? theme.colorScheme.error : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: usage.ratio,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
          color: usage.isExceeded ? theme.colorScheme.error : null,
        ),
        const SizedBox(height: 4),
        Text(
          [
            context.l10n.usageTokens(_number(usage.usedTokens), _number(usage.limitTokens)),
            if (usage.resetsAt != null)
              context.l10n.usageResetsOn(AppDateFormat.md(usage.resetsAt!.toLocal(), context.language)),
          ].join("・"),
          style: theme.textTheme.bodySmall,
        ),
        // ポイントで交換したトークンの残り。毎月の枠を使い切ったあとに使われる
        if (usage.tokenBalance > 0) ...[
          Text(
            context.l10n.usageExchangedTokens(_number(usage.tokenBalance)),
            style: theme.textTheme.bodySmall,
          ),
          Text(
            context.l10n.usageExchangedTokensNote,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ],
    );
  }

  // 3桁ごとにカンマで区切る
  static String _number(int value) {
    return value.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (_) => ',',
        );
  }
}
