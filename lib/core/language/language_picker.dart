import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../common/constants/app_colors.dart';
import 'app_language.dart';
import 'app_language_provider.dart';

/// 言語を選ぶダイアログ(設定と、初めて起動したとき)
///
/// [required]がtrueなら、選ぶまで閉じられない(初めて起動したとき)。
/// どの言語の人にも読めるように、題名は日本語と英語を並べ、言語の名前はその言語で書く。
/// 「端末の設定に合わせる」は置かない(ユーザーの決定)。まだ選んでいないあいだだけ、端末の言語を使う。
Future<void> showLanguagePicker(
  BuildContext context,
  WidgetRef ref, {
  bool required = false,
}) async {
  final current = ref.read(appLanguageProvider);

  final selected = await showDialog<AppLanguage>(
    context: context,
    barrierDismissible: !required,
    builder: (context) => PopScope(
      canPop: !required,
      child: SimpleDialog(
        title: const Text("言語 / Language"),
        children: [
          for (final language in AppLanguage.values)
            ListTile(
              title: Text(language.label),
              trailing: language == current
                  ? const Icon(Icons.check, color: AppColors.navy)
                  : null,
              onTap: () => Navigator.of(context).pop(language),
            ),
        ],
      ),
    ),
  );

  if (selected == null) return;

  await ref.read(appLanguageSettingProvider.notifier).select(selected);
}
