// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '당신의 발자취';

  @override
  String get languageQualityNoticeTitle => '안내';

  @override
  String get languageQualityNoticeBody =>
      '이 앱의 개발자는 일본인이므로, AI가 한국어로 쓰는 문장의 품질을 보장할 수 없습니다. 언어는 설정의 「言語 / Language」에서 바꿀 수 있습니다.';

  @override
  String get languageQualityNoticeOk => '확인';

  @override
  String get commonCancel => '취소';

  @override
  String get commonPreviousMonth => '이전 달';

  @override
  String get commonNextMonth => '다음 달';

  @override
  String get commonPreviousYear => '이전 해';

  @override
  String get commonNextYear => '다음 해';

  @override
  String get commonRecorded => '기록';

  @override
  String commonDayCount(int count) {
    return '$count일';
  }

  @override
  String get commonLoadFailed => '불러올 수 없습니다';

  @override
  String get tutorialBack => '이전';

  @override
  String get tutorialNext => '다음';

  @override
  String get tutorialDone => '완료';

  @override
  String get tutorialHelpIconTitle => '사용법은 「?」에서 확인할 수 있습니다';

  @override
  String get privacyPolicyTitle => '개인정보 처리방침';

  @override
  String get homeTutorialWelcomeTitle => '앱을 설치해 주셔서 감사합니다';

  @override
  String get homeTutorialWelcomeBody =>
      '이 앱에서는 행동 기록, 사진, 메모 등 일기 재료를 쉽게 모을 수 있어서, 간편하게 일기를 쓸 수 있습니다.\n\n지금부터 기능을 하나씩 간단히 설명해 드리겠습니다.';

  @override
  String get homeTutorialCreateTitle => '작성 버튼';

  @override
  String get homeTutorialCreateBody =>
      '일기 탭에서는 일기 작성 화면으로, 한마디 탭에서는 한마디 작성 화면으로 이동합니다.';

  @override
  String get homeTutorialDiaryTabTitle => '일기 탭';

  @override
  String get homeTutorialDiaryTabBody => '작성한 일기가 여기에 표시됩니다.';

  @override
  String get homeTutorialMemoTabTitle => '한마디 탭';

  @override
  String get homeTutorialMemoTabBody =>
      '문득 떠오른 생각 등을 가볍게 남길 수 있습니다. 일기를 쓸 때 재료로도 쓰입니다.';

  @override
  String get homeCalendar => '캘린더';

  @override
  String get homeTutorialCalendarBody => '작성한 일기를 캘린더에서 확인할 수 있습니다.';

  @override
  String get homeActivityHistory => '행동 기록';

  @override
  String get homeTutorialHistoryBody => '지도와 타임라인에서 행동 기록을 확인할 수 있습니다.';

  @override
  String get homeMenu => '메뉴';

  @override
  String get homeTutorialMenuBody => '설정, 문의 등의 화면으로 이동합니다.';

  @override
  String get homeMap => '지도';

  @override
  String get homeTabDiary => '일기';

  @override
  String get homeTabMemo => '한마디';

  @override
  String get homeNoDiaries => '아직 일기가 없습니다\n오른쪽 아래 버튼으로 일기를 쓸 수 있습니다';

  @override
  String get homeNoDiariesThisMonth =>
      '이 달에는 아직 일기가 없습니다\n오른쪽 아래 버튼으로 일기를 쓸 수 있습니다';

  @override
  String get homeTrailMessage => '기록한 날들이 조금씩\n당신의 궤적이 되어 갑니다';

  @override
  String homeMonthStart(String month) {
    return '$month의 시작';
  }

  @override
  String get homeCreateDiary => '일기 작성';

  @override
  String get homeWriteDiary => '일기 쓰기';

  @override
  String get homeAddMemo => '한마디 메모 추가';

  @override
  String get calendarTutorialBody =>
      '일기가 있는 날에는 일기 제목이 표시됩니다.\n탭하면 그날의 일기를 확인할 수 있습니다.\n같은 날에 여러 개 있을 때는 「+1」처럼 개수가 표시됩니다.';

  @override
  String get commonBack => '뒤로';

  @override
  String get calendarToday => '오늘';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return '$date의 일기($count개)';
  }

  @override
  String calendarMoreCount(int count) {
    return '외 $count개';
  }

  @override
  String get commonEdit => '편집';

  @override
  String get commonDelete => '삭제';

  @override
  String get diaryWrittenByAi => 'AI가 쓴 일기';

  @override
  String get diaryWrittenByMe => '직접 쓴 일기';

  @override
  String get diaryDeleteTitle => '일기를 삭제할까요?';

  @override
  String get diaryDeleteMessage => '삭제한 일기는 되돌릴 수 없습니다.';

  @override
  String get commonSaveFailed => '저장하지 못했습니다';

  @override
  String get diaryUpdated => '일기를 수정했습니다';

  @override
  String get diaryEditTitle => '일기 편집';

  @override
  String diaryOfDate(String date) {
    return '$date의 일기';
  }

  @override
  String get diaryTitleLabel => '제목';

  @override
  String get diaryBodyLabel => '본문';

  @override
  String get diarySaveChanges => '변경 사항 저장';

  @override
  String get memoEditTitle => '한마디 메모 수정';

  @override
  String get memoHint => '오늘의 일이나 기분을 한마디로';

  @override
  String get memoDateTimeLabel => '기록할 날짜와 시간';

  @override
  String get commonChange => '변경';

  @override
  String get commonSave => '저장';

  @override
  String get memoAdd => '추가';

  @override
  String get memoEmpty => '아직 한마디 메모가 없습니다\n오른쪽 아래 버튼으로 추가할 수 있습니다';

  @override
  String get memoSearchHint => '메모 검색';

  @override
  String get memoNoMatch => '조건에 맞는 메모가 없습니다';

  @override
  String get memoEmptyThisMonth => '이 달에는 아직 한마디가 없습니다\n오른쪽 아래 버튼으로 추가할 수 있습니다';

  @override
  String get memoDeleteTitle => '이 메모를 삭제할까요?';

  @override
  String get memoDeleteMessage => '삭제한 메모는 되돌릴 수 없습니다.';

  @override
  String get commonDeleteAction => '삭제';

  @override
  String get memoEditAction => '수정';

  @override
  String get inquiryCategoryBug => '오류';

  @override
  String get inquiryCategoryRequest => '요청';

  @override
  String get inquiryCategoryOther => '기타';

  @override
  String get inquirySent => '보냈습니다. 감사합니다';

  @override
  String get inquiryTooMany => '보낼 수 있는 횟수의 한도에 도달했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get inquirySendFailed => '보내지 못했습니다. 통신 상태를 확인하고 다시 시도해 주세요';

  @override
  String get inquiryTitle => '문의하기';

  @override
  String get inquiryLoadFailed => '주고받은 내용을 불러올 수 없습니다';

  @override
  String get inquiryIntro =>
      '오류 신고나 요청 사항을 보내 주세요.\n\n보내 주신 내용은 개선에 활용합니다.\n답장이 있으면 이 화면에 표시됩니다(앱을 삭제하면 주고받은 내용을 볼 수 없게 됩니다).\n개발자는 일본인이므로 답장은 간단한 영어나 일본어일 수 있습니다.';

  @override
  String get inquiryFromDeveloper => '개발자의 답장';

  @override
  String get inquiryYou => '나';

  @override
  String get inquiryHint => '내용을 입력해 주세요';

  @override
  String get inquirySend => '보내기';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsPointsGame => '포인트・게임';

  @override
  String get settingsPointsGameSubtitle => '게임에서 모은 포인트는 토큰으로 교환할 수 있습니다';

  @override
  String get settingsXSection => 'X 게시물';

  @override
  String get settingsXPostList => 'X 게시물 목록';

  @override
  String get settingsXPostListSubtitle =>
      '저장한 게시물을 확인·삭제하고, 내용이나 날짜·시간을 수정할 수 있습니다';

  @override
  String get settingsXImport => 'X 아카이브 가져오기';

  @override
  String get settingsXImportSubtitle => 'X에서 다운로드한 아카이브에서 지난 게시물을 가져옵니다';

  @override
  String get settingsXImported => '가져온 X 게시물 목록';

  @override
  String get settingsXImportedSubtitle =>
      '가져온 지난 게시물을 확인·삭제하고, 내용이나 날짜·시간을 수정할 수 있습니다';

  @override
  String get settingsXRecall => '지난 게시물(트윗) 알림';

  @override
  String get settingsXRecallSubtitle => '가져온 지난 게시물(트윗)을 매일 알려 드립니다';

  @override
  String get settingsLocationPermission => '위치 정보 허용';

  @override
  String get settingsLocationPermissionSubtitle => '행동 기록에 필요합니다';

  @override
  String get settingsRecord => '행동 기록하기';

  @override
  String get settingsRecordSubtitle => '켜져 있는 동안에만 위치 정보와 행동을 기록합니다';

  @override
  String get settingsActivity => '이동 수단 기록하기(신체 활동)';

  @override
  String get settingsActivitySubtitle => '걷기·자전거·탈것 등 이동 수단을 기록합니다';

  @override
  String get settingsWidget => '홈 화면에 행동 기록 전환 버튼 표시';

  @override
  String get settingsWidgetShown => '홈 화면에 표시하고 있습니다';

  @override
  String get settingsWidgetSubtitle => '행동 기록의 켜기·끄기를 홈 화면에서 바로 전환할 수 있습니다';

  @override
  String get settingsHide => '숨기기';

  @override
  String get settingsShow => '표시';

  @override
  String get settingsSupport => '지원';

  @override
  String get settingsNewReply => '새 답장이 있습니다';

  @override
  String get settingsInquirySubtitle => '오류 신고나 요청 사항을 보내 주세요';

  @override
  String get settingsPrivacySubtitle => '수집하는 정보와 그 용도에 대해';

  @override
  String get settingsTutorialAgain => '사용법 설명 다시 보기';

  @override
  String get settingsTutorialAgainSubtitle => '각 화면의 설명을 다시 표시합니다';

  @override
  String settingsVersion(String version) {
    return '버전 $version';
  }

  @override
  String get settingsTutorialConfirmTitle => '사용법 설명을\n다시 볼까요?';

  @override
  String get settingsTutorialConfirmMessage =>
      '홈으로 돌아가면 설명이 시작됩니다.\n다른 화면의 설명도 각 화면을 열면 다시 표시됩니다.';

  @override
  String get settingsTutorialConfirmButton => '보기';

  @override
  String get settingsRecordFailed => '기록을 시작하지 못했습니다. 위치 정보를 허용해 주세요';

  @override
  String get settingsAllowInDeviceSettings => '기기 설정에서 허용해 주세요';

  @override
  String get settingsChangeInDeviceSettings => '기기 설정에서 전환합니다';

  @override
  String get settingsLocationAllowHelp =>
      '위치 정보가 허용되지 않아 기록을 시작할 수 없습니다. 기기 설정에서 「권한」→「위치」를 열고 「앱 사용 중에만 허용」을 선택해 주세요.\n\n「앱 사용 중에만 허용」을 선택하면 앱을 닫아도 기록이 계속됩니다.';

  @override
  String get settingsLocationRevokeHelp =>
      '위치 정보 허용은 기기 설정에서 꺼 주세요. 「권한」→「위치」를 허용 안 함으로 바꿉니다. 끄면 행동 기록을 할 수 없게 됩니다.';

  @override
  String get commonClose => '닫기';

  @override
  String get settingsOpenSettings => '설정 열기';

  @override
  String get settingsActivityAllowHelp =>
      '신체 활동 허용은 기기 설정에서 켜 주세요. 「권한」→「신체 활동」을 허용으로 바꿉니다.';

  @override
  String get settingsActivityRevokeHelp =>
      '신체 활동 허용은 기기 설정에서 꺼 주세요. 「권한」→「신체 활동」을 허용 안 함으로 바꿉니다. 꺼도 행동 기록은 쓸 수 있습니다. 이동 수단은 이동 속도로 추정합니다.';

  @override
  String get settingsWidgetAddTitle => '홈 화면에서 추가해 주세요';

  @override
  String get settingsWidgetAddHelp =>
      '홈 화면의 빈 곳을 길게 누르고, 위젯 목록에서 이 앱의 「행동 기록」 버튼을 추가해 주세요.';

  @override
  String get settingsWidgetRemoveTitle => '홈 화면에서 삭제해 주세요';

  @override
  String get settingsWidgetRemoveHelp =>
      '홈 화면의 행동 기록 켜기·끄기 버튼을 길게 누르고 「삭제」를 선택해 주세요.';

  @override
  String get planAiUsage => 'AI 사용량';

  @override
  String get usageQuotaUsedUp => '이번 달 한도를 다 썼습니다. 다음 달 초에 한도가 돌아옵니다.';

  @override
  String get usageQuotaPointsHint =>
      '게임에서 포인트를 모아 포인트 페이지에서 토큰으로 교환하면 계속 사용할 수 있습니다.';

  @override
  String get usageSeePoints => '포인트・토큰 보기';

  @override
  String get usageNotLoaded => '이번 달 사용량을 가져오지 못했습니다';

  @override
  String get usageThisMonth => '이번 달 AI 사용량';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit 토큰';
  }

  @override
  String usageResetsOn(String date) {
    return '$date에 초기화';
  }

  @override
  String usageExchangedTokens(String count) {
    return '포인트로 교환한 토큰 남은 수 $count';
  }

  @override
  String get usageExchangedTokensNote => '(매달 무료 한도를 다 쓴 뒤에 사용됩니다)';

  @override
  String get aiGeminiFeature =>
      '빠르고 사용량(토큰) 소모가 적은 모델입니다. 이용자가 많을 때 등 일시적으로 쓸 수 없을 때는 잠시 기다렸다가 자동으로 다시 시도합니다';

  @override
  String get aiGeminiWriting =>
      '일기에 쓰인 일에 충실하고, 일기에 없는 내용을 덧붙이지 않는 경향입니다. 기간이 길면 후반은 일기 문장에 가까운 문체가 될 수 있습니다';

  @override
  String get aiGeminiData =>
      '보낸 일기 내용은 Google 모델 학습에 사용되지 않습니다(부정 이용 확인을 위해 일정 기간 저장될 수 있습니다)';

  @override
  String get aiGptFeature =>
      'OpenAI의 소형 모델입니다. 날짜나 일을 잘 헷갈리지 않으며, Gemini보다 사용량(토큰)을 많이 소모할 예정입니다';

  @override
  String get aiGptWriting =>
      '문장이 매끄럽고 앞뒤가 이어지는 글이 되기 쉬운 경향입니다. 일기에 없는 한마디가 들어갈 수 있으니 저장 전에 확인해 주세요';

  @override
  String get aiGptData =>
      '보낸 일기 내용은 OpenAI 모델 학습에 사용되지 않습니다(부정 이용 확인을 위해 최대 30일간 저장될 수 있습니다)';

  @override
  String aiModelWritesWith(String model) {
    return '$model(으)로 씁니다';
  }

  @override
  String get aiDifferenceTitle => 'Gemini와 GPT의 차이';

  @override
  String get aiSeePrivacyPolicy => '자세한 내용은 개인정보 처리방침을 확인해 주세요';

  @override
  String get aiFeature => '특징';

  @override
  String get aiWritingStyle => '완성되는 글';

  @override
  String get aiDataHandling => '보낸 일기의 처리';

  @override
  String get aiChooseAi => '사용할 AI';

  @override
  String get aiSeeDifference => '차이 보기';

  @override
  String get aiBlockedGeneric =>
      'AI에 보낼 수 없는 내용(불법 행위나 폭력의 방법을 묻는 내용 등)이 포함되어 있을 수 있습니다. 선택한 내용을 다시 확인해 주세요.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources에 AI에 보낼 수 없는 내용(불법 행위나 폭력의 방법을 묻는 내용 등)이 포함되어 있을 수 있습니다. 내용을 다시 확인해 주세요.';
  }

  @override
  String get aiBlockedJoin => ', ';

  @override
  String get aiBlockedNote => '「추가로 전하고 싶은 것」';

  @override
  String get aiBlockedCustom => '「글쓰기 지정」';

  @override
  String get aiBlockedMemos => '「한마디 메모」';

  @override
  String get aiBlockedPosts => '선택한 「X 게시물」';

  @override
  String get aiBlockedTimeline => '선택한 「행동 기록」';

  @override
  String get aiBlockedDiaries => '선택한 「일기」의 내용';

  @override
  String get aiBlockedMessage => '보낸 「메시지」';

  @override
  String get pointsTitle => '포인트・게임';

  @override
  String get pointsTutorialBody =>
      '게임을 하며 모은 포인트는 AI가 일기를 쓸 때 사용하는 「토큰」으로 교환할 수 있습니다.\n\n이 화면에서 계정과 연결할 수 있습니다.';

  @override
  String get pointsTutorialHelp =>
      '포인트와 토큰의 자세한 사용법은 화면 오른쪽 위의 「?」에서 언제든지 확인할 수 있습니다.';

  @override
  String get pointsHowTo => '포인트와 토큰 사용법';

  @override
  String get pointsPlayGames => '게임을 하며 포인트 모으기';

  @override
  String get pointsNeedAccount => '포인트를 모으려면 계정이 필요합니다.';

  @override
  String get pointsExchangeInfo =>
      '모은 포인트는 AI가 일기를 쓸 때 사용하는 「토큰」으로 교환할 수 있습니다.';

  @override
  String get pointsEarnByPlaying => '포인트는 게임을 하면 모입니다.';

  @override
  String get pointsOpenFailed => '페이지를 열 수 없습니다';

  @override
  String get pointsLinked => '계정과 연결됨';

  @override
  String get pointsBalanceNotLoaded => '토큰 잔액을 가져오지 못했습니다';

  @override
  String pointsBalance(String count) {
    return '토큰 잔액: $count';
  }

  @override
  String get pointsExchange => '포인트 교환하기';

  @override
  String get pointsUnlinkDevice => '이 기기의 연결 해제';

  @override
  String get pointsUnlinkTitle => '연결을 해제할까요?';

  @override
  String get pointsUnlinkMessage =>
      '이 기기에서는 계정의 토큰을 쓸 수 없게 됩니다. 토큰 잔액은 계정에 남습니다. 포인트 페이지의 기기 목록에서도 이 기기가 사라집니다.';

  @override
  String get pointsCancelAction => '취소';

  @override
  String get pointsUnlinkConfirm => '해제';

  @override
  String get pointsLinkAccount => '계정과 연결하기';

  @override
  String get pointsCodeExpired => '코드의 유효 기간이 지났습니다. 다시 발급해 주세요.';

  @override
  String get pointsCodeFailed => '코드를 발급하지 못했습니다. 통신 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get pointsStep1 => '아래 버튼으로 6자리 코드를 발급합니다';

  @override
  String get pointsStep2 => '포인트 페이지에 로그인(계정이 없으면 만들기)하고 코드를 입력합니다';

  @override
  String get pointsStep3 => '확인 화면에서 이 기기인지 확인하고 연결합니다';

  @override
  String get pointsGetCode => '코드 발급하기';

  @override
  String get pointsOpenPage => '포인트 페이지 열기';

  @override
  String get pointsEnterCode => '포인트 페이지에 로그인하고 이 코드를 입력해 주세요.';

  @override
  String get pointsCopyCode => '코드 복사';

  @override
  String get pointsCodeValid => '유효 기간은 10분입니다. ';

  @override
  String get pointsCodeNote =>
      '연결이 끝나면 이 화면이 자동으로 바뀝니다. 직접 발급한 코드 외에는 입력하지 마세요.';

  @override
  String get pointsOpenAndLink => '포인트 페이지를 열어 연결하기';

  @override
  String pointsCodeSemantics(String digits) {
    return '코드 $digits';
  }

  @override
  String get guideStep1Title => '포인트 페이지에서 계정 만들기';

  @override
  String get guideStep1Body =>
      '「포인트 페이지 열기」를 누르면 포인트 페이지가 열립니다.\n거기서 계정을 만듭니다.';

  @override
  String get guideStep2Title => '게임에서 포인트 모으기';

  @override
  String get guideStep2Body =>
      '이 앱의 개발자가 만든 게임에서 같은 계정과 연결해 플레이하면 포인트가 모입니다.\n게임 목록은 포인트 페이지에 있습니다.';

  @override
  String get guideStep3Title => '포인트를 토큰으로 교환하기';

  @override
  String get guideStep3Body => '모은 포인트는 포인트 페이지에서 토큰으로 교환할 수 있습니다.';

  @override
  String get guideStep4Title => '앱에서 코드 발급하기';

  @override
  String get guideStep4Body =>
      '이 앱의 「포인트・게임」 화면에서 「코드 발급하기」를 누르면 6자리 코드가 표시됩니다.\n코드의 유효 기간은 10분입니다.';

  @override
  String get guideStep5Title => '포인트 페이지에서 코드 입력하기';

  @override
  String get guideStep5Body => '포인트 페이지에 로그인해 코드를 입력하면 이 앱과 계정이 연결됩니다.';

  @override
  String get guideStep6Title => '토큰을 쓸 수 있게 됩니다';

  @override
  String get guideStep6Body => '연결되면 이 화면에 토큰 잔액이 표시됩니다.';

  @override
  String get guideIntro =>
      '게임을 하면 포인트가 모입니다.\n모은 포인트는 AI가 일기를 쓸 때 사용하는 「토큰」으로 교환할 수 있습니다.\n포인트를 모으려면 계정이 필요합니다.';
}
