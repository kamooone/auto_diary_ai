import 'package:auto_diary_ai/common/widgets/fit_text.dart';
import 'package:flutter/material.dart';
import '../../../ads/presentation/banner_ad_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/widgets/app_buttons.dart';
import '../../../../common/widgets/app_card.dart';
import '../../../../common/widgets/select_row.dart';
import '../../application/providers/x_archive_recall_providers.dart';
import '../../domain/entities/x_archive_recall_settings.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// 過去のツイートの通知の設定(オン・オフと時刻)
class XArchiveRecallSettingsPage extends ConsumerWidget {
  const XArchiveRecallSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(xArchiveRecallSettingsProvider);
    final available = ref.watch(xArchiveRecallAvailableProvider);

    return Scaffold(
      appBar: AppBar(title: FitText(context.l10n.settingsXRecall)),
      bottomNavigationBar: const SafeArea(child: BannerAdView(band: true)),
      body: settings.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(child: Text(context.l10n.commonLoadFailed)),
        data: (settings) {
          final canUse = available.valueOrNull ?? false;
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.space16,
              20,
              AppSizes.space16,
              AppSizes.space24,
            ),
            children: [
              AppCard(
                padding: const EdgeInsets.all(AppSizes.space16),
                child: Text(
                  context.l10n.xRecallSettingsIntro,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.8,
                    color: AppColors.text,
                  ),
                ),
              ),
              // Xのアーカイブを取り込んでいないと、通知は使えない。そのことと、取り込む入口を、
              // 目立つ場所に出す(スイッチが押せない理由が、分からなくならないように)
              if (!canUse) ...[
                const SizedBox(height: AppSizes.space16),
                AppCard(
                  padding: const EdgeInsets.all(AppSizes.space16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        context.l10n.xRecallNotImported,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.8,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: AppSizes.space12),
                      SecondaryButton(
                        icon: Icons.file_download_outlined,
                        label: context.l10n.settingsXImport,
                        onPressed: () =>
                            context.push(AppRoutes.xArchiveImport),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSizes.space24),
              AppCard(
                child: Column(
                  children: [
                    SwitchRow(
                      icon: Icons.notifications_none,
                      label: context.l10n.xNotifyDaily,
                      subtitle: canUse ? null : context.l10n.xNeedImport,
                      value: settings.enabled && canUse,
                      onChanged: canUse
                          ? (value) =>
                                _setEnabled(context, ref, settings, value)
                          : null,
                    ),
                    const RowDivider(),
                    SelectRow(
                      icon: Icons.schedule,
                      label: context.l10n.xNotifyTime,
                      value: _timeText(settings),
                      enabled: canUse,
                      onTap: canUse
                          ? () => _pickTime(context, ref, settings)
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  static String _timeText(XArchiveRecallSettings s) =>
      '${s.hour}:${s.minute.toString().padLeft(2, '0')}';

  Future<void> _setEnabled(
    BuildContext context,
    WidgetRef ref,
    XArchiveRecallSettings settings,
    bool enabled,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final notifier = ref.read(xArchiveRecallNotifierProvider);
    final store = ref.read(xArchiveRecallSettingsStoreProvider);

    if (enabled) {
      // 通知の準備が終わっていないと、予約できない(オンに見えて、通知が来ない状態を避ける)
      if (!notifier.isReady) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.xNotifNotReady)),
        );
        return;
      }

      // 通知が許可されていなければ、オンにしない(端末の設定を開けるようにする)
      if (!await notifier.requestPermission()) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.xNotifDenied),
            action: SnackBarAction(
              label: l10n.settingsOpenSettings,
              onPressed: openAppSettings,
            ),
          ),
        );
        return;
      }

      try {
        await notifier.schedule(
          hour: settings.hour,
          minute: settings.minute,
          l10n: l10n,
        );
      } catch (_) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.xNotifFailed)),
        );
        return;
      }
    } else {
      await notifier.cancel();
    }
    await store.save(settings.copyWith(enabled: enabled));
    ref.invalidate(xArchiveRecallSettingsProvider);
  }

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref,
    XArchiveRecallSettings settings,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: settings.hour, minute: settings.minute),
    );
    if (picked == null) return;

    final updated = settings.copyWith(hour: picked.hour, minute: picked.minute);
    await ref.read(xArchiveRecallSettingsStoreProvider).save(updated);
    if (updated.enabled) {
      await ref
          .read(xArchiveRecallNotifierProvider)
          .schedule(hour: updated.hour, minute: updated.minute);
    }
    ref.invalidate(xArchiveRecallSettingsProvider);
  }
}
