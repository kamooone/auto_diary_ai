import 'package:flutter/widgets.dart';

import '../../../../../common/extensions/build_context_ext.dart';
import '../../../domain/entities/diary_style.dart';
import '../../../domain/entities/summary_style.dart';

/// 書き方の名前と説明(画面の言語)
String diaryStyleLabel(BuildContext context, DiaryStyle style) => switch (style) {
  DiaryStyle.diary => context.l10n.styleDiary,
  DiaryStyle.blog => context.l10n.styleBlog,
  DiaryStyle.record => context.l10n.styleRecord,
  DiaryStyle.bullets => context.l10n.styleBullets,
  DiaryStyle.custom => context.l10n.styleCustom,
};

String diaryStyleDescription(BuildContext context, DiaryStyle style) =>
    switch (style) {
      DiaryStyle.diary => context.l10n.styleDiaryDesc,
      DiaryStyle.blog => context.l10n.styleBlogDesc,
      DiaryStyle.record => context.l10n.styleRecordDesc,
      DiaryStyle.bullets => context.l10n.styleBulletsDesc,
      DiaryStyle.custom => context.l10n.styleCustomDesc,
    };

String summaryStyleLabel(BuildContext context, SummaryStyle style) =>
    switch (style) {
      SummaryStyle.chronicle => context.l10n.summaryChronicle,
      SummaryStyle.list => context.l10n.summaryList,
      SummaryStyle.brief => context.l10n.summaryBrief,
      SummaryStyle.reading => context.l10n.summaryReading,
      SummaryStyle.custom => context.l10n.styleCustom,
    };

String summaryStyleDescription(BuildContext context, SummaryStyle style) =>
    switch (style) {
      SummaryStyle.chronicle => context.l10n.summaryChronicleDesc,
      SummaryStyle.list => context.l10n.summaryListDesc,
      SummaryStyle.brief => context.l10n.summaryBriefDesc,
      SummaryStyle.reading => context.l10n.summaryReadingDesc,
      SummaryStyle.custom => context.l10n.styleCustomDesc,
    };
