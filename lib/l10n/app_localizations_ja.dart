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

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsPointsGame => 'ポイント・ゲーム';

  @override
  String get settingsPointsGameSubtitle => 'ゲームで貯めたポイントは、トークンに交換できます';

  @override
  String get settingsXSection => 'Xの投稿';

  @override
  String get settingsXPostList => 'Xの投稿一覧';

  @override
  String get settingsXPostListSubtitle => '保存した投稿の確認、削除、内容の修正、日時の変更ができます';

  @override
  String get settingsXImport => 'Xのアーカイブを取り込む';

  @override
  String get settingsXImportSubtitle => 'Xからダウンロードしたアーカイブから、過去の投稿を取り込みます';

  @override
  String get settingsXImported => '取り込んだXの投稿一覧';

  @override
  String get settingsXImportedSubtitle => '取り込んだ過去の投稿の確認、削除、内容の修正、日時の変更ができます';

  @override
  String get settingsXRecall => '過去のポスト(ツイート)の通知';

  @override
  String get settingsXRecallSubtitle => '取り込んだ過去のポスト(ツイート)を、毎日お知らせします';

  @override
  String get settingsLocationPermission => '位置情報を許可する';

  @override
  String get settingsLocationPermissionSubtitle => '行動履歴の記録に必要です';

  @override
  String get settingsRecord => '行動履歴を記録する';

  @override
  String get settingsRecordSubtitle => 'オンの間だけ、位置情報と行動を記録します';

  @override
  String get settingsActivity => '移動手段を記録する(身体活動)';

  @override
  String get settingsActivitySubtitle => '歩く・自転車・乗り物などの、移動の手段を記録します';

  @override
  String get settingsWidget => 'ホーム画面に、行動履歴の切り替えボタンを表示';

  @override
  String get settingsWidgetShown => 'ホーム画面に表示しています';

  @override
  String get settingsWidgetSubtitle => '行動履歴の記録のオン・オフを、ホーム画面からすぐに切り替えられます';

  @override
  String get settingsHide => '非表示にする';

  @override
  String get settingsShow => '表示する';

  @override
  String get settingsSupport => 'サポート';

  @override
  String get settingsNewReply => '新しい返信があります';

  @override
  String get settingsInquirySubtitle => '不具合のご報告や、ご要望をお送りください';

  @override
  String get settingsPrivacySubtitle => '取得する情報と、使いみちについて';

  @override
  String get settingsTutorialAgain => '使い方の説明をもう一度見る';

  @override
  String get settingsTutorialAgainSubtitle => '各画面の説明を、もう一度表示します';

  @override
  String settingsVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get settingsTutorialConfirmTitle => '使い方の説明を\nもう一度見ますか？';

  @override
  String get settingsTutorialConfirmMessage =>
      'ホームに戻ると、説明が始まります。\nほかの画面の説明も、それぞれの画面を開くと、もう一度表示されます。';

  @override
  String get settingsTutorialConfirmButton => '見る';

  @override
  String get settingsRecordFailed => '記録を開始できませんでした。位置情報を許可してください';

  @override
  String get settingsAllowInDeviceSettings => '端末の設定で許可してください';

  @override
  String get settingsChangeInDeviceSettings => '端末の設定で切り替えます';

  @override
  String get settingsLocationAllowHelp =>
      '位置情報が許可されていないため、記録を始められません。端末の設定から、「権限」→「位置情報」を開き、「アプリの使用時のみ」を選んでください。\n\n「アプリの使用時のみ」を選ぶと、アプリを閉じていても、記録を続けます。';

  @override
  String get settingsLocationRevokeHelp =>
      '位置情報の許可は、端末の設定から、オフにしてください。「権限」→「位置情報」を、許可しないにします。オフにすると、行動履歴は記録できなくなります。';

  @override
  String get commonClose => '閉じる';

  @override
  String get settingsOpenSettings => '設定を開く';

  @override
  String get settingsActivityAllowHelp =>
      '身体活動の許可は、端末の設定から、オンにしてください。「権限」→「身体活動」を、許可にします。';

  @override
  String get settingsActivityRevokeHelp =>
      '身体活動の許可は、端末の設定から、オフにしてください。「権限」→「身体活動」を、許可しないにします。オフにしても、行動履歴は使えます。移動の手段は、移動の速さからの目安になります。';

  @override
  String get settingsWidgetAddTitle => 'ホーム画面から追加してください';

  @override
  String get settingsWidgetAddHelp =>
      'ホーム画面の何もないところを長押しして、ウィジェットの一覧から、このアプリの「行動履歴」のボタンを追加してください。';

  @override
  String get settingsWidgetRemoveTitle => 'ホーム画面から削除してください';

  @override
  String get settingsWidgetRemoveHelp =>
      'ホーム画面の行動履歴のオン・オフのボタンを長押しして、「削除」を選んでください。';

  @override
  String get planAiUsage => 'AIの使用量';

  @override
  String get usageQuotaUsedUp => '今月の枠を使い切りました。来月の初めに、枠が戻ります。';

  @override
  String get usageQuotaPointsHint => 'ゲームでポイントを貯めて、Webでトークンに交換すると、続けて使えます。';

  @override
  String get usageSeePoints => 'ポイント・トークンを見る';

  @override
  String get usageNotLoaded => '今月の使用量を取得できていません';

  @override
  String get usageThisMonth => '今月のAIの使用量';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit トークン';
  }

  @override
  String usageResetsOn(String date) {
    return '$dateにリセット';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'ポイントで交換したトークン 残り $count';
  }

  @override
  String get usageExchangedTokensNote => '(毎月の無料枠を使い切ったあとに、使われます)';

  @override
  String get aiGeminiFeature =>
      '速くて、使用量(トークン)の消費が少ないモデルです。利用者が多いときなどに一時的に使えないときは、少し待って、自動でやり直します';

  @override
  String get aiGeminiWriting =>
      '日記に書かれた出来事に忠実で、日記にないことを付け足しにくい傾向です。期間が長いと、後半は、日記の文に近い書き方になることがあります';

  @override
  String get aiGeminiData =>
      '送った日記の内容は、Googleのモデルの学習には使われません(不正利用の確認のため、一定の期間、保存されることがあります)';

  @override
  String get aiGptFeature =>
      'OpenAIの小型のモデルです。日付や出来事を取り違えにくく、Geminiより、使用量(トークン)を多く消費する予定です';

  @override
  String get aiGptWriting =>
      '文章がなめらかで、前後のつながりのある読み物になりやすい傾向です。日記にない一言が入ることがあるので、保存の前に確認してください';

  @override
  String get aiGptData =>
      '送った日記の内容は、OpenAIのモデルの学習には使われません(不正利用の確認のため、最長30日間、保存されることがあります)';

  @override
  String aiModelWritesWith(String model) {
    return '$modelで書きます';
  }

  @override
  String get aiDifferenceTitle => 'GeminiとGPTの違い';

  @override
  String get aiSeePrivacyPolicy => '詳しくは、プライバシーポリシーをご確認ください';

  @override
  String get aiFeature => '特徴';

  @override
  String get aiWritingStyle => '書き上がる文章';

  @override
  String get aiDataHandling => '送った日記の扱い';

  @override
  String get aiChooseAi => '使うAI';

  @override
  String get aiSeeDifference => '違いを見る';

  @override
  String get aiBlockedGeneric =>
      'AIに送れない内容(違法行為や暴力のやり方を求める内容など)が含まれている可能性があります。選んだ内容を見直してください。';

  @override
  String aiBlockedIn(String sources) {
    return '$sourcesに、AIに送れない内容(違法行為や暴力のやり方を求める内容など)が含まれている可能性があります。内容を見直してください。';
  }

  @override
  String get aiBlockedJoin => 'と';

  @override
  String get aiBlockedNote => '「追加で伝えたいこと」';

  @override
  String get aiBlockedCustom => '「書き方の指定」';

  @override
  String get aiBlockedMemos => '「ひとことメモ」';

  @override
  String get aiBlockedPosts => '選んだ「Xの投稿」';

  @override
  String get aiBlockedTimeline => '選んだ「行動履歴」';

  @override
  String get aiBlockedDiaries => '選んだ「日記」の内容';

  @override
  String get aiBlockedMessage => '送った「メッセージ」';

  @override
  String get pointsTitle => 'ポイント・ゲーム';

  @override
  String get pointsTutorialBody =>
      'ゲームで遊んで貯めたポイントは、AIが日記を書くときに使う「トークン」に交換できます。\n\nこの画面で、アカウントとの紐づけができます。';

  @override
  String get pointsTutorialHelp =>
      'ポイントとトークンの、くわしい使い方は、画面の右上の「?」から、いつでも確認できます。';

  @override
  String get pointsHowTo => 'ポイントとトークンの使い方';

  @override
  String get pointsPlayGames => 'ゲームで遊んで、ポイントを貯める';

  @override
  String get pointsNeedAccount => 'ポイントを貯めるには、アカウントが必要です。';

  @override
  String get pointsExchangeInfo => '貯めたポイントは、AIが日記を書くときに使う「トークン」に交換できます。';

  @override
  String get pointsEarnByPlaying => 'ポイントは、ゲームで遊ぶと貯まります。';

  @override
  String get pointsOpenFailed => 'ページを開けませんでした';

  @override
  String get pointsLinked => 'アカウントと紐づけ済み';

  @override
  String get pointsBalanceNotLoaded => 'トークン残高を取得できていません';

  @override
  String pointsBalance(String count) {
    return 'トークン残高: $count';
  }

  @override
  String get pointsExchange => 'ポイントを交換する';

  @override
  String get pointsUnlinkDevice => 'この端末の紐づけを解除';

  @override
  String get pointsUnlinkTitle => '紐づけを解除しますか？';

  @override
  String get pointsUnlinkMessage =>
      'この端末では、アカウントのトークンを使えなくなります。トークンの残高は、アカウントに残ります。ポイントのページの端末一覧からも、この端末が消えます。';

  @override
  String get pointsCancelAction => 'やめる';

  @override
  String get pointsUnlinkConfirm => '解除する';

  @override
  String get pointsLinkAccount => 'アカウントと紐づける';

  @override
  String get pointsCodeExpired => 'コードの有効期限が切れました。もう一度発行してください。';

  @override
  String get pointsCodeFailed => 'コードを発行できませんでした。通信を確認して、もう一度お試しください。';

  @override
  String get pointsStep1 => '下のボタンで、6桁のコードを発行します';

  @override
  String get pointsStep2 => 'ポイントのページにログイン(アカウントがなければ作成)して、コードを入力します';

  @override
  String get pointsStep3 => '確認画面で、この端末であることを確かめて、紐づけます';

  @override
  String get pointsGetCode => 'コードを発行する';

  @override
  String get pointsOpenPage => 'ポイントのページを開く';

  @override
  String get pointsEnterCode => 'ポイントのページにログインして、このコードを入力してください。';

  @override
  String get pointsCopyCode => 'コードをコピー';

  @override
  String get pointsCodeValid => '有効期限は10分です。';

  @override
  String get pointsCodeNote =>
      '紐づけが済むと、この画面が自動で切り替わります。自分で発行したコード以外は、入力しないでください。';

  @override
  String get pointsOpenAndLink => 'ポイントのページを開いて紐づける';

  @override
  String pointsCodeSemantics(String digits) {
    return 'コード $digits';
  }

  @override
  String get guideStep1Title => 'ポイントのページで、アカウントを作る';

  @override
  String get guideStep1Body =>
      '「ポイントのページを開く」を押すと、ポイントのページが開きます。\nそこで、アカウントを作成します。';

  @override
  String get guideStep2Title => 'ゲームで、ポイントを貯める';

  @override
  String get guideStep2Body =>
      'このアプリの開発者が作ったゲームで、同じアカウントと紐づけて遊ぶと、ポイントが貯まります。\nゲームの一覧は、ポイントのページに載っています。';

  @override
  String get guideStep3Title => 'ポイントを、トークンに交換する';

  @override
  String get guideStep3Body => '貯めたポイントは、ポイントのページで、トークンに交換できます。';

  @override
  String get guideStep4Title => 'アプリで、コードを発行する';

  @override
  String get guideStep4Body =>
      'このアプリの「ポイント・ゲーム」の画面で、「コードを発行する」を押すと、6桁のコードが表示されます。\nコードの有効期限は、10分です。';

  @override
  String get guideStep5Title => 'ポイントのページで、コードを入力する';

  @override
  String get guideStep5Body => 'ポイントのページにログインして、コードを入力すると、このアプリとアカウントが紐づけされます。';

  @override
  String get guideStep6Title => 'トークンが使えるようになります';

  @override
  String get guideStep6Body => '紐づけされると、この画面に、トークンの残高が表示されます。';

  @override
  String get guideIntro =>
      'ゲームで遊ぶとポイントが貯まります。\n貯めたポイントは、AIが日記を書くときに使う「トークン」に交換できます。\nポイントを貯めるには、アカウントが必要です。';
}
