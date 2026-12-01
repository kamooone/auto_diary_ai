import 'package:flutter/material.dart';
import 'package:auto_diary_ai/core/language/app_language.dart';
import 'package:auto_diary_ai/l10n/app_localizations.dart';

extension L10nExt on BuildContext {
  /// 画面の文言(アプリの言語のもの)
  ///
  /// 文言を読み込んでいないとき(アプリの外で画面だけを作るテストなど)は、日本語にする。
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale('ja'));

  /// 画面の言語(日付の書き方などに使う)。文言を読み込んでいないときは、日本語
  AppLanguage get language => AppLocalizations.of(this) == null
      ? AppLanguage.ja
      : AppLanguage.fromLocale(Localizations.localeOf(this));
}
