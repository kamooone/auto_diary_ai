// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Your Trail';

  @override
  String get languageQualityNoticeTitle => 'Please note';

  @override
  String get languageQualityNoticeBody =>
      'The developer of this app is Japanese, so we cannot guarantee the quality of the text the AI writes in English. You can change the language in Settings, under \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonPreviousMonth => 'Previous month';

  @override
  String get commonNextMonth => 'Next month';

  @override
  String get commonPreviousYear => 'Previous year';

  @override
  String get commonNextYear => 'Next year';

  @override
  String get commonRecorded => 'Recorded';

  @override
  String commonDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get commonLoadFailed => 'Couldn\'t load';

  @override
  String get tutorialBack => 'Back';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialDone => 'Done';

  @override
  String get tutorialHelpIconTitle => 'Tap \"?\" to see how to use this screen';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get homeTutorialWelcomeTitle => 'Thank you for installing the app';

  @override
  String get homeTutorialWelcomeBody =>
      'This app makes it easy to gather material for your diary, such as your activity record, photos, and notes, so you can write a diary with little effort.\n\nWe\'ll now briefly explain each feature, one by one.';

  @override
  String get homeTutorialCreateTitle => 'Create button';

  @override
  String get homeTutorialCreateBody =>
      'On the Diary tab, it opens the diary screen; on the Notes tab, it opens the note screen.';

  @override
  String get homeTutorialDiaryTabTitle => 'Diary tab';

  @override
  String get homeTutorialDiaryTabBody => 'Your diary entries appear here.';

  @override
  String get homeTutorialMemoTabTitle => 'Notes tab';

  @override
  String get homeTutorialMemoTabBody =>
      'Jot down passing thoughts whenever you like. They also become material when you write your diary.';

  @override
  String get homeCalendar => 'Calendar';

  @override
  String get homeTutorialCalendarBody =>
      'See your diary entries on a calendar.';

  @override
  String get homeActivityHistory => 'Activity history';

  @override
  String get homeTutorialHistoryBody =>
      'See your activity record on a map and a timeline.';

  @override
  String get homeMenu => 'Menu';

  @override
  String get homeTutorialMenuBody =>
      'Opens screens such as Settings and Contact us.';

  @override
  String get homeMap => 'Map';

  @override
  String get homeTabDiary => 'Diary';

  @override
  String get homeTabMemo => 'Notes';

  @override
  String get homeNoDiaries =>
      'No diary entries yet\nUse the button at the bottom right to write one';

  @override
  String get homeNoDiariesThisMonth =>
      'No diary entries this month yet\nUse the button at the bottom right to write one';

  @override
  String get homeTrailMessage =>
      'Each day you write\nslowly becomes your trail';

  @override
  String homeMonthStart(String month) {
    return 'Start of $month';
  }

  @override
  String get homeCreateDiary => 'Create diary';

  @override
  String get homeWriteDiary => 'Write diary';

  @override
  String get homeAddMemo => 'Add a note';

  @override
  String get calendarTutorialBody =>
      'Days with a diary entry show its title.\nTap a day to see its entries.\nIf a day has several, the number is shown, like \"+1\".';

  @override
  String get commonBack => 'Back';

  @override
  String get calendarToday => 'Today';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Diary for $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return '$count more';
  }

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get diaryWrittenByAi => 'Written by AI';

  @override
  String get diaryWrittenByMe => 'Written by me';

  @override
  String get diaryDeleteTitle => 'Delete this diary entry?';

  @override
  String get diaryDeleteMessage => 'Deleted entries can\'t be restored.';

  @override
  String get commonSaveFailed => 'Couldn\'t save';

  @override
  String get diaryUpdated => 'Diary entry updated';

  @override
  String get diaryEditTitle => 'Edit diary';

  @override
  String diaryOfDate(String date) {
    return 'Diary for $date';
  }

  @override
  String get diaryTitleLabel => 'Title';

  @override
  String get diaryBodyLabel => 'Text';

  @override
  String get diarySaveChanges => 'Save changes';

  @override
  String get memoEditTitle => 'Edit note';

  @override
  String get memoHint => 'A few words about today\'s events or feelings';

  @override
  String get memoDateTimeLabel => 'Date and time';

  @override
  String get commonChange => 'Change';

  @override
  String get commonSave => 'Save';

  @override
  String get memoAdd => 'Add';

  @override
  String get memoEmpty =>
      'No notes yet\nUse the button at the bottom right to add one';

  @override
  String get memoSearchHint => 'Search notes';

  @override
  String get memoNoMatch => 'No matching notes';

  @override
  String get memoEmptyThisMonth =>
      'No notes this month yet\nUse the button at the bottom right to add one';

  @override
  String get memoDeleteTitle => 'Delete this note?';

  @override
  String get memoDeleteMessage => 'Deleted notes can\'t be restored.';

  @override
  String get commonDeleteAction => 'Delete';

  @override
  String get memoEditAction => 'Edit';

  @override
  String get inquiryCategoryBug => 'Bug';

  @override
  String get inquiryCategoryRequest => 'Request';

  @override
  String get inquiryCategoryOther => 'Other';

  @override
  String get inquirySent => 'Sent. Thank you!';

  @override
  String get inquiryTooMany =>
      'You\'ve reached the sending limit. Please try again later.';

  @override
  String get inquirySendFailed =>
      'Couldn\'t send. Check your connection and try again.';

  @override
  String get inquiryTitle => 'Contact us';

  @override
  String get inquiryLoadFailed => 'Couldn\'t load the messages';

  @override
  String get inquiryIntro =>
      'Send us bug reports and requests.\n\nWe use what you send to improve the app.\nIf we reply, it will appear on this screen (if you delete the app, you will no longer be able to see the messages).\nThe developer is Japanese, so replies may be in simple English or Japanese.';

  @override
  String get inquiryFromDeveloper => 'Reply from the developer';

  @override
  String get inquiryYou => 'You';

  @override
  String get inquiryHint => 'Write your message';

  @override
  String get inquirySend => 'Send';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPointsGame => 'Points & games';

  @override
  String get settingsPointsGameSubtitle =>
      'Points earned in games can be exchanged for tokens';

  @override
  String get settingsXSection => 'X posts';

  @override
  String get settingsXPostList => 'X posts';

  @override
  String get settingsXPostListSubtitle =>
      'View, delete, and edit saved posts, or change their date and time';

  @override
  String get settingsXImport => 'Import X archive';

  @override
  String get settingsXImportSubtitle =>
      'Import past posts from the archive you downloaded from X';

  @override
  String get settingsXImported => 'Imported X posts';

  @override
  String get settingsXImportedSubtitle =>
      'View, delete, and edit imported past posts, or change their date and time';

  @override
  String get settingsXRecall => 'Past post (tweet) notifications';

  @override
  String get settingsXRecallSubtitle =>
      'Get a daily notification of your imported past posts (tweets)';

  @override
  String get settingsLocationPermission => 'Allow location access';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Required to record your activity history';

  @override
  String get settingsRecord => 'Record activity history';

  @override
  String get settingsRecordSubtitle =>
      'Records your location and activity only while this is on';

  @override
  String get settingsActivity => 'Record how you travel (physical activity)';

  @override
  String get settingsActivitySubtitle =>
      'Records whether you walk, cycle, ride a vehicle, and so on';

  @override
  String get settingsWidget =>
      'Show an activity history switch on the home screen';

  @override
  String get settingsWidgetShown => 'Shown on the home screen';

  @override
  String get settingsWidgetSubtitle =>
      'Turn activity recording on or off right from your home screen';

  @override
  String get settingsHide => 'Hide';

  @override
  String get settingsShow => 'Show';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsNewReply => 'You have a new reply';

  @override
  String get settingsInquirySubtitle => 'Send us bug reports and requests';

  @override
  String get settingsPrivacySubtitle =>
      'What information we collect and how we use it';

  @override
  String get settingsTutorialAgain => 'View the guide again';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Shows the explanation of each screen again';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'View the guide\nagain?';

  @override
  String get settingsTutorialConfirmMessage =>
      'The guide starts when you return to the home screen.\nThe guides for other screens will also show again when you open them.';

  @override
  String get settingsTutorialConfirmButton => 'View';

  @override
  String get settingsRecordFailed =>
      'Couldn\'t start recording. Please allow location access.';

  @override
  String get settingsAllowInDeviceSettings =>
      'Allow it in your device settings';

  @override
  String get settingsChangeInDeviceSettings =>
      'Change it in your device settings';

  @override
  String get settingsLocationAllowHelp =>
      'Recording can\'t start because location access isn\'t allowed. In your device settings, open Permissions → Location and choose \"Allow only while using the app\".\n\nWith \"Allow only while using the app\", recording continues even after you close the app.';

  @override
  String get settingsLocationRevokeHelp =>
      'Turn off location access in your device settings: set Permissions → Location to \"Don\'t allow\". When it\'s off, your activity history can\'t be recorded.';

  @override
  String get commonClose => 'Close';

  @override
  String get settingsOpenSettings => 'Open settings';

  @override
  String get settingsActivityAllowHelp =>
      'Turn on physical activity access in your device settings: set Permissions → Physical activity to \"Allow\".';

  @override
  String get settingsActivityRevokeHelp =>
      'Turn off physical activity access in your device settings: set Permissions → Physical activity to \"Don\'t allow\". Your activity history still works when it\'s off; how you traveled will be estimated from your speed.';

  @override
  String get settingsWidgetAddTitle => 'Add it from your home screen';

  @override
  String get settingsWidgetAddHelp =>
      'Long-press an empty spot on your home screen, then add this app\'s \"Activity history\" button from the widget list.';

  @override
  String get settingsWidgetRemoveTitle => 'Remove it from your home screen';

  @override
  String get settingsWidgetRemoveHelp =>
      'Long-press the activity history on/off button on your home screen and choose \"Remove\".';

  @override
  String get planAiUsage => 'AI usage';

  @override
  String get usageQuotaUsedUp =>
      'You\'ve used up this month\'s allowance. It resets at the start of next month.';

  @override
  String get usageQuotaPointsHint =>
      'Earn points in games and exchange them for tokens on the points page to keep using it.';

  @override
  String get usageSeePoints => 'See points & tokens';

  @override
  String get usageNotLoaded => 'Couldn\'t get this month\'s usage';

  @override
  String get usageThisMonth => 'AI usage this month';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit tokens';
  }

  @override
  String usageResetsOn(String date) {
    return 'Resets on $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Tokens from points: $count left';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Used after you\'ve used up the free monthly allowance)';

  @override
  String get aiGeminiFeature =>
      'A fast model that uses few tokens. If it\'s temporarily unavailable, for example when many people are using it, the app waits a moment and retries automatically.';

  @override
  String get aiGeminiWriting =>
      'Tends to stay faithful to the events in your diary and rarely adds anything that isn\'t there. For long periods, the later part may read close to your original diary text.';

  @override
  String get aiGeminiData =>
      'The diary content you send isn\'t used to train Google\'s models (it may be kept for a certain period to check for abuse).';

  @override
  String get aiGptFeature =>
      'A small model from OpenAI. It rarely mixes up dates or events, and is expected to use more tokens than Gemini.';

  @override
  String get aiGptWriting =>
      'Tends to write smooth, well-connected text. It may add a remark that isn\'t in your diary, so please check before saving.';

  @override
  String get aiGptData =>
      'The diary content you send isn\'t used to train OpenAI\'s models (it may be kept for up to 30 days to check for abuse).';

  @override
  String aiModelWritesWith(String model) {
    return 'Writes with $model';
  }

  @override
  String get aiDifferenceTitle => 'Gemini vs. GPT';

  @override
  String get aiSeePrivacyPolicy => 'See the Privacy Policy for details';

  @override
  String get aiFeature => 'Features';

  @override
  String get aiWritingStyle => 'Writing';

  @override
  String get aiDataHandling => 'How your diary is handled';

  @override
  String get aiChooseAi => 'AI to use';

  @override
  String get aiSeeDifference => 'Compare';

  @override
  String get aiBlockedGeneric =>
      'Your selection may include content that can\'t be sent to the AI (such as requests for how to commit illegal or violent acts). Please review what you selected.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources may include content that can\'t be sent to the AI (such as requests for how to commit illegal or violent acts). Please review it.';
  }

  @override
  String get aiBlockedJoin => ' and ';

  @override
  String get aiBlockedNote => '\"Anything else to add\"';

  @override
  String get aiBlockedCustom => '\"Writing instructions\"';

  @override
  String get aiBlockedMemos => '\"Notes\"';

  @override
  String get aiBlockedPosts => 'the selected \"X posts\"';

  @override
  String get aiBlockedTimeline => 'the selected \"activity history\"';

  @override
  String get aiBlockedDiaries => 'the selected \"diary\" entries';

  @override
  String get aiBlockedMessage => 'the \"message\" you sent';

  @override
  String get pointsTitle => 'Points & games';

  @override
  String get pointsTutorialBody =>
      'Points you earn by playing games can be exchanged for \"tokens\", which the AI uses to write your diary.\n\nOn this screen, you can link the app to your account.';

  @override
  String get pointsTutorialHelp =>
      'You can check the details of points and tokens anytime from \"?\" at the top right.';

  @override
  String get pointsHowTo => 'How points and tokens work';

  @override
  String get pointsPlayGames => 'Play games to earn points';

  @override
  String get pointsNeedAccount => 'You need an account to earn points.';

  @override
  String get pointsExchangeInfo =>
      'Points can be exchanged for \"tokens\", which the AI uses to write your diary.';

  @override
  String get pointsEarnByPlaying => 'You earn points by playing games.';

  @override
  String get pointsOpenFailed => 'Couldn\'t open the page';

  @override
  String get pointsLinked => 'Linked to your account';

  @override
  String get pointsBalanceNotLoaded => 'Couldn\'t get your token balance';

  @override
  String pointsBalance(String count) {
    return 'Token balance: $count';
  }

  @override
  String get pointsExchange => 'Exchange points';

  @override
  String get pointsUnlinkDevice => 'Unlink this device';

  @override
  String get pointsUnlinkTitle => 'Unlink this device?';

  @override
  String get pointsUnlinkMessage =>
      'This device will no longer be able to use your account\'s tokens. Your token balance stays in your account. This device will also be removed from the device list on the points page.';

  @override
  String get pointsCancelAction => 'Cancel';

  @override
  String get pointsUnlinkConfirm => 'Unlink';

  @override
  String get pointsLinkAccount => 'Link to your account';

  @override
  String get pointsCodeExpired => 'The code has expired. Please get a new one.';

  @override
  String get pointsCodeFailed =>
      'Couldn\'t get a code. Check your connection and try again.';

  @override
  String get pointsStep1 => 'Get a 6-digit code with the button below';

  @override
  String get pointsStep2 =>
      'Log in to the points page (create an account if you don\'t have one) and enter the code';

  @override
  String get pointsStep3 =>
      'On the confirmation screen, check that it\'s this device and link it';

  @override
  String get pointsGetCode => 'Get code';

  @override
  String get pointsOpenPage => 'Open the points page';

  @override
  String get pointsEnterCode =>
      'Log in to the points page and enter this code.';

  @override
  String get pointsCopyCode => 'Copy code';

  @override
  String get pointsCodeValid => 'The code is valid for 10 minutes. ';

  @override
  String get pointsCodeNote =>
      'This screen changes automatically once linking is done. Never enter a code you didn\'t get yourself.';

  @override
  String get pointsOpenAndLink => 'Open the points page and link';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Code $digits';
  }

  @override
  String get guideStep1Title => 'Create an account on the points page';

  @override
  String get guideStep1Body =>
      'Tap \"Open the points page\" to open it.\nCreate an account there.';

  @override
  String get guideStep2Title => 'Earn points in games';

  @override
  String get guideStep2Body =>
      'Play games made by this app\'s developer, linked to the same account, to earn points.\nThe list of games is on the points page.';

  @override
  String get guideStep3Title => 'Exchange points for tokens';

  @override
  String get guideStep3Body =>
      'You can exchange your points for tokens on the points page.';

  @override
  String get guideStep4Title => 'Get a code in the app';

  @override
  String get guideStep4Body =>
      'On this app\'s \"Points & games\" screen, tap \"Get code\" to show a 6-digit code.\nThe code is valid for 10 minutes.';

  @override
  String get guideStep5Title => 'Enter the code on the points page';

  @override
  String get guideStep5Body =>
      'Log in to the points page and enter the code to link this app to your account.';

  @override
  String get guideStep6Title => 'Your tokens become available';

  @override
  String get guideStep6Body =>
      'Once linked, your token balance appears on this screen.';

  @override
  String get guideIntro =>
      'You earn points by playing games.\nPoints can be exchanged for \"tokens\", which the AI uses to write your diary.\nYou need an account to earn points.';
}
