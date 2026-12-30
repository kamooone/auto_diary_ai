import 'dart:io';
import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/constants/app_colors.dart';
import 'package:auto_diary_ai/common/constants/app_sizes.dart';
import 'package:auto_diary_ai/common/widgets/app_card.dart';
import 'package:auto_diary_ai/common/widgets/confirm_dialog.dart';
import 'package:auto_diary_ai/common/widgets/section_title.dart';
import 'package:auto_diary_ai/features/age_signal/application/age_signal_providers.dart';
import 'package:auto_diary_ai/common/widgets/select_row.dart' show RowDivider;
import 'package:auto_diary_ai/core/app_info/app_version_provider.dart';
import 'package:auto_diary_ai/core/language/app_language_provider.dart';
import 'package:auto_diary_ai/core/language/language_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart' show openAppSettings;
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../ads/application/ads_provider.dart';
import '../../../ai/application/providers/ai_send_consent_provider.dart';
import '../../../ai/presentation/widgets/ai_select_card.dart';
import '../../../inquiry/application/providers/inquiry_providers.dart';
import '../../../plan/application/providers/plan_provider.dart';
import '../../../plan/domain/entities/plan_availability.dart';
import '../../../location/application/providers/location_providers.dart';
import '../../../location/data/services/activity_recording_service.dart';
import '../../../location/presentation/ui/activity_permission_explanation.dart';
import '../../../location/presentation/ui/location_permission_explanation.dart';
import '../../../privacy/presentation/ui/privacy_policy_page.dart';
import '../../../tutorial/application/tutorial_providers.dart';
import '../../../x_archive/application/providers/x_archive_recall_providers.dart';
import 'widgets/settings_row.dart';
import '../providers/recording_settings_provider.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  // ウィジェットで切り替えたり、ホーム画面に追加したりした結果を、戻ってきたときに反映する
  late final AppLifecycleListener _lifecycleListener;

  @override
  void initState() {
    super.initState();

    // 今月の使用量を取得する
    Future.microtask(() => ref.read(usageProvider.notifier).refresh());

    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        ref.invalidate(recordingSettingsProvider);
        // 端末の設定で、通知を変えて戻ってきたときのため
        ref.invalidate(notificationPermissionProvider);
        ref.read(usageProvider.notifier).refresh();
      },
    );
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recording = ref.watch(recordingSettingsProvider).valueOrNull;
    final plan = ref.watch(planTypeProvider);
    final usage = ref.watch(usageProvider);

    final hasUnread = ref.watch(hasUnreadReplyProvider).valueOrNull ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.space16,
          AppSizes.space16,
          AppSizes.space16,
          AppSizes.space24,
        ),
        children: [
          // ---------- AI(18歳未満と分かった端末では、AIの機能とポイントは出さない)
          if (ref.watch(aiAvailableProvider)) ...[
            const SectionTitle("AI"),
            // 日記を書くAIの種類(Gemini / GPT)と、今月の使用量
            AiSelectCard(usage: usage),
            const SizedBox(height: AppSizes.space12),
            // AIに送る前に、送る内容と送り先を確認するか(確認の画面で「次回以降は表示しない」を選んだあと、戻せる)
            AppCard(
              child: SettingsRow(
                icon: Icons.verified_user_outlined,
                title: context.l10n.settingsAiConfirm,
                subtitle: context.l10n.settingsAiConfirmSubtitle,
                trailing: Switch(
                  value: ref.watch(aiSendConfirmProvider),
                  onChanged: (value) => ref.read(aiSendConfirmProvider.notifier).set(value),
                ),
                onTap: () => ref
                    .read(aiSendConfirmProvider.notifier)
                    .set(!ref.read(aiSendConfirmProvider)),
              ),
            ),
            // 有料プランがない間は、使用量は上のカードで見えるので、プランの画面は開かない
            if (paidPlanEnabled) ...[
              const SizedBox(height: AppSizes.space12),
              AppCard(
                child: SettingsRow(
                  icon: Icons.workspace_premium,
                  title: "プラン",
                  trailing: Text(
                    plan.label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                  onTap: () => context.push(AppRoutes.plan),
                ),
              ),
            ],
            const SizedBox(height: AppSizes.space16),
            AppCard(
              child: Column(
                children: [
                  SettingsRow(
                    icon: Icons.savings_outlined,
                    title: context.l10n.settingsPointsGame,
                    subtitle: context.l10n.settingsPointsGameSubtitle,
                    onTap: () => context.push(AppRoutes.points),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSizes.space24),

          // ---------- Xの投稿
          SectionTitle(context.l10n.settingsXSection),
          AppCard(
            child: Column(
              children: [
                SettingsRow(
                  icon: Icons.format_list_bulleted,
                  title: context.l10n.settingsXPostList,
                  subtitle: context.l10n.settingsXPostListSubtitle,
                  onTap: () => context.push(AppRoutes.sharedPosts),
                ),
                const RowDivider(),
                SettingsRow(
                  icon: Icons.upload_file,
                  title: context.l10n.settingsXImport,
                  subtitle: context.l10n.settingsXImportSubtitle,
                  onTap: () => context.push(AppRoutes.xArchiveImport),
                ),
                const RowDivider(),
                SettingsRow(
                  icon: Icons.history,
                  title: context.l10n.settingsXImported,
                  subtitle: context.l10n.settingsXImportedSubtitle,
                  onTap: () => context.push(AppRoutes.xArchivePosts),
                ),
                const RowDivider(),
                SettingsRow(
                  icon: Icons.notifications_none,
                  title: context.l10n.settingsXRecall,
                  subtitle: context.l10n.settingsXRecallSubtitle,
                  onTap: () => context.push(AppRoutes.xArchiveRecallSettings),
                ),
              ],
            ),
          ),

          // ---------- 行動履歴
          // オン・オフを切り替えられる端末(Android)は、すべての行を出す。
          // iOSは、位置情報を許可していれば記録するため、位置情報の許可の行だけを出す
          if (recording != null && (recording.isSupported || Platform.isIOS)) ...[
            const SizedBox(height: AppSizes.space24),
            SectionTitle(context.l10n.homeActivityHistory),
            AppCard(
              child: Column(
                children: [
                  SettingsRow(
                    icon: Icons.location_on_outlined,
                    title: context.l10n.settingsLocationPermission,
                    subtitle: context.l10n.settingsLocationPermissionSubtitle,
                    trailing: Switch(
                      value: recording.isLocationGranted,
                      onChanged: _setLocation,
                    ),
                    onTap: () => _setLocation(!recording.isLocationGranted),
                  ),
                  if (recording.isSupported) ...[
                    const RowDivider(),
                    SettingsRow(
                      icon: Icons.timeline,
                      title: context.l10n.settingsRecord,
                      subtitle: context.l10n.settingsRecordSubtitle,
                      trailing: Switch(
                        value: recording.isEnabled,
                        onChanged: _setEnabled,
                      ),
                      onTap: () => _setEnabled(!recording.isEnabled),
                    ),
                    const RowDivider(),
                    SettingsRow(
                      icon: Icons.directions_walk,
                      title: context.l10n.settingsActivity,
                      subtitle: context.l10n.settingsActivitySubtitle,
                      trailing: Switch(
                        value: recording.isActivityGranted,
                        onChanged: _setActivity,
                      ),
                      onTap: () => _setActivity(!recording.isActivityGranted),
                    ),
                    const RowDivider(),
                    SettingsRow(
                      icon: Icons.widgets_outlined,
                      title: context.l10n.settingsWidget,
                      subtitle: recording.isWidgetPinned
                          ? context.l10n.settingsWidgetShown
                          : context.l10n.settingsWidgetSubtitle,
                      extra: SettingsPillButton(
                        label: recording.isWidgetPinned ? context.l10n.settingsHide : context.l10n.settingsShow,
                        onPressed: () => recording.isWidgetPinned
                            ? _showHowToRemoveWidget()
                            : _addWidget(recording),
                      ),
                      onTap: () => recording.isWidgetPinned
                          ? _showHowToRemoveWidget()
                          : _addWidget(recording),
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSizes.space24),

          // ---------- 通知(端末の設定と同じ状態を出す)
          SectionTitle(context.l10n.settingsNotificationSection),
          AppCard(
            child: SettingsRow(
              icon: Icons.notifications_active_outlined,
              title: context.l10n.settingsNotificationAllow,
              subtitle: context.l10n.settingsNotificationAllowSubtitle,
              trailing: Switch(
                value: ref.watch(notificationPermissionProvider).valueOrNull ?? false,
                onChanged: _setNotification,
              ),
              onTap: () => _setNotification(
                !(ref.read(notificationPermissionProvider).valueOrNull ?? false),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.space24),

          // ---------- 言語(選んでいる言語で表示する)
          SectionTitle(context.l10n.settingsLanguage),
          AppCard(
            child: SettingsRow(
              icon: Icons.language,
              title: context.l10n.settingsLanguage,
              subtitle: ref.watch(appLanguageProvider).label,
              onTap: () => showLanguagePicker(context, ref),
            ),
          ),
          const SizedBox(height: AppSizes.space24),

          // ---------- サポート
          SectionTitle(context.l10n.settingsSupport),
          AppCard(
            child: Column(
              children: [
                SettingsRow(
                  icon: Icons.mail_outline,
                  title: context.l10n.inquiryTitle,
                  subtitle: hasUnread ? context.l10n.settingsNewReply : context.l10n.settingsInquirySubtitle,
                  trailing: hasUnread ? const Badge(smallSize: 18) : null,
                  onTap: () async {
                    await context.push(AppRoutes.inquiry);
                    ref.invalidate(hasUnreadReplyProvider);
                  },
                ),
                const RowDivider(),
                SettingsRow(
                  icon: Icons.privacy_tip_outlined,
                  title: context.l10n.privacyPolicyTitle,
                  subtitle: context.l10n.settingsPrivacySubtitle,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PrivacyPolicyPage(),
                    ),
                  ),
                ),
                // 広告の同意の選び直し(欧州などの利用者だけ)
                if (ref.watch(adPrivacyRequiredProvider).valueOrNull ?? false) ...[
                  const RowDivider(),
                  SettingsRow(
                    icon: Icons.ads_click,
                    title: context.l10n.settingsAdPrivacy,
                    subtitle: context.l10n.settingsAdPrivacySubtitle,
                    onTap: () => ref.read(adGatewayProvider).showPrivacyOptions(),
                  ),
                ],
                const RowDivider(),
                SettingsRow(
                  icon: Icons.lightbulb_outline,
                  title: context.l10n.settingsTutorialAgain,
                  subtitle: context.l10n.settingsTutorialAgainSubtitle,
                  onTap: _resetTutorials,
                ),
              ],
            ),
          ),

          // どの版のアプリが入っているかの表示
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSizes.space24),
            child: Center(
              child: Text(
                context.l10n.settingsVersion(ref.watch(appVersionProvider).valueOrNull ?? ""),
                style: const TextStyle(fontSize: 12, color: AppColors.textSub),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _resetTutorials() async {
    final confirmed = await showConfirmDialog(
      context,
      icon: Icons.lightbulb_outline,
      title: context.l10n.settingsTutorialConfirmTitle,
      message: context.l10n.settingsTutorialConfirmMessage,
      confirmLabel: context.l10n.settingsTutorialConfirmButton,
    );
    if (confirmed != true || !mounted) return;

    await ref.read(tutorialSeenStoreProvider).clearAll();
    if (!mounted) return;

    // ホームに戻ると、ホームの説明がすぐに始まる
    context.pop();
  }

  Future<void> _setEnabled(bool enabled) async {
    final messenger = ScaffoldMessenger.of(context);
    final failedText = context.l10n.settingsRecordFailed;

    final succeeded = await ref
        .read(recordingSettingsProvider.notifier)
        .setEnabled(
          enabled,
          // 位置情報の許可の前に、バックグラウンドでの取得と、使いみちを説明する
          explainLocation: () async =>
              mounted && await showLocationPermissionExplanation(context),
          // 身体活動の許可の前に、何のために使うのかを説明する
          explainActivity: () async =>
              mounted && await showActivityPermissionExplanation(context),
        );

    if (!succeeded) {
      // OSが許可を尋ねてくれない状態なら、端末の設定で許可する案内を出す
      if (enabled &&
          mounted &&
          await ref
              .read(gpsLocationDataSourceProvider)
              .isPermissionDeniedForever()) {
        await _showLocationSettingsGuide();
        return;
      }

      messenger.showSnackBar(
        SnackBar(content: Text(failedText)),
      );
    }
  }

  // 位置情報の許可を、オン・オフする
  // オンにするときは、説明のあと、OSに尋ねる。OSが尋ねてくれないとき(「今後は表示しない」にした
  // 場合など)と、オフにするときは、アプリからは切り替えられないので、端末の設定を開く案内を出す
  // 通知の許可。オンにするときは、OSが尋ねてくれるなら許可を求め、尋ねてくれない(すでに答えた)ときと、
  // オフにするときは、端末の設定(このアプリの設定)を開く
  Future<void> _setNotification(bool enabled) async {
    final notifier = ref.read(xArchiveRecallNotifierProvider);

    if (enabled && notifier.isReady && await notifier.requestPermission()) {
      ref.invalidate(notificationPermissionProvider);
      return;
    }

    await openAppSettings();
  }

  Future<void> _setLocation(bool enabled) async {
    final dataSource = ref.read(gpsLocationDataSourceProvider);

    if (enabled && !await dataSource.isPermissionDeniedForever()) {
      if (!mounted) return;

      await ref
          .read(recordingSettingsProvider.notifier)
          .requestLocation(
            explain: () async =>
                mounted && await showLocationPermissionExplanation(context),
          );

      // 端末の位置情報の機能そのものがオフのときは、許可できない
      if (mounted && !await dataSource.hasPermission()) {
        if (await dataSource.isPermissionDeniedForever()) {
          await _showLocationSettingsGuide(enabled: true);
        }
      }
      return;
    }

    if (!mounted) return;
    await _showLocationSettingsGuide(enabled: enabled);
  }

  // 位置情報の許可を、端末の設定でしてもらう案内
  Future<void> _showLocationSettingsGuide({bool enabled = true}) async {
    final open = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(enabled ? context.l10n.settingsAllowInDeviceSettings : context.l10n.settingsChangeInDeviceSettings),
        content: Text(
          // iOSは、端末の設定の画面の作りと、選択肢の名前が違うため、別の案内にする
          switch ((enabled, Platform.isIOS)) {
            (true, false) => context.l10n.settingsLocationAllowHelp,
            (false, false) => context.l10n.settingsLocationRevokeHelp,
            (true, true) => context.l10n.settingsLocationAllowHelpIos,
            (false, true) => context.l10n.settingsLocationRevokeHelpIos,
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.commonClose),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.settingsOpenSettings),
          ),
        ],
      ),
    );

    if (open == true) await openActivitySettings();
  }

  // 身体活動の許可を、オン・オフする
  // オンにするときは、説明のあと、OSに尋ねる。OSが尋ねてくれないとき(「今後は表示しない」にした
  // 場合など)と、オフにするときは、アプリからは切り替えられないので、端末の設定を開く案内を出す
  Future<void> _setActivity(bool enabled) async {
    if (enabled && await canAskActivityPermission()) {
      if (!mounted || !await showActivityPermissionExplanation(context)) return;

      await ref.read(recordingSettingsProvider.notifier).requestActivity();
      return;
    }

    if (!mounted) return;

    final open = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(context.l10n.settingsChangeInDeviceSettings),
        content: Text(
          enabled
              ? context.l10n.settingsActivityAllowHelp
              : context.l10n.settingsActivityRevokeHelp,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.commonClose),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.settingsOpenSettings),
          ),
        ],
      ),
    );

    if (open == true) await openActivitySettings();
  }

  Future<void> _addWidget(RecordingSettingsState recording) async {
    final requested =
        recording.isWidgetPinSupported &&
        await ref.read(recordingSettingsProvider.notifier).requestPinWidget();

    if (requested || !mounted) return;

    // ホームアプリによっては、アプリから追加を求められない
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(context.l10n.settingsWidgetAddTitle),
        content: Text(context.l10n.settingsWidgetAddHelp),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // ホーム画面のウィジェットは、アプリからは取り除けない
  Future<void> _showHowToRemoveWidget() {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(context.l10n.settingsWidgetRemoveTitle),
        content: Text(context.l10n.settingsWidgetRemoveHelp),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
