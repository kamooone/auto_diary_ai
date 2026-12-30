import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/router/app_router.dart';
import 'app/startup/app_initializer.dart';
import 'core/database/isar_provider.dart';
import 'core/language/app_language_provider.dart';
import 'app/router/app_routes.dart';
import 'features/x_archive/application/providers/x_archive_providers.dart';
import 'features/x_archive/application/providers/x_archive_recall_providers.dart';
import 'features/x_archive/application/services/x_archive_recall_notifier.dart';
import 'app/theme/theme_util.dart';
import 'features/age_signal/application/age_signal_providers.dart';
import 'features/age_signal/domain/age_group.dart';
import 'features/age_signal/presentation/age_gate.dart';
import 'features/inquiry/application/providers/inquiry_providers.dart';
import 'l10n/app_localizations.dart';
import 'core/language/app_language.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  void initState() {
    super.initState();

    // 記録の開始(許可済みのときだけ。許可のダイアログは、ここでは出さない)
    WidgetsBinding.instance.addPostFrameCallback((_) => _startRecording());

    // お問い合わせの返信の通知を受ける準備(最初の画面を表示してから行う)
    WidgetsBinding.instance.addPostFrameCallback((_) => _startPush());

    // 過去のツイートの通知の準備(タップで紹介画面を開く)
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _startRecallNotification(),
    );
  }

  /// 13歳未満と分かった端末では、記録や通知などを始めない(年齢の区分を受け取れないときは、始める)
  Future<bool> _isUnder13() async {
    try {
      return await ref.read(ageGroupProvider.future) == AgeGroup.under13;
    } catch (_) {
      return false;
    }
  }

  Future<void> _startRecording() async {
    try {
      if (await _isUnder13()) return;

      // 記録中の通知の文言は、アプリの言語にする(設定の読み込みを待つ)
      final saved = await ref.read(appLanguageSettingProvider.notifier).loadSaved();
      final AppLanguage language = saved ?? ref.read(appLanguageProvider);
      final l10n = lookupAppLocalizations(language.locale);

      await AppInitializer.initialize(
        ref.read(isarProvider),
        notificationTitle: l10n.appTitle,
        notificationContent: l10n.notifRecording,
      );
    } catch (e) {
      debugPrint('記録を始められませんでした: $e');
    }
  }

  Future<void> _startRecallNotification() async {
    try {
      if (await _isUnder13()) return;

      final notifier = ref.read(xArchiveRecallNotifierProvider);
      await notifier.initialize(onTap: _openRecallIfNeeded);

      // 通知のタップでアプリが起動したときは、紹介画面を開く
      _openRecallIfNeeded(await notifier.launchPayload());

      // 通知の文言は、アプリの言語にする(設定の読み込みを待つ)
      final saved = await ref.read(appLanguageSettingProvider.notifier).loadSaved();
      final AppLanguage language = saved ?? ref.read(appLanguageProvider);

      await syncXArchiveRecallNotification(
        store: ref.read(xArchiveRecallSettingsStoreProvider),
        notifier: notifier,
        repository: ref.read(xArchiveRepositoryProvider),
        l10n: lookupAppLocalizations(language.locale),
      );
    } catch (_) {
      // 通知が使えない端末でも、アプリは普通に使えるようにする
    }
  }

  void _openRecallIfNeeded(String? payload) {
    if (payload == null ||
        !payload.startsWith(XArchiveRecallNotifier.payload)) {
      return;
    }
    AppRouter.router.push(AppRoutes.xArchiveRecall);
  }

  Future<void> _startPush() async {
    try {
      if (await _isUnder13()) return;

      await ref.read(pushRegistrarProvider).start();
    } catch (_) {
      // 通知が使えない端末でも、アプリは普通に使えるようにする
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router, // ルーティング設定
      theme: ThemeUtil.appTheme(), // アプリ全体のテーマ設定
      onGenerateTitle: (context) => AppLocalizations.of(context)?.appTitle ?? '', // アプリタイトル（ローカライズ対応）
      localizationsDelegates: AppLocalizations.localizationsDelegates, // 多言語対応のデリゲート設定
      supportedLocales: AppLocalizations.supportedLocales, // 対応している言語一覧
      // 設定で選んだ言語(端末の設定に合わせるときは、端末の言語。対応していない言語は英語)
      locale: ref.watch(appLanguageProvider).locale,
      // キーボードが出ているとき、入力欄の外をタップしたら閉じる(戻るボタンがない端末でも閉じられるように)。
      // ボタンや入力欄など、タップを受ける部品は、これまでどおり動く
      // 13歳未満と分かった端末では、使えない案内を出す
      builder: (context, child) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: AgeGate(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
