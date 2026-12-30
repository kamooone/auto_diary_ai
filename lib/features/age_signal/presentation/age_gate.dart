import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/app_localizations.dart';
import '../application/age_signal_providers.dart';
import '../domain/age_group.dart';

/// 13歳未満と分かった端末では、アプリの代わりに、使えない案内を出す
///
/// 年齢の区分を受け取るまでは、いつもどおり表示する(受け取れない・時間がかかったときも、いつもどおり)
class AgeGate extends ConsumerWidget {
  const AgeGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(ageGroupProvider).valueOrNull;
    if (group != AgeGroup.under13) return child;

    return const AgeBlockedPage();
  }
}

/// 13歳未満の方向けの、使えない案内
class AgeBlockedPage extends StatelessWidget {
  const AgeBlockedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline, size: 48),
                const SizedBox(height: 16),
                Text(
                  l10n?.ageBlockedTitle ?? '',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n?.ageBlockedBody ?? '',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
