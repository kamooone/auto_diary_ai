// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '你的轨迹';

  @override
  String get languageQualityNoticeTitle => '请注意';

  @override
  String get languageQualityNoticeBody =>
      '本应用的开发者是日本人，因此无法保证 AI 用简体中文写出的文字质量。您可以在设置的“言語 / Language”中更改语言。';

  @override
  String get languageQualityNoticeOk => '好';

  @override
  String get commonCancel => '取消';

  @override
  String get commonPreviousMonth => '上个月';

  @override
  String get commonNextMonth => '下个月';

  @override
  String get commonPreviousYear => '上一年';

  @override
  String get commonNextYear => '下一年';

  @override
  String get commonRecorded => '记录';

  @override
  String commonDayCount(int count) {
    return '$count天';
  }

  @override
  String get commonLoadFailed => '无法加载';

  @override
  String get tutorialBack => '上一步';

  @override
  String get tutorialNext => '下一步';

  @override
  String get tutorialDone => '完成';

  @override
  String get tutorialHelpIconTitle => '点“?”可以查看使用方法';

  @override
  String get privacyPolicyTitle => '隐私政策';

  @override
  String get homeTutorialWelcomeTitle => '感谢您安装本应用';

  @override
  String get homeTutorialWelcomeBody =>
      '本应用可以轻松收集行动记录、照片、笔记等日记素材，让您轻松写日记。\n\n接下来将逐一简单介绍各项功能，请看一看。';

  @override
  String get homeTutorialCreateTitle => '创建按钮';

  @override
  String get homeTutorialCreateBody => '在日记标签页中进入写日记界面，在随手记标签页中进入写随手记界面。';

  @override
  String get homeTutorialDiaryTabTitle => '日记标签页';

  @override
  String get homeTutorialDiaryTabBody => '写好的日记会显示在这里。';

  @override
  String get homeTutorialMemoTabTitle => '随手记标签页';

  @override
  String get homeTutorialMemoTabBody => '可以随手记下突然想到的事情。这些也会成为写日记时的素材。';

  @override
  String get homeCalendar => '日历';

  @override
  String get homeTutorialCalendarBody => '可以在日历上查看写好的日记。';

  @override
  String get homeActivityHistory => '行动记录';

  @override
  String get homeTutorialHistoryBody => '可以在地图和时间线上查看行动记录。';

  @override
  String get homeMenu => '菜单';

  @override
  String get homeTutorialMenuBody => '进入设置、联系我们等界面。';

  @override
  String get homeMap => '地图';

  @override
  String get homeTabDiary => '日记';

  @override
  String get homeTabMemo => '随手记';

  @override
  String get homeNoDiaries => '还没有日记\n可以点右下角的按钮写日记';

  @override
  String get homeNoDiariesThisMonth => '这个月还没有日记\n可以点右下角的按钮写日记';

  @override
  String get homeTrailMessage => '写下的每一天\n都会一点点成为你的轨迹';

  @override
  String homeMonthStart(String month) {
    return '$month的开始';
  }

  @override
  String get homeCreateDiary => '写日记';

  @override
  String get homeWriteDiary => '写日记';

  @override
  String get homeAddMemo => '添加随手记';

  @override
  String get calendarTutorialBody =>
      '有日记的日子会显示日记标题。\n点一下即可查看当天的日记。\n同一天有多篇时，会显示“+1”这样的篇数。';

  @override
  String get commonBack => '返回';

  @override
  String get calendarToday => '今天';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return '$date的日记($count篇)';
  }

  @override
  String calendarMoreCount(int count) {
    return '另外$count篇';
  }

  @override
  String get commonEdit => '编辑';

  @override
  String get commonDelete => '删除';

  @override
  String get diaryWrittenByAi => 'AI写的日记';

  @override
  String get diaryWrittenByMe => '自己写的日记';

  @override
  String get diaryDeleteTitle => '要删除这篇日记吗？';

  @override
  String get diaryDeleteMessage => '删除的日记无法恢复。';

  @override
  String get commonSaveFailed => '保存失败';

  @override
  String get diaryUpdated => '日记已更新';

  @override
  String get diaryEditTitle => '编辑日记';

  @override
  String diaryOfDate(String date) {
    return '$date的日记';
  }

  @override
  String get diaryTitleLabel => '标题';

  @override
  String get diaryBodyLabel => '正文';

  @override
  String get diarySaveChanges => '保存更改';

  @override
  String get memoEditTitle => '修改随手记';

  @override
  String get memoHint => '用一句话记下今天的事情或心情';

  @override
  String get memoDateTimeLabel => '记录的日期时间';

  @override
  String get commonChange => '更改';

  @override
  String get commonSave => '保存';

  @override
  String get memoAdd => '添加';

  @override
  String get memoEmpty => '还没有随手记\n可以点右下角的按钮添加';

  @override
  String get memoSearchHint => '搜索随手记';

  @override
  String get memoNoMatch => '没有符合条件的随手记';

  @override
  String get memoEmptyThisMonth => '这个月还没有随手记\n可以点右下角的按钮添加';

  @override
  String get memoDeleteTitle => '要删除这条随手记吗？';

  @override
  String get memoDeleteMessage => '删除的随手记无法恢复。';

  @override
  String get commonDeleteAction => '删除';

  @override
  String get memoEditAction => '修改';

  @override
  String get inquiryCategoryBug => '故障';

  @override
  String get inquiryCategoryRequest => '建议';

  @override
  String get inquiryCategoryOther => '其他';

  @override
  String get inquirySent => '已发送。谢谢您！';

  @override
  String get inquiryTooMany => '已达到可发送的上限。请稍后再试。';

  @override
  String get inquirySendFailed => '发送失败。请检查网络后再试。';

  @override
  String get inquiryTitle => '联系我们';

  @override
  String get inquiryLoadFailed => '无法加载消息记录';

  @override
  String get inquiryIntro =>
      '欢迎反馈故障或提出建议。\n\n您发送的内容将用于改进应用。\n如有回复，会显示在此界面(删除应用后将无法再查看消息记录)。\n开发者是日本人，回复可能使用简单的英语或日语。';

  @override
  String get inquiryFromDeveloper => '开发者的回复';

  @override
  String get inquiryYou => '您';

  @override
  String get inquiryHint => '请输入内容';

  @override
  String get inquirySend => '发送';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '你的軌跡';

  @override
  String get languageQualityNoticeTitle => '請注意';

  @override
  String get languageQualityNoticeBody =>
      '本應用程式的開發者是日本人，因此無法保證 AI 以繁體中文寫出的文字品質。您可以在設定的「言語 / Language」中變更語言。';

  @override
  String get languageQualityNoticeOk => '好';

  @override
  String get commonCancel => '取消';

  @override
  String get commonPreviousMonth => '上個月';

  @override
  String get commonNextMonth => '下個月';

  @override
  String get commonPreviousYear => '上一年';

  @override
  String get commonNextYear => '下一年';

  @override
  String get commonRecorded => '記錄';

  @override
  String commonDayCount(int count) {
    return '$count天';
  }

  @override
  String get commonLoadFailed => '無法載入';

  @override
  String get tutorialBack => '上一步';

  @override
  String get tutorialNext => '下一步';

  @override
  String get tutorialDone => '完成';

  @override
  String get tutorialHelpIconTitle => '點「?」可以查看使用方法';

  @override
  String get privacyPolicyTitle => '隱私權政策';

  @override
  String get homeTutorialWelcomeTitle => '感謝您安裝本應用程式';

  @override
  String get homeTutorialWelcomeBody =>
      '本應用程式可以輕鬆收集行動紀錄、照片、筆記等日記素材，讓您輕鬆寫日記。\n\n接下來將逐一簡單介紹各項功能，請看一看。';

  @override
  String get homeTutorialCreateTitle => '建立按鈕';

  @override
  String get homeTutorialCreateBody => '在日記分頁中進入寫日記畫面，在隨手記分頁中進入寫隨手記畫面。';

  @override
  String get homeTutorialDiaryTabTitle => '日記分頁';

  @override
  String get homeTutorialDiaryTabBody => '寫好的日記會顯示在這裡。';

  @override
  String get homeTutorialMemoTabTitle => '隨手記分頁';

  @override
  String get homeTutorialMemoTabBody => '可以隨手記下突然想到的事情。這些也會成為寫日記時的素材。';

  @override
  String get homeCalendar => '行事曆';

  @override
  String get homeTutorialCalendarBody => '可以在行事曆上查看寫好的日記。';

  @override
  String get homeActivityHistory => '行動紀錄';

  @override
  String get homeTutorialHistoryBody => '可以在地圖和時間軸上查看行動紀錄。';

  @override
  String get homeMenu => '選單';

  @override
  String get homeTutorialMenuBody => '進入設定、聯絡我們等畫面。';

  @override
  String get homeMap => '地圖';

  @override
  String get homeTabDiary => '日記';

  @override
  String get homeTabMemo => '隨手記';

  @override
  String get homeNoDiaries => '還沒有日記\n可以點右下角的按鈕寫日記';

  @override
  String get homeNoDiariesThisMonth => '這個月還沒有日記\n可以點右下角的按鈕寫日記';

  @override
  String get homeTrailMessage => '寫下的每一天\n都會一點一點成為你的軌跡';

  @override
  String homeMonthStart(String month) {
    return '$month的開始';
  }

  @override
  String get homeCreateDiary => '寫日記';

  @override
  String get homeWriteDiary => '寫日記';

  @override
  String get homeAddMemo => '新增隨手記';

  @override
  String get calendarTutorialBody =>
      '有日記的日子會顯示日記標題。\n點一下即可查看當天的日記。\n同一天有多篇時，會顯示「+1」這樣的篇數。';

  @override
  String get commonBack => '返回';

  @override
  String get calendarToday => '今天';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return '$date的日記($count篇)';
  }

  @override
  String calendarMoreCount(int count) {
    return '另外$count篇';
  }

  @override
  String get commonEdit => '編輯';

  @override
  String get commonDelete => '刪除';

  @override
  String get diaryWrittenByAi => 'AI寫的日記';

  @override
  String get diaryWrittenByMe => '自己寫的日記';

  @override
  String get diaryDeleteTitle => '要刪除這篇日記嗎？';

  @override
  String get diaryDeleteMessage => '刪除的日記無法復原。';

  @override
  String get commonSaveFailed => '儲存失敗';

  @override
  String get diaryUpdated => '日記已更新';

  @override
  String get diaryEditTitle => '編輯日記';

  @override
  String diaryOfDate(String date) {
    return '$date的日記';
  }

  @override
  String get diaryTitleLabel => '標題';

  @override
  String get diaryBodyLabel => '內文';

  @override
  String get diarySaveChanges => '儲存變更';

  @override
  String get memoEditTitle => '修改隨手記';

  @override
  String get memoHint => '用一句話記下今天的事情或心情';

  @override
  String get memoDateTimeLabel => '記錄的日期時間';

  @override
  String get commonChange => '變更';

  @override
  String get commonSave => '儲存';

  @override
  String get memoAdd => '新增';

  @override
  String get memoEmpty => '還沒有隨手記\n可以點右下角的按鈕新增';

  @override
  String get memoSearchHint => '搜尋隨手記';

  @override
  String get memoNoMatch => '沒有符合條件的隨手記';

  @override
  String get memoEmptyThisMonth => '這個月還沒有隨手記\n可以點右下角的按鈕新增';

  @override
  String get memoDeleteTitle => '要刪除這則隨手記嗎？';

  @override
  String get memoDeleteMessage => '刪除的隨手記無法復原。';

  @override
  String get commonDeleteAction => '刪除';

  @override
  String get memoEditAction => '修改';

  @override
  String get inquiryCategoryBug => '問題回報';

  @override
  String get inquiryCategoryRequest => '建議';

  @override
  String get inquiryCategoryOther => '其他';

  @override
  String get inquirySent => '已送出。謝謝您！';

  @override
  String get inquiryTooMany => '已達到可送出的上限。請稍後再試。';

  @override
  String get inquirySendFailed => '無法送出。請檢查網路後再試。';

  @override
  String get inquiryTitle => '聯絡我們';

  @override
  String get inquiryLoadFailed => '無法載入訊息紀錄';

  @override
  String get inquiryIntro =>
      '歡迎回報問題或提出建議。\n\n您送出的內容將用於改善應用程式。\n如有回覆，會顯示在此畫面(刪除應用程式後將無法再查看訊息紀錄)。\n開發者是日本人，回覆可能使用簡單的英文或日文。';

  @override
  String get inquiryFromDeveloper => '開發者的回覆';

  @override
  String get inquiryYou => '您';

  @override
  String get inquiryHint => '請輸入內容';

  @override
  String get inquirySend => '送出';
}
