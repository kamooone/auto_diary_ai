// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'あなたの軌跡';

  @override
  String get languageQualityNoticeTitle => 'ご注意';

  @override
  String get languageQualityNoticeBody =>
      'このアプリの開発者は日本人のため、日本語以外の言語では、AIが書く文章の品質を保証できません。言語は、設定の「言語 / Language」から変えられます。';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonPreviousMonth => '前の月';

  @override
  String get commonNextMonth => '次の月';

  @override
  String get commonPreviousYear => '前の年';

  @override
  String get commonNextYear => '次の年';

  @override
  String get commonRecorded => '記録';

  @override
  String commonDayCount(int count) {
    return '$count日';
  }

  @override
  String get commonLoadFailed => '読み込めませんでした';

  @override
  String get tutorialBack => '戻る';

  @override
  String get tutorialNext => '次へ';

  @override
  String get tutorialDone => '完了';

  @override
  String get tutorialHelpIconTitle => '使い方は「?」で確認できます';

  @override
  String get privacyPolicyTitle => 'プライバシーポリシー';

  @override
  String get homeTutorialWelcomeTitle => 'アプリをインストールしていただき、ありがとうございます';

  @override
  String get homeTutorialWelcomeBody =>
      'このアプリでは、行動の記録や写真、メモなど、日記の材料を簡単に集められるので、手軽に日記を作成できます。\n\nこれから機能を一つ一つ簡単に説明しますのでご覧ください。';

  @override
  String get homeTutorialCreateTitle => '作成ボタン';

  @override
  String get homeTutorialCreateBody => '日記タブでは日記作成画面に、ひとことタブではひとこと作成画面に移ります。';

  @override
  String get homeTutorialDiaryTabTitle => '日記タブ';

  @override
  String get homeTutorialDiaryTabBody => '作成した日記が、ここに表示されます。';

  @override
  String get homeTutorialMemoTabTitle => 'ひとことタブ';

  @override
  String get homeTutorialMemoTabBody =>
      'ふと思ったことなどを、気軽に残せます。日記を作成するときの材料にもなります。';

  @override
  String get homeCalendar => 'カレンダー';

  @override
  String get homeTutorialCalendarBody => '作成した日記を、カレンダーで確認できます。';

  @override
  String get homeActivityHistory => '行動履歴';

  @override
  String get homeTutorialHistoryBody => '地図とタイムラインで、行動の記録を確認できます。';

  @override
  String get homeMenu => 'メニュー';

  @override
  String get homeTutorialMenuBody => '設定やお問い合わせなどの画面に移ります。';

  @override
  String get homeMap => '地図';

  @override
  String get homeTabDiary => '日記';

  @override
  String get homeTabMemo => 'ひとこと';

  @override
  String get homeNoDiaries => 'まだ日記がありません\n右下のボタンから日記を作成できます';

  @override
  String get homeNoDiariesThisMonth => 'この月は、まだ日記がありません\n右下のボタンから日記を作成できます';

  @override
  String get homeTrailMessage => '書いた日が、少しずつ\nあなたの軌跡になっていきます';

  @override
  String homeMonthStart(String month) {
    return '$monthのはじまり';
  }

  @override
  String get homeCreateDiary => '日記作成';

  @override
  String get homeWriteDiary => '日記を書く';

  @override
  String get homeAddMemo => 'ひとことメモを追加';

  @override
  String get calendarTutorialBody =>
      '日記がある日に、日記のタイトルが表示されます。\nタップすると、その日の日記を確認できます。\n同じ日に複数あるときは、「+1」のように件数が表示されます。';

  @override
  String get commonBack => '戻る';

  @override
  String get calendarToday => '今日';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return '$dateの日記($count件)';
  }

  @override
  String calendarMoreCount(int count) {
    return 'ほかに$count件';
  }

  @override
  String get commonEdit => '編集';

  @override
  String get commonDelete => '削除';

  @override
  String get diaryWrittenByAi => 'AIが書いた日記';

  @override
  String get diaryWrittenByMe => '自分で書いた日記';

  @override
  String get diaryDeleteTitle => '日記を削除しますか？';

  @override
  String get diaryDeleteMessage => '削除した日記は元に戻せません。';

  @override
  String get commonSaveFailed => '保存に失敗しました';

  @override
  String get diaryUpdated => '日記を更新しました';

  @override
  String get diaryEditTitle => '日記を編集';

  @override
  String diaryOfDate(String date) {
    return '$dateの日記';
  }

  @override
  String get diaryTitleLabel => 'タイトル';

  @override
  String get diaryBodyLabel => '本文';

  @override
  String get diarySaveChanges => '変更を保存する';

  @override
  String get memoEditTitle => 'ひとことメモを修正';

  @override
  String get memoHint => '今日のできごとや気持ちを、ひとこと';

  @override
  String get memoDateTimeLabel => '記録する日時';

  @override
  String get commonChange => '変更';

  @override
  String get commonSave => '保存';

  @override
  String get memoAdd => '追加する';

  @override
  String get memoEmpty => 'まだひとことメモがありません\n右下のボタンから追加できます';

  @override
  String get memoSearchHint => 'メモを検索';

  @override
  String get memoNoMatch => '条件に合うメモがありません';

  @override
  String get memoEmptyThisMonth => 'この月は、まだひとことがありません\n右下のボタンから追加できます';

  @override
  String get memoDeleteTitle => 'このメモを削除しますか？';

  @override
  String get memoDeleteMessage => '削除したメモは、元に戻せません。';

  @override
  String get commonDeleteAction => '削除する';

  @override
  String get memoEditAction => '修正';

  @override
  String get inquiryCategoryBug => '不具合';

  @override
  String get inquiryCategoryRequest => '要望';

  @override
  String get inquiryCategoryOther => 'その他';

  @override
  String get inquirySent => '送信しました。ありがとうございます';

  @override
  String get inquiryTooMany => '送れる件数の上限に達しました。しばらくたってから、もう一度お試しください';

  @override
  String get inquirySendFailed => '送信できませんでした。通信を確認して、もう一度お試しください';

  @override
  String get inquiryTitle => 'お問い合わせ';

  @override
  String get inquiryLoadFailed => 'やり取りを読み込めませんでした';

  @override
  String get inquiryIntro =>
      '不具合のご報告や、ご要望をお送りください。\n\nいただいた内容は、改善に役立てます。\n返信がある場合は、この画面に表示されます(アプリを削除すると、やり取りは見られなくなります)。';

  @override
  String get inquiryFromDeveloper => '開発者からの返信';

  @override
  String get inquiryYou => 'あなた';

  @override
  String get inquiryHint => '内容を書いてください';

  @override
  String get inquirySend => '送信';
}
