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
      'このアプリの開発者は日本人のため、日本語以外の言語では、AIが書く文章の品質を保証できません。言語は、設定の「言語」から変えられます。';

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
  String get tutorialSkip => 'スキップ';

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
  String get settingsAdPrivacy => '広告のプライバシー設定';

  @override
  String get settingsAdPrivacySubtitle => '広告の同意を選び直します';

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
  String get settingsLocationAllowHelpIos =>
      '位置情報が許可されていないため、記録できません。「設定を開く」を押して、表示された画面の「位置情報」で、アプリの使用中に許可する設定か、常に許可する設定を選んでください。\n\n常に許可する設定にすると、アプリを完全に終了したあとも、記録を続けます。';

  @override
  String get settingsLocationRevokeHelpIos =>
      '位置情報の許可は、端末の設定から、オフにしてください。「設定を開く」を押して、表示された画面の「位置情報」で、許可しない設定を選びます。オフにすると、行動履歴は記録できなくなります。';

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
      '速く、写真が少ないときは使用量(トークン)の消費が少ないモデルです。写真が多い日記では、GPTのほうが少なくなることがあります。利用者が多いときなどに一時的に使えないときは、少し待って、自動でやり直します';

  @override
  String get aiGeminiWriting =>
      '日記に書かれた出来事に忠実で、日記にないことを付け足しにくい傾向です。期間が長いと、後半は、日記の文に近い書き方になることがあります';

  @override
  String get aiGeminiData =>
      '送った日記の内容は、Googleのモデルの学習には使われません(不正利用の確認のため、一定の期間、保存されることがあります)';

  @override
  String get aiGptFeature =>
      'OpenAIのモデルです。Geminiとは別の会社のAIで、書きぶりも異なります。写真が多い日記では、Geminiより使用量(トークン)の消費が少なくなることがあります';

  @override
  String get aiGptWriting =>
      'Geminiとは違う書きぶりになります。日記にない一言が入ることがあるので、保存の前に確認してください';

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

  @override
  String get shareSaved => '保存しました';

  @override
  String get sharePickDateTime => '日時を選択してください';

  @override
  String get shareConfirmTitle => '投稿内容の確認';

  @override
  String get shareText => 'テキスト';

  @override
  String get shareTextUnavailable => '(取得できませんでした)';

  @override
  String get sharePickDateTimeButton => '日時を選択';

  @override
  String get shareEditTitle => '投稿を編集';

  @override
  String get sharePostContent => '投稿の内容';

  @override
  String get shareDate => '日付';

  @override
  String get shareTime => '時刻';

  @override
  String get commonSaveAction => '保存する';

  @override
  String get shareNoFuture => '未来の日時は指定できません';

  @override
  String get commonCouldNotSave => '保存できませんでした';

  @override
  String get commonCouldNotDelete => '削除できませんでした';

  @override
  String get shareListTutorialBody =>
      'Xから共有して保存した投稿を、ここで確認できます。\n\n内容の修正、日時の変更、削除もできます。';

  @override
  String get shareListTutorialHelp => 'Xから共有するしかたは、画面の右上の「?」から、いつでも確認できます。';

  @override
  String get shareHowTo => 'Xから共有する方法';

  @override
  String get shareLoadFailed => '投稿を読み込めませんでした';

  @override
  String get shareEmpty => '保存したXの投稿はありません';

  @override
  String get shareNoText => '(テキストなし)';

  @override
  String get shareDeleted => '投稿を削除しました';

  @override
  String get shareDeleteTitle => 'この投稿を削除しますか？';

  @override
  String get shareGuide1Title => 'Xのアプリで、保存したい投稿を開く';

  @override
  String get shareGuide1Body => '日記の材料にしたい投稿を、Xのアプリで表示します。';

  @override
  String get shareGuide2Title => '投稿の「共有」ボタンを押す';

  @override
  String get shareGuide2Body => '投稿の下に並ぶボタンの、いちばん右にある、次のような形のボタンを押します。';

  @override
  String get shareGuide3Title => '共有先の一覧から、このアプリを選ぶ';

  @override
  String shareGuide3Body(String appName) {
    return '共有先の一覧から、「$appName」を選びます。\n一覧に見つからないときは、「もっと見る」などで、アプリの一覧を広げてください。';
  }

  @override
  String get shareGuide4Title => '投稿の内容を確認する';

  @override
  String get shareGuide4Body =>
      'このアプリが開いて、「投稿内容の確認」が表示されます。\n投稿の本文が合っているかを確認します。';

  @override
  String get shareGuide5Title => '日時を選ぶ';

  @override
  String get shareGuide5Body =>
      '「日時を選択」を押して、この投稿を、いつのこととして保存するかを選びます。\n日記を作成するときは、選んだ日時の投稿として使われます。';

  @override
  String get shareGuide6Title => 'OKを押して保存する';

  @override
  String get shareGuide6Body =>
      '保存した投稿は、この「Xの投稿一覧」の画面に表示されます。\nここから、削除や、内容の修正、日時の変更ができます。';

  @override
  String get shareGuideIntro => 'Xの投稿を、このアプリに保存して、日記の材料にできます。';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes分';
  }

  @override
  String get tlUnknownPlace => '場所名を取得できませんでした';

  @override
  String tlEstimated(String name) {
    return '$name（推定）';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name（通信に失敗しました。）';
  }

  @override
  String tlNotFound(String name) {
    return '$name（取得できませんでした。手動で登録することも可能です。）';
  }

  @override
  String get tlMove => '移動';

  @override
  String tlMoveBy(String mode) {
    return '$modeで移動';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return '$modeで移動（推定）';
  }

  @override
  String tlAbout(String distance) {
    return '約$distance';
  }

  @override
  String get tlRecordingOff => '行動履歴の記録オフ';

  @override
  String get transportWalk => '徒歩';

  @override
  String get transportBicycle => '自転車';

  @override
  String get transportVehicle => '乗り物';

  @override
  String get transportCar => '車';

  @override
  String get transportBus => 'バス';

  @override
  String get transportTrain => '電車';

  @override
  String get transportOther => 'その他';

  @override
  String get permLater => 'あとで';

  @override
  String get activityPermTitle => '身体活動の許可について';

  @override
  String get activityPermBody =>
      '行動履歴に、「歩いている」「自転車に乗っている」「乗り物に乗っている」など、移動の手段を自動で記録するために、端末の「身体活動」の情報を使います。\n\nこのあとに表示される確認で、「許可」を選んでください。\n\n許可しなくても、行動履歴は使えます。その場合、移動の手段は、移動の速さからの目安になります。';

  @override
  String get locationPermTitle => '位置情報の利用について';

  @override
  String get locationPermBody =>
      '「行動履歴を記録する」をオンにしている間、アプリを閉じていても、バックグラウンドで位置情報を取得します。\n\n取得した位置情報は、滞在した場所や移動の記録(行動履歴)を作るために使い、端末の中に保存します。行動履歴は、「AIに日記を書いてもらう」ときの材料として、使うことができます。\n\n行動履歴は、あなたが材料に選んで、AIに日記を書いてもらうときだけ、AIのサービスに送ります。選ばなければ、送りません。\n\n記録中は、通知に「位置情報を記録しています」と表示します。設定で、いつでもオフにできます。\n\nこのあとに表示される確認で、位置情報を許可してください。\n・「アプリの使用時のみ」を選ぶと、アプリを閉じていても、記録を続けます。\n・アプリを開いていないときは取得したくない場合は、「今回のみ」を選んでください(アプリを閉じると、記録は止まります)。';

  @override
  String get locationPermBodyIos =>
      '位置情報を許可している間、アプリを閉じていても、バックグラウンドで位置情報を取得します。\n\n取得した位置情報は、滞在した場所や移動の記録(行動履歴)を作るために使い、端末の中に保存します。行動履歴は、「AIに日記を書いてもらう」ときの材料として、使うことができます。\n\n行動履歴は、あなたが材料に選んで、AIに日記を書いてもらうときだけ、AIのサービスに送ります。選ばなければ、送りません。\n\n記録中は、画面の上部に、位置情報を使っていることを示す表示が出ます。記録を止めたいときは、端末の設定で、このアプリの位置情報の利用を、許可しないように変更してください。\n\nこのあとに表示される確認で、位置情報を許可してください。\n・「Appの使用中は許可」を選ぶと、アプリを閉じていても、記録を続けます。\n・そのあと、「常に許可」に変更するかの確認が表示されることがあります。「常に許可」にすると、アプリを完全に終了したあとも、記録を続けます。\n・アプリを開いていないときは取得したくない場合は、「1度だけ許可」を選んでください(アプリを閉じると、記録は止まります)。';

  @override
  String get permAgreeContinue => '同意して続ける';

  @override
  String get recordStartTitle => '行動履歴を記録しますか？';

  @override
  String get recordStartBody =>
      'オンにすると、滞在した場所や移動の記録(行動履歴)を、端末の中に保存します。アプリを閉じていても、記録を続けます(許可で「アプリの使用時のみ」を選んだとき)。\n\n記録中は、通知に「位置情報を記録しています」と表示します。設定の「行動履歴を記録する」で、いつでもオフにできます。\n\n「あとで」を選んだときは、記録しません。設定から、いつでもオンにできます。';

  @override
  String get recordTurnOn => '記録をオンにする';

  @override
  String get notifRecording => '位置情報を記録しています';

  @override
  String placeFloor(String floors) {
    return '$floors階';
  }

  @override
  String placeBasement(String floors) {
    return '地下$floors階';
  }

  @override
  String get placeCatStation => '駅';

  @override
  String get placeCatCafe => 'カフェ';

  @override
  String get placeCatRestaurant => 'レストラン';

  @override
  String get placeCatFastFood => 'ファストフード';

  @override
  String get placeCatBar => 'バー';

  @override
  String get placeCatPub => '居酒屋';

  @override
  String get placeCatConvenience => 'コンビニ';

  @override
  String get placeCatSupermarket => 'スーパー';

  @override
  String get placeCatDepartmentStore => 'デパート';

  @override
  String get placeCatMall => 'ショッピングモール';

  @override
  String get placeCatBakery => 'パン屋';

  @override
  String get placeCatBooks => '書店';

  @override
  String get placeCatClothes => '衣料品店';

  @override
  String get placeCatHairdresser => '美容院';

  @override
  String get placeCatChemist => 'ドラッグストア';

  @override
  String get placeCatPharmacy => '薬局';

  @override
  String get placeCatHospital => '病院';

  @override
  String get placeCatClinic => '診療所';

  @override
  String get placeCatDentist => '歯科';

  @override
  String get placeCatSchool => '学校';

  @override
  String get placeCatUniversity => '大学';

  @override
  String get placeCatLibrary => '図書館';

  @override
  String get placeCatBank => '銀行';

  @override
  String get placeCatPostOffice => '郵便局';

  @override
  String get placeCatCinema => '映画館';

  @override
  String get placeCatWorship => '寺社・教会';

  @override
  String get placeCatFuel => 'ガソリンスタンド';

  @override
  String get placeCatHotel => 'ホテル';

  @override
  String get placeCatMuseum => '博物館・美術館';

  @override
  String get placeCatAttraction => '観光スポット';

  @override
  String get placeCatPark => '公園';

  @override
  String get placeCatGym => 'ジム';

  @override
  String get placeCatSports => 'スポーツ施設';

  @override
  String get placeCatShop => '店舗';

  @override
  String get placeCatOffice => 'オフィス';

  @override
  String get mapWidgetAskTitle => 'ホーム画面にボタンを表示しますか？';

  @override
  String get mapWidgetAskBody =>
      '行動履歴のオン・オフを切り替えるボタンを、ホーム画面に表示できます。\n表示すると、オン・オフの切り替えがすぐにできます。\n\nあとから設定画面でも表示できます。';

  @override
  String get mapDontShow => '表示しない';

  @override
  String get mapTutorialBody =>
      '地図に、現在地と、選んだ日の移動の軌跡が表示されます。\n※行動履歴を取得するには位置情報取得の許可が必要です。';

  @override
  String get mapTimeline => 'タイムライン';

  @override
  String get mapTimelineTutorialBody =>
      'その日の滞在と移動が並びます。\n行動履歴の内容は正確ではないので、鉛筆のボタンで場所の名前や移動手段を直すことができます。\nこのタイムラインの情報はAIに日記を作成してもらうときに使用することができます。';

  @override
  String mapStayNumber(int number) {
    return '$number番目の滞在';
  }

  @override
  String get mapNoHistory => 'この日の行動履歴はありません';

  @override
  String get mapDeleteStayTitle => 'この滞在を削除しますか?';

  @override
  String get mapDeleteMoveTitle => 'この移動を削除しますか?';

  @override
  String get mapDeleteMessage => 'その時間帯の位置情報のデータも、端末から削除されます。元に戻せません。';

  @override
  String get mapEditTransport => '移動手段を編集';

  @override
  String get mapEditPlace => '場所を編集';

  @override
  String get mapPlacesLoading => '訪れた場所を取得しています。しばらくお待ちください';

  @override
  String get mapChoosePlace => '訪れた場所を選択';

  @override
  String get mapNotInList => 'この中にない';

  @override
  String mapKeepName(String name) {
    return '「$name」のままにする';
  }

  @override
  String get mapEnterManually => '自分で入力';

  @override
  String get mapResetAuto => '自動に戻す';

  @override
  String get mapOsmCredit => '施設情報: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => '通信に失敗しました';

  @override
  String get mapPlacesFailedBody => '訪れた場所を取得できませんでした。\n通信できる状態で、もう一度取得してください。';

  @override
  String get mapRetry => '再取得';

  @override
  String get mapRegisterTitle => 'この場所として登録しますか？';

  @override
  String mapRegisterRenameBody(String name) {
    return '登録すると、登録している名前を「$name」に変更します。\n登録しない場合は、この滞在だけ「$name」にします。';
  }

  @override
  String mapRegisterNewBody(String name) {
    return '次回以降も、この場所を訪れたときは「$name」と表示します。\n登録しない場合は、この滞在だけ「$name」にして、次回以降は訪れた場所を取得します。';
  }

  @override
  String get commonNo => 'いいえ';

  @override
  String get commonYes => 'はい';

  @override
  String get mapChooseTransport => '移動手段を選択';

  @override
  String get mapWriteOwnText => '文を自分で入力';

  @override
  String get mapTransportExample => '例: 〇〇さんの車で移動';

  @override
  String get mapResetEstimate => '自動推定に戻す';

  @override
  String get mapEditMoveText => '移動の説明を編集';

  @override
  String get mapEditPlaceName => '場所名を編集';

  @override
  String get mapPlaceExample => '例: 自宅、〇〇カフェ';

  @override
  String get mapPreviousDay => '前の日';

  @override
  String get mapNextDay => '次の日';

  @override
  String get mapPlacesFetching => '訪れた場所を取得しています…';

  @override
  String get mapSomePlacesFailed => '一部の訪れた場所を取得できませんでした';

  @override
  String get xRecallNotifTitle => '過去のあなたのポスト(ツイート)';

  @override
  String get xRecallNotifBody => '過去にこんなポスト(ツイート)をしていました。タップして見てみましょう';

  @override
  String get xRecallChannel => '過去のポスト(ツイート)';

  @override
  String get xFilterYear => '年';

  @override
  String get xFilterMonth => '月';

  @override
  String get xFilterDay => '日';

  @override
  String get xFilterAll => 'すべて';

  @override
  String xDayNumber(int day) {
    return '$day日';
  }

  @override
  String get xSearchHint => '投稿を検索';

  @override
  String get xGuide1Title => 'Xで、アーカイブをリクエストする';

  @override
  String get xGuide1Body =>
      'Xの「設定とプライバシー」から、「アカウント」の中の「データのアーカイブをダウンロード」を開きます。\n本人確認をして、アーカイブをリクエストします。';

  @override
  String get xGuide2Title => '用意ができるのを待つ';

  @override
  String get xGuide2Body =>
      'アーカイブの用意には、1日以上かかることがあります。\n用意ができると、Xから通知やメールが届きます。';

  @override
  String get xGuide3Title => 'アーカイブをダウンロードする';

  @override
  String get xGuide3Body =>
      '同じ画面から、アーカイブ(ZIPファイル)をダウンロードします。\n投稿が多いと、ファイルが大きくなります。通信量や、空き容量に気をつけてください。';

  @override
  String get xGuide4Title => 'ZIPファイルから、tweets.js だけを取り出す';

  @override
  String get xGuide4Body =>
      '端末のファイルのアプリなどで、ダウンロードしたZIPファイルを開いて、中の「data」フォルダにある「tweets.js」だけを取り出します。\nほかのファイルは、使いません。全部を解凍すると、かなり時間がかかることがあるので、「tweets.js」だけを取り出すことをお勧めします。';

  @override
  String get xGuide5Title => 'このアプリで、tweets.js を選ぶ';

  @override
  String get xGuide5Body =>
      '「Xのアーカイブを取り込む」の画面で、「tweets.js を選ぶ」を押して、取り出した「tweets.js」を選びます。';

  @override
  String get xGuide6Title => '取り込む年を選ぶ';

  @override
  String get xGuide6Body =>
      '見つかった投稿の件数が、年ごとに表示されます。\n取り込む年を選んで、「取り込む」を押します。\n同じ投稿は、何度取り込んでも増えません。';

  @override
  String get xGuideTitle => 'アーカイブの取り込み方';

  @override
  String get xGuideIntro =>
      'Xでは、過去の投稿をまとめたファイル(アーカイブ)をダウンロードできます。\nそれをこのアプリに取り込むと、過去の投稿を、日記の材料にできます。';

  @override
  String get xGuideNote => 'Xの画面の名前や手順は、変わることがあります。';

  @override
  String get xImportTutorialBody =>
      'Xからダウンロードした、過去のポスト(ツイート)のファイルを、このアプリに取り込みます。\n\n取り込んだポストは、日記の材料や、毎日の通知に使えます。';

  @override
  String get xImportTutorialHelp => 'アーカイブの取り込み方は、画面の右上の「?」から、いつでも確認できます。';

  @override
  String get xNoPostsFound => '投稿が見つかりませんでした。tweets.js を選んでください。';

  @override
  String get xBadFormat => 'tweets.js の形ではありませんでした。ファイルを確かめてください。';

  @override
  String xReadFailed(String error) {
    return 'ファイルを読めませんでした: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added件を取り込みました(取り込み済みで飛ばした分: $skipped件)\n日記にする期間などは、$dateから選べます';
  }

  @override
  String xImportFailed(String error) {
    return '取り込めませんでした: $error';
  }

  @override
  String get xChooseIn => 'Xからダウンロードしたアーカイブの中の ';

  @override
  String get xChooseAfter => ' を選んでください。';

  @override
  String get xChooseFile => 'tweets.js を選ぶ';

  @override
  String get xSeeHowTo => '取り込み方を見る';

  @override
  String get xLoadingLarge => '読み込み中…(大きいファイルは時間がかかります)';

  @override
  String xFoundPosts(int count) {
    return '$count件の投稿が見つかりました。取り込む年を選んでください。';
  }

  @override
  String xCount(int count) {
    return '$count件';
  }

  @override
  String xImportCount(int count) {
    return '$count件を取り込む';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total件';
  }

  @override
  String get xDeletePostTitle => 'この投稿を削除しますか?';

  @override
  String get xDeletePostBody => 'アプリに取り込んだ分だけが消えます。Xの投稿は消えません。';

  @override
  String get xPost => '投稿';

  @override
  String get xNoText => '(本文なし)';

  @override
  String get xPhotoCandidates => '写真は、投稿の日時などから探した候補です。違っていたら、選び直せます。';

  @override
  String get xPhotosChosen => 'あなたが選んだ写真です。';

  @override
  String get xResetPhotos => '自動の候補に戻す';

  @override
  String get xReply => 'リプライ';

  @override
  String xReplyTo(String name) {
    return '@$name へのリプライ';
  }

  @override
  String get xRetweet => 'リツイート';

  @override
  String get xQuote => '引用';

  @override
  String xImages(int count) {
    return '画像$count枚';
  }

  @override
  String get xHasVideo => '動画あり';

  @override
  String get xDeleteAllTitle => '取り込んだ投稿をすべて消しますか?';

  @override
  String get xDeleteAllBody => 'アプリに取り込んだ分だけが消えます。Xの投稿やアーカイブのファイルは消えません。';

  @override
  String get xDeleteAllConfirm => '消す';

  @override
  String get xDeleteAll => 'すべて消す';

  @override
  String get xCountUnit => '件';

  @override
  String get xNoImported => '取り込んだ投稿はありません';

  @override
  String get xNoMatch => '条件に合う投稿がありません';

  @override
  String get xRecallEmpty =>
      '紹介できるポスト(ツイート)がありません\n設定の「Xのアーカイブを取り込む」から、取り込んでください';

  @override
  String get xRecallNoSameDay => 'この日と同じ月日のポスト(ツイート)は、見つかりませんでした';

  @override
  String get xYearsAgoUnit => '年';

  @override
  String xYearsAgoToday(int years) {
    return '$years年前の今日';
  }

  @override
  String get xRecallMore => 'ほかにも、こんなポストが';

  @override
  String get xRecallRandom => '過去のポストから、ランダムに選んでいます';

  @override
  String get xRecallSettingsIntro =>
      'Xのアーカイブから取り込んだポスト(ツイート)を、毎日お知らせします。\n通知をタップすると、1年前・2年前…の今日のポスト(ツイート)と、ランダムなポスト(ツイート)が見られます。';

  @override
  String get xRecallNotImported =>
      'まだ、Xのアーカイブを取り込んでいないため、通知を使えません。\n取り込むと、毎日の通知をオンにできます。';

  @override
  String get xNotifyDaily => '毎日通知する';

  @override
  String get xNeedImport => 'Xのアーカイブを取り込むと使えます';

  @override
  String get xNotifyTime => '通知する時刻';

  @override
  String get xNotifNotReady => '通知を準備できていません。アプリを開き直してから、もう一度お試しください';

  @override
  String get xNotifDenied => '通知が許可されていません。端末の設定で、通知を許可してください';

  @override
  String get xNotifFailed => '通知を設定できませんでした。もう一度お試しください';

  @override
  String get dcDiaryDate => '日記の日付';

  @override
  String get dcDiaryDateBody => '作成する日記の日付を選びます。';

  @override
  String get dcPeriod => '日記にする期間';

  @override
  String get dcPeriodBody => 'いつからいつまでの出来事を日記にするかを選びます。';

  @override
  String get dcModelTitle => '使用するAI';

  @override
  String get dcModelBody => '日記を書いてもらうAIを選択します。\n「違いを見る」をタップすると、詳細を確認できます。';

  @override
  String get dcUsageTitle => 'トークン使用量';

  @override
  String get dcUsageBody =>
      '今月の使用量と、使える上限が表示されます。\n毎月の無料枠が足りなくなったときは、設定の「ポイント・ゲーム」から、続けて使う方法を確認できます。';

  @override
  String get dcPhotos => '写真';

  @override
  String get dcPhotosBody =>
      'AIに渡す写真を選びます。この写真をもとにAIが日記を書きます。\n選んだ写真は、AIのサービスに送信されます。\n住所や書類など、個人情報が写っているものは、選ばないでください。\n詳しくは、プライバシーポリシーをご確認ください。';

  @override
  String get dcSourcesTitle => 'Xの投稿・ひとこと・行動履歴';

  @override
  String get dcSourcesBody =>
      'AIに日記を書いてもらう際に渡すデータを選びます。\n選んだものは、AIのサービスに送信されます。\n行動履歴には、自宅など場所の情報が含まれます。\n個人情報などが載っているものは、選ばないでください。';

  @override
  String get dcStyle => '書き方';

  @override
  String get dcStyleBody =>
      'AIに日記を書いてもらう際の書き方を選びます。\nブログ風や箇条書きなどのほかに、自分で指定することもできます。';

  @override
  String get dcLengthTitle => '文字数の目安';

  @override
  String get dcLengthBody => '日記の長さの目安を指定できます。指定しなくても、作成できます。';

  @override
  String get dcNoteTitle => 'AIに追加で伝えたいこと';

  @override
  String get dcNoteBody => 'その日の出来事や、書き方のこだわりなどを追加でAIに伝えられます。';

  @override
  String get dcGenerateTitle => '日記を書いてもらう';

  @override
  String get dcGenerateBody =>
      'AIが日記の作成を開始します。\n消費トークンの目安が残り使用可能トークン数を上回っている場合は作成は出来ません。';

  @override
  String dcWriteWith(String model) {
    return '$modelに書いてもらう';
  }

  @override
  String get dcWhichDay => 'いつの日記？';

  @override
  String get dcMaterials => '日記の材料';

  @override
  String get dcMaterialsNote => '使える材料だけが反映されます';

  @override
  String get dcNoPosts => 'この日の投稿はありません';

  @override
  String get dcMemos => 'ひとことメモ';

  @override
  String get dcNoMemos => 'この日のメモはありません';

  @override
  String dcAddressCount(int count) {
    return '住所も送る: $count件';
  }

  @override
  String get dcCustomLabel => 'どんな書き方にしたいか';

  @override
  String get dcCustomHint => '例: 食べたものを中心に、です・ます調で、300文字くらいで書いてほしい';

  @override
  String dcNoteLabel(String model) {
    return '$modelに追加で伝えたいこと';
  }

  @override
  String get dcNoteHint => '例：楽しかった気持ちを中心に。目次をつけて';

  @override
  String dcGenerateWith(String model) {
    return '$modelに日記を書いてもらう';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return '消費トークンの目安 約$estimate（残り $remaining）';
  }

  @override
  String get commonLoading => '読み込み中…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$total件中$selected件を選択中';
  }

  @override
  String get dcWriteSelfTitle => '自分で日記を書く';

  @override
  String get dcWriteSelfBody => '日記の日付を選び、タイトルと本文を書いて、写真を添えて、保存します。';

  @override
  String get dcAiTitle => 'AIに日記を書いてもらう';

  @override
  String get dcAiBody =>
      'AIに日記を書いてもらう画面に移ります。行動履歴や写真、Xの投稿、ひとことなどを選ぶと、AIが日記を作成します。';

  @override
  String get dcReviewTitle => '振り返りを作成する';

  @override
  String get dcReviewBody =>
      '振り返りの作成画面に移ります。作成済みの複数の日記から、ブログ風や出来事の一覧などの形で、振り返りを作成できます。';

  @override
  String get dcCreateTitle => '日記作成';

  @override
  String get dcTitleHint => '今日のできごとをひとことで';

  @override
  String get dcBodyHint => '今日あったこと、感じたことを自由に';

  @override
  String get dcSaved => '日記を保存しました';

  @override
  String get dcAiHelp => 'AIの力をかりる';

  @override
  String get styleDiary => '日記';

  @override
  String get styleDiaryDesc => 'その日の出来事を、1本の日記の文章にします';

  @override
  String get styleBlog => 'ブログ風';

  @override
  String get styleBlogDesc => '見出しをつけて、読み物のように書きます(旅行や複数日の期間に向きます)';

  @override
  String get styleRecord => '時系列の記録';

  @override
  String get styleRecordDesc => '時刻の順に、出来事を淡々と並べます';

  @override
  String get styleBullets => '箇条書き';

  @override
  String get styleBulletsDesc => '出来事を、箇条書きで並べます';

  @override
  String get styleCustom => '自分で指定';

  @override
  String get styleCustomDesc => '書き方を自分で書いて指定します';

  @override
  String get summaryChronicle => '日記を連結させる';

  @override
  String get summaryChronicleDesc => 'AIを使わず、日記を日付順にそのままつなげます(トークンを使いません)';

  @override
  String get summaryList => '出来事の一覧';

  @override
  String get summaryListDesc => '日付ごとの出来事を、箇条書きで並べます';

  @override
  String get summaryBrief => '読み物(簡単なブログ風)';

  @override
  String get summaryBriefDesc => 'ブログ風を簡潔にして、印象に残った出来事を日付つきで書きます';

  @override
  String get summaryReading => '読み物(ブログ風)';

  @override
  String get summaryReadingDesc => 'テーマごとに章立てして、省略せずに、詳しく、ブログのように書きます';

  @override
  String get lengthLabel => '文字数の目安（任意）';

  @override
  String lengthHint(int example) {
    return '例：$example';
  }

  @override
  String get lengthHelper => 'あくまで目安です。この通りの文字数になるとは限りません';

  @override
  String photosSelected(int count) {
    return '$count枚を選択中';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start〜$end（$days日間）';
  }

  @override
  String get sdDiaries => '振り返りに使う日記';

  @override
  String get sdDiariesBody =>
      '作成済みの日記から、振り返りに使う日記を選びます。\n2件以上選ぶと作成できます。1か月分や1年分も選べます。\n選んだ日記の内容は、AIのサービスに送信されます(「日記を連結させる」は、AIを使わないので送信されません)。';

  @override
  String get sdModelBody => '振り返りを書いてもらうAIを選択します。\n「違いを見る」をタップすると、詳細を確認できます。';

  @override
  String get sdStyleBody =>
      '振り返りの書き方を選びます。\nブログ風や箇条書きなどのほかに、自分で指定することもできます。\n「日記を連結させる」は、AIを使わずに日記をつなげるので、トークンを使いません。';

  @override
  String get sdConsult => '構成を相談する';

  @override
  String get sdConsultBody => '選んだ日記から、どんな書き方がよいかをAIに相談できます。';

  @override
  String get sdLengthBody => '振り返りの長さの目安を指定できます。指定しなくても、作成できます。';

  @override
  String get sdNoteBody => 'どんな振り返りにしたいかや、書き方のこだわりなどを、追加でAIに伝えられます。';

  @override
  String get sdGenerateBody =>
      'AIが振り返りの作成を開始します。\n消費トークンの目安が残り使用可能トークン数を上回っている場合は作成は出来ません。';

  @override
  String get sdTitle => '振り返り作成';

  @override
  String get sdChosen => '選んだ日記';

  @override
  String get sdNoDiaries => 'まだ日記がありません';

  @override
  String get sdCustomHint => '例: 仕事の話だけを中心に、です・ます調で、800文字くらいで書いてほしい';

  @override
  String sdConsultWith(String model) {
    return '$modelに構成を相談する';
  }

  @override
  String get sdNoteHint => '例：この1年の変化がわかるように。目次をつけて';

  @override
  String sdGenerateWith(String model) {
    return '$modelに振り返りを作成してもらう';
  }

  @override
  String sdMinCount(int count) {
    return '日記を$count件以上選んでください';
  }

  @override
  String get sdNeedCustom => '「自分で指定」を選んだときは、書き方を書いてください';

  @override
  String get sdNoTokens => 'AIを使わないので、トークンは消費しません';

  @override
  String get rsBackTitle => '本当に戻りますか？';

  @override
  String get rsBackMessage => '保存していないので、AIが書いた日記は消えます。\n使ったトークンは、戻りません。';

  @override
  String get rsStay => 'この画面に残る';

  @override
  String get rsCheckAi => 'AI日記の確認';

  @override
  String get rsCheck => '日記の確認';

  @override
  String get rsCopy => 'コピー';

  @override
  String get rsSave => 'この内容で保存する';

  @override
  String get rsCopied => 'タイトルと本文をコピーしました';

  @override
  String get rsBackToInput => '入力画面に戻る';

  @override
  String get rsAiNote => 'AIが書いた内容です。必要なら修正してから保存してください。';

  @override
  String get rsJoinNote => '選んだ日記を日付順につなげた内容です。必要なら修正してから保存してください。';

  @override
  String rsCharCount(int count) {
    return '$count文字';
  }

  @override
  String rsWordCount(int count) {
    return '$count単語';
  }

  @override
  String csTitle(String model) {
    return '$modelに構成を相談';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return '今月の使用量 $used / $limit トークン(残り $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'この相談で 約$tokens トークン';
  }

  @override
  String csThisMessage(String tokens) {
    return 'このやり取りで 約$tokens トークン';
  }

  @override
  String get csProposal => '提案する書き方';

  @override
  String get csUseThis => 'これでいいですか？(この書き方を使う)';

  @override
  String csThinking(String model) {
    return '$modelが考えています…';
  }

  @override
  String get csResend => 'もう一度送る';

  @override
  String get csLimitReached => '今月のAIの使用量の上限に達したため、送れません';

  @override
  String csHint(String model) {
    return '$modelに伝えたいこと(例: もっと短くしたい)';
  }

  @override
  String get gfAdTitle => '広告を見ますか？';

  @override
  String get gfAdBody => 'AIに日記を書いてもらうには、広告(動画)を最後まで見る必要があります。';

  @override
  String gfAdHeavyNote(String tokens) {
    return '消費トークンが$tokensを超えたときは、日記を保存したあとにも、広告が表示されることがあります。';
  }

  @override
  String get gfWatchAd => '広告を見る';

  @override
  String get gfAdIncomplete => '広告を最後まで見ると、AIに日記を書いてもらえます';

  @override
  String gfRemaining(String tokens) {
    return '(今月の残り $tokens)';
  }

  @override
  String get gfConsultTitle => 'AIに構成を相談しますか？';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return '選んだ日記の内容をAIに送ります。消費トークンの目安は、約$estimate$remainingです。\n続けて相談するときは、日記の全文は送らないので、消費は少なくなりますが、途中でトークンが足りなくなると、次の送信から使えなくなります。\n相談を始める前に、広告が表示されることがあります。';
  }

  @override
  String get gfConsult => '相談する';

  @override
  String get tsTitle => 'トークンが足りません';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'この日記に必要なトークンは、約$estimatedの見込みです(目安です)。今月の残りは、$remainingです。\n\n写真を減らしたり、期間を短くしたりすると、必要な量が減ります。写真は1枚で約$photoトークンです。\n\n毎月の無料の枠は、来月の1日に戻ります。それまで待つか、ゲームでポイントを貯めて、トークンに交換してください。';
  }

  @override
  String get gpWriting => '日記を書いています…';

  @override
  String get gpProcessing => '処理中…';

  @override
  String get gpBusy => 'AIが混み合っていると、時間がかかります。そのままお待ちください';

  @override
  String get gpGauge => 'ゲージは目安です。写真や件数が多いと、時間がかかります';

  @override
  String get joinDiary => '日記';

  @override
  String joinMonth(String month) {
    return '$monthの日記';
  }

  @override
  String joinRange(String start, String end) {
    return '$start〜$endの日記';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count件の日記。タイトルの一覧:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return '日記 ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'ひとことメモ ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'Xの投稿 ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return '行動履歴 ($selected/$total)';
  }

  @override
  String get selDeselectShown => '表示中を解除';

  @override
  String get selSelectShown => '表示中を選択';

  @override
  String get selDeselectAll => 'すべて解除';

  @override
  String get selSelectAll => 'すべて選択';

  @override
  String selTooLong(String chars, String limit) {
    return '選んだ日記が長すぎます($chars文字/上限$limit文字)。件数を減らしてください';
  }

  @override
  String selConfirmCount(int count) {
    return '確定（$count件）';
  }

  @override
  String get selNoTitle => '(タイトルなし)';

  @override
  String get selPhotosLoadFailed => '写真を読み込めませんでした。写真へのアクセスを許可してください。';

  @override
  String selPhotosTitle(int count) {
    return '写真を選択 ($count枚)';
  }

  @override
  String get selNoPhotos => '写真がありません';

  @override
  String get selNoPhotosPeriod => 'この期間に撮影した写真はありません';

  @override
  String get selSendAddress => '住所も送る';

  @override
  String selSendContent(String address) {
    return '送る内容: $address';
  }

  @override
  String get selNoSendFacility => '送らない(施設名だけを送ります)';

  @override
  String get selNoSendPlace => '送らない(場所は、AIに伝わりません)';

  @override
  String get selAddressHelp =>
      '住所が必要な滞在だけ、選んだあとに出る「住所も送る」を、オンにしてください。\n旅行に行ったときなどは、住所も送ると、AIがより詳しく日記を書いてくれます。\n自宅、職場、学校など、あなたの個人情報にあたる住所は送らないようにしてください。';

  @override
  String get selSendAllAddresses => '表示中の滞在の住所を、すべて送る';

  @override
  String get selDeselectDay => 'この日を解除';

  @override
  String get selSelectDay => 'この日をすべて選択';

  @override
  String get selDeselectMonth => 'この月を解除';

  @override
  String get selSelectMonth => 'この月をすべて選択';

  @override
  String get photoLoadFailed => '写真を読み込めませんでした';

  @override
  String get errLimitReached => '今月のAIの使用量の上限に達しました';

  @override
  String get errTimeoutGenerate =>
      '時間がかかりすぎて、生成できませんでした。文字数の目安を短くするか、少し時間をおいて、もう一度お試しください';

  @override
  String get errEmptyMaybeUsed =>
      'AIの回答が空だったため、生成できませんでした。もう一度お試しください(トークンは使われている場合があります)';

  @override
  String get errEmptyNotUsed =>
      'AIの回答が空だったため、生成できませんでした。トークンは減っていません。もう一度お試しください';

  @override
  String get errBusy => 'AIが混み合っているようです。トークンは減っていません。少し時間をおいて、もう一度お試しください';

  @override
  String get errUpload => '写真のアップロードに失敗しました';

  @override
  String get errGenerate => '生成に失敗しました';

  @override
  String get errTimeoutSend => '時間がかかりすぎて、送信できませんでした。少し時間をおいて、もう一度お試しください';

  @override
  String get errSend => '送信に失敗しました';

  @override
  String get settingsNotificationSection => '通知';

  @override
  String get settingsNotificationAllow => '通知を許可する';

  @override
  String get settingsNotificationAllowSubtitle => 'お問い合わせへの返信などを、お知らせします';

  @override
  String get settingsLanguage => '言語';

  @override
  String get aiConsentTitle => 'AIに送信する内容の確認';

  @override
  String get aiConsentBody =>
      'AIに書いてもらうために、次の内容を、外部のAIのサービスに送信します。\n\n■ 送信する内容\n・選んだ写真(画像と撮影日時。撮影場所は送りません)\n・選んだひとことメモ・Xの投稿\n・選んだ行動履歴(場所の名前・時刻・移動。住所を送ることを選んだときは住所)\n・振り返りや相談に使う日記\n・書き方の指定など、AIへの指示\n\n■ 送信先\n開発者のサーバー(Amazon Web Services)を通して、選んだAIに送信します。\n・Geminiを選んだとき: Google\n・GPTを選んだとき: OpenAI\n文章は、不適切な内容がないかを確かめるため、OpenAIのModerationにも送信します。\n\n送った内容は、AIのモデルの学習には使われません。不正利用の確認のため、一定の期間、保存されることがあります。\n同意しない場合は、何も送信しません。';

  @override
  String aiConsentRecipient(String recipient) {
    return '今回の送信先: $recipient';
  }

  @override
  String get aiConsentAgree => '同意して送信';

  @override
  String get aiConsentAgreeAlways => '同意して送信(次回以降は表示しない)';

  @override
  String get aiConsentDecline => '同意しない';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return '選んだ内容は、$recipientに送信されます';
  }

  @override
  String get settingsAiConfirm => 'AIに送る前に確認する';

  @override
  String get settingsAiConfirmSubtitle => '送信する内容と送信先を、毎回確認します';

  @override
  String get ageBlockedTitle => 'ご利用いただけません';

  @override
  String get ageBlockedBody =>
      'このアプリは、13歳以上の方向けです。お使いのアカウントの年齢の情報から、ご利用いただけないと判断しました。ご理解をお願いします。';
}
