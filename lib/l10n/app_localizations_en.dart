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
      'The developer of this app is Japanese, so we cannot guarantee the quality of the text the AI writes in English. You can change the language in Settings, under \"Language\".';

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
  String get tutorialSkip => 'Skip';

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
  String get settingsAdPrivacy => 'Ad privacy settings';

  @override
  String get settingsAdPrivacySubtitle => 'Change your consent for ads';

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
  String get settingsLocationAllowHelpIos =>
      'Recording isn\'t possible because location access isn\'t allowed. Tap \"Open settings\", then under \"Location\" on the screen that appears, choose to allow access while using the app or always.\n\nIf you always allow it, recording continues even after the app is fully quit.';

  @override
  String get settingsLocationRevokeHelpIos =>
      'Turn off location access in your device\'s Settings. Tap \"Open settings\", then under \"Location\" on the screen that appears, choose not to allow access. When it\'s off, your activity history can\'t be recorded.';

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
      'A fast model that uses few tokens when there are few photos. With many photos, GPT may use fewer. If it\'s temporarily unavailable, for example when many people are using it, the app waits a moment and retries automatically.';

  @override
  String get aiGeminiWriting =>
      'Tends to stay faithful to the events in your diary and rarely adds anything that isn\'t there. For long periods, the later part may read close to your original diary text.';

  @override
  String get aiGeminiData =>
      'The diary content you send isn\'t used to train Google\'s models (it may be kept for a certain period to check for abuse).';

  @override
  String get aiGptFeature =>
      'A model from OpenAI. It is AI from a different company than Gemini, and writes differently. With many photos, it may use fewer tokens than Gemini.';

  @override
  String get aiGptWriting =>
      'Writes in a different style from Gemini. It may add a remark that isn\'t in your diary, so please check before saving.';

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

  @override
  String get shareSaved => 'Saved';

  @override
  String get sharePickDateTime => 'Please choose a date and time';

  @override
  String get shareConfirmTitle => 'Check the post';

  @override
  String get shareText => 'Text';

  @override
  String get shareTextUnavailable => '(Couldn\'t get the text)';

  @override
  String get sharePickDateTimeButton => 'Choose date and time';

  @override
  String get shareEditTitle => 'Edit post';

  @override
  String get sharePostContent => 'Post text';

  @override
  String get shareDate => 'Date';

  @override
  String get shareTime => 'Time';

  @override
  String get commonSaveAction => 'Save';

  @override
  String get shareNoFuture => 'You can\'t choose a future date and time';

  @override
  String get commonCouldNotSave => 'Couldn\'t save';

  @override
  String get commonCouldNotDelete => 'Couldn\'t delete';

  @override
  String get shareListTutorialBody =>
      'Posts you shared from X and saved appear here.\n\nYou can also edit them, change their date and time, or delete them.';

  @override
  String get shareListTutorialHelp =>
      'You can check how to share from X anytime from \"?\" at the top right.';

  @override
  String get shareHowTo => 'How to share from X';

  @override
  String get shareLoadFailed => 'Couldn\'t load posts';

  @override
  String get shareEmpty => 'No saved X posts';

  @override
  String get shareNoText => '(No text)';

  @override
  String get shareDeleted => 'Post deleted';

  @override
  String get shareDeleteTitle => 'Delete this post?';

  @override
  String get shareGuide1Title => 'Open the post you want to save in the X app';

  @override
  String get shareGuide1Body =>
      'Show the post you want to use for your diary in the X app.';

  @override
  String get shareGuide2Title => 'Tap the post\'s \"Share\" button';

  @override
  String get shareGuide2Body =>
      'Of the buttons under the post, tap the rightmost one, which looks like this.';

  @override
  String get shareGuide3Title => 'Choose this app from the share list';

  @override
  String shareGuide3Body(String appName) {
    return 'Choose \"$appName\" from the share list.\nIf you can\'t find it, expand the app list with \"More\" or a similar option.';
  }

  @override
  String get shareGuide4Title => 'Check the post';

  @override
  String get shareGuide4Body =>
      'This app opens and shows \"Check the post\".\nMake sure the text of the post is correct.';

  @override
  String get shareGuide5Title => 'Choose the date and time';

  @override
  String get shareGuide5Body =>
      'Tap \"Choose date and time\" and choose when this post should be saved as.\nWhen you write a diary, it\'s used as a post from that date and time.';

  @override
  String get shareGuide6Title => 'Tap OK to save';

  @override
  String get shareGuide6Body =>
      'Saved posts appear on this \"X posts\" screen.\nFrom here you can delete them, edit them, or change their date and time.';

  @override
  String get shareGuideIntro =>
      'Save X posts in this app and use them as material for your diary.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get tlUnknownPlace => 'Couldn\'t get the place name';

  @override
  String tlEstimated(String name) {
    return '$name (estimated)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (connection failed)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (not found; you can also add it yourself)';
  }

  @override
  String get tlMove => 'Move';

  @override
  String tlMoveBy(String mode) {
    return 'Moved by $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Moved by $mode (estimated)';
  }

  @override
  String tlAbout(String distance) {
    return 'about $distance';
  }

  @override
  String get tlRecordingOff => 'Activity recording off';

  @override
  String get transportWalk => 'walking';

  @override
  String get transportBicycle => 'bicycle';

  @override
  String get transportVehicle => 'vehicle';

  @override
  String get transportCar => 'car';

  @override
  String get transportBus => 'bus';

  @override
  String get transportTrain => 'train';

  @override
  String get transportOther => 'other';

  @override
  String get permLater => 'Later';

  @override
  String get activityPermTitle => 'About physical activity access';

  @override
  String get activityPermBody =>
      'To automatically record how you travel, such as walking, cycling, or riding a vehicle, the app uses your device\'s \"physical activity\" information.\n\nPlease choose \"Allow\" in the prompt that appears next.\n\nYou can use the activity history without allowing it. In that case, how you traveled will be estimated from your speed.';

  @override
  String get locationPermTitle => 'About location use';

  @override
  String get locationPermBody =>
      'While \"Record activity history\" is on, the app gets your location in the background, even when the app is closed.\n\nYour location is used to create a record of the places you stayed and how you moved (activity history), and is stored on your device. The activity history can be used as material when you have the AI write your diary.\n\nThe activity history is sent to the AI service only when you choose it as material and have the AI write your diary. If you don\'t choose it, it isn\'t sent.\n\nWhile recording, a notification shows \"Recording your location\". You can turn it off anytime in Settings.\n\nPlease allow location access in the prompt that appears next.\n• If you choose \"While using the app\", recording continues even after you close the app.\n• If you don\'t want your location collected while the app isn\'t open, choose \"Only this time\" (recording stops when you close the app).';

  @override
  String get locationPermBodyIos =>
      'While you allow location access, the app gets your location in the background, even when the app is closed.\n\nYour location is used to create a record of the places you stayed and how you moved (activity history), and is stored on your device. The activity history can be used as material when you have the AI write your diary.\n\nThe activity history is sent to the AI service only when you choose it as material and have the AI write your diary. If you don\'t choose it, it isn\'t sent.\n\nWhile recording, an indicator at the top of the screen shows that your location is being used. To stop recording, change this app\'s location access to not allowed in your device\'s Settings.\n\nPlease allow location access in the prompt that appears next.\n• If you choose \"Allow While Using App\", recording continues even after you close the app.\n• After that, you may be asked whether to change to \"Always Allow\". With \"Always Allow\", recording continues even after the app is fully quit.\n• If you don\'t want your location collected while the app isn\'t open, choose \"Allow Once\" (recording stops when you close the app).';

  @override
  String get permAgreeContinue => 'Agree and continue';

  @override
  String get recordStartTitle => 'Record your activity history?';

  @override
  String get recordStartBody =>
      'When it\'s on, a record of the places you stayed and how you moved (activity history) is saved on your device. Recording continues even when the app is closed (if you chose \"While using the app\" when allowing access).\n\nWhile recording, a notification shows \"Recording your location\". You can turn it off anytime with \"Record activity history\" in Settings.\n\nIf you choose \"Later\", nothing is recorded. You can turn it on anytime in Settings.';

  @override
  String get recordTurnOn => 'Turn on recording';

  @override
  String get notifRecording => 'Recording your location';

  @override
  String placeFloor(String floors) {
    return 'Floor $floors';
  }

  @override
  String placeBasement(String floors) {
    return 'Basement $floors';
  }

  @override
  String get placeCatStation => 'Station';

  @override
  String get placeCatCafe => 'Café';

  @override
  String get placeCatRestaurant => 'Restaurant';

  @override
  String get placeCatFastFood => 'Fast food';

  @override
  String get placeCatBar => 'Bar';

  @override
  String get placeCatPub => 'Pub';

  @override
  String get placeCatConvenience => 'Convenience store';

  @override
  String get placeCatSupermarket => 'Supermarket';

  @override
  String get placeCatDepartmentStore => 'Department store';

  @override
  String get placeCatMall => 'Shopping mall';

  @override
  String get placeCatBakery => 'Bakery';

  @override
  String get placeCatBooks => 'Bookstore';

  @override
  String get placeCatClothes => 'Clothing store';

  @override
  String get placeCatHairdresser => 'Hair salon';

  @override
  String get placeCatChemist => 'Drugstore';

  @override
  String get placeCatPharmacy => 'Pharmacy';

  @override
  String get placeCatHospital => 'Hospital';

  @override
  String get placeCatClinic => 'Clinic';

  @override
  String get placeCatDentist => 'Dentist';

  @override
  String get placeCatSchool => 'School';

  @override
  String get placeCatUniversity => 'University';

  @override
  String get placeCatLibrary => 'Library';

  @override
  String get placeCatBank => 'Bank';

  @override
  String get placeCatPostOffice => 'Post office';

  @override
  String get placeCatCinema => 'Cinema';

  @override
  String get placeCatWorship => 'Place of worship';

  @override
  String get placeCatFuel => 'Gas station';

  @override
  String get placeCatHotel => 'Hotel';

  @override
  String get placeCatMuseum => 'Museum';

  @override
  String get placeCatAttraction => 'Attraction';

  @override
  String get placeCatPark => 'Park';

  @override
  String get placeCatGym => 'Gym';

  @override
  String get placeCatSports => 'Sports center';

  @override
  String get placeCatShop => 'Shop';

  @override
  String get placeCatOffice => 'Office';

  @override
  String get mapWidgetAskTitle => 'Show a button on the home screen?';

  @override
  String get mapWidgetAskBody =>
      'You can show a button on your home screen to turn activity recording on or off.\nWith it, you can switch it right away.\n\nYou can also add it later from Settings.';

  @override
  String get mapDontShow => 'Don\'t show';

  @override
  String get mapTutorialBody =>
      'The map shows your current location and the route you took on the selected day.\n* Location access is required to record your activity history.';

  @override
  String get mapTimeline => 'Timeline';

  @override
  String get mapTimelineTutorialBody =>
      'The day\'s stays and moves are listed here.\nThe activity history isn\'t always accurate, so you can fix place names and how you traveled with the pencil button.\nThis timeline can be used when you have the AI write your diary.';

  @override
  String mapStayNumber(int number) {
    return 'Stay $number';
  }

  @override
  String get mapNoHistory => 'No activity history for this day';

  @override
  String get mapDeleteStayTitle => 'Delete this stay?';

  @override
  String get mapDeleteMoveTitle => 'Delete this move?';

  @override
  String get mapDeleteMessage =>
      'The location data for that time will also be deleted from your device. This can\'t be undone.';

  @override
  String get mapEditTransport => 'Edit how you traveled';

  @override
  String get mapEditPlace => 'Edit place';

  @override
  String get mapPlacesLoading => 'Getting the places you visited. Please wait.';

  @override
  String get mapChoosePlace => 'Choose the place you visited';

  @override
  String get mapNotInList => 'Not in this list';

  @override
  String mapKeepName(String name) {
    return 'Keep \"$name\"';
  }

  @override
  String get mapEnterManually => 'Enter it yourself';

  @override
  String get mapResetAuto => 'Back to automatic';

  @override
  String get mapOsmCredit => 'Place data: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Connection failed';

  @override
  String get mapPlacesFailedBody =>
      'Couldn\'t get the places you visited.\nPlease try again when you\'re online.';

  @override
  String get mapRetry => 'Retry';

  @override
  String get mapRegisterTitle => 'Register this place?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'If you register it, the saved name will change to \"$name\".\nIf not, only this stay will be \"$name\".';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'From now on, \"$name\" will be shown whenever you visit this place.\nIf not, only this stay will be \"$name\", and next time the place will be looked up again.';
  }

  @override
  String get commonNo => 'No';

  @override
  String get commonYes => 'Yes';

  @override
  String get mapChooseTransport => 'Choose how you traveled';

  @override
  String get mapWriteOwnText => 'Write your own description';

  @override
  String get mapTransportExample => 'e.g. Rode in Alex\'s car';

  @override
  String get mapResetEstimate => 'Back to automatic estimate';

  @override
  String get mapEditMoveText => 'Edit the move description';

  @override
  String get mapEditPlaceName => 'Edit place name';

  @override
  String get mapPlaceExample => 'e.g. Home, Blue Café';

  @override
  String get mapPreviousDay => 'Previous day';

  @override
  String get mapNextDay => 'Next day';

  @override
  String get mapPlacesFetching => 'Getting the places you visited…';

  @override
  String get mapSomePlacesFailed =>
      'Some places you visited couldn\'t be found';

  @override
  String get xRecallNotifTitle => 'Your past posts (tweets)';

  @override
  String get xRecallNotifBody =>
      'Here\'s what you posted (tweeted) in the past. Tap to take a look.';

  @override
  String get xRecallChannel => 'Past posts (tweets)';

  @override
  String get xFilterYear => 'Year';

  @override
  String get xFilterMonth => 'Month';

  @override
  String get xFilterDay => 'Day';

  @override
  String get xFilterAll => 'All';

  @override
  String xDayNumber(int day) {
    return '$day';
  }

  @override
  String get xSearchHint => 'Search posts';

  @override
  String get xGuide1Title => 'Request your archive on X';

  @override
  String get xGuide1Body =>
      'On X, open \"Settings and privacy\" → \"Your account\" → \"Download an archive of your data\".\nVerify your identity and request the archive.';

  @override
  String get xGuide2Title => 'Wait until it\'s ready';

  @override
  String get xGuide2Body =>
      'Preparing the archive can take a day or more.\nX will notify you or send an email when it\'s ready.';

  @override
  String get xGuide3Title => 'Download the archive';

  @override
  String get xGuide3Body =>
      'Download the archive (a ZIP file) from the same screen.\nIf you have many posts, the file can be large. Watch your data usage and free space.';

  @override
  String get xGuide4Title => 'Extract only tweets.js from the ZIP file';

  @override
  String get xGuide4Body =>
      'Open the downloaded ZIP file with your device\'s Files app or similar, and extract only \"tweets.js\" from the \"data\" folder.\nNo other files are used. Extracting everything can take a long time, so we recommend extracting only \"tweets.js\".';

  @override
  String get xGuide5Title => 'Choose tweets.js in this app';

  @override
  String get xGuide5Body =>
      'On the \"Import X archive\" screen, tap \"Choose tweets.js\" and pick the \"tweets.js\" you extracted.';

  @override
  String get xGuide6Title => 'Choose the years to import';

  @override
  String get xGuide6Body =>
      'The number of posts found is shown for each year.\nChoose the years to import and tap \"Import\".\nImporting the same post again won\'t create duplicates.';

  @override
  String get xGuideTitle => 'How to import your archive';

  @override
  String get xGuideIntro =>
      'On X, you can download a file (archive) containing your past posts.\nImport it into this app to use your past posts as material for your diary.';

  @override
  String get xGuideNote => 'X\'s screen names and steps may change.';

  @override
  String get xImportTutorialBody =>
      'Import the file of your past posts (tweets) downloaded from X into this app.\n\nImported posts can be used as diary material and for daily notifications.';

  @override
  String get xImportTutorialHelp =>
      'You can check how to import your archive anytime from \"?\" at the top right.';

  @override
  String get xNoPostsFound => 'No posts were found. Please choose tweets.js.';

  @override
  String get xBadFormat =>
      'This isn\'t a tweets.js file. Please check the file.';

  @override
  String xReadFailed(String error) {
    return 'Couldn\'t read the file: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return 'Imported $added posts (skipped as already imported: $skipped)\nYou can choose diary periods from $date';
  }

  @override
  String xImportFailed(String error) {
    return 'Couldn\'t import: $error';
  }

  @override
  String get xChooseIn => 'In the archive you downloaded from X, choose ';

  @override
  String get xChooseAfter => '.';

  @override
  String get xChooseFile => 'Choose tweets.js';

  @override
  String get xSeeHowTo => 'See how to import';

  @override
  String get xLoadingLarge => 'Loading… (large files take time)';

  @override
  String xFoundPosts(int count) {
    return 'Found $count posts. Choose the years to import.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return 'Import $count posts';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'Delete this post?';

  @override
  String get xDeletePostBody =>
      'Only the copy imported into this app is deleted. Your post on X stays.';

  @override
  String get xPost => 'Post';

  @override
  String get xNoText => '(No text)';

  @override
  String get xPhotoCandidates =>
      'These photos are candidates found from the post\'s date and time. If they\'re wrong, you can choose again.';

  @override
  String get xPhotosChosen => 'These are the photos you chose.';

  @override
  String get xResetPhotos => 'Back to automatic suggestions';

  @override
  String get xReply => 'Reply';

  @override
  String xReplyTo(String name) {
    return 'Reply to @$name';
  }

  @override
  String get xRetweet => 'Repost';

  @override
  String get xQuote => 'Quote';

  @override
  String xImages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images',
      one: '1 image',
    );
    return '$_temp0';
  }

  @override
  String get xHasVideo => 'Has video';

  @override
  String get xDeleteAllTitle => 'Delete all imported posts?';

  @override
  String get xDeleteAllBody =>
      'Only the copies imported into this app are deleted. Your posts on X and the archive file stay.';

  @override
  String get xDeleteAllConfirm => 'Delete';

  @override
  String get xDeleteAll => 'Delete all';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'No imported posts';

  @override
  String get xNoMatch => 'No matching posts';

  @override
  String get xRecallEmpty =>
      'There are no posts (tweets) to show\nImport them from \"Import X archive\" in Settings';

  @override
  String get xRecallNoSameDay =>
      'No posts (tweets) were found from this same date in past years';

  @override
  String get xYearsAgoUnit => 'y';

  @override
  String xYearsAgoToday(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years ago today',
      one: '1 year ago today',
    );
    return '$_temp0';
  }

  @override
  String get xRecallMore => 'More posts like these';

  @override
  String get xRecallRandom => 'Randomly chosen from your past posts';

  @override
  String get xRecallSettingsIntro =>
      'Get a daily notification about posts (tweets) imported from your X archive.\nTap it to see your posts from this day 1 year ago, 2 years ago, and so on, plus some random posts.';

  @override
  String get xRecallNotImported =>
      'Notifications aren\'t available because you haven\'t imported your X archive yet.\nOnce you import it, you can turn on daily notifications.';

  @override
  String get xNotifyDaily => 'Notify me daily';

  @override
  String get xNeedImport => 'Available after you import your X archive';

  @override
  String get xNotifyTime => 'Notification time';

  @override
  String get xNotifNotReady =>
      'Notifications aren\'t ready. Please reopen the app and try again.';

  @override
  String get xNotifDenied =>
      'Notifications aren\'t allowed. Please allow them in your device settings.';

  @override
  String get xNotifFailed =>
      'Couldn\'t set up the notification. Please try again.';

  @override
  String get dcDiaryDate => 'Diary date';

  @override
  String get dcDiaryDateBody => 'Choose the date of the diary entry.';

  @override
  String get dcPeriod => 'Period to cover';

  @override
  String get dcPeriodBody =>
      'Choose the period of events to include in the diary.';

  @override
  String get dcModelTitle => 'AI to use';

  @override
  String get dcModelBody =>
      'Choose the AI that writes your diary.\nTap \"Compare\" to see the details.';

  @override
  String get dcUsageTitle => 'Token usage';

  @override
  String get dcUsageBody =>
      'Shows this month\'s usage and your limit.\nIf the free monthly allowance runs out, see \"Points & games\" in Settings for how to keep using it.';

  @override
  String get dcPhotos => 'Photos';

  @override
  String get dcPhotosBody =>
      'Choose photos to give the AI. The AI writes your diary based on them.\nThe photos you choose are sent to the AI service.\nDon\'t choose photos showing personal information, such as addresses or documents.\nSee the Privacy Policy for details.';

  @override
  String get dcSourcesTitle => 'X posts, notes, and activity history';

  @override
  String get dcSourcesBody =>
      'Choose the data to give the AI when it writes your diary.\nWhat you choose is sent to the AI service.\nThe activity history includes location information, such as your home.\nDon\'t choose anything containing personal information.';

  @override
  String get dcStyle => 'Writing style';

  @override
  String get dcStyleBody =>
      'Choose how the AI writes your diary.\nBesides blog style or bullet points, you can also describe your own.';

  @override
  String get dcLengthTitle => 'Approximate length';

  @override
  String get dcLengthBody =>
      'You can set an approximate length. You can also leave it blank.';

  @override
  String get dcNoteTitle => 'Anything else to tell the AI';

  @override
  String get dcNoteBody =>
      'You can tell the AI more about the day or how you\'d like it written.';

  @override
  String get dcGenerateTitle => 'Have the AI write it';

  @override
  String get dcGenerateBody =>
      'The AI starts writing your diary.\nIf the estimated tokens exceed your remaining tokens, it can\'t be written.';

  @override
  String dcWriteWith(String model) {
    return 'Write with $model';
  }

  @override
  String get dcWhichDay => 'Which day?';

  @override
  String get dcMaterials => 'Diary material';

  @override
  String get dcMaterialsNote => 'Only usable material is included';

  @override
  String get dcNoPosts => 'No posts on this day';

  @override
  String get dcMemos => 'Notes';

  @override
  String get dcNoMemos => 'No notes on this day';

  @override
  String dcAddressCount(int count) {
    return 'Send address too: $count';
  }

  @override
  String get dcCustomLabel => 'How you\'d like it written';

  @override
  String get dcCustomHint =>
      'e.g. Focus on what I ate, in a polite tone, about 120 words';

  @override
  String dcNoteLabel(String model) {
    return 'Anything else to tell $model';
  }

  @override
  String get dcNoteHint =>
      'e.g. Focus on how much fun I had. Add a table of contents';

  @override
  String dcGenerateWith(String model) {
    return 'Have $model write the diary';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'Estimated tokens: about $estimate ($remaining left)';
  }

  @override
  String get commonLoading => 'Loading…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$selected of $total selected';
  }

  @override
  String get dcWriteSelfTitle => 'Write it yourself';

  @override
  String get dcWriteSelfBody =>
      'Choose the date, write a title and text, add photos, and save.';

  @override
  String get dcAiTitle => 'Have the AI write your diary';

  @override
  String get dcAiBody =>
      'Opens the screen for having the AI write your diary. Choose activity history, photos, X posts, notes, and more, and the AI writes the diary.';

  @override
  String get dcReviewTitle => 'Create a review';

  @override
  String get dcReviewBody =>
      'Opens the review screen. Create a review from several existing diary entries, in a form such as blog style or a list of events.';

  @override
  String get dcCreateTitle => 'Create diary';

  @override
  String get dcTitleHint => 'Today in a few words';

  @override
  String get dcBodyHint => 'Write freely about what happened and how you felt';

  @override
  String get dcSaved => 'Diary saved';

  @override
  String get dcAiHelp => 'Get help from AI';

  @override
  String get styleDiary => 'Diary';

  @override
  String get styleDiaryDesc =>
      'Turns the day\'s events into a single diary entry';

  @override
  String get styleBlog => 'Blog style';

  @override
  String get styleBlogDesc =>
      'Written like an article, with headings (good for trips or several days)';

  @override
  String get styleRecord => 'Timeline';

  @override
  String get styleRecordDesc => 'Lists the events plainly in time order';

  @override
  String get styleBullets => 'Bullet points';

  @override
  String get styleBulletsDesc => 'Lists the events as bullet points';

  @override
  String get styleCustom => 'Your own style';

  @override
  String get styleCustomDesc => 'Describe how you want it written';

  @override
  String get summaryChronicle => 'Join the entries';

  @override
  String get summaryChronicleDesc =>
      'Joins the entries as they are, by date, without AI (uses no tokens)';

  @override
  String get summaryList => 'List of events';

  @override
  String get summaryListDesc => 'Lists each day\'s events as bullet points';

  @override
  String get summaryBrief => 'Article (short blog style)';

  @override
  String get summaryBriefDesc =>
      'A shorter blog style that covers memorable events with dates';

  @override
  String get summaryReading => 'Article (blog style)';

  @override
  String get summaryReadingDesc =>
      'Detailed, blog-like writing with chapters by theme, leaving nothing out';

  @override
  String get lengthLabel => 'Approximate length in words (optional)';

  @override
  String lengthHint(int example) {
    return 'e.g. $example';
  }

  @override
  String get lengthHelper =>
      'This is only a guide. The result may not match exactly.';

  @override
  String photosSelected(int count) {
    return '$count selected';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days days)';
  }

  @override
  String get sdDiaries => 'Entries to use';

  @override
  String get sdDiariesBody =>
      'Choose existing diary entries to use for the review.\nYou need at least 2. You can choose a whole month or year.\nThe content of the chosen entries is sent to the AI service (\"Join the entries\" doesn\'t use AI, so nothing is sent).';

  @override
  String get sdModelBody =>
      'Choose the AI that writes your review.\nTap \"Compare\" to see the details.';

  @override
  String get sdStyleBody =>
      'Choose how the review is written.\nBesides blog style or bullet points, you can also describe your own.\n\"Join the entries\" joins them without AI, so it uses no tokens.';

  @override
  String get sdConsult => 'Get advice on the structure';

  @override
  String get sdConsultBody =>
      'Ask the AI which writing style suits the entries you chose.';

  @override
  String get sdLengthBody =>
      'You can set an approximate length for the review. You can also leave it blank.';

  @override
  String get sdNoteBody =>
      'You can tell the AI what kind of review you want, or how you\'d like it written.';

  @override
  String get sdGenerateBody =>
      'The AI starts writing your review.\nIf the estimated tokens exceed your remaining tokens, it can\'t be written.';

  @override
  String get sdTitle => 'Create a review';

  @override
  String get sdChosen => 'Chosen entries';

  @override
  String get sdNoDiaries => 'No diary entries yet';

  @override
  String get sdCustomHint =>
      'e.g. Focus only on work, in a polite tone, about 300 words';

  @override
  String sdConsultWith(String model) {
    return 'Ask $model about the structure';
  }

  @override
  String get sdNoteHint =>
      'e.g. Show how things changed this year. Add a table of contents';

  @override
  String sdGenerateWith(String model) {
    return 'Have $model write the review';
  }

  @override
  String sdMinCount(int count) {
    return 'Please choose at least $count entries';
  }

  @override
  String get sdNeedCustom =>
      'When you choose \"Your own style\", describe how it should be written';

  @override
  String get sdNoTokens => 'No AI is used, so no tokens are consumed';

  @override
  String get rsBackTitle => 'Go back?';

  @override
  String get rsBackMessage =>
      'It hasn\'t been saved, so the AI\'s diary will be lost.\nUsed tokens won\'t be refunded.';

  @override
  String get rsStay => 'Stay here';

  @override
  String get rsCheckAi => 'Check the AI diary';

  @override
  String get rsCheck => 'Check the diary';

  @override
  String get rsCopy => 'Copy';

  @override
  String get rsSave => 'Save this';

  @override
  String get rsCopied => 'Copied the title and text';

  @override
  String get rsBackToInput => 'Back to input';

  @override
  String get rsAiNote =>
      'This was written by the AI. Edit it if needed, then save.';

  @override
  String get rsJoinNote =>
      'The chosen entries joined in date order. Edit if needed, then save.';

  @override
  String rsCharCount(int count) {
    return '$count chars';
  }

  @override
  String rsWordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '1 word',
    );
    return '$_temp0';
  }

  @override
  String csTitle(String model) {
    return 'Ask $model about the structure';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'This month: $used / $limit tokens ($remaining left)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'About $tokens tokens for this consultation';
  }

  @override
  String csThisMessage(String tokens) {
    return 'About $tokens tokens for this exchange';
  }

  @override
  String get csProposal => 'Suggested writing style';

  @override
  String get csUseThis => 'Use this style';

  @override
  String csThinking(String model) {
    return '$model is thinking…';
  }

  @override
  String get csResend => 'Send again';

  @override
  String get csLimitReached =>
      'You\'ve reached this month\'s AI usage limit, so you can\'t send';

  @override
  String csHint(String model) {
    return 'Message to $model (e.g. Make it shorter)';
  }

  @override
  String get gfAdTitle => 'Watch an ad?';

  @override
  String get gfAdBody =>
      'To have the AI write your diary, you need to watch an ad (video) to the end.';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'If more than $tokens tokens are used, an ad may also be shown after you save the diary.';
  }

  @override
  String get gfWatchAd => 'Watch ad';

  @override
  String get gfAdIncomplete =>
      'Watch the ad to the end to have the AI write your diary';

  @override
  String gfRemaining(String tokens) {
    return ' ($tokens left this month)';
  }

  @override
  String get gfConsultTitle => 'Ask the AI about the structure?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'The chosen entries will be sent to the AI. Estimated tokens: about $estimate$remaining.\nFollow-up messages don\'t send the full entries, so they use fewer tokens, but if you run out partway, you won\'t be able to send more.\nAn ad may be shown before the chat starts.';
  }

  @override
  String get gfConsult => 'Ask';

  @override
  String get tsTitle => 'Not enough tokens';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'This diary is expected to need about $estimated tokens (an estimate). You have $remaining left this month.\n\nUsing fewer photos or a shorter period reduces the amount needed. Each photo uses about $photo tokens.\n\nThe free monthly allowance resets on the 1st of next month. Wait until then, or earn points in games and exchange them for tokens.';
  }

  @override
  String get gpWriting => 'Writing your diary…';

  @override
  String get gpProcessing => 'Processing…';

  @override
  String get gpBusy => 'The AI is busy, so this may take a while. Please wait.';

  @override
  String get gpGauge =>
      'The progress bar is an estimate. More photos or entries take longer.';

  @override
  String get joinDiary => 'Diary';

  @override
  String joinMonth(String month) {
    return 'Diary for $month';
  }

  @override
  String joinRange(String start, String end) {
    return 'Diary for $start – $end';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count diary entries. List of titles:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'Diary ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'Notes ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'X posts ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'Activity history ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'Deselect shown';

  @override
  String get selSelectShown => 'Select shown';

  @override
  String get selDeselectAll => 'Deselect all';

  @override
  String get selSelectAll => 'Select all';

  @override
  String selTooLong(String chars, String limit) {
    return 'The selected entries are too long ($chars / $limit characters). Please choose fewer.';
  }

  @override
  String selConfirmCount(int count) {
    return 'Done ($count)';
  }

  @override
  String get selNoTitle => '(No title)';

  @override
  String get selPhotosLoadFailed =>
      'Couldn\'t load photos. Please allow access to your photos.';

  @override
  String selPhotosTitle(int count) {
    return 'Choose photos ($count)';
  }

  @override
  String get selNoPhotos => 'No photos';

  @override
  String get selNoPhotosPeriod => 'No photos taken in this period';

  @override
  String get selSendAddress => 'Send address too';

  @override
  String selSendContent(String address) {
    return 'Will send: $address';
  }

  @override
  String get selNoSendFacility => 'Not sent (only the place name is sent)';

  @override
  String get selNoSendPlace => 'Not sent (the AI won\'t know the place)';

  @override
  String get selAddressHelp =>
      'Turn on \"Send address too\" (shown after selecting) only for stays that need it.\nFor trips and the like, sending the address helps the AI write a more detailed diary.\nPlease don\'t send addresses that are personal information, such as your home, workplace, or school.';

  @override
  String get selSendAllAddresses => 'Send addresses for all shown stays';

  @override
  String get selDeselectDay => 'Deselect this day';

  @override
  String get selSelectDay => 'Select this whole day';

  @override
  String get selDeselectMonth => 'Deselect this month';

  @override
  String get selSelectMonth => 'Select this whole month';

  @override
  String get photoLoadFailed => 'Couldn\'t load the photo';

  @override
  String get errLimitReached => 'You\'ve reached this month\'s AI usage limit';

  @override
  String get errTimeoutGenerate =>
      'It took too long and couldn\'t be written. Try a shorter length, or wait a bit and try again.';

  @override
  String get errEmptyMaybeUsed =>
      'The AI\'s answer was empty, so nothing was written. Please try again (tokens may have been used).';

  @override
  String get errEmptyNotUsed =>
      'The AI\'s answer was empty, so nothing was written. No tokens were used. Please try again.';

  @override
  String get errBusy =>
      'The AI seems busy. No tokens were used. Please wait a bit and try again.';

  @override
  String get errUpload => 'Couldn\'t upload the photos';

  @override
  String get errGenerate => 'Couldn\'t write it';

  @override
  String get errTimeoutSend =>
      'It took too long and couldn\'t be sent. Please wait a bit and try again.';

  @override
  String get errSend => 'Couldn\'t send';

  @override
  String get settingsNotificationSection => 'Notifications';

  @override
  String get settingsNotificationAllow => 'Allow notifications';

  @override
  String get settingsNotificationAllowSubtitle =>
      'Get notified about replies to your enquiries and more';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get aiConsentTitle => 'Before sending to AI';

  @override
  String get aiConsentBody =>
      'To have the AI write for you, the following is sent to an external AI service.\n\n■ What is sent\n• Photos you chose (the image and the date and time taken; the location is not sent)\n• Quick notes and X posts you chose\n• Activity history you chose (place names, times and moves; addresses if you choose to send them)\n• Diaries used for a recap or consultation\n• Your instructions to the AI, such as the writing style\n\n■ Who it is sent to\nIt is sent through the developer\'s server (Amazon Web Services) to the AI you chose:\n• Gemini: Google\n• GPT: OpenAI\nText is also sent to OpenAI\'s Moderation service to check for inappropriate content.\n\nThe content is not used to train AI models. It may be kept for a period to detect abuse.\nIf you do not agree, nothing is sent.';

  @override
  String aiConsentRecipient(String recipient) {
    return 'This time it is sent to: $recipient';
  }

  @override
  String get aiConsentAgree => 'Agree and send';

  @override
  String get aiConsentAgreeAlways => 'Agree and send (don\'t ask again)';

  @override
  String get aiConsentDecline => 'Don\'t agree';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'What you chose will be sent to $recipient';
  }

  @override
  String get settingsAiConfirm => 'Confirm before sending to AI';

  @override
  String get settingsAiConfirmSubtitle =>
      'Check what is sent and where, every time';

  @override
  String get ageBlockedTitle => 'Unable to use this app';

  @override
  String get ageBlockedBody =>
      'This app is for people aged 13 and over. Based on the age information of your account, we have determined that you cannot use it. Thank you for your understanding.';
}
