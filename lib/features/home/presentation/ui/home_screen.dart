import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';
import 'package:auto_diary_ai/common/widgets/month_bar.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/diary_timeline_view.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/home_fab.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/home_scaffold.dart';
import 'package:auto_diary_ai/features/home/presentation/ui/widgets/trail_illustration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:auto_diary_ai/app/router/app_routes.dart';
import 'package:auto_diary_ai/features/home/presentation/providers/home_providers.dart';
import '../../../ads/application/ads_provider.dart';
import '../../../ads/presentation/banner_ad_view.dart';
import '../../../inquiry/application/providers/inquiry_providers.dart';
import '../../../memo/presentation/ui/memo_edit_dialog.dart';
import '../../../memo/presentation/ui/memo_list_view.dart';
import '../../../../core/language/app_language_provider.dart';
import '../../../../core/language/language_picker.dart';
import '../../../tutorial/application/tutorial_providers.dart';
import '../../../x_archive/application/providers/x_archive_recall_providers.dart';
import '../../../tutorial/domain/tutorial_step.dart';
import '../../../tutorial/presentation/tutorial_runner.dart';
import '../viewmodel/home_view_model.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final PageController pageController;

  // 0: 日記、1: ひとことメモ
  var _tabIndex = 0;

  // チュートリアルで明るくする部品
  final _diaryTabKey = GlobalKey();
  final _memoTabKey = GlobalKey();
  final _createKey = GlobalKey();
  final _calendarKey = GlobalKey();
  final _mapKey = GlobalKey();
  final _menuKey = GlobalKey();

  // この画面のチュートリアルの印(見たかどうかを覚えるときの名前)
  static const _tutorialId = 'home';

  @override
  void initState() {
    super.initState();

    pageController = PageController();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // 初めて起動したときは、先に言語を選んでもらう
      await _askLanguageOnce();
      if (!mounted) return;

      // 広告の準備(欧州などでは、ここで同意の画面が出る)
      await ref.read(adGatewayProvider).start();
      if (!mounted) return;

      // 通知の許可を求める(チュートリアルの前に、一度だけ)
      await _askNotificationOnce();
      if (!mounted) return;

      // 初めて表示したときは、チュートリアルを出す
      await _showTutorialOnce();
    });
  }

  static const _notificationAskedId = 'notification_permission_asked';

  // 通知の許可を、まだ求めたことがなければ、一度だけ求める(断られても、二度と自動では求めない。
  // あとから変えるときは、設定画面の「通知を許可する」を使う)
  Future<void> _askNotificationOnce() async {
    try {
      final store = ref.read(tutorialSeenStoreProvider);
      if (await store.hasSeen(_notificationAskedId)) return;

      final notifier = ref.read(xArchiveRecallNotifierProvider);

      // 通知の準備(アプリの起動時に始まる)が終わるのを、少し待つ
      for (var i = 0; i < 30 && !notifier.isReady; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      if (!mounted || !notifier.isReady) return;

      if (!await notifier.isPermissionGranted()) {
        await notifier.requestPermission();
      }
      await store.markSeen(_notificationAskedId);
    } catch (_) {
      // 通知の許可が求められなくても、アプリは普通に使えるようにする
    }
  }

  // 言語をまだ選んだことがない人(初めて起動した人と、言語を選べるようになる前から使っている人)に、選んでもらう
  Future<void> _askLanguageOnce() async {
    final hasChosen = await ref
        .read(appLanguageSettingProvider.notifier)
        .hasChosen();
    if (hasChosen || !mounted) return;

    await showLanguagePicker(context, ref, required: true);

    // 選んだ言語が画面に反映されるまで待つ(待たないと、このあとのチュートリアルが前の言語の文言になる)
    await WidgetsBinding.instance.endOfFrame;
  }

  // 紹介のあと、作成ボタン、下のタブ、画面の上の部品の順に、1つずつ説明する(初めて表示したときだけ)
  Future<void> _showTutorialOnce() async {
    final store = ref.read(tutorialSeenStoreProvider);
    if (await store.hasSeen(_tutorialId)) return;
    if (!mounted) return;

    await showTutorial(context, [
      // 最初に、どんなアプリかを説明する
      TutorialStep.intro(
        title: context.l10n.homeTutorialWelcomeTitle,
        body: context.l10n.homeTutorialWelcomeBody,
      ),
      TutorialStep(
        target: _createKey,
        title: context.l10n.homeTutorialCreateTitle,
        body: context.l10n.homeTutorialCreateBody,
        bubbleAbove: true,
      ),
      TutorialStep(
        target: _diaryTabKey,
        title: context.l10n.homeTutorialDiaryTabTitle,
        body: context.l10n.homeTutorialDiaryTabBody,
        bubbleAbove: true,
      ),
      TutorialStep(
        target: _memoTabKey,
        title: context.l10n.homeTutorialMemoTabTitle,
        body: context.l10n.homeTutorialMemoTabBody,
        bubbleAbove: true,
      ),
      TutorialStep(
        target: _calendarKey,
        title: context.l10n.homeCalendar,
        body: context.l10n.homeTutorialCalendarBody,
        circle: true,
      ),
      TutorialStep(
        target: _mapKey,
        title: context.l10n.homeActivityHistory,
        body: context.l10n.homeTutorialHistoryBody,
        circle: true,
      ),
      TutorialStep(
        target: _menuKey,
        title: context.l10n.homeMenu,
        body: context.l10n.homeTutorialMenuBody,
        circle: true,
      ),
    ]);

    await store.markSeen(_tutorialId);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeViewModelProvider);
    final viewModel = ref.read(homeViewModelProvider.notifier);
    final selectedMonth = ref.watch(selectedMonthProvider);

    ref.listen<String>(selectedMonthProvider, (prev, next) {
      if (prev == next) return;

      final index = state.months.indexOf(next);

      if (index >= 0) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        });
      }
    });

    return HomeScaffold(
      title: context.l10n.appTitle,

      actions: [
        IconButton(
          key: _calendarKey,
          icon: const Icon(Icons.calendar_month_outlined),
          tooltip: context.l10n.homeCalendar,
          onPressed: () {
            context.push(AppRoutes.calendar);
          },
        ),
        IconButton(
          key: _mapKey,
          icon: const Icon(Icons.map_outlined),
          tooltip: context.l10n.homeMap,
          onPressed: () async {
            // 地図を表示する直前に、広告を表示する
            await ref.read(adPolicyProvider).beforeMap();
            if (!context.mounted) return;

            context.push(AppRoutes.map);
          },
        ),
        IconButton(
          key: _menuKey,
          tooltip: context.l10n.homeMenu,
          // お問い合わせに、新しい返信があるときは、印を付ける
          icon: Badge(
            // 小さすぎて気づきにくいので、標準(6)の3倍にする
            smallSize: 18,
            isLabelVisible:
                ref.watch(hasUnreadReplyProvider).valueOrNull ?? false,
            child: const Icon(Icons.menu),
          ),
          onPressed: () async {
            await context.push(AppRoutes.settings);
            ref.invalidate(hasUnreadReplyProvider);
            // 設定で「使い方の説明をもう一度見る」を選んだときは、戻ってすぐに出す
            if (mounted) await _showTutorialOnce();
          },
        ),
      ],

      body: Column(
        children: [
          // タブの中身。下の作成ボタンには被らない
          // (タブを切り替えても、日記の月の選択やスクロールの位置を保つため、両方を持ち続ける)
          Expanded(
            child: IndexedStack(
              index: _tabIndex,
              children: [
                _diaryTab(state, viewModel, selectedMonth),
                const _MemoTab(),
              ],
            ),
          ),
        ],
      ),

      // 一番下：タブのボタンと、その下にバナー広告(読み込めたときだけ、白い帯で出す)
      bottomNavigationBar: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NavigationBar(
              selectedIndex: _tabIndex,
              onDestinationSelected: (index) =>
                  setState(() => _tabIndex = index),
              destinations: [
                NavigationDestination(
                  key: _diaryTabKey,
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book),
                  label: context.l10n.homeTabDiary,
                ),
                NavigationDestination(
                  key: _memoTabKey,
                  icon: Icon(Icons.edit_note_outlined),
                  selectedIcon: Icon(Icons.edit_note),
                  label: context.l10n.homeTabMemo,
                ),
              ],
            ),
            const BannerAdView(band: true),
          ],
        ),
      ),
    );
  }

  // 「日記」タブ: 日記の一覧と、日記を作るボタン
  Widget _diaryTab(
    HomeUiModel state,
    HomeViewModel viewModel,
    String selectedMonth,
  ) {
    return Stack(
      children: [
        // 月の切り替えは、選択中の月が一覧に反映されてから表示する
        if (state.months.isEmpty)
          Center(
            child: SingleChildScrollView(
              child: TrailIllustration(
                message: context.l10n.homeNoDiaries,
              ),
            ),
          )
        else if (state.months.contains(selectedMonth))
          Column(
            children: [
              MonthBar(
                months: state.months,
                selectedMonth: selectedMonth,
                onChanged: viewModel.setMonth,
              ),
              Expanded(
                child: DiaryTimelineView(
                  months: state.months,
                  itemsPerMonth: state.filteredItemsPerMonth,
                  pageController: pageController,
                  onPageChanged: viewModel.onPageChanged,
                ),
              ),
            ],
          ),

        // 右下：日記作成(一覧の上に重ねる)
        Positioned(
          right: 16,
          bottom: 16,
          child: HomeFab(
            key: _createKey,
            heroTag: 'diary',
            tooltip: context.l10n.homeCreateDiary,
            label: context.l10n.homeWriteDiary,
            onPressed: () {
              context.push(AppRoutes.diaryCreate);
            },
          ),
        ),
      ],
    );
  }
}

/// 「ひとこと」タブ: ひとことメモの一覧と、メモを追加するボタン
class _MemoTab extends StatelessWidget {
  const _MemoTab();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const MemoListView(),

        // 右下：メモの追加(一覧の上に重ねる)
        Positioned(
          right: 16,
          bottom: 16,
          child: HomeFab(
            heroTag: 'memo',
            tooltip: context.l10n.homeAddMemo,
            label: context.l10n.homeTabMemo,
            onPressed: () => showMemoEditDialog(context),
          ),
        ),
      ],
    );
  }
}
