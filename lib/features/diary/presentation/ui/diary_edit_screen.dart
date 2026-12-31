import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../diary_create/domain/entities/photo.dart';
import '../../../diary_create/presentation/ui/widgets/photo_selection_card.dart';
import '../../../diary_create/presentation/ui/widgets/photo_viewer_page.dart';
import '../../application/providers/diary_providers.dart';
import '../../domain/entities/diary.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';
import 'package:auto_diary_ai/common/format/app_date_format.dart';

/// 保存した日記のタイトル・本文・写真を編集する画面
class DiaryEditScreen extends ConsumerStatefulWidget {
  const DiaryEditScreen({super.key, required this.diary});

  final Diary diary;

  @override
  ConsumerState<DiaryEditScreen> createState() => _DiaryEditScreenState();
}

class _DiaryEditScreenState extends ConsumerState<DiaryEditScreen> {
  late final _titleController = TextEditingController(text: widget.diary.title);
  late final _contentController =
      TextEditingController(text: widget.diary.content);

  // 日記に添えた写真
  late List<Photo> _photos = [
    for (final id in widget.diary.photoIds)
      Photo(id: id, createdAt: widget.diary.date),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final l10n = context.l10n;
    final diary = widget.diary;

    try {
      // 日付や、AIが書いた日記かどうかは変えない
      await ref.read(saveDiaryUseCaseProvider).execute(
        Diary(
          id: diary.id,
          date: diary.date,
          title: _titleController.text.trim(),
          content: _contentController.text.trim(),
          isAiGenerated: diary.isAiGenerated,
          photoIds: [for (final photo in _photos) photo.id],
          createdAt: diary.createdAt,
        ),
      );
    } catch (e) {
      debugPrint(e.toString());

      messenger.showSnackBar(
        SnackBar(content: Text(l10n.commonSaveFailed)),
      );
      return;
    }

    messenger.showSnackBar(
      SnackBar(content: Text(l10n.diaryUpdated)),
    );
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final date = widget.diary.date;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.diaryEditTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            context.l10n.diaryOfDate(AppDateFormat.ymd(date, context.language)),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: context.l10n.diaryTitleLabel,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _contentController,
            decoration: InputDecoration(
              labelText: context.l10n.diaryBodyLabel,
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            keyboardType: TextInputType.multiline,
            minLines: 8,
            maxLines: null,
          ),
          const SizedBox(height: 12),

          // 写真は、撮影日に関係なく選び直せる
          PhotoSelectionCard(
            photos: _photos,
            onChanged: (photos) {
              setState(() => _photos = photos);
            },
            onPhotoTap: (i) =>
                showPhotoViewer(context, _photos, initialIndex: i),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          // 本文が空の日記は保存できない
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _contentController,
            builder: (context, value, child) {
              return ElevatedButton.icon(
                onPressed: value.text.trim().isEmpty ? null : _save,
                icon: const Icon(Icons.save),
                label: Text(context.l10n.diarySaveChanges),
              );
            },
          ),
        ),
      ),
    );
  }
}
