import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../diary_create/domain/entities/photo.dart';
import '../../../diary_create/presentation/ui/widgets/photo_selection_card.dart';
import '../../../diary_create/presentation/ui/widgets/photo_viewer_page.dart';
import '../../application/providers/share_providers.dart';
import '../../domain/entities/shared_post.dart';
import '../formatters/shared_post_format.dart';
import 'shared_post_list_screen.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// Xの投稿の内容と日時を修正する画面
/// 修正または削除した場合は、trueを返して閉じる
class SharedPostEditScreen extends ConsumerStatefulWidget {
  const SharedPostEditScreen({super.key, required this.post});

  final SharedPost post;

  @override
  ConsumerState<SharedPostEditScreen> createState() =>
      _SharedPostEditScreenState();
}

class _SharedPostEditScreenState extends ConsumerState<SharedPostEditScreen> {
  late final _textController = TextEditingController(text: widget.post.text);
  late DateTime _receivedAt = widget.post.receivedAt;
  late List<String> _photoIds = widget.post.photoIds;

  bool _isSaving = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  List<Photo> get _photos => [
        for (final id in _photoIds) Photo(id: id, createdAt: _receivedAt),
      ];

  // 本文、日時、写真を変えているか
  bool get _isChanged =>
      _textController.text != widget.post.text ||
      _receivedAt != widget.post.receivedAt ||
      !listEquals(_photoIds, widget.post.photoIds);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.shareEditTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: context.l10n.commonDelete,
            onPressed: _isSaving ? null : _delete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _textController,
            decoration: InputDecoration(
              labelText: context.l10n.sharePostContent,
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            keyboardType: TextInputType.multiline,
            minLines: 6,
            maxLines: null,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(context.l10n.shareDate),
                  subtitle: Text(SharedPostFormat.date(_receivedAt, context.language)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _pickDate,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: Text(context.l10n.shareTime),
                  subtitle: Text(SharedPostFormat.time(_receivedAt)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _pickTime,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PhotoSelectionCard(
            photos: _photos,
            // 写真を選ぶ画面を開いたときの目安は、投稿の少し前から後まで
            from: _receivedAt.subtract(const Duration(hours: 24)),
            to: _receivedAt.add(const Duration(hours: 1)),
            onChanged: (selected) => setState(
              () => _photoIds = [for (final p in selected) p.id],
            ),
            onPhotoTap: (i) => showPhotoViewer(context, _photos, initialIndex: i),
          ),
          const SizedBox(height: 12),
          // URLは変更できない
          Text("URL", style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 2),
          SelectableText(widget.post.url),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: ElevatedButton.icon(
            onPressed: _isChanged && !_isSaving ? _save : null,
            icon: const Icon(Icons.save),
            label: Text(context.l10n.commonSaveAction),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      context: context,
      initialDate: _receivedAt,
      firstDate: DateTime(2000),
      // 未来の日付は選べない
      lastDate: DateTime(now.year, now.month, now.day),
    );

    if (picked == null) return;

    setState(() {
      _receivedAt = SharedPostFormat.combine(
        picked,
        TimeOfDay.fromDateTime(_receivedAt),
      );
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_receivedAt),
    );

    if (picked == null) return;

    setState(() {
      _receivedAt = SharedPostFormat.combine(_receivedAt, picked);
    });
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final l10n = context.l10n;

    if (_receivedAt.isAfter(DateTime.now())) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.shareNoFuture)),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      await ref.read(updateSharedPostUseCaseProvider).execute(
            widget.post,
            text: _textController.text,
            receivedAt: _receivedAt,
            photoIds: _photoIds,
          );

      navigator.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.commonCouldNotSave)),
      );
    }
  }

  Future<void> _delete() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final l10n = context.l10n;

    final confirmed = await confirmDeleteSharedPost(context, widget.post);
    if (!confirmed) return;

    setState(() => _isSaving = true);

    try {
      await ref.read(deleteSharedPostUseCaseProvider).execute(widget.post);
      navigator.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.commonCouldNotDelete)),
      );
    }
  }
}
