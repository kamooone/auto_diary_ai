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
      '本应用的开发者是日本人，因此无法保证 AI 用简体中文写出的文字质量。您可以在设置的“语言”中更改语言。';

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
  String get tutorialSkip => '跳过';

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

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsPointsGame => '积分・游戏';

  @override
  String get settingsPointsGameSubtitle => '在游戏中攒下的积分可以兑换成令牌';

  @override
  String get settingsXSection => 'X帖子';

  @override
  String get settingsXPostList => 'X帖子列表';

  @override
  String get settingsXPostListSubtitle => '可以查看、删除已保存的帖子，修改内容或日期时间';

  @override
  String get settingsXImport => '导入X存档';

  @override
  String get settingsXImportSubtitle => '从X下载的存档中导入过去的帖子';

  @override
  String get settingsXImported => '已导入的X帖子';

  @override
  String get settingsXImportedSubtitle => '可以查看、删除导入的过去帖子，修改内容或日期时间';

  @override
  String get settingsXRecall => '过去帖子(推文)的通知';

  @override
  String get settingsXRecallSubtitle => '每天提醒您导入的过去帖子(推文)';

  @override
  String get settingsLocationPermission => '允许使用位置信息';

  @override
  String get settingsLocationPermissionSubtitle => '记录行动记录时需要';

  @override
  String get settingsRecord => '记录行动记录';

  @override
  String get settingsRecordSubtitle => '仅在开启期间记录位置信息和行动';

  @override
  String get settingsActivity => '记录交通方式(身体活动)';

  @override
  String get settingsActivitySubtitle => '记录步行、骑自行车、乘坐交通工具等交通方式';

  @override
  String get settingsWidget => '在主屏幕上显示行动记录开关按钮';

  @override
  String get settingsWidgetShown => '已显示在主屏幕上';

  @override
  String get settingsWidgetSubtitle => '可以直接在主屏幕上开关行动记录';

  @override
  String get settingsHide => '隐藏';

  @override
  String get settingsShow => '显示';

  @override
  String get settingsSupport => '支持';

  @override
  String get settingsNewReply => '有新的回复';

  @override
  String get settingsInquirySubtitle => '欢迎反馈故障或提出建议';

  @override
  String get settingsAdPrivacy => '广告隐私设置';

  @override
  String get settingsAdPrivacySubtitle => '重新选择广告同意';

  @override
  String get settingsPrivacySubtitle => '关于收集的信息及其用途';

  @override
  String get settingsTutorialAgain => '再次查看使用说明';

  @override
  String get settingsTutorialAgainSubtitle => '再次显示各界面的说明';

  @override
  String settingsVersion(String version) {
    return '版本 $version';
  }

  @override
  String get settingsTutorialConfirmTitle => '要再次查看\n使用说明吗？';

  @override
  String get settingsTutorialConfirmMessage =>
      '回到主页后会开始说明。\n其他界面的说明，在打开各界面时也会再次显示。';

  @override
  String get settingsTutorialConfirmButton => '查看';

  @override
  String get settingsRecordFailed => '无法开始记录。请允许使用位置信息';

  @override
  String get settingsAllowInDeviceSettings => '请在设备设置中允许';

  @override
  String get settingsChangeInDeviceSettings => '在设备设置中切换';

  @override
  String get settingsLocationAllowHelp =>
      '由于未允许使用位置信息，无法开始记录。请在设备设置中打开“权限”→“位置信息”，选择“仅在使用该应用时允许”。\n\n选择“仅在使用该应用时允许”后，即使关闭应用也会继续记录。';

  @override
  String get settingsLocationRevokeHelp =>
      '请在设备设置中关闭位置信息权限：将“权限”→“位置信息”设为不允许。关闭后将无法记录行动记录。';

  @override
  String get settingsLocationAllowHelpIos =>
      '由于未允许使用位置信息，无法记录。请点按“打开设置”，在显示的页面的“位置”中，选择使用App时允许或始终允许。\n\n选择始终允许后，即使完全退出应用也会继续记录。';

  @override
  String get settingsLocationRevokeHelpIos =>
      '请在设备的设置中关闭位置信息权限。点按“打开设置”，在显示的页面的“位置”中，选择不允许。关闭后将无法记录行动记录。';

  @override
  String get commonClose => '关闭';

  @override
  String get settingsOpenSettings => '打开设置';

  @override
  String get settingsActivityAllowHelp => '请在设备设置中开启身体活动权限：将“权限”→“身体活动”设为允许。';

  @override
  String get settingsActivityRevokeHelp =>
      '请在设备设置中关闭身体活动权限：将“权限”→“身体活动”设为不允许。关闭后仍可使用行动记录，交通方式会根据移动速度推测。';

  @override
  String get settingsWidgetAddTitle => '请从主屏幕添加';

  @override
  String get settingsWidgetAddHelp => '长按主屏幕的空白处，从小组件列表中添加本应用的“行动记录”按钮。';

  @override
  String get settingsWidgetRemoveTitle => '请从主屏幕删除';

  @override
  String get settingsWidgetRemoveHelp => '长按主屏幕上的行动记录开关按钮，然后选择“删除”。';

  @override
  String get planAiUsage => 'AI用量';

  @override
  String get usageQuotaUsedUp => '本月额度已用完。下月初会恢复。';

  @override
  String get usageQuotaPointsHint => '在游戏中攒积分，并在积分页面兑换成令牌，就能继续使用。';

  @override
  String get usageSeePoints => '查看积分・令牌';

  @override
  String get usageNotLoaded => '未能获取本月用量';

  @override
  String get usageThisMonth => '本月AI用量';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit 令牌';
  }

  @override
  String usageResetsOn(String date) {
    return '$date重置';
  }

  @override
  String usageExchangedTokens(String count) {
    return '用积分兑换的令牌 剩余 $count';
  }

  @override
  String get usageExchangedTokensNote => '(在每月免费额度用完后使用)';

  @override
  String get aiGeminiFeature =>
      '速度快，照片少时令牌消耗少的模型。照片多时，GPT可能消耗得更少。在用户较多等情况下暂时无法使用时，会稍等片刻后自动重试';

  @override
  String get aiGeminiWriting =>
      '倾向于忠实于日记中的事件，不太会添加日记里没有的内容。期间较长时，后半部分的写法可能接近日记原文';

  @override
  String get aiGeminiData => '发送的日记内容不会用于训练Google的模型(为确认滥用情况，可能会保存一定期间)';

  @override
  String get aiGptFeature =>
      'OpenAI的模型。与Gemini是不同公司的AI，写法也不同。照片多时，令牌消耗可能比Gemini少';

  @override
  String get aiGptWriting => '写法与Gemini不同。可能会加入日记里没有的话，保存前请确认';

  @override
  String get aiGptData => '发送的日记内容不会用于训练OpenAI的模型(为确认滥用情况，最长可能保存30天)';

  @override
  String aiModelWritesWith(String model) {
    return '使用$model书写';
  }

  @override
  String get aiDifferenceTitle => 'Gemini与GPT的区别';

  @override
  String get aiSeePrivacyPolicy => '详情请查看隐私政策';

  @override
  String get aiFeature => '特点';

  @override
  String get aiWritingStyle => '写出的文章';

  @override
  String get aiDataHandling => '发送的日记如何处理';

  @override
  String get aiChooseAi => '使用的AI';

  @override
  String get aiSeeDifference => '查看区别';

  @override
  String get aiBlockedGeneric => '可能包含无法发送给AI的内容(例如询问违法行为或暴力手段的内容)。请检查所选内容。';

  @override
  String aiBlockedIn(String sources) {
    return '$sources中可能包含无法发送给AI的内容(例如询问违法行为或暴力手段的内容)。请检查内容。';
  }

  @override
  String get aiBlockedJoin => '和';

  @override
  String get aiBlockedNote => '“补充说明”';

  @override
  String get aiBlockedCustom => '“写法指定”';

  @override
  String get aiBlockedMemos => '“随手记”';

  @override
  String get aiBlockedPosts => '所选的“X帖子”';

  @override
  String get aiBlockedTimeline => '所选的“行动记录”';

  @override
  String get aiBlockedDiaries => '所选“日记”的内容';

  @override
  String get aiBlockedMessage => '发送的“消息”';

  @override
  String get pointsTitle => '积分・游戏';

  @override
  String get pointsTutorialBody =>
      '玩游戏攒下的积分，可以兑换成AI写日记时使用的“令牌”。\n\n在此界面可以与账号关联。';

  @override
  String get pointsTutorialHelp => '积分和令牌的详细用法，随时可以从界面右上角的“?”查看。';

  @override
  String get pointsHowTo => '积分和令牌的用法';

  @override
  String get pointsPlayGames => '玩游戏攒积分';

  @override
  String get pointsNeedAccount => '攒积分需要账号。';

  @override
  String get pointsExchangeInfo => '攒下的积分可以兑换成AI写日记时使用的“令牌”。';

  @override
  String get pointsEarnByPlaying => '玩游戏就能攒积分。';

  @override
  String get pointsOpenFailed => '无法打开页面';

  @override
  String get pointsLinked => '已关联账号';

  @override
  String get pointsBalanceNotLoaded => '未能获取令牌余额';

  @override
  String pointsBalance(String count) {
    return '令牌余额：$count';
  }

  @override
  String get pointsExchange => '兑换积分';

  @override
  String get pointsUnlinkDevice => '解除此设备的关联';

  @override
  String get pointsUnlinkTitle => '要解除关联吗？';

  @override
  String get pointsUnlinkMessage =>
      '此设备将无法再使用账号中的令牌。令牌余额会保留在账号中。此设备也会从积分页面的设备列表中消失。';

  @override
  String get pointsCancelAction => '取消';

  @override
  String get pointsUnlinkConfirm => '解除';

  @override
  String get pointsLinkAccount => '关联账号';

  @override
  String get pointsCodeExpired => '代码已过期。请重新获取。';

  @override
  String get pointsCodeFailed => '无法获取代码。请检查网络后再试。';

  @override
  String get pointsStep1 => '用下方按钮获取6位代码';

  @override
  String get pointsStep2 => '登录积分页面(没有账号则先注册)，输入代码';

  @override
  String get pointsStep3 => '在确认界面确认是此设备后进行关联';

  @override
  String get pointsGetCode => '获取代码';

  @override
  String get pointsOpenPage => '打开积分页面';

  @override
  String get pointsEnterCode => '请登录积分页面并输入此代码。';

  @override
  String get pointsCopyCode => '复制代码';

  @override
  String get pointsCodeValid => '有效期为10分钟。';

  @override
  String get pointsCodeNote => '关联完成后，此界面会自动切换。请勿输入不是自己获取的代码。';

  @override
  String get pointsOpenAndLink => '打开积分页面进行关联';

  @override
  String pointsCodeSemantics(String digits) {
    return '代码 $digits';
  }

  @override
  String get guideStep1Title => '在积分页面注册账号';

  @override
  String get guideStep1Body => '点“打开积分页面”即可打开积分页面。\n在那里注册账号。';

  @override
  String get guideStep2Title => '在游戏中攒积分';

  @override
  String get guideStep2Body => '在本应用开发者制作的游戏中关联同一账号游玩，即可攒积分。\n游戏列表在积分页面上。';

  @override
  String get guideStep3Title => '将积分兑换成令牌';

  @override
  String get guideStep3Body => '攒下的积分可以在积分页面兑换成令牌。';

  @override
  String get guideStep4Title => '在应用中获取代码';

  @override
  String get guideStep4Body => '在本应用的“积分・游戏”界面点“获取代码”，会显示6位代码。\n代码有效期为10分钟。';

  @override
  String get guideStep5Title => '在积分页面输入代码';

  @override
  String get guideStep5Body => '登录积分页面并输入代码后，本应用就会与账号关联。';

  @override
  String get guideStep6Title => '令牌即可使用';

  @override
  String get guideStep6Body => '关联后，此界面会显示令牌余额。';

  @override
  String get guideIntro => '玩游戏就能攒积分。\n攒下的积分可以兑换成AI写日记时使用的“令牌”。\n攒积分需要账号。';

  @override
  String get shareSaved => '已保存';

  @override
  String get sharePickDateTime => '请选择日期时间';

  @override
  String get shareConfirmTitle => '确认帖子内容';

  @override
  String get shareText => '文本';

  @override
  String get shareTextUnavailable => '(未能获取)';

  @override
  String get sharePickDateTimeButton => '选择日期时间';

  @override
  String get shareEditTitle => '编辑帖子';

  @override
  String get sharePostContent => '帖子内容';

  @override
  String get shareDate => '日期';

  @override
  String get shareTime => '时间';

  @override
  String get commonSaveAction => '保存';

  @override
  String get shareNoFuture => '不能指定未来的日期时间';

  @override
  String get commonCouldNotSave => '无法保存';

  @override
  String get commonCouldNotDelete => '无法删除';

  @override
  String get shareListTutorialBody =>
      '可以在这里查看从X分享并保存的帖子。\n\n也可以修改内容、更改日期时间或删除。';

  @override
  String get shareListTutorialHelp => '从X分享的方法，随时可以从界面右上角的“?”查看。';

  @override
  String get shareHowTo => '从X分享的方法';

  @override
  String get shareLoadFailed => '无法加载帖子';

  @override
  String get shareEmpty => '没有已保存的X帖子';

  @override
  String get shareNoText => '(无文本)';

  @override
  String get shareDeleted => '已删除帖子';

  @override
  String get shareDeleteTitle => '要删除这条帖子吗？';

  @override
  String get shareGuide1Title => '在X应用中打开想保存的帖子';

  @override
  String get shareGuide1Body => '在X应用中显示想作为日记素材的帖子。';

  @override
  String get shareGuide2Title => '点帖子的“分享”按钮';

  @override
  String get shareGuide2Body => '在帖子下方的一排按钮中，点最右边这个形状的按钮。';

  @override
  String get shareGuide3Title => '从分享列表中选择本应用';

  @override
  String shareGuide3Body(String appName) {
    return '从分享列表中选择“$appName”。\n如果找不到，请用“更多”等展开应用列表。';
  }

  @override
  String get shareGuide4Title => '确认帖子内容';

  @override
  String get shareGuide4Body => '本应用打开后会显示“确认帖子内容”。\n确认帖子正文是否正确。';

  @override
  String get shareGuide5Title => '选择日期时间';

  @override
  String get shareGuide5Body =>
      '点“选择日期时间”，选择把这条帖子保存为何时的内容。\n写日记时，会作为所选日期时间的帖子使用。';

  @override
  String get shareGuide6Title => '点OK保存';

  @override
  String get shareGuide6Body => '保存的帖子会显示在“X帖子列表”界面。\n可以在这里删除、修改内容或更改日期时间。';

  @override
  String get shareGuideIntro => '可以把X帖子保存到本应用，作为日记素材。';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes分钟';
  }

  @override
  String get tlUnknownPlace => '未能获取地点名称';

  @override
  String tlEstimated(String name) {
    return '$name(推测)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name(网络连接失败)';
  }

  @override
  String tlNotFound(String name) {
    return '$name(未能获取，也可以手动登记)';
  }

  @override
  String get tlMove => '移动';

  @override
  String tlMoveBy(String mode) {
    return '$mode移动';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return '$mode移动(推测)';
  }

  @override
  String tlAbout(String distance) {
    return '约$distance';
  }

  @override
  String get tlRecordingOff => '行动记录已关闭';

  @override
  String get transportWalk => '步行';

  @override
  String get transportBicycle => '自行车';

  @override
  String get transportVehicle => '交通工具';

  @override
  String get transportCar => '汽车';

  @override
  String get transportBus => '公交车';

  @override
  String get transportTrain => '电车';

  @override
  String get transportOther => '其他';

  @override
  String get permLater => '以后再说';

  @override
  String get activityPermTitle => '关于身体活动权限';

  @override
  String get activityPermBody =>
      '为了在行动记录中自动记录“步行”“骑自行车”“乘坐交通工具”等交通方式，会使用设备的“身体活动”信息。\n\n请在接下来显示的确认中选择“允许”。\n\n不允许也可以使用行动记录。此时交通方式会根据移动速度推测。';

  @override
  String get locationPermTitle => '关于位置信息的使用';

  @override
  String get locationPermBody =>
      '开启“记录行动记录”期间，即使关闭应用，也会在后台获取位置信息。\n\n获取的位置信息用于生成停留地点和移动的记录(行动记录)，并保存在设备中。行动记录可作为“让AI写日记”时的素材使用。\n\n只有当您选择行动记录作为素材并让AI写日记时，才会发送给AI服务。不选择就不会发送。\n\n记录期间，通知中会显示“正在记录位置信息”。可以随时在设置中关闭。\n\n请在接下来显示的确认中允许使用位置信息。\n・选择“仅在使用该应用时允许”，即使关闭应用也会继续记录。\n・如果不想在未打开应用时获取，请选择“仅限这一次”(关闭应用后记录会停止)。';

  @override
  String get locationPermBodyIos =>
      '允许使用位置信息期间，即使关闭应用，也会在后台获取位置信息。\n\n获取的位置信息用于生成停留地点和移动的记录(行动记录)，并保存在设备中。行动记录可作为“让AI写日记”时的素材使用。\n\n只有当您选择行动记录作为素材并让AI写日记时，才会发送给AI服务。不选择就不会发送。\n\n记录期间，屏幕顶部会显示正在使用位置信息的标志。如果想停止记录，请在设备的设置中，将此应用的位置信息改为不允许。\n\n请在接下来显示的确认中允许使用位置信息。\n・选择“使用App时允许”，即使关闭应用也会继续记录。\n・之后可能会询问是否更改为“始终允许”。选择“始终允许”后，即使完全退出应用也会继续记录。\n・如果不想在未打开应用时获取，请选择“允许一次”(关闭应用后记录会停止)。';

  @override
  String get permAgreeContinue => '同意并继续';

  @override
  String get recordStartTitle => '要记录行动记录吗？';

  @override
  String get recordStartBody =>
      '开启后，会把停留地点和移动的记录(行动记录)保存在设备中。即使关闭应用也会继续记录(授权时选择了“仅在使用该应用时允许”的情况下)。\n\n记录期间，通知中会显示“正在记录位置信息”。可以随时在设置的“记录行动记录”中关闭。\n\n选择“以后再说”则不会记录。可以随时在设置中开启。';

  @override
  String get recordTurnOn => '开启记录';

  @override
  String get notifRecording => '正在记录位置信息';

  @override
  String placeFloor(String floors) {
    return '$floors楼';
  }

  @override
  String placeBasement(String floors) {
    return '地下$floors楼';
  }

  @override
  String get placeCatStation => '车站';

  @override
  String get placeCatCafe => '咖啡店';

  @override
  String get placeCatRestaurant => '餐厅';

  @override
  String get placeCatFastFood => '快餐';

  @override
  String get placeCatBar => '酒吧';

  @override
  String get placeCatPub => '居酒屋';

  @override
  String get placeCatConvenience => '便利店';

  @override
  String get placeCatSupermarket => '超市';

  @override
  String get placeCatDepartmentStore => '百货商店';

  @override
  String get placeCatMall => '购物中心';

  @override
  String get placeCatBakery => '面包店';

  @override
  String get placeCatBooks => '书店';

  @override
  String get placeCatClothes => '服装店';

  @override
  String get placeCatHairdresser => '美发店';

  @override
  String get placeCatChemist => '药妆店';

  @override
  String get placeCatPharmacy => '药店';

  @override
  String get placeCatHospital => '医院';

  @override
  String get placeCatClinic => '诊所';

  @override
  String get placeCatDentist => '牙科';

  @override
  String get placeCatSchool => '学校';

  @override
  String get placeCatUniversity => '大学';

  @override
  String get placeCatLibrary => '图书馆';

  @override
  String get placeCatBank => '银行';

  @override
  String get placeCatPostOffice => '邮局';

  @override
  String get placeCatCinema => '电影院';

  @override
  String get placeCatWorship => '宗教场所';

  @override
  String get placeCatFuel => '加油站';

  @override
  String get placeCatHotel => '酒店';

  @override
  String get placeCatMuseum => '博物馆・美术馆';

  @override
  String get placeCatAttraction => '景点';

  @override
  String get placeCatPark => '公园';

  @override
  String get placeCatGym => '健身房';

  @override
  String get placeCatSports => '体育设施';

  @override
  String get placeCatShop => '商店';

  @override
  String get placeCatOffice => '办公室';

  @override
  String get mapWidgetAskTitle => '要在主屏幕上显示按钮吗？';

  @override
  String get mapWidgetAskBody =>
      '可以在主屏幕上显示开关行动记录的按钮。\n显示后可以随时快速切换。\n\n之后也可以在设置界面中显示。';

  @override
  String get mapDontShow => '不显示';

  @override
  String get mapTutorialBody => '地图上会显示当前位置和所选日期的移动轨迹。\n※记录行动记录需要允许获取位置信息。';

  @override
  String get mapTimeline => '时间线';

  @override
  String get mapTimelineTutorialBody =>
      '这里会列出当天的停留和移动。\n行动记录不一定准确，可以用铅笔按钮修改地点名称和交通方式。\n此时间线的信息可以在让AI写日记时使用。';

  @override
  String mapStayNumber(int number) {
    return '第$number个停留';
  }

  @override
  String get mapNoHistory => '这一天没有行动记录';

  @override
  String get mapDeleteStayTitle => '要删除这个停留吗？';

  @override
  String get mapDeleteMoveTitle => '要删除这个移动吗？';

  @override
  String get mapDeleteMessage => '该时间段的位置信息数据也会从设备中删除。无法恢复。';

  @override
  String get mapEditTransport => '编辑交通方式';

  @override
  String get mapEditPlace => '编辑地点';

  @override
  String get mapPlacesLoading => '正在获取到访的地点，请稍候';

  @override
  String get mapChoosePlace => '选择到访的地点';

  @override
  String get mapNotInList => '列表中没有';

  @override
  String mapKeepName(String name) {
    return '保留“$name”';
  }

  @override
  String get mapEnterManually => '自己输入';

  @override
  String get mapResetAuto => '恢复自动';

  @override
  String get mapOsmCredit => '设施信息：© OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => '网络连接失败';

  @override
  String get mapPlacesFailedBody => '未能获取到访的地点。\n请在可以联网时重新获取。';

  @override
  String get mapRetry => '重新获取';

  @override
  String get mapRegisterTitle => '要登记为这个地点吗？';

  @override
  String mapRegisterRenameBody(String name) {
    return '登记后，已登记的名称会改为“$name”。\n不登记则只把这次停留设为“$name”。';
  }

  @override
  String mapRegisterNewBody(String name) {
    return '以后再到访这个地点时，也会显示为“$name”。\n不登记则只把这次停留设为“$name”，以后会重新获取到访的地点。';
  }

  @override
  String get commonNo => '否';

  @override
  String get commonYes => '是';

  @override
  String get mapChooseTransport => '选择交通方式';

  @override
  String get mapWriteOwnText => '自己输入说明';

  @override
  String get mapTransportExample => '例：坐〇〇的车';

  @override
  String get mapResetEstimate => '恢复自动推测';

  @override
  String get mapEditMoveText => '编辑移动说明';

  @override
  String get mapEditPlaceName => '编辑地点名称';

  @override
  String get mapPlaceExample => '例：家、〇〇咖啡店';

  @override
  String get mapPreviousDay => '前一天';

  @override
  String get mapNextDay => '后一天';

  @override
  String get mapPlacesFetching => '正在获取到访的地点…';

  @override
  String get mapSomePlacesFailed => '部分到访的地点未能获取';

  @override
  String get xRecallNotifTitle => '你过去的帖子(推文)';

  @override
  String get xRecallNotifBody => '你过去发过这样的帖子(推文)。点一下看看吧';

  @override
  String get xRecallChannel => '过去的帖子(推文)';

  @override
  String get xFilterYear => '年';

  @override
  String get xFilterMonth => '月';

  @override
  String get xFilterDay => '日';

  @override
  String get xFilterAll => '全部';

  @override
  String xDayNumber(int day) {
    return '$day日';
  }

  @override
  String get xSearchHint => '搜索帖子';

  @override
  String get xGuide1Title => '在X上申请存档';

  @override
  String get xGuide1Body => '在X的“设置和隐私”中，打开“账号”里的“下载数据存档”。\n验证身份后申请存档。';

  @override
  String get xGuide2Title => '等待存档准备好';

  @override
  String get xGuide2Body => '准备存档可能需要一天以上。\n准备好后，X会发送通知或邮件。';

  @override
  String get xGuide3Title => '下载存档';

  @override
  String get xGuide3Body => '在同一界面下载存档(ZIP文件)。\n帖子多时文件会很大，请注意流量和剩余空间。';

  @override
  String get xGuide4Title => '从ZIP文件中只取出tweets.js';

  @override
  String get xGuide4Body =>
      '用设备的文件应用等打开下载的ZIP文件，只取出“data”文件夹中的“tweets.js”。\n其他文件不会使用。全部解压可能很费时间，建议只取出“tweets.js”。';

  @override
  String get xGuide5Title => '在本应用中选择tweets.js';

  @override
  String get xGuide5Body => '在“导入X存档”界面点“选择tweets.js”，选择取出的“tweets.js”。';

  @override
  String get xGuide6Title => '选择要导入的年份';

  @override
  String get xGuide6Body =>
      '会按年份显示找到的帖子数量。\n选择要导入的年份后点“导入”。\n同一帖子导入多少次都不会重复增加。';

  @override
  String get xGuideTitle => '如何导入存档';

  @override
  String get xGuideIntro => '在X上可以下载汇总了过去帖子的文件(存档)。\n把它导入本应用后，就能把过去的帖子作为日记素材。';

  @override
  String get xGuideNote => 'X的界面名称和步骤可能会变化。';

  @override
  String get xImportTutorialBody =>
      '把从X下载的过去帖子(推文)文件导入本应用。\n\n导入的帖子可用作日记素材和每日通知。';

  @override
  String get xImportTutorialHelp => '存档的导入方法，随时可以从界面右上角的“?”查看。';

  @override
  String get xNoPostsFound => '未找到帖子。请选择tweets.js。';

  @override
  String get xBadFormat => '不是tweets.js的格式。请确认文件。';

  @override
  String xReadFailed(String error) {
    return '无法读取文件：$error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '已导入$added条(已导入而跳过：$skipped条)\n日记的期间等可从$date起选择';
  }

  @override
  String xImportFailed(String error) {
    return '无法导入：$error';
  }

  @override
  String get xChooseIn => '请选择从X下载的存档中的 ';

  @override
  String get xChooseAfter => '。';

  @override
  String get xChooseFile => '选择tweets.js';

  @override
  String get xSeeHowTo => '查看导入方法';

  @override
  String get xLoadingLarge => '加载中…(大文件需要较长时间)';

  @override
  String xFoundPosts(int count) {
    return '找到$count条帖子。请选择要导入的年份。';
  }

  @override
  String xCount(int count) {
    return '$count条';
  }

  @override
  String xImportCount(int count) {
    return '导入$count条';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total条';
  }

  @override
  String get xDeletePostTitle => '要删除这条帖子吗？';

  @override
  String get xDeletePostBody => '只会删除导入到应用中的内容。X上的帖子不会删除。';

  @override
  String get xPost => '帖子';

  @override
  String get xNoText => '(无正文)';

  @override
  String get xPhotoCandidates => '照片是根据帖子的日期时间等找到的候选。如果不对，可以重新选择。';

  @override
  String get xPhotosChosen => '这是你选择的照片。';

  @override
  String get xResetPhotos => '恢复自动候选';

  @override
  String get xReply => '回复';

  @override
  String xReplyTo(String name) {
    return '回复 @$name';
  }

  @override
  String get xRetweet => '转帖';

  @override
  String get xQuote => '引用';

  @override
  String xImages(int count) {
    return '$count张图片';
  }

  @override
  String get xHasVideo => '有视频';

  @override
  String get xDeleteAllTitle => '要删除所有导入的帖子吗？';

  @override
  String get xDeleteAllBody => '只会删除导入到应用中的内容。X上的帖子和存档文件不会删除。';

  @override
  String get xDeleteAllConfirm => '删除';

  @override
  String get xDeleteAll => '全部删除';

  @override
  String get xCountUnit => '条';

  @override
  String get xNoImported => '没有导入的帖子';

  @override
  String get xNoMatch => '没有符合条件的帖子';

  @override
  String get xRecallEmpty => '没有可以展示的帖子(推文)\n请从设置中的“导入X存档”导入';

  @override
  String get xRecallNoSameDay => '没有找到与这一天同月同日的帖子(推文)';

  @override
  String get xYearsAgoUnit => '年';

  @override
  String xYearsAgoToday(int years) {
    return '$years年前的今天';
  }

  @override
  String get xRecallMore => '还有这样的帖子';

  @override
  String get xRecallRandom => '从过去的帖子中随机挑选';

  @override
  String get xRecallSettingsIntro =>
      '每天提醒你从X存档导入的帖子(推文)。\n点通知即可看到1年前、2年前…今天的帖子(推文)以及随机帖子(推文)。';

  @override
  String get xRecallNotImported => '尚未导入X存档，因此无法使用通知。\n导入后即可开启每日通知。';

  @override
  String get xNotifyDaily => '每天通知';

  @override
  String get xNeedImport => '导入X存档后即可使用';

  @override
  String get xNotifyTime => '通知时间';

  @override
  String get xNotifNotReady => '通知尚未准备好。请重新打开应用后再试';

  @override
  String get xNotifDenied => '未允许通知。请在设备设置中允许通知';

  @override
  String get xNotifFailed => '无法设置通知。请重试';

  @override
  String get dcDiaryDate => '日记日期';

  @override
  String get dcDiaryDateBody => '选择要写的日记日期。';

  @override
  String get dcPeriod => '日记的期间';

  @override
  String get dcPeriodBody => '选择要把哪段时间的事情写进日记。';

  @override
  String get dcModelTitle => '使用的AI';

  @override
  String get dcModelBody => '选择写日记的AI。\n点“查看区别”可以查看详情。';

  @override
  String get dcUsageTitle => '令牌用量';

  @override
  String get dcUsageBody => '显示本月用量和可用上限。\n每月免费额度不够时，可以在设置的“积分・游戏”中查看继续使用的方法。';

  @override
  String get dcPhotos => '照片';

  @override
  String get dcPhotosBody =>
      '选择交给AI的照片。AI会根据这些照片写日记。\n所选照片会发送给AI服务。\n请勿选择拍到地址、文件等个人信息的照片。\n详情请查看隐私政策。';

  @override
  String get dcSourcesTitle => 'X帖子・随手记・行动记录';

  @override
  String get dcSourcesBody =>
      '选择让AI写日记时交给它的数据。\n所选内容会发送给AI服务。\n行动记录中包含住处等地点信息。\n请勿选择含有个人信息的内容。';

  @override
  String get dcStyle => '写法';

  @override
  String get dcStyleBody => '选择让AI写日记时的写法。\n除了博客风、条列式等，也可以自己指定。';

  @override
  String get dcLengthTitle => '字数参考';

  @override
  String get dcLengthBody => '可以指定日记长度的参考。不指定也可以写。';

  @override
  String get dcNoteTitle => '补充告诉AI的内容';

  @override
  String get dcNoteBody => '可以补充告诉AI当天的事情或写法上的讲究。';

  @override
  String get dcGenerateTitle => '让AI写日记';

  @override
  String get dcGenerateBody => 'AI开始写日记。\n如果预计消耗的令牌超过剩余可用令牌，则无法写作。';

  @override
  String dcWriteWith(String model) {
    return '让$model写';
  }

  @override
  String get dcWhichDay => '哪一天的日记？';

  @override
  String get dcMaterials => '日记素材';

  @override
  String get dcMaterialsNote => '只会采用可用的素材';

  @override
  String get dcNoPosts => '这一天没有帖子';

  @override
  String get dcMemos => '随手记';

  @override
  String get dcNoMemos => '这一天没有随手记';

  @override
  String dcAddressCount(int count) {
    return '同时发送地址：$count个';
  }

  @override
  String get dcCustomLabel => '想要怎样的写法';

  @override
  String get dcCustomHint => '例：以吃的东西为主，用礼貌的语气，写300字左右';

  @override
  String dcNoteLabel(String model) {
    return '补充告诉$model的内容';
  }

  @override
  String get dcNoteHint => '例：以开心的心情为主。加上目录';

  @override
  String dcGenerateWith(String model) {
    return '让$model写日记';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return '预计消耗令牌 约$estimate(剩余 $remaining)';
  }

  @override
  String get commonLoading => '加载中…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '已选$selected/$total';
  }

  @override
  String get dcWriteSelfTitle => '自己写日记';

  @override
  String get dcWriteSelfBody => '选择日记日期，写好标题和正文，附上照片后保存。';

  @override
  String get dcAiTitle => '让AI写日记';

  @override
  String get dcAiBody => '进入让AI写日记的界面。选择行动记录、照片、X帖子、随手记等后，AI会写日记。';

  @override
  String get dcReviewTitle => '制作回顾';

  @override
  String get dcReviewBody => '进入制作回顾的界面。可以从已写的多篇日记中，以博客风、事件列表等形式制作回顾。';

  @override
  String get dcCreateTitle => '写日记';

  @override
  String get dcTitleHint => '用一句话概括今天';

  @override
  String get dcBodyHint => '自由写下今天发生的事和感受';

  @override
  String get dcSaved => '日记已保存';

  @override
  String get dcAiHelp => '借助AI';

  @override
  String get styleDiary => '日记';

  @override
  String get styleDiaryDesc => '把当天的事情写成一篇日记';

  @override
  String get styleBlog => '博客风';

  @override
  String get styleBlogDesc => '加上小标题，像文章一样书写(适合旅行或多日期间)';

  @override
  String get styleRecord => '时间顺序记录';

  @override
  String get styleRecordDesc => '按时间顺序平实地列出事件';

  @override
  String get styleBullets => '条列式';

  @override
  String get styleBulletsDesc => '以条列式列出事件';

  @override
  String get styleCustom => '自己指定';

  @override
  String get styleCustomDesc => '自己写下想要的写法';

  @override
  String get summaryChronicle => '连接日记';

  @override
  String get summaryChronicleDesc => '不使用AI，按日期顺序直接连接日记(不消耗令牌)';

  @override
  String get summaryList => '事件列表';

  @override
  String get summaryListDesc => '按日期以条列式列出事件';

  @override
  String get summaryBrief => '文章(简短博客风)';

  @override
  String get summaryBriefDesc => '简化博客风，带日期写下印象深刻的事件';

  @override
  String get summaryReading => '文章(博客风)';

  @override
  String get summaryReadingDesc => '按主题分章节，不省略，像博客一样详细书写';

  @override
  String get lengthLabel => '字数参考(选填)';

  @override
  String lengthHint(int example) {
    return '例：$example';
  }

  @override
  String get lengthHelper => '仅供参考，不一定正好是这个字数';

  @override
  String photosSelected(int count) {
    return '已选$count张';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start～$end(共$days天)';
  }

  @override
  String get sdDiaries => '用于回顾的日记';

  @override
  String get sdDiariesBody =>
      '从已写的日记中选择用于回顾的日记。\n选2篇以上即可制作。也可以选一个月或一年的量。\n所选日记的内容会发送给AI服务(“连接日记”不使用AI，因此不会发送)。';

  @override
  String get sdModelBody => '选择写回顾的AI。\n点“查看区别”可以查看详情。';

  @override
  String get sdStyleBody =>
      '选择回顾的写法。\n除了博客风、条列式等，也可以自己指定。\n“连接日记”不使用AI直接连接日记，因此不消耗令牌。';

  @override
  String get sdConsult => '商量结构';

  @override
  String get sdConsultBody => '可以就所选日记，向AI咨询适合的写法。';

  @override
  String get sdLengthBody => '可以指定回顾长度的参考。不指定也可以制作。';

  @override
  String get sdNoteBody => '可以补充告诉AI想要怎样的回顾或写法上的讲究。';

  @override
  String get sdGenerateBody => 'AI开始制作回顾。\n如果预计消耗的令牌超过剩余可用令牌，则无法制作。';

  @override
  String get sdTitle => '制作回顾';

  @override
  String get sdChosen => '所选日记';

  @override
  String get sdNoDiaries => '还没有日记';

  @override
  String get sdCustomHint => '例：只围绕工作，用礼貌的语气，写800字左右';

  @override
  String sdConsultWith(String model) {
    return '向$model商量结构';
  }

  @override
  String get sdNoteHint => '例：要能看出这一年的变化。加上目录';

  @override
  String sdGenerateWith(String model) {
    return '让$model制作回顾';
  }

  @override
  String sdMinCount(int count) {
    return '请选择$count篇以上的日记';
  }

  @override
  String get sdNeedCustom => '选择“自己指定”时，请写下写法';

  @override
  String get sdNoTokens => '不使用AI，因此不消耗令牌';

  @override
  String get rsBackTitle => '确定要返回吗？';

  @override
  String get rsBackMessage => '尚未保存，AI写的日记会消失。\n已用的令牌不会退还。';

  @override
  String get rsStay => '留在此界面';

  @override
  String get rsCheckAi => '确认AI日记';

  @override
  String get rsCheck => '确认日记';

  @override
  String get rsCopy => '复制';

  @override
  String get rsSave => '按此内容保存';

  @override
  String get rsCopied => '已复制标题和正文';

  @override
  String get rsBackToInput => '返回输入界面';

  @override
  String get rsAiNote => '这是AI写的内容。如有需要请修改后再保存。';

  @override
  String get rsJoinNote => '这是把所选日记按日期顺序连接的内容。如有需要请修改后再保存。';

  @override
  String rsCharCount(int count) {
    return '$count字';
  }

  @override
  String rsWordCount(int count) {
    return '$count词';
  }

  @override
  String csTitle(String model) {
    return '向$model商量结构';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return '本月用量 $used / $limit 令牌(剩余 $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return '本次咨询约 $tokens 令牌';
  }

  @override
  String csThisMessage(String tokens) {
    return '本次对话约 $tokens 令牌';
  }

  @override
  String get csProposal => '建议的写法';

  @override
  String get csUseThis => '这样可以吗？(使用这个写法)';

  @override
  String csThinking(String model) {
    return '$model正在思考…';
  }

  @override
  String get csResend => '再次发送';

  @override
  String get csLimitReached => '本月AI用量已达上限，无法发送';

  @override
  String csHint(String model) {
    return '想告诉$model的事(例：想写短一点)';
  }

  @override
  String get gfAdTitle => '要看广告吗？';

  @override
  String get gfAdBody => '要让AI写日记，需要把广告(视频)看完。';

  @override
  String gfAdHeavyNote(String tokens) {
    return '消耗令牌超过$tokens时，保存日记后也可能会显示广告。';
  }

  @override
  String get gfWatchAd => '看广告';

  @override
  String get gfAdIncomplete => '看完广告后，就能让AI写日记';

  @override
  String gfRemaining(String tokens) {
    return '(本月剩余 $tokens)';
  }

  @override
  String get gfConsultTitle => '要向AI商量结构吗？';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return '会把所选日记的内容发送给AI。预计消耗令牌约$estimate$remaining。\n继续咨询时不会再发送日记全文，消耗会减少，但如果中途令牌不足，下次就无法发送。\n开始咨询前，可能会显示广告。';
  }

  @override
  String get gfConsult => '咨询';

  @override
  String get tsTitle => '令牌不足';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return '这篇日记预计需要约$estimated令牌(仅供参考)。本月剩余$remaining。\n\n减少照片或缩短期间可以减少所需量。每张照片约$photo令牌。\n\n每月免费额度会在下月1日恢复。请等到那时，或在游戏中攒积分兑换令牌。';
  }

  @override
  String get gpWriting => '正在写日记…';

  @override
  String get gpProcessing => '处理中…';

  @override
  String get gpBusy => 'AI繁忙时会比较慢，请稍候';

  @override
  String get gpGauge => '进度条仅供参考。照片或篇数多时会比较慢';

  @override
  String get joinDiary => '日记';

  @override
  String joinMonth(String month) {
    return '$month的日记';
  }

  @override
  String joinRange(String start, String end) {
    return '$start～$end的日记';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count篇日记。标题列表：\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return '日记 ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return '随手记 ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'X帖子 ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return '行动记录 ($selected/$total)';
  }

  @override
  String get selDeselectShown => '取消选择显示中的';

  @override
  String get selSelectShown => '选择显示中的';

  @override
  String get selDeselectAll => '全部取消';

  @override
  String get selSelectAll => '全选';

  @override
  String selTooLong(String chars, String limit) {
    return '所选日记太长($chars字/上限$limit字)。请减少篇数';
  }

  @override
  String selConfirmCount(int count) {
    return '确定($count)';
  }

  @override
  String get selNoTitle => '(无标题)';

  @override
  String get selPhotosLoadFailed => '无法加载照片。请允许访问照片。';

  @override
  String selPhotosTitle(int count) {
    return '选择照片($count张)';
  }

  @override
  String get selNoPhotos => '没有照片';

  @override
  String get selNoPhotosPeriod => '这段期间没有拍摄的照片';

  @override
  String get selSendAddress => '同时发送地址';

  @override
  String selSendContent(String address) {
    return '发送内容：$address';
  }

  @override
  String get selNoSendFacility => '不发送(只发送设施名称)';

  @override
  String get selNoSendPlace => '不发送(AI不会知道地点)';

  @override
  String get selAddressHelp =>
      '只对需要地址的停留，在选择后打开出现的“同时发送地址”。\n旅行时等发送地址，AI能写出更详细的日记。\n请不要发送住处、工作单位、学校等属于个人信息的地址。';

  @override
  String get selSendAllAddresses => '发送所有显示中停留的地址';

  @override
  String get selDeselectDay => '取消这一天';

  @override
  String get selSelectDay => '全选这一天';

  @override
  String get selDeselectMonth => '取消这个月';

  @override
  String get selSelectMonth => '全选这个月';

  @override
  String get photoLoadFailed => '无法加载照片';

  @override
  String get errLimitReached => '本月AI用量已达上限';

  @override
  String get errTimeoutGenerate => '耗时过长，未能生成。请缩短字数参考，或稍后再试';

  @override
  String get errEmptyMaybeUsed => 'AI的回答为空，未能生成。请重试(可能已消耗令牌)';

  @override
  String get errEmptyNotUsed => 'AI的回答为空，未能生成。令牌没有减少。请重试';

  @override
  String get errBusy => 'AI似乎很繁忙。令牌没有减少。请稍后再试';

  @override
  String get errUpload => '照片上传失败';

  @override
  String get errGenerate => '生成失败';

  @override
  String get errTimeoutSend => '耗时过长，未能发送。请稍后再试';

  @override
  String get errSend => '发送失败';

  @override
  String get settingsNotificationSection => '通知';

  @override
  String get settingsNotificationAllow => '允许通知';

  @override
  String get settingsNotificationAllowSubtitle => '接收咨询回复等通知';

  @override
  String get settingsLanguage => '语言';

  @override
  String get aiConsentTitle => '发送给AI前的确认';

  @override
  String get aiConsentBody =>
      '为了让AI帮你写作，以下内容将发送到外部的AI服务。\n\n■ 发送的内容\n・你选择的照片（图片和拍摄日期时间。不发送拍摄地点）\n・你选择的随手记和X帖子\n・你选择的行动记录（地点名称、时间、移动。选择发送地址时包括地址）\n・用于回顾或咨询的日记\n・写法要求等给AI的指示\n\n■ 发送对象\n通过开发者的服务器（Amazon Web Services）发送给你选择的AI。\n・选择Gemini时：Google\n・选择GPT时：OpenAI\n为了检查是否有不当内容，文字也会发送到OpenAI的Moderation服务。\n\n发送的内容不会用于AI模型的训练。为了检查滥用情况，可能会保存一段时间。\n如果不同意，将不会发送任何内容。';

  @override
  String aiConsentRecipient(String recipient) {
    return '本次发送对象：$recipient';
  }

  @override
  String get aiConsentAgree => '同意并发送';

  @override
  String get aiConsentAgreeAlways => '同意并发送（以后不再显示）';

  @override
  String get aiConsentDecline => '不同意';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return '所选内容将发送给 $recipient';
  }

  @override
  String get settingsAiConfirm => '发送给AI前确认';

  @override
  String get settingsAiConfirmSubtitle => '每次确认发送的内容和发送对象';

  @override
  String get ageBlockedTitle => '无法使用';

  @override
  String get ageBlockedBody => '本应用面向 13 岁及以上的用户。根据您账号的年龄信息,判断您无法使用。感谢您的理解。';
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
      '本應用程式的開發者是日本人，因此無法保證 AI 以繁體中文寫出的文字品質。您可以在設定的「語言」中變更語言。';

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
  String get tutorialSkip => '略過';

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

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsPointsGame => '點數・遊戲';

  @override
  String get settingsPointsGameSubtitle => '在遊戲中累積的點數可以兌換成代幣';

  @override
  String get settingsXSection => 'X貼文';

  @override
  String get settingsXPostList => 'X貼文列表';

  @override
  String get settingsXPostListSubtitle => '可以查看、刪除已儲存的貼文，修改內容或日期時間';

  @override
  String get settingsXImport => '匯入X封存檔';

  @override
  String get settingsXImportSubtitle => '從X下載的封存檔中匯入過去的貼文';

  @override
  String get settingsXImported => '已匯入的X貼文';

  @override
  String get settingsXImportedSubtitle => '可以查看、刪除匯入的過去貼文，修改內容或日期時間';

  @override
  String get settingsXRecall => '過去貼文(推文)的通知';

  @override
  String get settingsXRecallSubtitle => '每天通知您匯入的過去貼文(推文)';

  @override
  String get settingsLocationPermission => '允許使用位置資訊';

  @override
  String get settingsLocationPermissionSubtitle => '記錄行動紀錄時需要';

  @override
  String get settingsRecord => '記錄行動紀錄';

  @override
  String get settingsRecordSubtitle => '僅在開啟期間記錄位置資訊和行動';

  @override
  String get settingsActivity => '記錄交通方式(體能活動)';

  @override
  String get settingsActivitySubtitle => '記錄步行、騎腳踏車、搭乘交通工具等交通方式';

  @override
  String get settingsWidget => '在主畫面上顯示行動紀錄開關按鈕';

  @override
  String get settingsWidgetShown => '已顯示在主畫面上';

  @override
  String get settingsWidgetSubtitle => '可以直接在主畫面上開關行動紀錄';

  @override
  String get settingsHide => '隱藏';

  @override
  String get settingsShow => '顯示';

  @override
  String get settingsSupport => '支援';

  @override
  String get settingsNewReply => '有新的回覆';

  @override
  String get settingsInquirySubtitle => '歡迎回報問題或提出建議';

  @override
  String get settingsAdPrivacy => '廣告隱私設定';

  @override
  String get settingsAdPrivacySubtitle => '重新選擇廣告同意';

  @override
  String get settingsPrivacySubtitle => '關於收集的資訊及其用途';

  @override
  String get settingsTutorialAgain => '再次查看使用說明';

  @override
  String get settingsTutorialAgainSubtitle => '再次顯示各畫面的說明';

  @override
  String settingsVersion(String version) {
    return '版本 $version';
  }

  @override
  String get settingsTutorialConfirmTitle => '要再次查看\n使用說明嗎？';

  @override
  String get settingsTutorialConfirmMessage =>
      '回到首頁後會開始說明。\n其他畫面的說明，在開啟各畫面時也會再次顯示。';

  @override
  String get settingsTutorialConfirmButton => '查看';

  @override
  String get settingsRecordFailed => '無法開始記錄。請允許使用位置資訊';

  @override
  String get settingsAllowInDeviceSettings => '請在裝置設定中允許';

  @override
  String get settingsChangeInDeviceSettings => '在裝置設定中切換';

  @override
  String get settingsLocationAllowHelp =>
      '由於未允許使用位置資訊，無法開始記錄。請在裝置設定中開啟「權限」→「位置資訊」，選擇「僅在使用該應用程式時允許」。\n\n選擇「僅在使用該應用程式時允許」後，即使關閉應用程式也會繼續記錄。';

  @override
  String get settingsLocationRevokeHelp =>
      '請在裝置設定中關閉位置資訊權限：將「權限」→「位置資訊」設為不允許。關閉後將無法記錄行動紀錄。';

  @override
  String get settingsLocationAllowHelpIos =>
      '由於未允許使用位置資訊，無法記錄。請點按「開啟設定」，在顯示的頁面的「位置」中，選擇使用App期間允許或永遠允許。\n\n選擇永遠允許後，即使完全結束應用程式也會繼續記錄。';

  @override
  String get settingsLocationRevokeHelpIos =>
      '請在裝置的設定中關閉位置資訊權限。點按「開啟設定」，在顯示的頁面的「位置」中，選擇不允許。關閉後將無法記錄行動紀錄。';

  @override
  String get commonClose => '關閉';

  @override
  String get settingsOpenSettings => '開啟設定';

  @override
  String get settingsActivityAllowHelp => '請在裝置設定中開啟體能活動權限：將「權限」→「體能活動」設為允許。';

  @override
  String get settingsActivityRevokeHelp =>
      '請在裝置設定中關閉體能活動權限：將「權限」→「體能活動」設為不允許。關閉後仍可使用行動紀錄，交通方式會根據移動速度推測。';

  @override
  String get settingsWidgetAddTitle => '請從主畫面新增';

  @override
  String get settingsWidgetAddHelp => '長按主畫面的空白處，從小工具列表中新增本應用程式的「行動紀錄」按鈕。';

  @override
  String get settingsWidgetRemoveTitle => '請從主畫面刪除';

  @override
  String get settingsWidgetRemoveHelp => '長按主畫面上的行動紀錄開關按鈕，然後選擇「移除」。';

  @override
  String get planAiUsage => 'AI用量';

  @override
  String get usageQuotaUsedUp => '本月額度已用完。下個月初會恢復。';

  @override
  String get usageQuotaPointsHint => '在遊戲中累積點數，並在點數頁面兌換成代幣，就能繼續使用。';

  @override
  String get usageSeePoints => '查看點數・代幣';

  @override
  String get usageNotLoaded => '未能取得本月用量';

  @override
  String get usageThisMonth => '本月AI用量';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit 代幣';
  }

  @override
  String usageResetsOn(String date) {
    return '$date重設';
  }

  @override
  String usageExchangedTokens(String count) {
    return '用點數兌換的代幣 剩餘 $count';
  }

  @override
  String get usageExchangedTokensNote => '(在每月免費額度用完後使用)';

  @override
  String get aiGeminiFeature =>
      '速度快，照片少時代幣消耗少的模型。照片多時，GPT可能消耗得更少。在使用者較多等情況下暫時無法使用時，會稍等片刻後自動重試';

  @override
  String get aiGeminiWriting =>
      '傾向於忠實於日記中的事件，不太會添加日記裡沒有的內容。期間較長時，後半部分的寫法可能接近日記原文';

  @override
  String get aiGeminiData => '送出的日記內容不會用於訓練Google的模型(為確認濫用情況，可能會保存一定期間)';

  @override
  String get aiGptFeature =>
      'OpenAI的模型。與Gemini是不同公司的AI，寫法也不同。照片多時，代幣消耗可能比Gemini少';

  @override
  String get aiGptWriting => '寫法與Gemini不同。可能會加入日記裡沒有的話，儲存前請確認';

  @override
  String get aiGptData => '送出的日記內容不會用於訓練OpenAI的模型(為確認濫用情況，最長可能保存30天)';

  @override
  String aiModelWritesWith(String model) {
    return '使用$model書寫';
  }

  @override
  String get aiDifferenceTitle => 'Gemini與GPT的差異';

  @override
  String get aiSeePrivacyPolicy => '詳情請查看隱私權政策';

  @override
  String get aiFeature => '特色';

  @override
  String get aiWritingStyle => '寫出的文章';

  @override
  String get aiDataHandling => '送出的日記如何處理';

  @override
  String get aiChooseAi => '使用的AI';

  @override
  String get aiSeeDifference => '查看差異';

  @override
  String get aiBlockedGeneric => '可能包含無法傳送給AI的內容(例如詢問違法行為或暴力手段的內容)。請檢查所選內容。';

  @override
  String aiBlockedIn(String sources) {
    return '$sources中可能包含無法傳送給AI的內容(例如詢問違法行為或暴力手段的內容)。請檢查內容。';
  }

  @override
  String get aiBlockedJoin => '和';

  @override
  String get aiBlockedNote => '「補充說明」';

  @override
  String get aiBlockedCustom => '「寫法指定」';

  @override
  String get aiBlockedMemos => '「隨手記」';

  @override
  String get aiBlockedPosts => '所選的「X貼文」';

  @override
  String get aiBlockedTimeline => '所選的「行動紀錄」';

  @override
  String get aiBlockedDiaries => '所選「日記」的內容';

  @override
  String get aiBlockedMessage => '送出的「訊息」';

  @override
  String get pointsTitle => '點數・遊戲';

  @override
  String get pointsTutorialBody =>
      '玩遊戲累積的點數，可以兌換成AI寫日記時使用的「代幣」。\n\n在此畫面可以與帳號連結。';

  @override
  String get pointsTutorialHelp => '點數和代幣的詳細用法，隨時可以從畫面右上角的「?」查看。';

  @override
  String get pointsHowTo => '點數和代幣的用法';

  @override
  String get pointsPlayGames => '玩遊戲累積點數';

  @override
  String get pointsNeedAccount => '累積點數需要帳號。';

  @override
  String get pointsExchangeInfo => '累積的點數可以兌換成AI寫日記時使用的「代幣」。';

  @override
  String get pointsEarnByPlaying => '玩遊戲就能累積點數。';

  @override
  String get pointsOpenFailed => '無法開啟頁面';

  @override
  String get pointsLinked => '已連結帳號';

  @override
  String get pointsBalanceNotLoaded => '未能取得代幣餘額';

  @override
  String pointsBalance(String count) {
    return '代幣餘額：$count';
  }

  @override
  String get pointsExchange => '兌換點數';

  @override
  String get pointsUnlinkDevice => '解除此裝置的連結';

  @override
  String get pointsUnlinkTitle => '要解除連結嗎？';

  @override
  String get pointsUnlinkMessage =>
      '此裝置將無法再使用帳號中的代幣。代幣餘額會保留在帳號中。此裝置也會從點數頁面的裝置列表中消失。';

  @override
  String get pointsCancelAction => '取消';

  @override
  String get pointsUnlinkConfirm => '解除';

  @override
  String get pointsLinkAccount => '連結帳號';

  @override
  String get pointsCodeExpired => '代碼已過期。請重新取得。';

  @override
  String get pointsCodeFailed => '無法取得代碼。請檢查網路後再試。';

  @override
  String get pointsStep1 => '用下方按鈕取得6位數代碼';

  @override
  String get pointsStep2 => '登入點數頁面(沒有帳號則先註冊)，輸入代碼';

  @override
  String get pointsStep3 => '在確認畫面確認是此裝置後進行連結';

  @override
  String get pointsGetCode => '取得代碼';

  @override
  String get pointsOpenPage => '開啟點數頁面';

  @override
  String get pointsEnterCode => '請登入點數頁面並輸入此代碼。';

  @override
  String get pointsCopyCode => '複製代碼';

  @override
  String get pointsCodeValid => '有效期限為10分鐘。';

  @override
  String get pointsCodeNote => '連結完成後，此畫面會自動切換。請勿輸入不是自己取得的代碼。';

  @override
  String get pointsOpenAndLink => '開啟點數頁面進行連結';

  @override
  String pointsCodeSemantics(String digits) {
    return '代碼 $digits';
  }

  @override
  String get guideStep1Title => '在點數頁面註冊帳號';

  @override
  String get guideStep1Body => '點「開啟點數頁面」即可開啟點數頁面。\n在那裡註冊帳號。';

  @override
  String get guideStep2Title => '在遊戲中累積點數';

  @override
  String get guideStep2Body => '在本應用程式開發者製作的遊戲中連結同一帳號遊玩，即可累積點數。\n遊戲列表在點數頁面上。';

  @override
  String get guideStep3Title => '將點數兌換成代幣';

  @override
  String get guideStep3Body => '累積的點數可以在點數頁面兌換成代幣。';

  @override
  String get guideStep4Title => '在應用程式中取得代碼';

  @override
  String get guideStep4Body =>
      '在本應用程式的「點數・遊戲」畫面點「取得代碼」，會顯示6位數代碼。\n代碼有效期限為10分鐘。';

  @override
  String get guideStep5Title => '在點數頁面輸入代碼';

  @override
  String get guideStep5Body => '登入點數頁面並輸入代碼後，本應用程式就會與帳號連結。';

  @override
  String get guideStep6Title => '代幣即可使用';

  @override
  String get guideStep6Body => '連結後，此畫面會顯示代幣餘額。';

  @override
  String get guideIntro => '玩遊戲就能累積點數。\n累積的點數可以兌換成AI寫日記時使用的「代幣」。\n累積點數需要帳號。';

  @override
  String get shareSaved => '已儲存';

  @override
  String get sharePickDateTime => '請選擇日期時間';

  @override
  String get shareConfirmTitle => '確認貼文內容';

  @override
  String get shareText => '文字';

  @override
  String get shareTextUnavailable => '(未能取得)';

  @override
  String get sharePickDateTimeButton => '選擇日期時間';

  @override
  String get shareEditTitle => '編輯貼文';

  @override
  String get sharePostContent => '貼文內容';

  @override
  String get shareDate => '日期';

  @override
  String get shareTime => '時間';

  @override
  String get commonSaveAction => '儲存';

  @override
  String get shareNoFuture => '不能指定未來的日期時間';

  @override
  String get commonCouldNotSave => '無法儲存';

  @override
  String get commonCouldNotDelete => '無法刪除';

  @override
  String get shareListTutorialBody =>
      '可以在這裡查看從X分享並儲存的貼文。\n\n也可以修改內容、變更日期時間或刪除。';

  @override
  String get shareListTutorialHelp => '從X分享的方法，隨時可以從畫面右上角的「?」查看。';

  @override
  String get shareHowTo => '從X分享的方法';

  @override
  String get shareLoadFailed => '無法載入貼文';

  @override
  String get shareEmpty => '沒有已儲存的X貼文';

  @override
  String get shareNoText => '(無文字)';

  @override
  String get shareDeleted => '已刪除貼文';

  @override
  String get shareDeleteTitle => '要刪除這則貼文嗎？';

  @override
  String get shareGuide1Title => '在X應用程式中開啟想儲存的貼文';

  @override
  String get shareGuide1Body => '在X應用程式中顯示想作為日記素材的貼文。';

  @override
  String get shareGuide2Title => '點貼文的「分享」按鈕';

  @override
  String get shareGuide2Body => '在貼文下方的一排按鈕中，點最右邊這個形狀的按鈕。';

  @override
  String get shareGuide3Title => '從分享列表中選擇本應用程式';

  @override
  String shareGuide3Body(String appName) {
    return '從分享列表中選擇「$appName」。\n如果找不到，請用「更多」等展開應用程式列表。';
  }

  @override
  String get shareGuide4Title => '確認貼文內容';

  @override
  String get shareGuide4Body => '本應用程式開啟後會顯示「確認貼文內容」。\n確認貼文內文是否正確。';

  @override
  String get shareGuide5Title => '選擇日期時間';

  @override
  String get shareGuide5Body =>
      '點「選擇日期時間」，選擇把這則貼文儲存為何時的內容。\n寫日記時，會作為所選日期時間的貼文使用。';

  @override
  String get shareGuide6Title => '點OK儲存';

  @override
  String get shareGuide6Body => '儲存的貼文會顯示在「X貼文列表」畫面。\n可以在這裡刪除、修改內容或變更日期時間。';

  @override
  String get shareGuideIntro => '可以把X貼文儲存到本應用程式，作為日記素材。';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours小時$minutes分鐘';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes分鐘';
  }

  @override
  String get tlUnknownPlace => '未能取得地點名稱';

  @override
  String tlEstimated(String name) {
    return '$name(推測)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name(網路連線失敗)';
  }

  @override
  String tlNotFound(String name) {
    return '$name(未能取得，也可以手動登記)';
  }

  @override
  String get tlMove => '移動';

  @override
  String tlMoveBy(String mode) {
    return '$mode移動';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return '$mode移動(推測)';
  }

  @override
  String tlAbout(String distance) {
    return '約$distance';
  }

  @override
  String get tlRecordingOff => '行動紀錄已關閉';

  @override
  String get transportWalk => '步行';

  @override
  String get transportBicycle => '腳踏車';

  @override
  String get transportVehicle => '交通工具';

  @override
  String get transportCar => '汽車';

  @override
  String get transportBus => '公車';

  @override
  String get transportTrain => '電車';

  @override
  String get transportOther => '其他';

  @override
  String get permLater => '以後再說';

  @override
  String get activityPermTitle => '關於體能活動權限';

  @override
  String get activityPermBody =>
      '為了在行動紀錄中自動記錄「步行」「騎腳踏車」「搭乘交通工具」等交通方式，會使用裝置的「體能活動」資訊。\n\n請在接下來顯示的確認中選擇「允許」。\n\n不允許也可以使用行動紀錄。此時交通方式會根據移動速度推測。';

  @override
  String get locationPermTitle => '關於位置資訊的使用';

  @override
  String get locationPermBody =>
      '開啟「記錄行動紀錄」期間，即使關閉應用程式，也會在背景取得位置資訊。\n\n取得的位置資訊用於產生停留地點和移動的紀錄(行動紀錄)，並儲存在裝置中。行動紀錄可作為「讓AI寫日記」時的素材使用。\n\n只有當您選擇行動紀錄作為素材並讓AI寫日記時，才會傳送給AI服務。不選擇就不會傳送。\n\n記錄期間，通知中會顯示「正在記錄位置資訊」。可以隨時在設定中關閉。\n\n請在接下來顯示的確認中允許使用位置資訊。\n・選擇「僅在使用該應用程式時允許」，即使關閉應用程式也會繼續記錄。\n・如果不想在未開啟應用程式時取得，請選擇「僅限這一次」(關閉應用程式後記錄會停止)。';

  @override
  String get locationPermBodyIos =>
      '允許使用位置資訊期間，即使關閉應用程式，也會在背景取得位置資訊。\n\n取得的位置資訊用於產生停留地點和移動的紀錄(行動紀錄)，並儲存在裝置中。行動紀錄可作為「讓AI寫日記」時的素材使用。\n\n只有當您選擇行動紀錄作為素材並讓AI寫日記時，才會傳送給AI服務。不選擇就不會傳送。\n\n記錄期間，螢幕上方會顯示正在使用位置資訊的標示。如果想停止記錄，請在裝置的設定中，將此應用程式的位置資訊改為不允許。\n\n請在接下來顯示的確認中允許使用位置資訊。\n・選擇「使用App期間允許」，即使關閉應用程式也會繼續記錄。\n・之後可能會詢問是否更改為「永遠允許」。選擇「永遠允許」後，即使完全結束應用程式也會繼續記錄。\n・如果不想在未開啟應用程式時取得，請選擇「允許一次」(關閉應用程式後記錄會停止)。';

  @override
  String get permAgreeContinue => '同意並繼續';

  @override
  String get recordStartTitle => '要記錄行動紀錄嗎？';

  @override
  String get recordStartBody =>
      '開啟後，會把停留地點和移動的紀錄(行動紀錄)儲存在裝置中。即使關閉應用程式也會繼續記錄(授權時選擇了「僅在使用該應用程式時允許」的情況下)。\n\n記錄期間，通知中會顯示「正在記錄位置資訊」。可以隨時在設定的「記錄行動紀錄」中關閉。\n\n選擇「以後再說」則不會記錄。可以隨時在設定中開啟。';

  @override
  String get recordTurnOn => '開啟記錄';

  @override
  String get notifRecording => '正在記錄位置資訊';

  @override
  String placeFloor(String floors) {
    return '$floors樓';
  }

  @override
  String placeBasement(String floors) {
    return '地下$floors樓';
  }

  @override
  String get placeCatStation => '車站';

  @override
  String get placeCatCafe => '咖啡廳';

  @override
  String get placeCatRestaurant => '餐廳';

  @override
  String get placeCatFastFood => '速食';

  @override
  String get placeCatBar => '酒吧';

  @override
  String get placeCatPub => '居酒屋';

  @override
  String get placeCatConvenience => '便利商店';

  @override
  String get placeCatSupermarket => '超市';

  @override
  String get placeCatDepartmentStore => '百貨公司';

  @override
  String get placeCatMall => '購物中心';

  @override
  String get placeCatBakery => '麵包店';

  @override
  String get placeCatBooks => '書店';

  @override
  String get placeCatClothes => '服飾店';

  @override
  String get placeCatHairdresser => '美髮店';

  @override
  String get placeCatChemist => '藥妝店';

  @override
  String get placeCatPharmacy => '藥局';

  @override
  String get placeCatHospital => '醫院';

  @override
  String get placeCatClinic => '診所';

  @override
  String get placeCatDentist => '牙科';

  @override
  String get placeCatSchool => '學校';

  @override
  String get placeCatUniversity => '大學';

  @override
  String get placeCatLibrary => '圖書館';

  @override
  String get placeCatBank => '銀行';

  @override
  String get placeCatPostOffice => '郵局';

  @override
  String get placeCatCinema => '電影院';

  @override
  String get placeCatWorship => '宗教場所';

  @override
  String get placeCatFuel => '加油站';

  @override
  String get placeCatHotel => '飯店';

  @override
  String get placeCatMuseum => '博物館・美術館';

  @override
  String get placeCatAttraction => '景點';

  @override
  String get placeCatPark => '公園';

  @override
  String get placeCatGym => '健身房';

  @override
  String get placeCatSports => '體育設施';

  @override
  String get placeCatShop => '商店';

  @override
  String get placeCatOffice => '辦公室';

  @override
  String get mapWidgetAskTitle => '要在主畫面上顯示按鈕嗎？';

  @override
  String get mapWidgetAskBody =>
      '可以在主畫面上顯示開關行動紀錄的按鈕。\n顯示後可以隨時快速切換。\n\n之後也可以在設定畫面中顯示。';

  @override
  String get mapDontShow => '不顯示';

  @override
  String get mapTutorialBody => '地圖上會顯示目前位置和所選日期的移動軌跡。\n※記錄行動紀錄需要允許取得位置資訊。';

  @override
  String get mapTimeline => '時間軸';

  @override
  String get mapTimelineTutorialBody =>
      '這裡會列出當天的停留和移動。\n行動紀錄不一定準確，可以用鉛筆按鈕修改地點名稱和交通方式。\n此時間軸的資訊可以在讓AI寫日記時使用。';

  @override
  String mapStayNumber(int number) {
    return '第$number個停留';
  }

  @override
  String get mapNoHistory => '這一天沒有行動紀錄';

  @override
  String get mapDeleteStayTitle => '要刪除這個停留嗎？';

  @override
  String get mapDeleteMoveTitle => '要刪除這個移動嗎？';

  @override
  String get mapDeleteMessage => '該時段的位置資訊資料也會從裝置中刪除。無法復原。';

  @override
  String get mapEditTransport => '編輯交通方式';

  @override
  String get mapEditPlace => '編輯地點';

  @override
  String get mapPlacesLoading => '正在取得造訪的地點，請稍候';

  @override
  String get mapChoosePlace => '選擇造訪的地點';

  @override
  String get mapNotInList => '列表中沒有';

  @override
  String mapKeepName(String name) {
    return '保留「$name」';
  }

  @override
  String get mapEnterManually => '自行輸入';

  @override
  String get mapResetAuto => '恢復自動';

  @override
  String get mapOsmCredit => '設施資訊：© OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => '網路連線失敗';

  @override
  String get mapPlacesFailedBody => '未能取得造訪的地點。\n請在可以連網時重新取得。';

  @override
  String get mapRetry => '重新取得';

  @override
  String get mapRegisterTitle => '要登記為這個地點嗎？';

  @override
  String mapRegisterRenameBody(String name) {
    return '登記後，已登記的名稱會改為「$name」。\n不登記則只把這次停留設為「$name」。';
  }

  @override
  String mapRegisterNewBody(String name) {
    return '以後再造訪這個地點時，也會顯示為「$name」。\n不登記則只把這次停留設為「$name」，以後會重新取得造訪的地點。';
  }

  @override
  String get commonNo => '否';

  @override
  String get commonYes => '是';

  @override
  String get mapChooseTransport => '選擇交通方式';

  @override
  String get mapWriteOwnText => '自行輸入說明';

  @override
  String get mapTransportExample => '例：坐〇〇的車';

  @override
  String get mapResetEstimate => '恢復自動推測';

  @override
  String get mapEditMoveText => '編輯移動說明';

  @override
  String get mapEditPlaceName => '編輯地點名稱';

  @override
  String get mapPlaceExample => '例：家、〇〇咖啡廳';

  @override
  String get mapPreviousDay => '前一天';

  @override
  String get mapNextDay => '後一天';

  @override
  String get mapPlacesFetching => '正在取得造訪的地點…';

  @override
  String get mapSomePlacesFailed => '部分造訪的地點未能取得';

  @override
  String get xRecallNotifTitle => '你過去的貼文(推文)';

  @override
  String get xRecallNotifBody => '你過去發過這樣的貼文(推文)。點一下看看吧';

  @override
  String get xRecallChannel => '過去的貼文(推文)';

  @override
  String get xFilterYear => '年';

  @override
  String get xFilterMonth => '月';

  @override
  String get xFilterDay => '日';

  @override
  String get xFilterAll => '全部';

  @override
  String xDayNumber(int day) {
    return '$day日';
  }

  @override
  String get xSearchHint => '搜尋貼文';

  @override
  String get xGuide1Title => '在X上申請封存檔';

  @override
  String get xGuide1Body => '在X的「設定和隱私」中，開啟「帳戶」裡的「下載資料封存檔」。\n驗證身分後申請封存檔。';

  @override
  String get xGuide2Title => '等待封存檔準備好';

  @override
  String get xGuide2Body => '準備封存檔可能需要一天以上。\n準備好後，X會傳送通知或郵件。';

  @override
  String get xGuide3Title => '下載封存檔';

  @override
  String get xGuide3Body => '在同一畫面下載封存檔(ZIP檔案)。\n貼文多時檔案會很大，請注意流量和剩餘空間。';

  @override
  String get xGuide4Title => '從ZIP檔案中只取出tweets.js';

  @override
  String get xGuide4Body =>
      '用裝置的檔案應用程式等開啟下載的ZIP檔案，只取出「data」資料夾中的「tweets.js」。\n其他檔案不會使用。全部解壓縮可能很費時間，建議只取出「tweets.js」。';

  @override
  String get xGuide5Title => '在本應用程式中選擇tweets.js';

  @override
  String get xGuide5Body => '在「匯入X封存檔」畫面點「選擇tweets.js」，選擇取出的「tweets.js」。';

  @override
  String get xGuide6Title => '選擇要匯入的年份';

  @override
  String get xGuide6Body =>
      '會按年份顯示找到的貼文數量。\n選擇要匯入的年份後點「匯入」。\n同一貼文匯入多少次都不會重複增加。';

  @override
  String get xGuideTitle => '如何匯入封存檔';

  @override
  String get xGuideIntro =>
      '在X上可以下載彙整了過去貼文的檔案(封存檔)。\n把它匯入本應用程式後，就能把過去的貼文作為日記素材。';

  @override
  String get xGuideNote => 'X的畫面名稱和步驟可能會變更。';

  @override
  String get xImportTutorialBody =>
      '把從X下載的過去貼文(推文)檔案匯入本應用程式。\n\n匯入的貼文可用作日記素材和每日通知。';

  @override
  String get xImportTutorialHelp => '封存檔的匯入方法，隨時可以從畫面右上角的「?」查看。';

  @override
  String get xNoPostsFound => '未找到貼文。請選擇tweets.js。';

  @override
  String get xBadFormat => '不是tweets.js的格式。請確認檔案。';

  @override
  String xReadFailed(String error) {
    return '無法讀取檔案：$error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '已匯入$added則(已匯入而略過：$skipped則)\n日記的期間等可從$date起選擇';
  }

  @override
  String xImportFailed(String error) {
    return '無法匯入：$error';
  }

  @override
  String get xChooseIn => '請選擇從X下載的封存檔中的 ';

  @override
  String get xChooseAfter => '。';

  @override
  String get xChooseFile => '選擇tweets.js';

  @override
  String get xSeeHowTo => '查看匯入方法';

  @override
  String get xLoadingLarge => '載入中…(大檔案需要較長時間)';

  @override
  String xFoundPosts(int count) {
    return '找到$count則貼文。請選擇要匯入的年份。';
  }

  @override
  String xCount(int count) {
    return '$count則';
  }

  @override
  String xImportCount(int count) {
    return '匯入$count則';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total則';
  }

  @override
  String get xDeletePostTitle => '要刪除這則貼文嗎？';

  @override
  String get xDeletePostBody => '只會刪除匯入到應用程式中的內容。X上的貼文不會刪除。';

  @override
  String get xPost => '貼文';

  @override
  String get xNoText => '(無內文)';

  @override
  String get xPhotoCandidates => '照片是根據貼文的日期時間等找到的候選。如果不對，可以重新選擇。';

  @override
  String get xPhotosChosen => '這是你選擇的照片。';

  @override
  String get xResetPhotos => '恢復自動候選';

  @override
  String get xReply => '回覆';

  @override
  String xReplyTo(String name) {
    return '回覆 @$name';
  }

  @override
  String get xRetweet => '轉推';

  @override
  String get xQuote => '引用';

  @override
  String xImages(int count) {
    return '$count張圖片';
  }

  @override
  String get xHasVideo => '有影片';

  @override
  String get xDeleteAllTitle => '要刪除所有匯入的貼文嗎？';

  @override
  String get xDeleteAllBody => '只會刪除匯入到應用程式中的內容。X上的貼文和封存檔不會刪除。';

  @override
  String get xDeleteAllConfirm => '刪除';

  @override
  String get xDeleteAll => '全部刪除';

  @override
  String get xCountUnit => '則';

  @override
  String get xNoImported => '沒有匯入的貼文';

  @override
  String get xNoMatch => '沒有符合條件的貼文';

  @override
  String get xRecallEmpty => '沒有可以展示的貼文(推文)\n請從設定中的「匯入X封存檔」匯入';

  @override
  String get xRecallNoSameDay => '沒有找到與這一天同月同日的貼文(推文)';

  @override
  String get xYearsAgoUnit => '年';

  @override
  String xYearsAgoToday(int years) {
    return '$years年前的今天';
  }

  @override
  String get xRecallMore => '還有這樣的貼文';

  @override
  String get xRecallRandom => '從過去的貼文中隨機挑選';

  @override
  String get xRecallSettingsIntro =>
      '每天通知你從X封存檔匯入的貼文(推文)。\n點通知即可看到1年前、2年前…今天的貼文(推文)以及隨機貼文(推文)。';

  @override
  String get xRecallNotImported => '尚未匯入X封存檔，因此無法使用通知。\n匯入後即可開啟每日通知。';

  @override
  String get xNotifyDaily => '每天通知';

  @override
  String get xNeedImport => '匯入X封存檔後即可使用';

  @override
  String get xNotifyTime => '通知時間';

  @override
  String get xNotifNotReady => '通知尚未準備好。請重新開啟應用程式後再試';

  @override
  String get xNotifDenied => '未允許通知。請在裝置設定中允許通知';

  @override
  String get xNotifFailed => '無法設定通知。請重試';

  @override
  String get dcDiaryDate => '日記日期';

  @override
  String get dcDiaryDateBody => '選擇要寫的日記日期。';

  @override
  String get dcPeriod => '日記的期間';

  @override
  String get dcPeriodBody => '選擇要把哪段時間的事情寫進日記。';

  @override
  String get dcModelTitle => '使用的AI';

  @override
  String get dcModelBody => '選擇寫日記的AI。\n點「查看差異」可以查看詳情。';

  @override
  String get dcUsageTitle => '代幣用量';

  @override
  String get dcUsageBody => '顯示本月用量和可用上限。\n每月免費額度不夠時，可以在設定的「點數・遊戲」中查看繼續使用的方法。';

  @override
  String get dcPhotos => '照片';

  @override
  String get dcPhotosBody =>
      '選擇交給AI的照片。AI會根據這些照片寫日記。\n所選照片會傳送給AI服務。\n請勿選擇拍到地址、文件等個人資訊的照片。\n詳情請查看隱私權政策。';

  @override
  String get dcSourcesTitle => 'X貼文・隨手記・行動紀錄';

  @override
  String get dcSourcesBody =>
      '選擇讓AI寫日記時交給它的資料。\n所選內容會傳送給AI服務。\n行動紀錄中包含住處等地點資訊。\n請勿選擇含有個人資訊的內容。';

  @override
  String get dcStyle => '寫法';

  @override
  String get dcStyleBody => '選擇讓AI寫日記時的寫法。\n除了部落格風、條列式等，也可以自己指定。';

  @override
  String get dcLengthTitle => '字數參考';

  @override
  String get dcLengthBody => '可以指定日記長度的參考。不指定也可以寫。';

  @override
  String get dcNoteTitle => '補充告訴AI的內容';

  @override
  String get dcNoteBody => '可以補充告訴AI當天的事情或寫法上的講究。';

  @override
  String get dcGenerateTitle => '讓AI寫日記';

  @override
  String get dcGenerateBody => 'AI開始寫日記。\n如果預計消耗的代幣超過剩餘可用代幣，則無法寫作。';

  @override
  String dcWriteWith(String model) {
    return '讓$model寫';
  }

  @override
  String get dcWhichDay => '哪一天的日記？';

  @override
  String get dcMaterials => '日記素材';

  @override
  String get dcMaterialsNote => '只會採用可用的素材';

  @override
  String get dcNoPosts => '這一天沒有貼文';

  @override
  String get dcMemos => '隨手記';

  @override
  String get dcNoMemos => '這一天沒有隨手記';

  @override
  String dcAddressCount(int count) {
    return '同時傳送地址：$count個';
  }

  @override
  String get dcCustomLabel => '想要怎樣的寫法';

  @override
  String get dcCustomHint => '例：以吃的東西為主，用禮貌的語氣，寫300字左右';

  @override
  String dcNoteLabel(String model) {
    return '補充告訴$model的內容';
  }

  @override
  String get dcNoteHint => '例：以開心的心情為主。加上目錄';

  @override
  String dcGenerateWith(String model) {
    return '讓$model寫日記';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return '預計消耗代幣 約$estimate(剩餘 $remaining)';
  }

  @override
  String get commonLoading => '載入中…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '已選$selected/$total';
  }

  @override
  String get dcWriteSelfTitle => '自己寫日記';

  @override
  String get dcWriteSelfBody => '選擇日記日期，寫好標題和內文，附上照片後儲存。';

  @override
  String get dcAiTitle => '讓AI寫日記';

  @override
  String get dcAiBody => '進入讓AI寫日記的畫面。選擇行動紀錄、照片、X貼文、隨手記等後，AI會寫日記。';

  @override
  String get dcReviewTitle => '製作回顧';

  @override
  String get dcReviewBody => '進入製作回顧的畫面。可以從已寫的多篇日記中，以部落格風、事件列表等形式製作回顧。';

  @override
  String get dcCreateTitle => '寫日記';

  @override
  String get dcTitleHint => '用一句話概括今天';

  @override
  String get dcBodyHint => '自由寫下今天發生的事和感受';

  @override
  String get dcSaved => '日記已儲存';

  @override
  String get dcAiHelp => '借助AI';

  @override
  String get styleDiary => '日記';

  @override
  String get styleDiaryDesc => '把當天的事情寫成一篇日記';

  @override
  String get styleBlog => '部落格風';

  @override
  String get styleBlogDesc => '加上小標題，像文章一樣書寫(適合旅行或多日期間)';

  @override
  String get styleRecord => '時間順序紀錄';

  @override
  String get styleRecordDesc => '按時間順序平實地列出事件';

  @override
  String get styleBullets => '條列式';

  @override
  String get styleBulletsDesc => '以條列式列出事件';

  @override
  String get styleCustom => '自己指定';

  @override
  String get styleCustomDesc => '自己寫下想要的寫法';

  @override
  String get summaryChronicle => '連接日記';

  @override
  String get summaryChronicleDesc => '不使用AI，按日期順序直接連接日記(不消耗代幣)';

  @override
  String get summaryList => '事件列表';

  @override
  String get summaryListDesc => '按日期以條列式列出事件';

  @override
  String get summaryBrief => '文章(簡短部落格風)';

  @override
  String get summaryBriefDesc => '簡化部落格風，帶日期寫下印象深刻的事件';

  @override
  String get summaryReading => '文章(部落格風)';

  @override
  String get summaryReadingDesc => '按主題分章節，不省略，像部落格一樣詳細書寫';

  @override
  String get lengthLabel => '字數參考(選填)';

  @override
  String lengthHint(int example) {
    return '例：$example';
  }

  @override
  String get lengthHelper => '僅供參考，不一定正好是這個字數';

  @override
  String photosSelected(int count) {
    return '已選$count張';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start～$end(共$days天)';
  }

  @override
  String get sdDiaries => '用於回顧的日記';

  @override
  String get sdDiariesBody =>
      '從已寫的日記中選擇用於回顧的日記。\n選2篇以上即可製作。也可以選一個月或一年的量。\n所選日記的內容會傳送給AI服務(「連接日記」不使用AI，因此不會傳送)。';

  @override
  String get sdModelBody => '選擇寫回顧的AI。\n點「查看差異」可以查看詳情。';

  @override
  String get sdStyleBody =>
      '選擇回顧的寫法。\n除了部落格風、條列式等，也可以自己指定。\n「連接日記」不使用AI直接連接日記，因此不消耗代幣。';

  @override
  String get sdConsult => '商量結構';

  @override
  String get sdConsultBody => '可以就所選日記，向AI諮詢適合的寫法。';

  @override
  String get sdLengthBody => '可以指定回顧長度的參考。不指定也可以製作。';

  @override
  String get sdNoteBody => '可以補充告訴AI想要怎樣的回顧或寫法上的講究。';

  @override
  String get sdGenerateBody => 'AI開始製作回顧。\n如果預計消耗的代幣超過剩餘可用代幣，則無法製作。';

  @override
  String get sdTitle => '製作回顧';

  @override
  String get sdChosen => '所選日記';

  @override
  String get sdNoDiaries => '還沒有日記';

  @override
  String get sdCustomHint => '例：只圍繞工作，用禮貌的語氣，寫800字左右';

  @override
  String sdConsultWith(String model) {
    return '向$model商量結構';
  }

  @override
  String get sdNoteHint => '例：要能看出這一年的變化。加上目錄';

  @override
  String sdGenerateWith(String model) {
    return '讓$model製作回顧';
  }

  @override
  String sdMinCount(int count) {
    return '請選擇$count篇以上的日記';
  }

  @override
  String get sdNeedCustom => '選擇「自己指定」時，請寫下寫法';

  @override
  String get sdNoTokens => '不使用AI，因此不消耗代幣';

  @override
  String get rsBackTitle => '確定要返回嗎？';

  @override
  String get rsBackMessage => '尚未儲存，AI寫的日記會消失。\n已用的代幣不會退還。';

  @override
  String get rsStay => '留在此畫面';

  @override
  String get rsCheckAi => '確認AI日記';

  @override
  String get rsCheck => '確認日記';

  @override
  String get rsCopy => '複製';

  @override
  String get rsSave => '按此內容儲存';

  @override
  String get rsCopied => '已複製標題和內文';

  @override
  String get rsBackToInput => '返回輸入畫面';

  @override
  String get rsAiNote => '這是AI寫的內容。如有需要請修改後再儲存。';

  @override
  String get rsJoinNote => '這是把所選日記按日期順序連接的內容。如有需要請修改後再儲存。';

  @override
  String rsCharCount(int count) {
    return '$count字';
  }

  @override
  String rsWordCount(int count) {
    return '$count詞';
  }

  @override
  String csTitle(String model) {
    return '向$model商量結構';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return '本月用量 $used / $limit 代幣(剩餘 $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return '本次諮詢約 $tokens 代幣';
  }

  @override
  String csThisMessage(String tokens) {
    return '本次對話約 $tokens 代幣';
  }

  @override
  String get csProposal => '建議的寫法';

  @override
  String get csUseThis => '這樣可以嗎？(使用這個寫法)';

  @override
  String csThinking(String model) {
    return '$model正在思考…';
  }

  @override
  String get csResend => '再次傳送';

  @override
  String get csLimitReached => '本月AI用量已達上限，無法傳送';

  @override
  String csHint(String model) {
    return '想告訴$model的事(例：想寫短一點)';
  }

  @override
  String get gfAdTitle => '要看廣告嗎？';

  @override
  String get gfAdBody => '要讓AI寫日記，需要把廣告(影片)看完。';

  @override
  String gfAdHeavyNote(String tokens) {
    return '消耗代幣超過$tokens時，儲存日記後也可能會顯示廣告。';
  }

  @override
  String get gfWatchAd => '看廣告';

  @override
  String get gfAdIncomplete => '看完廣告後，就能讓AI寫日記';

  @override
  String gfRemaining(String tokens) {
    return '(本月剩餘 $tokens)';
  }

  @override
  String get gfConsultTitle => '要向AI商量結構嗎？';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return '會把所選日記的內容傳送給AI。預計消耗代幣約$estimate$remaining。\n繼續諮詢時不會再傳送日記全文，消耗會減少，但如果中途代幣不足，下次就無法傳送。\n開始諮詢前，可能會顯示廣告。';
  }

  @override
  String get gfConsult => '諮詢';

  @override
  String get tsTitle => '代幣不足';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return '這篇日記預計需要約$estimated代幣(僅供參考)。本月剩餘$remaining。\n\n減少照片或縮短期間可以減少所需量。每張照片約$photo代幣。\n\n每月免費額度會在下月1日恢復。請等到那時，或在遊戲中累積點數兌換代幣。';
  }

  @override
  String get gpWriting => '正在寫日記…';

  @override
  String get gpProcessing => '處理中…';

  @override
  String get gpBusy => 'AI繁忙時會比較慢，請稍候';

  @override
  String get gpGauge => '進度條僅供參考。照片或篇數多時會比較慢';

  @override
  String get joinDiary => '日記';

  @override
  String joinMonth(String month) {
    return '$month的日記';
  }

  @override
  String joinRange(String start, String end) {
    return '$start～$end的日記';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count篇日記。標題列表：\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return '日記 ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return '隨手記 ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'X貼文 ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return '行動紀錄 ($selected/$total)';
  }

  @override
  String get selDeselectShown => '取消選擇顯示中的';

  @override
  String get selSelectShown => '選擇顯示中的';

  @override
  String get selDeselectAll => '全部取消';

  @override
  String get selSelectAll => '全選';

  @override
  String selTooLong(String chars, String limit) {
    return '所選日記太長($chars字/上限$limit字)。請減少篇數';
  }

  @override
  String selConfirmCount(int count) {
    return '確定($count)';
  }

  @override
  String get selNoTitle => '(無標題)';

  @override
  String get selPhotosLoadFailed => '無法載入照片。請允許存取照片。';

  @override
  String selPhotosTitle(int count) {
    return '選擇照片($count張)';
  }

  @override
  String get selNoPhotos => '沒有照片';

  @override
  String get selNoPhotosPeriod => '這段期間沒有拍攝的照片';

  @override
  String get selSendAddress => '同時傳送地址';

  @override
  String selSendContent(String address) {
    return '傳送內容：$address';
  }

  @override
  String get selNoSendFacility => '不傳送(只傳送設施名稱)';

  @override
  String get selNoSendPlace => '不傳送(AI不會知道地點)';

  @override
  String get selAddressHelp =>
      '只對需要地址的停留，在選擇後開啟出現的「同時傳送地址」。\n旅行時等傳送地址，AI能寫出更詳細的日記。\n請不要傳送住處、工作地點、學校等屬於個人資訊的地址。';

  @override
  String get selSendAllAddresses => '傳送所有顯示中停留的地址';

  @override
  String get selDeselectDay => '取消這一天';

  @override
  String get selSelectDay => '全選這一天';

  @override
  String get selDeselectMonth => '取消這個月';

  @override
  String get selSelectMonth => '全選這個月';

  @override
  String get photoLoadFailed => '無法載入照片';

  @override
  String get errLimitReached => '本月AI用量已達上限';

  @override
  String get errTimeoutGenerate => '耗時過長，未能生成。請縮短字數參考，或稍後再試';

  @override
  String get errEmptyMaybeUsed => 'AI的回答為空，未能生成。請重試(可能已消耗代幣)';

  @override
  String get errEmptyNotUsed => 'AI的回答為空，未能生成。代幣沒有減少。請重試';

  @override
  String get errBusy => 'AI似乎很繁忙。代幣沒有減少。請稍後再試';

  @override
  String get errUpload => '照片上傳失敗';

  @override
  String get errGenerate => '生成失敗';

  @override
  String get errTimeoutSend => '耗時過長，未能傳送。請稍後再試';

  @override
  String get errSend => '傳送失敗';

  @override
  String get settingsNotificationSection => '通知';

  @override
  String get settingsNotificationAllow => '允許通知';

  @override
  String get settingsNotificationAllowSubtitle => '接收諮詢回覆等通知';

  @override
  String get settingsLanguage => '語言';

  @override
  String get aiConsentTitle => '傳送給AI前的確認';

  @override
  String get aiConsentBody =>
      '為了讓AI幫你寫作，以下內容將傳送到外部的AI服務。\n\n■ 傳送的內容\n・你選擇的照片（圖片和拍攝日期時間。不傳送拍攝地點）\n・你選擇的隨手記和X貼文\n・你選擇的行動紀錄（地點名稱、時間、移動。選擇傳送地址時包括地址）\n・用於回顧或諮詢的日記\n・寫法要求等給AI的指示\n\n■ 傳送對象\n透過開發者的伺服器（Amazon Web Services）傳送給你選擇的AI。\n・選擇Gemini時：Google\n・選擇GPT時：OpenAI\n為了檢查是否有不當內容，文字也會傳送到OpenAI的Moderation服務。\n\n傳送的內容不會用於AI模型的訓練。為了檢查濫用情況，可能會保存一段時間。\n如果不同意，將不會傳送任何內容。';

  @override
  String aiConsentRecipient(String recipient) {
    return '本次傳送對象：$recipient';
  }

  @override
  String get aiConsentAgree => '同意並傳送';

  @override
  String get aiConsentAgreeAlways => '同意並傳送（以後不再顯示）';

  @override
  String get aiConsentDecline => '不同意';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return '所選內容將傳送給 $recipient';
  }

  @override
  String get settingsAiConfirm => '傳送給AI前確認';

  @override
  String get settingsAiConfirmSubtitle => '每次確認傳送的內容和傳送對象';

  @override
  String get ageBlockedTitle => '無法使用';

  @override
  String get ageBlockedBody => '本應用程式適用於 13 歲以上的使用者。根據您帳號的年齡資訊,判斷您無法使用。感謝您的理解。';
}
