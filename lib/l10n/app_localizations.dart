import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Trail'**
  String get appTitle;

  /// AIの文章の品質を保証できないことを伝えるダイアログの題名(日本語以外を選んだ人に、1回だけ出す)
  ///
  /// In en, this message translates to:
  /// **'Please note'**
  String get languageQualityNoticeTitle;

  /// そのダイアログの本文。その言語の名前を入れる
  ///
  /// In en, this message translates to:
  /// **'The developer of this app is Japanese, so we cannot guarantee the quality of the text the AI writes in English. You can change the language in Settings, under \"言語 / Language\".'**
  String get languageQualityNoticeBody;

  /// そのダイアログを閉じるボタン
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get languageQualityNoticeOk;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonPreviousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get commonPreviousMonth;

  /// No description provided for @commonNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get commonNextMonth;

  /// No description provided for @commonPreviousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get commonPreviousYear;

  /// No description provided for @commonNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get commonNextYear;

  /// 月の上の「記録 ○日」の「記録」
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get commonRecorded;

  /// 日数
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String commonDayCount(int count);

  /// No description provided for @commonLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load'**
  String get commonLoadFailed;

  /// No description provided for @tutorialBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get tutorialBack;

  /// No description provided for @tutorialNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tutorialNext;

  /// No description provided for @tutorialDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tutorialDone;

  /// No description provided for @tutorialHelpIconTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap \"?\" to see how to use this screen'**
  String get tutorialHelpIconTitle;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @homeTutorialWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you for installing the app'**
  String get homeTutorialWelcomeTitle;

  /// No description provided for @homeTutorialWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'This app makes it easy to gather material for your diary, such as your activity record, photos, and notes, so you can write a diary with little effort.\n\nWe\'ll now briefly explain each feature, one by one.'**
  String get homeTutorialWelcomeBody;

  /// No description provided for @homeTutorialCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create button'**
  String get homeTutorialCreateTitle;

  /// No description provided for @homeTutorialCreateBody.
  ///
  /// In en, this message translates to:
  /// **'On the Diary tab, it opens the diary screen; on the Notes tab, it opens the note screen.'**
  String get homeTutorialCreateBody;

  /// No description provided for @homeTutorialDiaryTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Diary tab'**
  String get homeTutorialDiaryTabTitle;

  /// No description provided for @homeTutorialDiaryTabBody.
  ///
  /// In en, this message translates to:
  /// **'Your diary entries appear here.'**
  String get homeTutorialDiaryTabBody;

  /// No description provided for @homeTutorialMemoTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes tab'**
  String get homeTutorialMemoTabTitle;

  /// No description provided for @homeTutorialMemoTabBody.
  ///
  /// In en, this message translates to:
  /// **'Jot down passing thoughts whenever you like. They also become material when you write your diary.'**
  String get homeTutorialMemoTabBody;

  /// No description provided for @homeCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get homeCalendar;

  /// No description provided for @homeTutorialCalendarBody.
  ///
  /// In en, this message translates to:
  /// **'See your diary entries on a calendar.'**
  String get homeTutorialCalendarBody;

  /// No description provided for @homeActivityHistory.
  ///
  /// In en, this message translates to:
  /// **'Activity history'**
  String get homeActivityHistory;

  /// No description provided for @homeTutorialHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'See your activity record on a map and a timeline.'**
  String get homeTutorialHistoryBody;

  /// No description provided for @homeMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get homeMenu;

  /// No description provided for @homeTutorialMenuBody.
  ///
  /// In en, this message translates to:
  /// **'Opens screens such as Settings and Contact us.'**
  String get homeTutorialMenuBody;

  /// No description provided for @homeMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get homeMap;

  /// No description provided for @homeTabDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get homeTabDiary;

  /// No description provided for @homeTabMemo.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get homeTabMemo;

  /// No description provided for @homeNoDiaries.
  ///
  /// In en, this message translates to:
  /// **'No diary entries yet\nUse the button at the bottom right to write one'**
  String get homeNoDiaries;

  /// No description provided for @homeNoDiariesThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No diary entries this month yet\nUse the button at the bottom right to write one'**
  String get homeNoDiariesThisMonth;

  /// No description provided for @homeTrailMessage.
  ///
  /// In en, this message translates to:
  /// **'Each day you write\nslowly becomes your trail'**
  String get homeTrailMessage;

  /// 月の名前(1月 / January)
  ///
  /// In en, this message translates to:
  /// **'Start of {month}'**
  String homeMonthStart(String month);

  /// No description provided for @homeCreateDiary.
  ///
  /// In en, this message translates to:
  /// **'Create diary'**
  String get homeCreateDiary;

  /// No description provided for @homeWriteDiary.
  ///
  /// In en, this message translates to:
  /// **'Write diary'**
  String get homeWriteDiary;

  /// No description provided for @homeAddMemo.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get homeAddMemo;

  /// No description provided for @calendarTutorialBody.
  ///
  /// In en, this message translates to:
  /// **'Days with a diary entry show its title.\nTap a day to see its entries.\nIf a day has several, the number is shown, like \"+1\".'**
  String get calendarTutorialBody;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @calendarToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarToday;

  /// No description provided for @calendarDiariesOfDay.
  ///
  /// In en, this message translates to:
  /// **'Diary for {date} ({count})'**
  String calendarDiariesOfDay(String date, int count);

  /// No description provided for @calendarMoreCount.
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String calendarMoreCount(int count);

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @diaryWrittenByAi.
  ///
  /// In en, this message translates to:
  /// **'Written by AI'**
  String get diaryWrittenByAi;

  /// No description provided for @diaryWrittenByMe.
  ///
  /// In en, this message translates to:
  /// **'Written by me'**
  String get diaryWrittenByMe;

  /// No description provided for @diaryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this diary entry?'**
  String get diaryDeleteTitle;

  /// No description provided for @diaryDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Deleted entries can\'t be restored.'**
  String get diaryDeleteMessage;

  /// No description provided for @commonSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save'**
  String get commonSaveFailed;

  /// No description provided for @diaryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Diary entry updated'**
  String get diaryUpdated;

  /// No description provided for @diaryEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit diary'**
  String get diaryEditTitle;

  /// No description provided for @diaryOfDate.
  ///
  /// In en, this message translates to:
  /// **'Diary for {date}'**
  String diaryOfDate(String date);

  /// No description provided for @diaryTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get diaryTitleLabel;

  /// No description provided for @diaryBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get diaryBodyLabel;

  /// No description provided for @diarySaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get diarySaveChanges;

  /// No description provided for @memoEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get memoEditTitle;

  /// No description provided for @memoHint.
  ///
  /// In en, this message translates to:
  /// **'A few words about today\'s events or feelings'**
  String get memoHint;

  /// No description provided for @memoDateTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get memoDateTimeLabel;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @memoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get memoAdd;

  /// No description provided for @memoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notes yet\nUse the button at the bottom right to add one'**
  String get memoEmpty;

  /// No description provided for @memoSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get memoSearchHint;

  /// No description provided for @memoNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching notes'**
  String get memoNoMatch;

  /// No description provided for @memoEmptyThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No notes this month yet\nUse the button at the bottom right to add one'**
  String get memoEmptyThisMonth;

  /// No description provided for @memoDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this note?'**
  String get memoDeleteTitle;

  /// No description provided for @memoDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Deleted notes can\'t be restored.'**
  String get memoDeleteMessage;

  /// No description provided for @commonDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDeleteAction;

  /// No description provided for @memoEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get memoEditAction;

  /// No description provided for @inquiryCategoryBug.
  ///
  /// In en, this message translates to:
  /// **'Bug'**
  String get inquiryCategoryBug;

  /// No description provided for @inquiryCategoryRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get inquiryCategoryRequest;

  /// No description provided for @inquiryCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get inquiryCategoryOther;

  /// No description provided for @inquirySent.
  ///
  /// In en, this message translates to:
  /// **'Sent. Thank you!'**
  String get inquirySent;

  /// No description provided for @inquiryTooMany.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the sending limit. Please try again later.'**
  String get inquiryTooMany;

  /// No description provided for @inquirySendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send. Check your connection and try again.'**
  String get inquirySendFailed;

  /// No description provided for @inquiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get inquiryTitle;

  /// No description provided for @inquiryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the messages'**
  String get inquiryLoadFailed;

  /// No description provided for @inquiryIntro.
  ///
  /// In en, this message translates to:
  /// **'Send us bug reports and requests.\n\nWe use what you send to improve the app.\nIf we reply, it will appear on this screen (if you delete the app, you will no longer be able to see the messages).\nThe developer is Japanese, so replies may be in simple English or Japanese.'**
  String get inquiryIntro;

  /// No description provided for @inquiryFromDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Reply from the developer'**
  String get inquiryFromDeveloper;

  /// No description provided for @inquiryYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get inquiryYou;

  /// No description provided for @inquiryHint.
  ///
  /// In en, this message translates to:
  /// **'Write your message'**
  String get inquiryHint;

  /// No description provided for @inquirySend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get inquirySend;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'ja',
    'ko',
    'pt',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
