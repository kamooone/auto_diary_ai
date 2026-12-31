import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../diary_create/domain/entities/photo.dart';
import '../../../diary_create/presentation/ui/widgets/photo_strip.dart';
import '../../../diary_create/presentation/ui/widgets/photo_viewer_page.dart';
import '../../application/providers/diary_providers.dart';
import '../../domain/entities/diary.dart';
import 'diary_edit_screen.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';
import 'package:auto_diary_ai/common/format/app_date_format.dart';

/// 保存した日記を表示する画面
class DiaryDetailScreen extends ConsumerWidget {
  const DiaryDetailScreen({super.key, required Diary diary})
    : initialDiary = diary;

  /// 一覧から開いた時点の日記
  final Diary initialDiary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 編集した内容がすぐ反映されるよう、保存されている最新の日記を表示する
    final diary =
        ref
            .watch(diariesProvider)
            .valueOrNull
            ?.where((e) => e.id == initialDiary.id)
            .firstOrNull ??
        initialDiary;

    final date = diary.date;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppDateFormat.ymd(date, context.language)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: context.l10n.commonEdit,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => DiaryEditScreen(diary: diary),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: context.l10n.commonDelete,
            onPressed: () => _confirmDelete(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (diary.title.trim().isNotEmpty) ...[
            Text(diary.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
          ],
          Text(
            diary.isAiGenerated ? context.l10n.diaryWrittenByAi : context.l10n.diaryWrittenByMe,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          if (diary.photoIds.isNotEmpty) ...[
            // 写真をタップすると、全画面で見られる(めくる・拡大)
            Builder(
              builder: (context) {
                final photos = [
                  for (final id in diary.photoIds)
                    Photo(id: id, createdAt: diary.date),
                ];
                return PhotoStrip(
                  photos: photos,
                  size: 96,
                  radius: 8,
                  onTap: (i) => showPhotoViewer(context, photos, initialIndex: i),
                );
              },
            ),
            const SizedBox(height: 12),
          ],
          SelectableText(diary.content),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final id = initialDiary.id;
    if (id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          scrollable: true,
          title: Text(context.l10n.diaryDeleteTitle),
          content: Text(context.l10n.diaryDeleteMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.commonCancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.commonDelete),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    await ref.read(deleteDiaryUseCaseProvider).execute(id);

    if (!context.mounted) return;
    Navigator.of(context).pop();
  }
}
