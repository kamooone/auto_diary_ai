import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../l10n/app_localizations.dart';
import 'app_language.dart';
import 'app_language_provider.dart';

/// 日本語以外のAIの文章の品質を保証できないことを、伝えたかどうか(全部で1回だけ伝える)
///
/// 「使い方の説明をもう一度見る」で消えないように、チュートリアルとは別に覚える。
class LanguageQualityNoticeStore {
  LanguageQualityNoticeStore(this._resolveFile);

  final Future<File> Function() _resolveFile;

  /// 読めないときは、伝えたことにする(AIの画面を開くたびに出続けないようにする)
  Future<bool> hasShown() async {
    try {
      return await (await _resolveFile()).exists();
    } catch (_) {
      return true;
    }
  }

  Future<void> markShown() async {
    try {
      final file = await _resolveFile();
      await file.parent.create(recursive: true);
      await file.writeAsString('shown');
    } catch (_) {
      // 保存できなくても、アプリは使えるようにする(次に開いたとき、もう一度出るだけ)
    }
  }
}

final languageQualityNoticeStoreProvider = Provider<LanguageQualityNoticeStore>(
  (ref) => LanguageQualityNoticeStore(() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}/language_quality_notice');
  }),
);

/// 日本語以外を選んでいるときに、AIの文章の品質を保証できないことを、一度だけ伝える
///
/// AIに日記を書いてもらう画面と、振り返り作成の画面を、初めて開いたときに出す(どちらか先のほうで1回)。
Future<void> showLanguageQualityNoticeOnce(
  BuildContext context,
  WidgetRef ref,
) async {
  if (ref.read(appLanguageProvider) == AppLanguage.ja) return;

  final store = ref.read(languageQualityNoticeStoreProvider);
  if (await store.hasShown()) return;
  if (!context.mounted) return;

  final l10n = AppLocalizations.of(context);
  if (l10n == null) return;

  await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.languageQualityNoticeTitle),
      content: Text(l10n.languageQualityNoticeBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.languageQualityNoticeOk),
        ),
      ],
    ),
  );

  await store.markShown();
}
