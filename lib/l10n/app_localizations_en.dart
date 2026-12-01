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
}
