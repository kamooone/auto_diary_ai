import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../common/constants/app_colors.dart';
import 'app_language.dart';
import 'app_language_provider.dart';

/// 言語を選ぶダイアログ(設定と、初めて起動したとき)
///
/// [required]がtrueなら、選ぶまで閉じられない(初めて起動したとき)。
/// どの言語の人にも読めるように、文言は日本語と英語を並べる。
Future<void> showLanguagePicker(
  BuildContext context,
  WidgetRef ref, {
  bool required = false,
}) async {
  final current = ref.read(appLanguageSettingProvider);
  final device = AppLanguage.fromLocale(ref.read(deviceLocaleProvider));

  final selected = await showDialog<_LanguageChoice>(
    context: context,
    barrierDismissible: !required,
    builder: (context) => PopScope(
      canPop: !required,
      child: SimpleDialog(
        title: const Text("言語 / Language"),
        children: [
          for (final choice in [null, ...AppLanguage.values])
            ListTile(
              title: Text(
                choice?.label ??
                    "端末の設定に合わせる / Device setting (${device.label})",
              ),
              trailing: !required && choice == current
                  ? const Icon(Icons.check, color: AppColors.navy)
                  : null,
              onTap: () => Navigator.of(context).pop(_LanguageChoice(choice)),
            ),
        ],
      ),
    ),
  );

  if (selected == null) return;

  await ref.read(appLanguageSettingProvider.notifier).select(selected.language);
}

// 「端末の設定に合わせる」(null)を選んだのか、閉じただけなのかを、区別するための入れ物
class _LanguageChoice {
  const _LanguageChoice(this.language);

  final AppLanguage? language;
}
