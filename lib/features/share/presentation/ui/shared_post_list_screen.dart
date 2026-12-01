import 'package:flutter/material.dart';
import '../../../ads/presentation/banner_ad_view.dart';
import '../../../tutorial/application/tutorial_providers.dart';
import '../../../tutorial/presentation/help_icon_tutorial.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/widgets/app_card.dart';
import '../../../../common/widgets/icon_action_button.dart';
import '../../../diary_create/domain/entities/photo.dart';
import '../../../diary_create/domain/services/day_grouper.dart';
import '../../../diary_create/domain/services/month_filter.dart';
import '../../../diary_create/presentation/ui/widgets/month_filter_bar.dart';
import '../../../diary_create/presentation/ui/widgets/photo_strip.dart';
import '../../../diary_create/presentation/ui/widgets/photo_viewer_page.dart';
import '../../application/providers/share_providers.dart';
import '../../domain/entities/shared_post.dart';
import '../formatters/shared_post_format.dart';
import 'shared_post_edit_screen.dart';
import 'x_share_guide_page.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 保存したXの投稿の一覧(設定画面から開く)
/// 投稿の削除、内容の修正、日時の変更ができる
class SharedPostListScreen extends ConsumerStatefulWidget {
  const SharedPostListScreen({super.key});

  @override
  ConsumerState<SharedPostListScreen> createState() =>
      _SharedPostListScreenState();
}

class _SharedPostListScreenState extends ConsumerState<SharedPostListScreen> {
  // チュートリアルで明るくする「?」アイコン
  final _helpKey = GlobalKey();

  // この画面のチュートリアルの印(見たかどうかを覚えるときの名前)
  static const _tutorialId = 'shared_posts';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showHelpIconTutorialOnce(
        context,
        store: ref.read(tutorialSeenStoreProvider),
        tutorialId: _tutorialId,
        screenTitle: context.l10n.settingsXPostList,
        screenBody: context.l10n.shareListTutorialBody,
        helpKey: _helpKey,
        helpBody: context.l10n.shareListTutorialHelp,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final posts = ref.watch(allSharedPostsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.settingsXPostList),
        actions: [
          // 投稿が1件もないときも、保存のしかたを確認できるようにする
          IconButton(
            key: _helpKey,
            tooltip: context.l10n.shareHowTo,
            icon: const Icon(Icons.help_outline),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const XShareGuidePage()),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const SafeArea(child: BannerAdView(band: true)),
      body: posts.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(context.l10n.shareLoadFailed)),
        data: (posts) {
          if (posts.isEmpty) {
            return Center(child: Text(context.l10n.shareEmpty));
          }

          return _PostList(posts: posts);
        },
      ),
    );
  }
}

class _PostList extends ConsumerStatefulWidget {
  const _PostList({required this.posts});

  final List<SharedPost> posts;

  @override
  ConsumerState<_PostList> createState() => _PostListState();
}

class _PostListState extends ConsumerState<_PostList> {
  // 年と月による絞り込み
  var _filter = MonthFilter.none;

  @override
  Widget build(BuildContext context) {
    // 削除などで、選んでいた月の投稿がなくなったときは、絞り込みを外す
    final times = widget.posts.map((e) => e.receivedAt).toList();
    final filter = times.any(_filter.matches) ? _filter : MonthFilter.none;
    final visible = widget.posts.where((e) => filter.matches(e.receivedAt));

    // 日付の新しい順に、見出しと投稿を1列に並べる
    final rows = <Object>[
      for (final day in groupByDay<SharedPost>(
        visible.toList(),
        (e) => e.receivedAt,
      ).reversed) ...[day.date, ...day.items],
    ];

    return Column(
      children: [
        MonthFilterBar(
          times: times,
          value: filter,
          onChanged: (value) => setState(() => _filter = value),
          chipStyle: true,
        ),
        Expanded(child: _list(context, rows)),
      ],
    );
  }

  Widget _list(BuildContext context, List<Object> rows) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.space16,
        AppSizes.space8,
        AppSizes.space16,
        AppSizes.space24,
      ),
      itemCount: rows.length,
      itemBuilder: (context, index) {
        final row = rows[index];

        // 日付ごとの見出し
        if (row is DateTime) {
          return Padding(
            padding: EdgeInsets.fromLTRB(
              AppSizes.space4,
              index == 0 ? 0 : AppSizes.space16,
              AppSizes.space4,
              AppSizes.space8,
            ),
            child: Text(
              SharedPostFormat.date(row, context.language),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSub,
              ),
            ),
          );
        }

        final post = row as SharedPost;

        return Padding(
          padding: const EdgeInsets.only(bottom: AppSizes.space8),
          child: AppCard(
            child: InkWell(
              onTap: () async {
                final changed = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (context) => SharedPostEditScreen(post: post),
                  ),
                );

                if (changed == true) ref.invalidate(allSharedPostsProvider);
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            SharedPostFormat.time(post.receivedAt),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSub,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                        IconActionButton(
                          icon: Icons.delete_outline,
                          label: context.l10n.commonDelete,
                          onPressed: () => _confirmDelete(context, ref, post),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: AppSizes.space8),
                      child: Text(
                        post.text.isEmpty ? context.l10n.shareNoText : post.text,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.7,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    if (post.photoIds.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(
                          top: AppSizes.space8,
                          bottom: AppSizes.space8,
                        ),
                        child: Builder(
                          builder: (context) {
                            final photos = [
                              for (final id in post.photoIds)
                                Photo(id: id, createdAt: post.receivedAt),
                            ];
                            return PhotoStrip(
                              photos: photos,
                              size: 88,
                              radius: AppSizes.radius12,
                              onTap: (i) => showPhotoViewer(
                                context,
                                photos,
                                initialIndex: i,
                              ),
                            );
                          },
                        ),
                      )
                    else
                      const SizedBox(height: AppSizes.space8),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    SharedPost post,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    final confirmed = await confirmDeleteSharedPost(context, post);
    if (!confirmed) return;

    try {
      await ref.read(deleteSharedPostUseCaseProvider).execute(post);
      ref.invalidate(allSharedPostsProvider);
      messenger.showSnackBar(SnackBar(content: Text(l10n.shareDeleted)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.commonCouldNotDelete)));
    }
  }
}

/// 投稿を削除してよいか確認する
Future<bool> confirmDeleteSharedPost(
  BuildContext context,
  SharedPost post,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(context.l10n.shareDeleteTitle),
      content: Text(
        post.text.isEmpty ? context.l10n.shareNoText : post.text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
      ),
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
    ),
  );

  return confirmed ?? false;
}
