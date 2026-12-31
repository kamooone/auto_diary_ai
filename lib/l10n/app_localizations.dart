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
  /// **'The developer of this app is Japanese, so we cannot guarantee the quality of the text the AI writes in English. You can change the language in Settings, under \"Language\".'**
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

  /// チュートリアルを飛ばすボタン(画面の右上に、吹き出しとは別に出す)
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tutorialSkip;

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

  /// No description provided for @settingsAdPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy settings'**
  String get settingsAdPrivacy;

  /// No description provided for @settingsAdPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change your consent for ads'**
  String get settingsAdPrivacySubtitle;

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

  /// No description provided for @settingsLocationAllowHelpIos.
  ///
  /// In en, this message translates to:
  /// **'Recording isn\'t possible because location access isn\'t allowed. Tap \"Open settings\", then under \"Location\" on the screen that appears, choose to allow access while using the app or always.\n\nIf you always allow it, recording continues even after the app is fully quit.'**
  String get settingsLocationAllowHelpIos;

  /// No description provided for @settingsLocationRevokeHelpIos.
  ///
  /// In en, this message translates to:
  /// **'Turn off location access in your device\'s Settings. Tap \"Open settings\", then under \"Location\" on the screen that appears, choose not to allow access. When it\'s off, your activity history can\'t be recorded.'**
  String get settingsLocationRevokeHelpIos;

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
  /// **'A fast model that uses few tokens when there are few photos. With many photos, GPT may use fewer. If it\'s temporarily unavailable, for example when many people are using it, the app waits a moment and retries automatically.'**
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
  /// **'A model from OpenAI. It is AI from a different company than Gemini, and writes differently. With many photos, it may use fewer tokens than Gemini.'**
  String get aiGptFeature;

  /// No description provided for @aiGptWriting.
  ///
  /// In en, this message translates to:
  /// **'Writes in a different style from Gemini. It may add a remark that isn\'t in your diary, so please check before saving.'**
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

  /// No description provided for @shareSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get shareSaved;

  /// No description provided for @sharePickDateTime.
  ///
  /// In en, this message translates to:
  /// **'Please choose a date and time'**
  String get sharePickDateTime;

  /// No description provided for @shareConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Check the post'**
  String get shareConfirmTitle;

  /// No description provided for @shareText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get shareText;

  /// No description provided for @shareTextUnavailable.
  ///
  /// In en, this message translates to:
  /// **'(Couldn\'t get the text)'**
  String get shareTextUnavailable;

  /// No description provided for @sharePickDateTimeButton.
  ///
  /// In en, this message translates to:
  /// **'Choose date and time'**
  String get sharePickDateTimeButton;

  /// No description provided for @shareEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get shareEditTitle;

  /// No description provided for @sharePostContent.
  ///
  /// In en, this message translates to:
  /// **'Post text'**
  String get sharePostContent;

  /// No description provided for @shareDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get shareDate;

  /// No description provided for @shareTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get shareTime;

  /// No description provided for @commonSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSaveAction;

  /// No description provided for @shareNoFuture.
  ///
  /// In en, this message translates to:
  /// **'You can\'t choose a future date and time'**
  String get shareNoFuture;

  /// No description provided for @commonCouldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save'**
  String get commonCouldNotSave;

  /// No description provided for @commonCouldNotDelete.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete'**
  String get commonCouldNotDelete;

  /// No description provided for @shareListTutorialBody.
  ///
  /// In en, this message translates to:
  /// **'Posts you shared from X and saved appear here.\n\nYou can also edit them, change their date and time, or delete them.'**
  String get shareListTutorialBody;

  /// No description provided for @shareListTutorialHelp.
  ///
  /// In en, this message translates to:
  /// **'You can check how to share from X anytime from \"?\" at the top right.'**
  String get shareListTutorialHelp;

  /// No description provided for @shareHowTo.
  ///
  /// In en, this message translates to:
  /// **'How to share from X'**
  String get shareHowTo;

  /// No description provided for @shareLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load posts'**
  String get shareLoadFailed;

  /// No description provided for @shareEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved X posts'**
  String get shareEmpty;

  /// No description provided for @shareNoText.
  ///
  /// In en, this message translates to:
  /// **'(No text)'**
  String get shareNoText;

  /// No description provided for @shareDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post deleted'**
  String get shareDeleted;

  /// No description provided for @shareDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this post?'**
  String get shareDeleteTitle;

  /// No description provided for @shareGuide1Title.
  ///
  /// In en, this message translates to:
  /// **'Open the post you want to save in the X app'**
  String get shareGuide1Title;

  /// No description provided for @shareGuide1Body.
  ///
  /// In en, this message translates to:
  /// **'Show the post you want to use for your diary in the X app.'**
  String get shareGuide1Body;

  /// No description provided for @shareGuide2Title.
  ///
  /// In en, this message translates to:
  /// **'Tap the post\'s \"Share\" button'**
  String get shareGuide2Title;

  /// No description provided for @shareGuide2Body.
  ///
  /// In en, this message translates to:
  /// **'Of the buttons under the post, tap the rightmost one, which looks like this.'**
  String get shareGuide2Body;

  /// No description provided for @shareGuide3Title.
  ///
  /// In en, this message translates to:
  /// **'Choose this app from the share list'**
  String get shareGuide3Title;

  /// appName は、端末の共有先の一覧に出るアプリの名前(今は日本語の「あなたの軌跡」だけ)
  ///
  /// In en, this message translates to:
  /// **'Choose \"{appName}\" from the share list.\nIf you can\'t find it, expand the app list with \"More\" or a similar option.'**
  String shareGuide3Body(String appName);

  /// No description provided for @shareGuide4Title.
  ///
  /// In en, this message translates to:
  /// **'Check the post'**
  String get shareGuide4Title;

  /// No description provided for @shareGuide4Body.
  ///
  /// In en, this message translates to:
  /// **'This app opens and shows \"Check the post\".\nMake sure the text of the post is correct.'**
  String get shareGuide4Body;

  /// No description provided for @shareGuide5Title.
  ///
  /// In en, this message translates to:
  /// **'Choose the date and time'**
  String get shareGuide5Title;

  /// No description provided for @shareGuide5Body.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Choose date and time\" and choose when this post should be saved as.\nWhen you write a diary, it\'s used as a post from that date and time.'**
  String get shareGuide5Body;

  /// No description provided for @shareGuide6Title.
  ///
  /// In en, this message translates to:
  /// **'Tap OK to save'**
  String get shareGuide6Title;

  /// No description provided for @shareGuide6Body.
  ///
  /// In en, this message translates to:
  /// **'Saved posts appear on this \"X posts\" screen.\nFrom here you can delete them, edit them, or change their date and time.'**
  String get shareGuide6Body;

  /// No description provided for @shareGuideIntro.
  ///
  /// In en, this message translates to:
  /// **'Save X posts in this app and use them as material for your diary.'**
  String get shareGuideIntro;

  /// No description provided for @tlDurationHm.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String tlDurationHm(int hours, int minutes);

  /// No description provided for @tlDurationM.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String tlDurationM(int minutes);

  /// No description provided for @tlUnknownPlace.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the place name'**
  String get tlUnknownPlace;

  /// No description provided for @tlEstimated.
  ///
  /// In en, this message translates to:
  /// **'{name} (estimated)'**
  String tlEstimated(String name);

  /// No description provided for @tlSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'{name} (connection failed)'**
  String tlSearchFailed(String name);

  /// No description provided for @tlNotFound.
  ///
  /// In en, this message translates to:
  /// **'{name} (not found; you can also add it yourself)'**
  String tlNotFound(String name);

  /// No description provided for @tlMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get tlMove;

  /// No description provided for @tlMoveBy.
  ///
  /// In en, this message translates to:
  /// **'Moved by {mode}'**
  String tlMoveBy(String mode);

  /// No description provided for @tlMoveByEstimated.
  ///
  /// In en, this message translates to:
  /// **'Moved by {mode} (estimated)'**
  String tlMoveByEstimated(String mode);

  /// No description provided for @tlAbout.
  ///
  /// In en, this message translates to:
  /// **'about {distance}'**
  String tlAbout(String distance);

  /// No description provided for @tlRecordingOff.
  ///
  /// In en, this message translates to:
  /// **'Activity recording off'**
  String get tlRecordingOff;

  /// No description provided for @transportWalk.
  ///
  /// In en, this message translates to:
  /// **'walking'**
  String get transportWalk;

  /// No description provided for @transportBicycle.
  ///
  /// In en, this message translates to:
  /// **'bicycle'**
  String get transportBicycle;

  /// No description provided for @transportVehicle.
  ///
  /// In en, this message translates to:
  /// **'vehicle'**
  String get transportVehicle;

  /// No description provided for @transportCar.
  ///
  /// In en, this message translates to:
  /// **'car'**
  String get transportCar;

  /// No description provided for @transportBus.
  ///
  /// In en, this message translates to:
  /// **'bus'**
  String get transportBus;

  /// No description provided for @transportTrain.
  ///
  /// In en, this message translates to:
  /// **'train'**
  String get transportTrain;

  /// No description provided for @transportOther.
  ///
  /// In en, this message translates to:
  /// **'other'**
  String get transportOther;

  /// No description provided for @permLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get permLater;

  /// No description provided for @activityPermTitle.
  ///
  /// In en, this message translates to:
  /// **'About physical activity access'**
  String get activityPermTitle;

  /// No description provided for @activityPermBody.
  ///
  /// In en, this message translates to:
  /// **'To automatically record how you travel, such as walking, cycling, or riding a vehicle, the app uses your device\'s \"physical activity\" information.\n\nPlease choose \"Allow\" in the prompt that appears next.\n\nYou can use the activity history without allowing it. In that case, how you traveled will be estimated from your speed.'**
  String get activityPermBody;

  /// No description provided for @locationPermTitle.
  ///
  /// In en, this message translates to:
  /// **'About location use'**
  String get locationPermTitle;

  /// No description provided for @locationPermBody.
  ///
  /// In en, this message translates to:
  /// **'While \"Record activity history\" is on, the app gets your location in the background, even when the app is closed.\n\nYour location is used to create a record of the places you stayed and how you moved (activity history), and is stored on your device. The activity history can be used as material when you have the AI write your diary.\n\nThe activity history is sent to the AI service only when you choose it as material and have the AI write your diary. If you don\'t choose it, it isn\'t sent.\n\nWhile recording, a notification shows \"Recording your location\". You can turn it off anytime in Settings.\n\nPlease allow location access in the prompt that appears next.\n• If you choose \"While using the app\", recording continues even after you close the app.\n• If you don\'t want your location collected while the app isn\'t open, choose \"Only this time\" (recording stops when you close the app).'**
  String get locationPermBody;

  /// iOS向けの、位置情報の許可の前の説明(iOSは、記録のオン・オフがなく、位置情報を許可している間は記録する)
  ///
  /// In en, this message translates to:
  /// **'While you allow location access, the app gets your location in the background, even when the app is closed.\n\nYour location is used to create a record of the places you stayed and how you moved (activity history), and is stored on your device. The activity history can be used as material when you have the AI write your diary.\n\nThe activity history is sent to the AI service only when you choose it as material and have the AI write your diary. If you don\'t choose it, it isn\'t sent.\n\nWhile recording, an indicator at the top of the screen shows that your location is being used. To stop recording, change this app\'s location access to not allowed in your device\'s Settings.\n\nPlease allow location access in the prompt that appears next.\n• If you choose \"Allow While Using App\", recording continues even after you close the app.\n• After that, you may be asked whether to change to \"Always Allow\". With \"Always Allow\", recording continues even after the app is fully quit.\n• If you don\'t want your location collected while the app isn\'t open, choose \"Allow Once\" (recording stops when you close the app).'**
  String get locationPermBodyIos;

  /// No description provided for @permAgreeContinue.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get permAgreeContinue;

  /// No description provided for @recordStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Record your activity history?'**
  String get recordStartTitle;

  /// No description provided for @recordStartBody.
  ///
  /// In en, this message translates to:
  /// **'When it\'s on, a record of the places you stayed and how you moved (activity history) is saved on your device. Recording continues even when the app is closed (if you chose \"While using the app\" when allowing access).\n\nWhile recording, a notification shows \"Recording your location\". You can turn it off anytime with \"Record activity history\" in Settings.\n\nIf you choose \"Later\", nothing is recorded. You can turn it on anytime in Settings.'**
  String get recordStartBody;

  /// No description provided for @recordTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on recording'**
  String get recordTurnOn;

  /// No description provided for @notifRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording your location'**
  String get notifRecording;

  /// 建物の階(地上)。floors は「2」や「1・2」
  ///
  /// In en, this message translates to:
  /// **'Floor {floors}'**
  String placeFloor(String floors);

  /// 建物の階(地下)
  ///
  /// In en, this message translates to:
  /// **'Basement {floors}'**
  String placeBasement(String floors);

  /// No description provided for @placeCatStation.
  ///
  /// In en, this message translates to:
  /// **'Station'**
  String get placeCatStation;

  /// No description provided for @placeCatCafe.
  ///
  /// In en, this message translates to:
  /// **'Café'**
  String get placeCatCafe;

  /// No description provided for @placeCatRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get placeCatRestaurant;

  /// No description provided for @placeCatFastFood.
  ///
  /// In en, this message translates to:
  /// **'Fast food'**
  String get placeCatFastFood;

  /// No description provided for @placeCatBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get placeCatBar;

  /// No description provided for @placeCatPub.
  ///
  /// In en, this message translates to:
  /// **'Pub'**
  String get placeCatPub;

  /// No description provided for @placeCatConvenience.
  ///
  /// In en, this message translates to:
  /// **'Convenience store'**
  String get placeCatConvenience;

  /// No description provided for @placeCatSupermarket.
  ///
  /// In en, this message translates to:
  /// **'Supermarket'**
  String get placeCatSupermarket;

  /// No description provided for @placeCatDepartmentStore.
  ///
  /// In en, this message translates to:
  /// **'Department store'**
  String get placeCatDepartmentStore;

  /// No description provided for @placeCatMall.
  ///
  /// In en, this message translates to:
  /// **'Shopping mall'**
  String get placeCatMall;

  /// No description provided for @placeCatBakery.
  ///
  /// In en, this message translates to:
  /// **'Bakery'**
  String get placeCatBakery;

  /// No description provided for @placeCatBooks.
  ///
  /// In en, this message translates to:
  /// **'Bookstore'**
  String get placeCatBooks;

  /// No description provided for @placeCatClothes.
  ///
  /// In en, this message translates to:
  /// **'Clothing store'**
  String get placeCatClothes;

  /// No description provided for @placeCatHairdresser.
  ///
  /// In en, this message translates to:
  /// **'Hair salon'**
  String get placeCatHairdresser;

  /// No description provided for @placeCatChemist.
  ///
  /// In en, this message translates to:
  /// **'Drugstore'**
  String get placeCatChemist;

  /// No description provided for @placeCatPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get placeCatPharmacy;

  /// No description provided for @placeCatHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get placeCatHospital;

  /// No description provided for @placeCatClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get placeCatClinic;

  /// No description provided for @placeCatDentist.
  ///
  /// In en, this message translates to:
  /// **'Dentist'**
  String get placeCatDentist;

  /// No description provided for @placeCatSchool.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get placeCatSchool;

  /// No description provided for @placeCatUniversity.
  ///
  /// In en, this message translates to:
  /// **'University'**
  String get placeCatUniversity;

  /// No description provided for @placeCatLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get placeCatLibrary;

  /// No description provided for @placeCatBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get placeCatBank;

  /// No description provided for @placeCatPostOffice.
  ///
  /// In en, this message translates to:
  /// **'Post office'**
  String get placeCatPostOffice;

  /// No description provided for @placeCatCinema.
  ///
  /// In en, this message translates to:
  /// **'Cinema'**
  String get placeCatCinema;

  /// No description provided for @placeCatWorship.
  ///
  /// In en, this message translates to:
  /// **'Place of worship'**
  String get placeCatWorship;

  /// No description provided for @placeCatFuel.
  ///
  /// In en, this message translates to:
  /// **'Gas station'**
  String get placeCatFuel;

  /// No description provided for @placeCatHotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get placeCatHotel;

  /// No description provided for @placeCatMuseum.
  ///
  /// In en, this message translates to:
  /// **'Museum'**
  String get placeCatMuseum;

  /// No description provided for @placeCatAttraction.
  ///
  /// In en, this message translates to:
  /// **'Attraction'**
  String get placeCatAttraction;

  /// No description provided for @placeCatPark.
  ///
  /// In en, this message translates to:
  /// **'Park'**
  String get placeCatPark;

  /// No description provided for @placeCatGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get placeCatGym;

  /// No description provided for @placeCatSports.
  ///
  /// In en, this message translates to:
  /// **'Sports center'**
  String get placeCatSports;

  /// No description provided for @placeCatShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get placeCatShop;

  /// No description provided for @placeCatOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get placeCatOffice;

  /// No description provided for @mapWidgetAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Show a button on the home screen?'**
  String get mapWidgetAskTitle;

  /// No description provided for @mapWidgetAskBody.
  ///
  /// In en, this message translates to:
  /// **'You can show a button on your home screen to turn activity recording on or off.\nWith it, you can switch it right away.\n\nYou can also add it later from Settings.'**
  String get mapWidgetAskBody;

  /// No description provided for @mapDontShow.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show'**
  String get mapDontShow;

  /// No description provided for @mapTutorialBody.
  ///
  /// In en, this message translates to:
  /// **'The map shows your current location and the route you took on the selected day.\n* Location access is required to record your activity history.'**
  String get mapTutorialBody;

  /// No description provided for @mapTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get mapTimeline;

  /// No description provided for @mapTimelineTutorialBody.
  ///
  /// In en, this message translates to:
  /// **'The day\'s stays and moves are listed here.\nThe activity history isn\'t always accurate, so you can fix place names and how you traveled with the pencil button.\nThis timeline can be used when you have the AI write your diary.'**
  String get mapTimelineTutorialBody;

  /// No description provided for @mapStayNumber.
  ///
  /// In en, this message translates to:
  /// **'Stay {number}'**
  String mapStayNumber(int number);

  /// No description provided for @mapNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No activity history for this day'**
  String get mapNoHistory;

  /// No description provided for @mapDeleteStayTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this stay?'**
  String get mapDeleteStayTitle;

  /// No description provided for @mapDeleteMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this move?'**
  String get mapDeleteMoveTitle;

  /// No description provided for @mapDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'The location data for that time will also be deleted from your device. This can\'t be undone.'**
  String get mapDeleteMessage;

  /// No description provided for @mapEditTransport.
  ///
  /// In en, this message translates to:
  /// **'Edit how you traveled'**
  String get mapEditTransport;

  /// No description provided for @mapEditPlace.
  ///
  /// In en, this message translates to:
  /// **'Edit place'**
  String get mapEditPlace;

  /// No description provided for @mapPlacesLoading.
  ///
  /// In en, this message translates to:
  /// **'Getting the places you visited. Please wait.'**
  String get mapPlacesLoading;

  /// No description provided for @mapChoosePlace.
  ///
  /// In en, this message translates to:
  /// **'Choose the place you visited'**
  String get mapChoosePlace;

  /// No description provided for @mapNotInList.
  ///
  /// In en, this message translates to:
  /// **'Not in this list'**
  String get mapNotInList;

  /// No description provided for @mapKeepName.
  ///
  /// In en, this message translates to:
  /// **'Keep \"{name}\"'**
  String mapKeepName(String name);

  /// No description provided for @mapEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter it yourself'**
  String get mapEnterManually;

  /// No description provided for @mapResetAuto.
  ///
  /// In en, this message translates to:
  /// **'Back to automatic'**
  String get mapResetAuto;

  /// No description provided for @mapOsmCredit.
  ///
  /// In en, this message translates to:
  /// **'Place data: © OpenStreetMap contributors'**
  String get mapOsmCredit;

  /// No description provided for @mapConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get mapConnectionFailed;

  /// No description provided for @mapPlacesFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the places you visited.\nPlease try again when you\'re online.'**
  String get mapPlacesFailedBody;

  /// No description provided for @mapRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get mapRetry;

  /// No description provided for @mapRegisterTitle.
  ///
  /// In en, this message translates to:
  /// **'Register this place?'**
  String get mapRegisterTitle;

  /// No description provided for @mapRegisterRenameBody.
  ///
  /// In en, this message translates to:
  /// **'If you register it, the saved name will change to \"{name}\".\nIf not, only this stay will be \"{name}\".'**
  String mapRegisterRenameBody(String name);

  /// No description provided for @mapRegisterNewBody.
  ///
  /// In en, this message translates to:
  /// **'From now on, \"{name}\" will be shown whenever you visit this place.\nIf not, only this stay will be \"{name}\", and next time the place will be looked up again.'**
  String mapRegisterNewBody(String name);

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @mapChooseTransport.
  ///
  /// In en, this message translates to:
  /// **'Choose how you traveled'**
  String get mapChooseTransport;

  /// No description provided for @mapWriteOwnText.
  ///
  /// In en, this message translates to:
  /// **'Write your own description'**
  String get mapWriteOwnText;

  /// No description provided for @mapTransportExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rode in Alex\'s car'**
  String get mapTransportExample;

  /// No description provided for @mapResetEstimate.
  ///
  /// In en, this message translates to:
  /// **'Back to automatic estimate'**
  String get mapResetEstimate;

  /// No description provided for @mapEditMoveText.
  ///
  /// In en, this message translates to:
  /// **'Edit the move description'**
  String get mapEditMoveText;

  /// No description provided for @mapEditPlaceName.
  ///
  /// In en, this message translates to:
  /// **'Edit place name'**
  String get mapEditPlaceName;

  /// No description provided for @mapPlaceExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Home, Blue Café'**
  String get mapPlaceExample;

  /// No description provided for @mapPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get mapPreviousDay;

  /// No description provided for @mapNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get mapNextDay;

  /// No description provided for @mapPlacesFetching.
  ///
  /// In en, this message translates to:
  /// **'Getting the places you visited…'**
  String get mapPlacesFetching;

  /// No description provided for @mapSomePlacesFailed.
  ///
  /// In en, this message translates to:
  /// **'Some places you visited couldn\'t be found'**
  String get mapSomePlacesFailed;

  /// No description provided for @xRecallNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Your past posts (tweets)'**
  String get xRecallNotifTitle;

  /// No description provided for @xRecallNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what you posted (tweeted) in the past. Tap to take a look.'**
  String get xRecallNotifBody;

  /// No description provided for @xRecallChannel.
  ///
  /// In en, this message translates to:
  /// **'Past posts (tweets)'**
  String get xRecallChannel;

  /// No description provided for @xFilterYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get xFilterYear;

  /// No description provided for @xFilterMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get xFilterMonth;

  /// No description provided for @xFilterDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get xFilterDay;

  /// No description provided for @xFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get xFilterAll;

  /// No description provided for @xDayNumber.
  ///
  /// In en, this message translates to:
  /// **'{day}'**
  String xDayNumber(int day);

  /// No description provided for @xSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search posts'**
  String get xSearchHint;

  /// No description provided for @xGuide1Title.
  ///
  /// In en, this message translates to:
  /// **'Request your archive on X'**
  String get xGuide1Title;

  /// No description provided for @xGuide1Body.
  ///
  /// In en, this message translates to:
  /// **'On X, open \"Settings and privacy\" → \"Your account\" → \"Download an archive of your data\".\nVerify your identity and request the archive.'**
  String get xGuide1Body;

  /// No description provided for @xGuide2Title.
  ///
  /// In en, this message translates to:
  /// **'Wait until it\'s ready'**
  String get xGuide2Title;

  /// No description provided for @xGuide2Body.
  ///
  /// In en, this message translates to:
  /// **'Preparing the archive can take a day or more.\nX will notify you or send an email when it\'s ready.'**
  String get xGuide2Body;

  /// No description provided for @xGuide3Title.
  ///
  /// In en, this message translates to:
  /// **'Download the archive'**
  String get xGuide3Title;

  /// No description provided for @xGuide3Body.
  ///
  /// In en, this message translates to:
  /// **'Download the archive (a ZIP file) from the same screen.\nIf you have many posts, the file can be large. Watch your data usage and free space.'**
  String get xGuide3Body;

  /// No description provided for @xGuide4Title.
  ///
  /// In en, this message translates to:
  /// **'Extract only tweets.js from the ZIP file'**
  String get xGuide4Title;

  /// No description provided for @xGuide4Body.
  ///
  /// In en, this message translates to:
  /// **'Open the downloaded ZIP file with your device\'s Files app or similar, and extract only \"tweets.js\" from the \"data\" folder.\nNo other files are used. Extracting everything can take a long time, so we recommend extracting only \"tweets.js\".'**
  String get xGuide4Body;

  /// No description provided for @xGuide5Title.
  ///
  /// In en, this message translates to:
  /// **'Choose tweets.js in this app'**
  String get xGuide5Title;

  /// No description provided for @xGuide5Body.
  ///
  /// In en, this message translates to:
  /// **'On the \"Import X archive\" screen, tap \"Choose tweets.js\" and pick the \"tweets.js\" you extracted.'**
  String get xGuide5Body;

  /// No description provided for @xGuide6Title.
  ///
  /// In en, this message translates to:
  /// **'Choose the years to import'**
  String get xGuide6Title;

  /// No description provided for @xGuide6Body.
  ///
  /// In en, this message translates to:
  /// **'The number of posts found is shown for each year.\nChoose the years to import and tap \"Import\".\nImporting the same post again won\'t create duplicates.'**
  String get xGuide6Body;

  /// No description provided for @xGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'How to import your archive'**
  String get xGuideTitle;

  /// No description provided for @xGuideIntro.
  ///
  /// In en, this message translates to:
  /// **'On X, you can download a file (archive) containing your past posts.\nImport it into this app to use your past posts as material for your diary.'**
  String get xGuideIntro;

  /// No description provided for @xGuideNote.
  ///
  /// In en, this message translates to:
  /// **'X\'s screen names and steps may change.'**
  String get xGuideNote;

  /// No description provided for @xImportTutorialBody.
  ///
  /// In en, this message translates to:
  /// **'Import the file of your past posts (tweets) downloaded from X into this app.\n\nImported posts can be used as diary material and for daily notifications.'**
  String get xImportTutorialBody;

  /// No description provided for @xImportTutorialHelp.
  ///
  /// In en, this message translates to:
  /// **'You can check how to import your archive anytime from \"?\" at the top right.'**
  String get xImportTutorialHelp;

  /// No description provided for @xNoPostsFound.
  ///
  /// In en, this message translates to:
  /// **'No posts were found. Please choose tweets.js.'**
  String get xNoPostsFound;

  /// No description provided for @xBadFormat.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a tweets.js file. Please check the file.'**
  String get xBadFormat;

  /// No description provided for @xReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the file: {error}'**
  String xReadFailed(String error);

  /// No description provided for @xImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {added} posts (skipped as already imported: {skipped})\nYou can choose diary periods from {date}'**
  String xImported(int added, int skipped, String date);

  /// No description provided for @xImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t import: {error}'**
  String xImportFailed(String error);

  /// 「data / tweets.js」の前の文
  ///
  /// In en, this message translates to:
  /// **'In the archive you downloaded from X, choose '**
  String get xChooseIn;

  /// 「data / tweets.js」の後ろの文
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get xChooseAfter;

  /// No description provided for @xChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose tweets.js'**
  String get xChooseFile;

  /// No description provided for @xSeeHowTo.
  ///
  /// In en, this message translates to:
  /// **'See how to import'**
  String get xSeeHowTo;

  /// No description provided for @xLoadingLarge.
  ///
  /// In en, this message translates to:
  /// **'Loading… (large files take time)'**
  String get xLoadingLarge;

  /// No description provided for @xFoundPosts.
  ///
  /// In en, this message translates to:
  /// **'Found {count} posts. Choose the years to import.'**
  String xFoundPosts(int count);

  /// No description provided for @xCount.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String xCount(int count);

  /// No description provided for @xImportCount.
  ///
  /// In en, this message translates to:
  /// **'Import {count} posts'**
  String xImportCount(int count);

  /// No description provided for @xProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total}'**
  String xProgress(int done, int total);

  /// No description provided for @xDeletePostTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this post?'**
  String get xDeletePostTitle;

  /// No description provided for @xDeletePostBody.
  ///
  /// In en, this message translates to:
  /// **'Only the copy imported into this app is deleted. Your post on X stays.'**
  String get xDeletePostBody;

  /// No description provided for @xPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get xPost;

  /// No description provided for @xNoText.
  ///
  /// In en, this message translates to:
  /// **'(No text)'**
  String get xNoText;

  /// No description provided for @xPhotoCandidates.
  ///
  /// In en, this message translates to:
  /// **'These photos are candidates found from the post\'s date and time. If they\'re wrong, you can choose again.'**
  String get xPhotoCandidates;

  /// No description provided for @xPhotosChosen.
  ///
  /// In en, this message translates to:
  /// **'These are the photos you chose.'**
  String get xPhotosChosen;

  /// No description provided for @xResetPhotos.
  ///
  /// In en, this message translates to:
  /// **'Back to automatic suggestions'**
  String get xResetPhotos;

  /// No description provided for @xReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get xReply;

  /// No description provided for @xReplyTo.
  ///
  /// In en, this message translates to:
  /// **'Reply to @{name}'**
  String xReplyTo(String name);

  /// No description provided for @xRetweet.
  ///
  /// In en, this message translates to:
  /// **'Repost'**
  String get xRetweet;

  /// No description provided for @xQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get xQuote;

  /// No description provided for @xImages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 image} other{{count} images}}'**
  String xImages(int count);

  /// No description provided for @xHasVideo.
  ///
  /// In en, this message translates to:
  /// **'Has video'**
  String get xHasVideo;

  /// No description provided for @xDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all imported posts?'**
  String get xDeleteAllTitle;

  /// No description provided for @xDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'Only the copies imported into this app are deleted. Your posts on X and the archive file stay.'**
  String get xDeleteAllBody;

  /// No description provided for @xDeleteAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get xDeleteAllConfirm;

  /// No description provided for @xDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get xDeleteAll;

  /// 件数の後ろの単位(英語などは空)
  ///
  /// In en, this message translates to:
  /// **''**
  String get xCountUnit;

  /// No description provided for @xNoImported.
  ///
  /// In en, this message translates to:
  /// **'No imported posts'**
  String get xNoImported;

  /// No description provided for @xNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching posts'**
  String get xNoMatch;

  /// No description provided for @xRecallEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no posts (tweets) to show\nImport them from \"Import X archive\" in Settings'**
  String get xRecallEmpty;

  /// No description provided for @xRecallNoSameDay.
  ///
  /// In en, this message translates to:
  /// **'No posts (tweets) were found from this same date in past years'**
  String get xRecallNoSameDay;

  /// 丸の中の「○年」の単位(短く)
  ///
  /// In en, this message translates to:
  /// **'y'**
  String get xYearsAgoUnit;

  /// No description provided for @xYearsAgoToday.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year ago today} other{{years} years ago today}}'**
  String xYearsAgoToday(int years);

  /// No description provided for @xRecallMore.
  ///
  /// In en, this message translates to:
  /// **'More posts like these'**
  String get xRecallMore;

  /// No description provided for @xRecallRandom.
  ///
  /// In en, this message translates to:
  /// **'Randomly chosen from your past posts'**
  String get xRecallRandom;

  /// No description provided for @xRecallSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Get a daily notification about posts (tweets) imported from your X archive.\nTap it to see your posts from this day 1 year ago, 2 years ago, and so on, plus some random posts.'**
  String get xRecallSettingsIntro;

  /// No description provided for @xRecallNotImported.
  ///
  /// In en, this message translates to:
  /// **'Notifications aren\'t available because you haven\'t imported your X archive yet.\nOnce you import it, you can turn on daily notifications.'**
  String get xRecallNotImported;

  /// No description provided for @xNotifyDaily.
  ///
  /// In en, this message translates to:
  /// **'Notify me daily'**
  String get xNotifyDaily;

  /// No description provided for @xNeedImport.
  ///
  /// In en, this message translates to:
  /// **'Available after you import your X archive'**
  String get xNeedImport;

  /// No description provided for @xNotifyTime.
  ///
  /// In en, this message translates to:
  /// **'Notification time'**
  String get xNotifyTime;

  /// No description provided for @xNotifNotReady.
  ///
  /// In en, this message translates to:
  /// **'Notifications aren\'t ready. Please reopen the app and try again.'**
  String get xNotifNotReady;

  /// No description provided for @xNotifDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications aren\'t allowed. Please allow them in your device settings.'**
  String get xNotifDenied;

  /// No description provided for @xNotifFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t set up the notification. Please try again.'**
  String get xNotifFailed;

  /// No description provided for @dcDiaryDate.
  ///
  /// In en, this message translates to:
  /// **'Diary date'**
  String get dcDiaryDate;

  /// No description provided for @dcDiaryDateBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the date of the diary entry.'**
  String get dcDiaryDateBody;

  /// No description provided for @dcPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period to cover'**
  String get dcPeriod;

  /// No description provided for @dcPeriodBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the period of events to include in the diary.'**
  String get dcPeriodBody;

  /// No description provided for @dcModelTitle.
  ///
  /// In en, this message translates to:
  /// **'AI to use'**
  String get dcModelTitle;

  /// No description provided for @dcModelBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the AI that writes your diary.\nTap \"Compare\" to see the details.'**
  String get dcModelBody;

  /// No description provided for @dcUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'Token usage'**
  String get dcUsageTitle;

  /// No description provided for @dcUsageBody.
  ///
  /// In en, this message translates to:
  /// **'Shows this month\'s usage and your limit.\nIf the free monthly allowance runs out, see \"Points & games\" in Settings for how to keep using it.'**
  String get dcUsageBody;

  /// No description provided for @dcPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get dcPhotos;

  /// No description provided for @dcPhotosBody.
  ///
  /// In en, this message translates to:
  /// **'Choose photos to give the AI. The AI writes your diary based on them.\nThe photos you choose are sent to the AI service.\nDon\'t choose photos showing personal information, such as addresses or documents.\nSee the Privacy Policy for details.'**
  String get dcPhotosBody;

  /// No description provided for @dcSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'X posts, notes, and activity history'**
  String get dcSourcesTitle;

  /// No description provided for @dcSourcesBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the data to give the AI when it writes your diary.\nWhat you choose is sent to the AI service.\nThe activity history includes location information, such as your home.\nDon\'t choose anything containing personal information.'**
  String get dcSourcesBody;

  /// No description provided for @dcStyle.
  ///
  /// In en, this message translates to:
  /// **'Writing style'**
  String get dcStyle;

  /// No description provided for @dcStyleBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how the AI writes your diary.\nBesides blog style or bullet points, you can also describe your own.'**
  String get dcStyleBody;

  /// No description provided for @dcLengthTitle.
  ///
  /// In en, this message translates to:
  /// **'Approximate length'**
  String get dcLengthTitle;

  /// No description provided for @dcLengthBody.
  ///
  /// In en, this message translates to:
  /// **'You can set an approximate length. You can also leave it blank.'**
  String get dcLengthBody;

  /// No description provided for @dcNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Anything else to tell the AI'**
  String get dcNoteTitle;

  /// No description provided for @dcNoteBody.
  ///
  /// In en, this message translates to:
  /// **'You can tell the AI more about the day or how you\'d like it written.'**
  String get dcNoteBody;

  /// No description provided for @dcGenerateTitle.
  ///
  /// In en, this message translates to:
  /// **'Have the AI write it'**
  String get dcGenerateTitle;

  /// No description provided for @dcGenerateBody.
  ///
  /// In en, this message translates to:
  /// **'The AI starts writing your diary.\nIf the estimated tokens exceed your remaining tokens, it can\'t be written.'**
  String get dcGenerateBody;

  /// No description provided for @dcWriteWith.
  ///
  /// In en, this message translates to:
  /// **'Write with {model}'**
  String dcWriteWith(String model);

  /// No description provided for @dcWhichDay.
  ///
  /// In en, this message translates to:
  /// **'Which day?'**
  String get dcWhichDay;

  /// No description provided for @dcMaterials.
  ///
  /// In en, this message translates to:
  /// **'Diary material'**
  String get dcMaterials;

  /// No description provided for @dcMaterialsNote.
  ///
  /// In en, this message translates to:
  /// **'Only usable material is included'**
  String get dcMaterialsNote;

  /// No description provided for @dcNoPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts on this day'**
  String get dcNoPosts;

  /// No description provided for @dcMemos.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get dcMemos;

  /// No description provided for @dcNoMemos.
  ///
  /// In en, this message translates to:
  /// **'No notes on this day'**
  String get dcNoMemos;

  /// No description provided for @dcAddressCount.
  ///
  /// In en, this message translates to:
  /// **'Send address too: {count}'**
  String dcAddressCount(int count);

  /// No description provided for @dcCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'How you\'d like it written'**
  String get dcCustomLabel;

  /// No description provided for @dcCustomHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Focus on what I ate, in a polite tone, about 120 words'**
  String get dcCustomHint;

  /// No description provided for @dcNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Anything else to tell {model}'**
  String dcNoteLabel(String model);

  /// No description provided for @dcNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Focus on how much fun I had. Add a table of contents'**
  String get dcNoteHint;

  /// No description provided for @dcGenerateWith.
  ///
  /// In en, this message translates to:
  /// **'Have {model} write the diary'**
  String dcGenerateWith(String model);

  /// No description provided for @dcEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated tokens: about {estimate} ({remaining} left)'**
  String dcEstimate(String estimate, String remaining);

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @dcSelectedOf.
  ///
  /// In en, this message translates to:
  /// **'{selected} of {total} selected'**
  String dcSelectedOf(int total, int selected);

  /// No description provided for @dcWriteSelfTitle.
  ///
  /// In en, this message translates to:
  /// **'Write it yourself'**
  String get dcWriteSelfTitle;

  /// No description provided for @dcWriteSelfBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the date, write a title and text, add photos, and save.'**
  String get dcWriteSelfBody;

  /// No description provided for @dcAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Have the AI write your diary'**
  String get dcAiTitle;

  /// No description provided for @dcAiBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the screen for having the AI write your diary. Choose activity history, photos, X posts, notes, and more, and the AI writes the diary.'**
  String get dcAiBody;

  /// No description provided for @dcReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a review'**
  String get dcReviewTitle;

  /// No description provided for @dcReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the review screen. Create a review from several existing diary entries, in a form such as blog style or a list of events.'**
  String get dcReviewBody;

  /// No description provided for @dcCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create diary'**
  String get dcCreateTitle;

  /// No description provided for @dcTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Today in a few words'**
  String get dcTitleHint;

  /// No description provided for @dcBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Write freely about what happened and how you felt'**
  String get dcBodyHint;

  /// No description provided for @dcSaved.
  ///
  /// In en, this message translates to:
  /// **'Diary saved'**
  String get dcSaved;

  /// No description provided for @dcAiHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help from AI'**
  String get dcAiHelp;

  /// No description provided for @styleDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get styleDiary;

  /// No description provided for @styleDiaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Turns the day\'s events into a single diary entry'**
  String get styleDiaryDesc;

  /// No description provided for @styleBlog.
  ///
  /// In en, this message translates to:
  /// **'Blog style'**
  String get styleBlog;

  /// No description provided for @styleBlogDesc.
  ///
  /// In en, this message translates to:
  /// **'Written like an article, with headings (good for trips or several days)'**
  String get styleBlogDesc;

  /// No description provided for @styleRecord.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get styleRecord;

  /// No description provided for @styleRecordDesc.
  ///
  /// In en, this message translates to:
  /// **'Lists the events plainly in time order'**
  String get styleRecordDesc;

  /// No description provided for @styleBullets.
  ///
  /// In en, this message translates to:
  /// **'Bullet points'**
  String get styleBullets;

  /// No description provided for @styleBulletsDesc.
  ///
  /// In en, this message translates to:
  /// **'Lists the events as bullet points'**
  String get styleBulletsDesc;

  /// No description provided for @styleCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own style'**
  String get styleCustom;

  /// No description provided for @styleCustomDesc.
  ///
  /// In en, this message translates to:
  /// **'Describe how you want it written'**
  String get styleCustomDesc;

  /// No description provided for @summaryChronicle.
  ///
  /// In en, this message translates to:
  /// **'Join the entries'**
  String get summaryChronicle;

  /// No description provided for @summaryChronicleDesc.
  ///
  /// In en, this message translates to:
  /// **'Joins the entries as they are, by date, without AI (uses no tokens)'**
  String get summaryChronicleDesc;

  /// No description provided for @summaryList.
  ///
  /// In en, this message translates to:
  /// **'List of events'**
  String get summaryList;

  /// No description provided for @summaryListDesc.
  ///
  /// In en, this message translates to:
  /// **'Lists each day\'s events as bullet points'**
  String get summaryListDesc;

  /// No description provided for @summaryBrief.
  ///
  /// In en, this message translates to:
  /// **'Article (short blog style)'**
  String get summaryBrief;

  /// No description provided for @summaryBriefDesc.
  ///
  /// In en, this message translates to:
  /// **'A shorter blog style that covers memorable events with dates'**
  String get summaryBriefDesc;

  /// No description provided for @summaryReading.
  ///
  /// In en, this message translates to:
  /// **'Article (blog style)'**
  String get summaryReading;

  /// No description provided for @summaryReadingDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed, blog-like writing with chapters by theme, leaving nothing out'**
  String get summaryReadingDesc;

  /// 中国語・韓国語は文字数、ほかは単語数
  ///
  /// In en, this message translates to:
  /// **'Approximate length in words (optional)'**
  String get lengthLabel;

  /// No description provided for @lengthHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. {example}'**
  String lengthHint(int example);

  /// No description provided for @lengthHelper.
  ///
  /// In en, this message translates to:
  /// **'This is only a guide. The result may not match exactly.'**
  String get lengthHelper;

  /// No description provided for @photosSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String photosSelected(int count);

  /// No description provided for @periodDays.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} ({days} days)'**
  String periodDays(String start, String end, int days);

  /// No description provided for @sdDiaries.
  ///
  /// In en, this message translates to:
  /// **'Entries to use'**
  String get sdDiaries;

  /// No description provided for @sdDiariesBody.
  ///
  /// In en, this message translates to:
  /// **'Choose existing diary entries to use for the review.\nYou need at least 2. You can choose a whole month or year.\nThe content of the chosen entries is sent to the AI service (\"Join the entries\" doesn\'t use AI, so nothing is sent).'**
  String get sdDiariesBody;

  /// No description provided for @sdModelBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the AI that writes your review.\nTap \"Compare\" to see the details.'**
  String get sdModelBody;

  /// No description provided for @sdStyleBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how the review is written.\nBesides blog style or bullet points, you can also describe your own.\n\"Join the entries\" joins them without AI, so it uses no tokens.'**
  String get sdStyleBody;

  /// No description provided for @sdConsult.
  ///
  /// In en, this message translates to:
  /// **'Get advice on the structure'**
  String get sdConsult;

  /// No description provided for @sdConsultBody.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI which writing style suits the entries you chose.'**
  String get sdConsultBody;

  /// No description provided for @sdLengthBody.
  ///
  /// In en, this message translates to:
  /// **'You can set an approximate length for the review. You can also leave it blank.'**
  String get sdLengthBody;

  /// No description provided for @sdNoteBody.
  ///
  /// In en, this message translates to:
  /// **'You can tell the AI what kind of review you want, or how you\'d like it written.'**
  String get sdNoteBody;

  /// No description provided for @sdGenerateBody.
  ///
  /// In en, this message translates to:
  /// **'The AI starts writing your review.\nIf the estimated tokens exceed your remaining tokens, it can\'t be written.'**
  String get sdGenerateBody;

  /// No description provided for @sdTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a review'**
  String get sdTitle;

  /// No description provided for @sdChosen.
  ///
  /// In en, this message translates to:
  /// **'Chosen entries'**
  String get sdChosen;

  /// No description provided for @sdNoDiaries.
  ///
  /// In en, this message translates to:
  /// **'No diary entries yet'**
  String get sdNoDiaries;

  /// No description provided for @sdCustomHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Focus only on work, in a polite tone, about 300 words'**
  String get sdCustomHint;

  /// No description provided for @sdConsultWith.
  ///
  /// In en, this message translates to:
  /// **'Ask {model} about the structure'**
  String sdConsultWith(String model);

  /// No description provided for @sdNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Show how things changed this year. Add a table of contents'**
  String get sdNoteHint;

  /// No description provided for @sdGenerateWith.
  ///
  /// In en, this message translates to:
  /// **'Have {model} write the review'**
  String sdGenerateWith(String model);

  /// No description provided for @sdMinCount.
  ///
  /// In en, this message translates to:
  /// **'Please choose at least {count} entries'**
  String sdMinCount(int count);

  /// No description provided for @sdNeedCustom.
  ///
  /// In en, this message translates to:
  /// **'When you choose \"Your own style\", describe how it should be written'**
  String get sdNeedCustom;

  /// No description provided for @sdNoTokens.
  ///
  /// In en, this message translates to:
  /// **'No AI is used, so no tokens are consumed'**
  String get sdNoTokens;

  /// No description provided for @rsBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Go back?'**
  String get rsBackTitle;

  /// No description provided for @rsBackMessage.
  ///
  /// In en, this message translates to:
  /// **'It hasn\'t been saved, so the AI\'s diary will be lost.\nUsed tokens won\'t be refunded.'**
  String get rsBackMessage;

  /// No description provided for @rsStay.
  ///
  /// In en, this message translates to:
  /// **'Stay here'**
  String get rsStay;

  /// No description provided for @rsCheckAi.
  ///
  /// In en, this message translates to:
  /// **'Check the AI diary'**
  String get rsCheckAi;

  /// No description provided for @rsCheck.
  ///
  /// In en, this message translates to:
  /// **'Check the diary'**
  String get rsCheck;

  /// No description provided for @rsCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get rsCopy;

  /// No description provided for @rsSave.
  ///
  /// In en, this message translates to:
  /// **'Save this'**
  String get rsSave;

  /// No description provided for @rsCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied the title and text'**
  String get rsCopied;

  /// No description provided for @rsBackToInput.
  ///
  /// In en, this message translates to:
  /// **'Back to input'**
  String get rsBackToInput;

  /// No description provided for @rsAiNote.
  ///
  /// In en, this message translates to:
  /// **'This was written by the AI. Edit it if needed, then save.'**
  String get rsAiNote;

  /// No description provided for @rsJoinNote.
  ///
  /// In en, this message translates to:
  /// **'The chosen entries joined in date order. Edit if needed, then save.'**
  String get rsJoinNote;

  /// No description provided for @rsCharCount.
  ///
  /// In en, this message translates to:
  /// **'{count} chars'**
  String rsCharCount(int count);

  /// No description provided for @rsWordCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word} other{{count} words}}'**
  String rsWordCount(int count);

  /// No description provided for @csTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask {model} about the structure'**
  String csTitle(String model);

  /// No description provided for @csUsage.
  ///
  /// In en, this message translates to:
  /// **'This month: {used} / {limit} tokens ({remaining} left)'**
  String csUsage(String used, String limit, String remaining);

  /// No description provided for @csThisConsult.
  ///
  /// In en, this message translates to:
  /// **'About {tokens} tokens for this consultation'**
  String csThisConsult(String tokens);

  /// No description provided for @csThisMessage.
  ///
  /// In en, this message translates to:
  /// **'About {tokens} tokens for this exchange'**
  String csThisMessage(String tokens);

  /// No description provided for @csProposal.
  ///
  /// In en, this message translates to:
  /// **'Suggested writing style'**
  String get csProposal;

  /// No description provided for @csUseThis.
  ///
  /// In en, this message translates to:
  /// **'Use this style'**
  String get csUseThis;

  /// No description provided for @csThinking.
  ///
  /// In en, this message translates to:
  /// **'{model} is thinking…'**
  String csThinking(String model);

  /// No description provided for @csResend.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get csResend;

  /// No description provided for @csLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached this month\'s AI usage limit, so you can\'t send'**
  String get csLimitReached;

  /// No description provided for @csHint.
  ///
  /// In en, this message translates to:
  /// **'Message to {model} (e.g. Make it shorter)'**
  String csHint(String model);

  /// No description provided for @gfAdTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad?'**
  String get gfAdTitle;

  /// No description provided for @gfAdBody.
  ///
  /// In en, this message translates to:
  /// **'To have the AI write your diary, you need to watch an ad (video) to the end.'**
  String get gfAdBody;

  /// No description provided for @gfAdHeavyNote.
  ///
  /// In en, this message translates to:
  /// **'If more than {tokens} tokens are used, an ad may also be shown after you save the diary.'**
  String gfAdHeavyNote(String tokens);

  /// No description provided for @gfWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get gfWatchAd;

  /// No description provided for @gfAdIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to the end to have the AI write your diary'**
  String get gfAdIncomplete;

  /// No description provided for @gfRemaining.
  ///
  /// In en, this message translates to:
  /// **' ({tokens} left this month)'**
  String gfRemaining(String tokens);

  /// No description provided for @gfConsultTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI about the structure?'**
  String get gfConsultTitle;

  /// No description provided for @gfConsultBody.
  ///
  /// In en, this message translates to:
  /// **'The chosen entries will be sent to the AI. Estimated tokens: about {estimate}{remaining}.\nFollow-up messages don\'t send the full entries, so they use fewer tokens, but if you run out partway, you won\'t be able to send more.\nAn ad may be shown before the chat starts.'**
  String gfConsultBody(String estimate, String remaining);

  /// No description provided for @gfConsult.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get gfConsult;

  /// No description provided for @tsTitle.
  ///
  /// In en, this message translates to:
  /// **'Not enough tokens'**
  String get tsTitle;

  /// No description provided for @tsBody.
  ///
  /// In en, this message translates to:
  /// **'This diary is expected to need about {estimated} tokens (an estimate). You have {remaining} left this month.\n\nUsing fewer photos or a shorter period reduces the amount needed. Each photo uses about {photo} tokens.\n\nThe free monthly allowance resets on the 1st of next month. Wait until then, or earn points in games and exchange them for tokens.'**
  String tsBody(String estimated, String remaining, String photo);

  /// No description provided for @gpWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing your diary…'**
  String get gpWriting;

  /// No description provided for @gpProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get gpProcessing;

  /// No description provided for @gpBusy.
  ///
  /// In en, this message translates to:
  /// **'The AI is busy, so this may take a while. Please wait.'**
  String get gpBusy;

  /// No description provided for @gpGauge.
  ///
  /// In en, this message translates to:
  /// **'The progress bar is an estimate. More photos or entries take longer.'**
  String get gpGauge;

  /// No description provided for @joinDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get joinDiary;

  /// month は「2026年1月」「January 2026」の形
  ///
  /// In en, this message translates to:
  /// **'Diary for {month}'**
  String joinMonth(String month);

  /// No description provided for @joinRange.
  ///
  /// In en, this message translates to:
  /// **'Diary for {start} – {end}'**
  String joinRange(String start, String end);

  /// 相談でAIに送る材料メモ(AIが作れなかったとき)
  ///
  /// In en, this message translates to:
  /// **'{count} diary entries. List of titles:\n{titles}'**
  String csFallbackBrief(int count, String titles);

  /// No description provided for @selDiaries.
  ///
  /// In en, this message translates to:
  /// **'Diary ({selected}/{total})'**
  String selDiaries(int selected, int total);

  /// No description provided for @selMemos.
  ///
  /// In en, this message translates to:
  /// **'Notes ({selected}/{total})'**
  String selMemos(int selected, int total);

  /// No description provided for @selPosts.
  ///
  /// In en, this message translates to:
  /// **'X posts ({selected}/{total})'**
  String selPosts(int selected, int total);

  /// No description provided for @selTimeline.
  ///
  /// In en, this message translates to:
  /// **'Activity history ({selected}/{total})'**
  String selTimeline(int selected, int total);

  /// No description provided for @selDeselectShown.
  ///
  /// In en, this message translates to:
  /// **'Deselect shown'**
  String get selDeselectShown;

  /// No description provided for @selSelectShown.
  ///
  /// In en, this message translates to:
  /// **'Select shown'**
  String get selSelectShown;

  /// No description provided for @selDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get selDeselectAll;

  /// No description provided for @selSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selSelectAll;

  /// No description provided for @selTooLong.
  ///
  /// In en, this message translates to:
  /// **'The selected entries are too long ({chars} / {limit} characters). Please choose fewer.'**
  String selTooLong(String chars, String limit);

  /// No description provided for @selConfirmCount.
  ///
  /// In en, this message translates to:
  /// **'Done ({count})'**
  String selConfirmCount(int count);

  /// No description provided for @selNoTitle.
  ///
  /// In en, this message translates to:
  /// **'(No title)'**
  String get selNoTitle;

  /// No description provided for @selPhotosLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load photos. Please allow access to your photos.'**
  String get selPhotosLoadFailed;

  /// No description provided for @selPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose photos ({count})'**
  String selPhotosTitle(int count);

  /// No description provided for @selNoPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos'**
  String get selNoPhotos;

  /// No description provided for @selNoPhotosPeriod.
  ///
  /// In en, this message translates to:
  /// **'No photos taken in this period'**
  String get selNoPhotosPeriod;

  /// No description provided for @selSendAddress.
  ///
  /// In en, this message translates to:
  /// **'Send address too'**
  String get selSendAddress;

  /// No description provided for @selSendContent.
  ///
  /// In en, this message translates to:
  /// **'Will send: {address}'**
  String selSendContent(String address);

  /// No description provided for @selNoSendFacility.
  ///
  /// In en, this message translates to:
  /// **'Not sent (only the place name is sent)'**
  String get selNoSendFacility;

  /// No description provided for @selNoSendPlace.
  ///
  /// In en, this message translates to:
  /// **'Not sent (the AI won\'t know the place)'**
  String get selNoSendPlace;

  /// No description provided for @selAddressHelp.
  ///
  /// In en, this message translates to:
  /// **'Turn on \"Send address too\" (shown after selecting) only for stays that need it.\nFor trips and the like, sending the address helps the AI write a more detailed diary.\nPlease don\'t send addresses that are personal information, such as your home, workplace, or school.'**
  String get selAddressHelp;

  /// No description provided for @selSendAllAddresses.
  ///
  /// In en, this message translates to:
  /// **'Send addresses for all shown stays'**
  String get selSendAllAddresses;

  /// No description provided for @selDeselectDay.
  ///
  /// In en, this message translates to:
  /// **'Deselect this day'**
  String get selDeselectDay;

  /// No description provided for @selSelectDay.
  ///
  /// In en, this message translates to:
  /// **'Select this whole day'**
  String get selSelectDay;

  /// No description provided for @selDeselectMonth.
  ///
  /// In en, this message translates to:
  /// **'Deselect this month'**
  String get selDeselectMonth;

  /// No description provided for @selSelectMonth.
  ///
  /// In en, this message translates to:
  /// **'Select this whole month'**
  String get selSelectMonth;

  /// No description provided for @photoLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the photo'**
  String get photoLoadFailed;

  /// No description provided for @errLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached this month\'s AI usage limit'**
  String get errLimitReached;

  /// No description provided for @errTimeoutGenerate.
  ///
  /// In en, this message translates to:
  /// **'It took too long and couldn\'t be written. Try a shorter length, or wait a bit and try again.'**
  String get errTimeoutGenerate;

  /// No description provided for @errEmptyMaybeUsed.
  ///
  /// In en, this message translates to:
  /// **'The AI\'s answer was empty, so nothing was written. Please try again (tokens may have been used).'**
  String get errEmptyMaybeUsed;

  /// No description provided for @errEmptyNotUsed.
  ///
  /// In en, this message translates to:
  /// **'The AI\'s answer was empty, so nothing was written. No tokens were used. Please try again.'**
  String get errEmptyNotUsed;

  /// No description provided for @errBusy.
  ///
  /// In en, this message translates to:
  /// **'The AI seems busy. No tokens were used. Please wait a bit and try again.'**
  String get errBusy;

  /// No description provided for @errUpload.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t upload the photos'**
  String get errUpload;

  /// No description provided for @errGenerate.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write it'**
  String get errGenerate;

  /// No description provided for @errTimeoutSend.
  ///
  /// In en, this message translates to:
  /// **'It took too long and couldn\'t be sent. Please wait a bit and try again.'**
  String get errTimeoutSend;

  /// No description provided for @errSend.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send'**
  String get errSend;

  /// 設定の通知の区切りの題名
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationSection;

  /// 設定の、通知を許可するスイッチの題名
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get settingsNotificationAllow;

  /// 通知を許可するスイッチの説明
  ///
  /// In en, this message translates to:
  /// **'Get notified about replies to your enquiries and more'**
  String get settingsNotificationAllowSubtitle;

  /// 設定の言語の項目の題名
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @aiConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Before sending to AI'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentBody.
  ///
  /// In en, this message translates to:
  /// **'To have the AI write for you, the following is sent to an external AI service.\n\n■ What is sent\n• Photos you chose (the image and the date and time taken; the location is not sent)\n• Quick notes and X posts you chose\n• Activity history you chose (place names, times and moves; addresses if you choose to send them)\n• Diaries used for a recap or consultation\n• Your instructions to the AI, such as the writing style\n\n■ Who it is sent to\nIt is sent through the developer\'s server (Amazon Web Services) to the AI you chose:\n• Gemini: Google\n• GPT: OpenAI\nText is also sent to OpenAI\'s Moderation service to check for inappropriate content.\n\nThe content is not used to train AI models. It may be kept for a period to detect abuse.\nIf you do not agree, nothing is sent.'**
  String get aiConsentBody;

  /// No description provided for @aiConsentRecipient.
  ///
  /// In en, this message translates to:
  /// **'This time it is sent to: {recipient}'**
  String aiConsentRecipient(String recipient);

  /// No description provided for @aiConsentAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree and send'**
  String get aiConsentAgree;

  /// No description provided for @aiConsentAgreeAlways.
  ///
  /// In en, this message translates to:
  /// **'Agree and send (don\'t ask again)'**
  String get aiConsentAgreeAlways;

  /// No description provided for @aiConsentDecline.
  ///
  /// In en, this message translates to:
  /// **'Don\'t agree'**
  String get aiConsentDecline;

  /// No description provided for @aiRecipientGemini.
  ///
  /// In en, this message translates to:
  /// **'Google (Gemini)'**
  String get aiRecipientGemini;

  /// No description provided for @aiRecipientGpt.
  ///
  /// In en, this message translates to:
  /// **'OpenAI (GPT)'**
  String get aiRecipientGpt;

  /// No description provided for @aiSendNotice.
  ///
  /// In en, this message translates to:
  /// **'What you chose will be sent to {recipient}'**
  String aiSendNotice(String recipient);

  /// No description provided for @settingsAiConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm before sending to AI'**
  String get settingsAiConfirm;

  /// No description provided for @settingsAiConfirmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check what is sent and where, every time'**
  String get settingsAiConfirmSubtitle;

  /// No description provided for @ageBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unable to use this app'**
  String get ageBlockedTitle;

  /// No description provided for @ageBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'This app is for people aged 13 and over. Based on the age information of your account, we have determined that you cannot use it. Thank you for your understanding.'**
  String get ageBlockedBody;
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
