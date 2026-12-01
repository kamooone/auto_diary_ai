import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../diary_create/application/providers/diary_usecase_providers.dart';
import '../../../diary_create/domain/entities/photo.dart';
import '../../../diary_create/presentation/ui/widgets/photo_selection_card.dart';
import '../../../diary_create/presentation/ui/widgets/photo_viewer_page.dart';
import '../../application/providers/x_archive_providers.dart';
import '../../application/services/x_archive_photo_loader.dart';
import '../../domain/entities/x_archive_post.dart';
import '../../domain/services/x_archive_photo_matcher.dart';
import 'x_archive_post_edit_page.dart';
import 'x_archive_post_formatter.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 取り込んだ投稿の全文と、結びつけた写真を見る・変える画面
class XArchivePostDetailPage extends ConsumerStatefulWidget {
  const XArchivePostDetailPage({super.key, required this.post});

  final XArchivePost post;

  @override
  ConsumerState<XArchivePostDetailPage> createState() =>
      _XArchivePostDetailPageState();
}

class _XArchivePostDetailPageState
    extends ConsumerState<XArchivePostDetailPage> {
  late XArchivePost _post = widget.post;
  List<Photo>? _photos;

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    final photos = await loadXArchivePhotos(
      _post,
      ref.read(photoRepositoryProvider),
    );
    if (!mounted) return;
    setState(() => _photos = photos);
  }

  Future<void> _save(List<String>? ids) async {
    final repo = ref.read(xArchiveRepositoryProvider);
    await repo.updatePhotoIds(_post.tweetId, ids);
    final updated = await repo.find(_post.tweetId);
    if (!mounted || updated == null) return;
    setState(() {
      _post = updated;
      _photos = null;
    });
    await _loadPhotos();
  }

  Future<void> _edit() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => XArchivePostEditPage(post: _post)),
    );
    if (saved != true || !mounted) return;
    final updated = await ref
        .read(xArchiveRepositoryProvider)
        .find(_post.tweetId);
    if (!mounted || updated == null) return;
    setState(() => _post = updated);
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(context.l10n.xDeletePostTitle),
        content: Text(context.l10n.xDeletePostBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.pointsCancelAction),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.commonDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final navigator = Navigator.of(context);
    await ref.read(xArchiveRepositoryProvider).delete(_post.tweetId);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final range = const XArchivePhotoMatcher().window(_post.createdAt);
    final photos = _photos;
    final notes = XArchivePostFormatter.notes(_post, context.l10n);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.xPost),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: context.l10n.commonEdit,
            onPressed: _edit,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: context.l10n.commonDelete,
            onPressed: _delete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            [
              XArchivePostFormatter.date(_post.createdAt),
              ...notes,
            ].join('  ・  '),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          SelectableText(_post.text.isEmpty ? context.l10n.xNoText : _post.text),
          const SizedBox(height: 16),
          if (_post.kind == XArchivePostKind.retweet)
            const SizedBox.shrink()
          else if (photos == null)
            const Center(child: CircularProgressIndicator())
          else ...[
            PhotoSelectionCard(
              photos: photos,
              from: range.from,
              to: range.to,
              onChanged: (selected) => _save([for (final p in selected) p.id]),
              onPhotoTap: (i) =>
                  showPhotoViewer(context, photos, initialIndex: i),
            ),
            const SizedBox(height: 8),
            Text(
              _post.photoIds == null
                  ? context.l10n.xPhotoCandidates
                  : context.l10n.xPhotosChosen,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (_post.photoIds != null)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => _save(null),
                  child: Text(context.l10n.xResetPhotos),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
