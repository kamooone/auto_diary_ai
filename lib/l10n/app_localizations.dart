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

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsPointsGame.
  ///
  /// In en, this message translates to:
  /// **'Points & games'**
  String get settingsPointsGame;

  /// No description provided for @settingsPointsGameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Points earned in games can be exchanged for tokens'**
  String get settingsPointsGameSubtitle;

  /// No description provided for @settingsXSection.
  ///
  /// In en, this message translates to:
  /// **'X posts'**
  String get settingsXSection;

  /// No description provided for @settingsXPostList.
  ///
  /// In en, this message translates to:
  /// **'X posts'**
  String get settingsXPostList;

  /// No description provided for @settingsXPostListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View, delete, and edit saved posts, or change their date and time'**
  String get settingsXPostListSubtitle;

  /// No description provided for @settingsXImport.
  ///
  /// In en, this message translates to:
  /// **'Import X archive'**
  String get settingsXImport;

  /// No description provided for @settingsXImportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import past posts from the archive you downloaded from X'**
  String get settingsXImportSubtitle;

  /// No description provided for @settingsXImported.
  ///
  /// In en, this message translates to:
  /// **'Imported X posts'**
  String get settingsXImported;

  /// No description provided for @settingsXImportedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View, delete, and edit imported past posts, or change their date and time'**
  String get settingsXImportedSubtitle;

  /// No description provided for @settingsXRecall.
  ///
  /// In en, this message translates to:
  /// **'Past post (tweet) notifications'**
  String get settingsXRecall;

  /// No description provided for @settingsXRecallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get a daily notification of your imported past posts (tweets)'**
  String get settingsXRecallSubtitle;

  /// No description provided for @settingsLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow location access'**
  String get settingsLocationPermission;

  /// No description provided for @settingsLocationPermissionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Required to record your activity history'**
  String get settingsLocationPermissionSubtitle;

  /// No description provided for @settingsRecord.
  ///
  /// In en, this message translates to:
  /// **'Record activity history'**
  String get settingsRecord;

  /// No description provided for @settingsRecordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Records your location and activity only while this is on'**
  String get settingsRecordSubtitle;

  /// No description provided for @settingsActivity.
  ///
  /// In en, this message translates to:
  /// **'Record how you travel (physical activity)'**
  String get settingsActivity;

  /// No description provided for @settingsActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Records whether you walk, cycle, ride a vehicle, and so on'**
  String get settingsActivitySubtitle;

  /// No description provided for @settingsWidget.
  ///
  /// In en, this message translates to:
  /// **'Show an activity history switch on the home screen'**
  String get settingsWidget;

  /// No description provided for @settingsWidgetShown.
  ///
  /// In en, this message translates to:
  /// **'Shown on the home screen'**
  String get settingsWidgetShown;

  /// No description provided for @settingsWidgetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn activity recording on or off right from your home screen'**
  String get settingsWidgetSubtitle;

  /// No description provided for @settingsHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get settingsHide;

  /// No description provided for @settingsShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get settingsShow;

  /// No description provided for @settingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsNewReply.
  ///
  /// In en, this message translates to:
  /// **'You have a new reply'**
  String get settingsNewReply;

  /// No description provided for @settingsInquirySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send us bug reports and requests'**
  String get settingsInquirySubtitle;

  /// No description provided for @settingsPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'What information we collect and how we use it'**
  String get settingsPrivacySubtitle;

  /// No description provided for @settingsTutorialAgain.
  ///
  /// In en, this message translates to:
  /// **'View the guide again'**
  String get settingsTutorialAgain;

  /// No description provided for @settingsTutorialAgainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows the explanation of each screen again'**
  String get settingsTutorialAgainSubtitle;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(String version);

  /// No description provided for @settingsTutorialConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'View the guide\nagain?'**
  String get settingsTutorialConfirmTitle;

  /// No description provided for @settingsTutorialConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The guide starts when you return to the home screen.\nThe guides for other screens will also show again when you open them.'**
  String get settingsTutorialConfirmMessage;

  /// No description provided for @settingsTutorialConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get settingsTutorialConfirmButton;

  /// No description provided for @settingsRecordFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start recording. Please allow location access.'**
  String get settingsRecordFailed;

  /// No description provided for @settingsAllowInDeviceSettings.
  ///
  /// In en, this message translates to:
  /// **'Allow it in your device settings'**
  String get settingsAllowInDeviceSettings;

  /// No description provided for @settingsChangeInDeviceSettings.
  ///
  /// In en, this message translates to:
  /// **'Change it in your device settings'**
  String get settingsChangeInDeviceSettings;

  /// No description provided for @settingsLocationAllowHelp.
  ///
  /// In en, this message translates to:
  /// **'Recording can\'t start because location access isn\'t allowed. In your device settings, open Permissions → Location and choose \"Allow only while using the app\".\n\nWith \"Allow only while using the app\", recording continues even after you close the app.'**
  String get settingsLocationAllowHelp;

  /// No description provided for @settingsLocationRevokeHelp.
  ///
  /// In en, this message translates to:
  /// **'Turn off location access in your device settings: set Permissions → Location to \"Don\'t allow\". When it\'s off, your activity history can\'t be recorded.'**
  String get settingsLocationRevokeHelp;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @settingsOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenSettings;

  /// No description provided for @settingsActivityAllowHelp.
  ///
  /// In en, this message translates to:
  /// **'Turn on physical activity access in your device settings: set Permissions → Physical activity to \"Allow\".'**
  String get settingsActivityAllowHelp;

  /// No description provided for @settingsActivityRevokeHelp.
  ///
  /// In en, this message translates to:
  /// **'Turn off physical activity access in your device settings: set Permissions → Physical activity to \"Don\'t allow\". Your activity history still works when it\'s off; how you traveled will be estimated from your speed.'**
  String get settingsActivityRevokeHelp;

  /// No description provided for @settingsWidgetAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add it from your home screen'**
  String get settingsWidgetAddTitle;

  /// No description provided for @settingsWidgetAddHelp.
  ///
  /// In en, this message translates to:
  /// **'Long-press an empty spot on your home screen, then add this app\'s \"Activity history\" button from the widget list.'**
  String get settingsWidgetAddHelp;

  /// No description provided for @settingsWidgetRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove it from your home screen'**
  String get settingsWidgetRemoveTitle;

  /// No description provided for @settingsWidgetRemoveHelp.
  ///
  /// In en, this message translates to:
  /// **'Long-press the activity history on/off button on your home screen and choose \"Remove\".'**
  String get settingsWidgetRemoveHelp;

  /// No description provided for @planAiUsage.
  ///
  /// In en, this message translates to:
  /// **'AI usage'**
  String get planAiUsage;

  /// No description provided for @usageQuotaUsedUp.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used up this month\'s allowance. It resets at the start of next month.'**
  String get usageQuotaUsedUp;

  /// No description provided for @usageQuotaPointsHint.
  ///
  /// In en, this message translates to:
  /// **'Earn points in games and exchange them for tokens on the points page to keep using it.'**
  String get usageQuotaPointsHint;

  /// No description provided for @usageSeePoints.
  ///
  /// In en, this message translates to:
  /// **'See points & tokens'**
  String get usageSeePoints;

  /// No description provided for @usageNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get this month\'s usage'**
  String get usageNotLoaded;

  /// No description provided for @usageThisMonth.
  ///
  /// In en, this message translates to:
  /// **'AI usage this month'**
  String get usageThisMonth;

  /// No description provided for @usageTokens.
  ///
  /// In en, this message translates to:
  /// **'{used} / {limit} tokens'**
  String usageTokens(String used, String limit);

  /// No description provided for @usageResetsOn.
  ///
  /// In en, this message translates to:
  /// **'Resets on {date}'**
  String usageResetsOn(String date);

  /// No description provided for @usageExchangedTokens.
  ///
  /// In en, this message translates to:
  /// **'Tokens from points: {count} left'**
  String usageExchangedTokens(String count);

  /// No description provided for @usageExchangedTokensNote.
  ///
  /// In en, this message translates to:
  /// **'(Used after you\'ve used up the free monthly allowance)'**
  String get usageExchangedTokensNote;

  /// No description provided for @aiGeminiFeature.
  ///
  /// In en, this message translates to:
  /// **'A fast model that uses few tokens. If it\'s temporarily unavailable, for example when many people are using it, the app waits a moment and retries automatically.'**
  String get aiGeminiFeature;

  /// No description provided for @aiGeminiWriting.
  ///
  /// In en, this message translates to:
  /// **'Tends to stay faithful to the events in your diary and rarely adds anything that isn\'t there. For long periods, the later part may read close to your original diary text.'**
  String get aiGeminiWriting;

  /// No description provided for @aiGeminiData.
  ///
  /// In en, this message translates to:
  /// **'The diary content you send isn\'t used to train Google\'s models (it may be kept for a certain period to check for abuse).'**
  String get aiGeminiData;

  /// No description provided for @aiGptFeature.
  ///
  /// In en, this message translates to:
  /// **'A small model from OpenAI. It rarely mixes up dates or events, and is expected to use more tokens than Gemini.'**
  String get aiGptFeature;

  /// No description provided for @aiGptWriting.
  ///
  /// In en, this message translates to:
  /// **'Tends to write smooth, well-connected text. It may add a remark that isn\'t in your diary, so please check before saving.'**
  String get aiGptWriting;

  /// No description provided for @aiGptData.
  ///
  /// In en, this message translates to:
  /// **'The diary content you send isn\'t used to train OpenAI\'s models (it may be kept for up to 30 days to check for abuse).'**
  String get aiGptData;

  /// No description provided for @aiModelWritesWith.
  ///
  /// In en, this message translates to:
  /// **'Writes with {model}'**
  String aiModelWritesWith(String model);

  /// No description provided for @aiDifferenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Gemini vs. GPT'**
  String get aiDifferenceTitle;

  /// No description provided for @aiSeePrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'See the Privacy Policy for details'**
  String get aiSeePrivacyPolicy;

  /// No description provided for @aiFeature.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get aiFeature;

  /// No description provided for @aiWritingStyle.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get aiWritingStyle;

  /// No description provided for @aiDataHandling.
  ///
  /// In en, this message translates to:
  /// **'How your diary is handled'**
  String get aiDataHandling;

  /// No description provided for @aiChooseAi.
  ///
  /// In en, this message translates to:
  /// **'AI to use'**
  String get aiChooseAi;

  /// No description provided for @aiSeeDifference.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get aiSeeDifference;

  /// No description provided for @aiBlockedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your selection may include content that can\'t be sent to the AI (such as requests for how to commit illegal or violent acts). Please review what you selected.'**
  String get aiBlockedGeneric;

  /// No description provided for @aiBlockedIn.
  ///
  /// In en, this message translates to:
  /// **'{sources} may include content that can\'t be sent to the AI (such as requests for how to commit illegal or violent acts). Please review it.'**
  String aiBlockedIn(String sources);

  /// 見直す場所を並べるときの区切り
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get aiBlockedJoin;

  /// No description provided for @aiBlockedNote.
  ///
  /// In en, this message translates to:
  /// **'\"Anything else to add\"'**
  String get aiBlockedNote;

  /// No description provided for @aiBlockedCustom.
  ///
  /// In en, this message translates to:
  /// **'\"Writing instructions\"'**
  String get aiBlockedCustom;

  /// No description provided for @aiBlockedMemos.
  ///
  /// In en, this message translates to:
  /// **'\"Notes\"'**
  String get aiBlockedMemos;

  /// No description provided for @aiBlockedPosts.
  ///
  /// In en, this message translates to:
  /// **'the selected \"X posts\"'**
  String get aiBlockedPosts;

  /// No description provided for @aiBlockedTimeline.
  ///
  /// In en, this message translates to:
  /// **'the selected \"activity history\"'**
  String get aiBlockedTimeline;

  /// No description provided for @aiBlockedDiaries.
  ///
  /// In en, this message translates to:
  /// **'the selected \"diary\" entries'**
  String get aiBlockedDiaries;

  /// No description provided for @aiBlockedMessage.
  ///
  /// In en, this message translates to:
  /// **'the \"message\" you sent'**
  String get aiBlockedMessage;

  /// No description provided for @pointsTitle.
  ///
  /// In en, this message translates to:
  /// **'Points & games'**
  String get pointsTitle;

  /// No description provided for @pointsTutorialBody.
  ///
  /// In en, this message translates to:
  /// **'Points you earn by playing games can be exchanged for \"tokens\", which the AI uses to write your diary.\n\nOn this screen, you can link the app to your account.'**
  String get pointsTutorialBody;

  /// No description provided for @pointsTutorialHelp.
  ///
  /// In en, this message translates to:
  /// **'You can check the details of points and tokens anytime from \"?\" at the top right.'**
  String get pointsTutorialHelp;

  /// No description provided for @pointsHowTo.
  ///
  /// In en, this message translates to:
  /// **'How points and tokens work'**
  String get pointsHowTo;

  /// No description provided for @pointsPlayGames.
  ///
  /// In en, this message translates to:
  /// **'Play games to earn points'**
  String get pointsPlayGames;

  /// No description provided for @pointsNeedAccount.
  ///
  /// In en, this message translates to:
  /// **'You need an account to earn points.'**
  String get pointsNeedAccount;

  /// No description provided for @pointsExchangeInfo.
  ///
  /// In en, this message translates to:
  /// **'Points can be exchanged for \"tokens\", which the AI uses to write your diary.'**
  String get pointsExchangeInfo;

  /// No description provided for @pointsEarnByPlaying.
  ///
  /// In en, this message translates to:
  /// **'You earn points by playing games.'**
  String get pointsEarnByPlaying;

  /// No description provided for @pointsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the page'**
  String get pointsOpenFailed;

  /// No description provided for @pointsLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked to your account'**
  String get pointsLinked;

  /// No description provided for @pointsBalanceNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your token balance'**
  String get pointsBalanceNotLoaded;

  /// No description provided for @pointsBalance.
  ///
  /// In en, this message translates to:
  /// **'Token balance: {count}'**
  String pointsBalance(String count);

  /// No description provided for @pointsExchange.
  ///
  /// In en, this message translates to:
  /// **'Exchange points'**
  String get pointsExchange;

  /// No description provided for @pointsUnlinkDevice.
  ///
  /// In en, this message translates to:
  /// **'Unlink this device'**
  String get pointsUnlinkDevice;

  /// No description provided for @pointsUnlinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink this device?'**
  String get pointsUnlinkTitle;

  /// No description provided for @pointsUnlinkMessage.
  ///
  /// In en, this message translates to:
  /// **'This device will no longer be able to use your account\'s tokens. Your token balance stays in your account. This device will also be removed from the device list on the points page.'**
  String get pointsUnlinkMessage;

  /// No description provided for @pointsCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get pointsCancelAction;

  /// No description provided for @pointsUnlinkConfirm.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get pointsUnlinkConfirm;

  /// No description provided for @pointsLinkAccount.
  ///
  /// In en, this message translates to:
  /// **'Link to your account'**
  String get pointsLinkAccount;

  /// No description provided for @pointsCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'The code has expired. Please get a new one.'**
  String get pointsCodeExpired;

  /// No description provided for @pointsCodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get a code. Check your connection and try again.'**
  String get pointsCodeFailed;

  /// No description provided for @pointsStep1.
  ///
  /// In en, this message translates to:
  /// **'Get a 6-digit code with the button below'**
  String get pointsStep1;

  /// No description provided for @pointsStep2.
  ///
  /// In en, this message translates to:
  /// **'Log in to the points page (create an account if you don\'t have one) and enter the code'**
  String get pointsStep2;

  /// No description provided for @pointsStep3.
  ///
  /// In en, this message translates to:
  /// **'On the confirmation screen, check that it\'s this device and link it'**
  String get pointsStep3;

  /// No description provided for @pointsGetCode.
  ///
  /// In en, this message translates to:
  /// **'Get code'**
  String get pointsGetCode;

  /// No description provided for @pointsOpenPage.
  ///
  /// In en, this message translates to:
  /// **'Open the points page'**
  String get pointsOpenPage;

  /// No description provided for @pointsEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Log in to the points page and enter this code.'**
  String get pointsEnterCode;

  /// No description provided for @pointsCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get pointsCopyCode;

  /// No description provided for @pointsCodeValid.
  ///
  /// In en, this message translates to:
  /// **'The code is valid for 10 minutes. '**
  String get pointsCodeValid;

  /// No description provided for @pointsCodeNote.
  ///
  /// In en, this message translates to:
  /// **'This screen changes automatically once linking is done. Never enter a code you didn\'t get yourself.'**
  String get pointsCodeNote;

  /// No description provided for @pointsOpenAndLink.
  ///
  /// In en, this message translates to:
  /// **'Open the points page and link'**
  String get pointsOpenAndLink;

  /// No description provided for @pointsCodeSemantics.
  ///
  /// In en, this message translates to:
  /// **'Code {digits}'**
  String pointsCodeSemantics(String digits);

  /// No description provided for @guideStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Create an account on the points page'**
  String get guideStep1Title;

  /// No description provided for @guideStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Open the points page\" to open it.\nCreate an account there.'**
  String get guideStep1Body;

  /// No description provided for @guideStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Earn points in games'**
  String get guideStep2Title;

  /// No description provided for @guideStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Play games made by this app\'s developer, linked to the same account, to earn points.\nThe list of games is on the points page.'**
  String get guideStep2Body;

  /// No description provided for @guideStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Exchange points for tokens'**
  String get guideStep3Title;

  /// No description provided for @guideStep3Body.
  ///
  /// In en, this message translates to:
  /// **'You can exchange your points for tokens on the points page.'**
  String get guideStep3Body;

  /// No description provided for @guideStep4Title.
  ///
  /// In en, this message translates to:
  /// **'Get a code in the app'**
  String get guideStep4Title;

  /// No description provided for @guideStep4Body.
  ///
  /// In en, this message translates to:
  /// **'On this app\'s \"Points & games\" screen, tap \"Get code\" to show a 6-digit code.\nThe code is valid for 10 minutes.'**
  String get guideStep4Body;

  /// No description provided for @guideStep5Title.
  ///
  /// In en, this message translates to:
  /// **'Enter the code on the points page'**
  String get guideStep5Title;

  /// No description provided for @guideStep5Body.
  ///
  /// In en, this message translates to:
  /// **'Log in to the points page and enter the code to link this app to your account.'**
  String get guideStep5Body;

  /// No description provided for @guideStep6Title.
  ///
  /// In en, this message translates to:
  /// **'Your tokens become available'**
  String get guideStep6Title;

  /// No description provided for @guideStep6Body.
  ///
  /// In en, this message translates to:
  /// **'Once linked, your token balance appears on this screen.'**
  String get guideStep6Body;

  /// No description provided for @guideIntro.
  ///
  /// In en, this message translates to:
  /// **'You earn points by playing games.\nPoints can be exchanged for \"tokens\", which the AI uses to write your diary.\nYou need an account to earn points.'**
  String get guideIntro;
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
