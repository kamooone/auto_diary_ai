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
      '이 앱의 개발자는 일본인이므로, AI가 한국어로 쓰는 문장의 품질을 보장할 수 없습니다. 언어는 설정의 「언어」에서 바꿀 수 있습니다.';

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
  String get tutorialSkip => '건너뛰기';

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
  String get settingsAdPrivacy => '광고 개인정보 설정';

  @override
  String get settingsAdPrivacySubtitle => '광고 동의를 다시 선택합니다';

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
  String get settingsLocationAllowHelpIos =>
      '위치 정보가 허용되지 않아 기록할 수 없습니다. 「설정 열기」를 누른 뒤, 표시되는 화면의 「위치」에서 앱을 사용하는 동안 허용하거나 항상 허용하는 설정을 선택해 주세요.\n\n항상 허용하면 앱을 완전히 종료한 뒤에도 기록이 계속됩니다.';

  @override
  String get settingsLocationRevokeHelpIos =>
      '위치 정보 허용은 기기 설정에서 꺼 주세요. 「설정 열기」를 누른 뒤, 표시되는 화면의 「위치」에서 허용하지 않는 설정을 선택합니다. 끄면 행동 기록을 할 수 없게 됩니다.';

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
      '빠르고, 사진이 적을 때는 사용량(토큰) 소모가 적은 모델입니다. 사진이 많은 일기에서는 GPT 쪽이 더 적을 수 있습니다. 이용자가 많을 때 등 일시적으로 쓸 수 없을 때는 잠시 기다렸다가 자동으로 다시 시도합니다';

  @override
  String get aiGeminiWriting =>
      '일기에 쓰인 일에 충실하고, 일기에 없는 내용을 덧붙이지 않는 경향입니다. 기간이 길면 후반은 일기 문장에 가까운 문체가 될 수 있습니다';

  @override
  String get aiGeminiData =>
      '보낸 일기 내용은 Google 모델 학습에 사용되지 않습니다(부정 이용 확인을 위해 일정 기간 저장될 수 있습니다)';

  @override
  String get aiGptFeature =>
      'OpenAI의 모델입니다. Gemini와는 다른 회사의 AI로, 쓰는 방식도 다릅니다. 사진이 많은 일기에서는 Gemini보다 사용량(토큰) 소모가 적을 수 있습니다';

  @override
  String get aiGptWriting =>
      'Gemini와는 다른 방식으로 씁니다. 일기에 없는 한마디가 들어갈 수 있으니 저장 전에 확인해 주세요';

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

  @override
  String get shareSaved => '저장했습니다';

  @override
  String get sharePickDateTime => '날짜와 시간을 선택해 주세요';

  @override
  String get shareConfirmTitle => '게시물 내용 확인';

  @override
  String get shareText => '텍스트';

  @override
  String get shareTextUnavailable => '(가져오지 못했습니다)';

  @override
  String get sharePickDateTimeButton => '날짜와 시간 선택';

  @override
  String get shareEditTitle => '게시물 편집';

  @override
  String get sharePostContent => '게시물 내용';

  @override
  String get shareDate => '날짜';

  @override
  String get shareTime => '시간';

  @override
  String get commonSaveAction => '저장';

  @override
  String get shareNoFuture => '미래의 날짜와 시간은 지정할 수 없습니다';

  @override
  String get commonCouldNotSave => '저장하지 못했습니다';

  @override
  String get commonCouldNotDelete => '삭제하지 못했습니다';

  @override
  String get shareListTutorialBody =>
      'X에서 공유해 저장한 게시물을 여기서 확인할 수 있습니다.\n\n내용 수정, 날짜·시간 변경, 삭제도 할 수 있습니다.';

  @override
  String get shareListTutorialHelp =>
      'X에서 공유하는 방법은 화면 오른쪽 위의 「?」에서 언제든지 확인할 수 있습니다.';

  @override
  String get shareHowTo => 'X에서 공유하는 방법';

  @override
  String get shareLoadFailed => '게시물을 불러올 수 없습니다';

  @override
  String get shareEmpty => '저장한 X 게시물이 없습니다';

  @override
  String get shareNoText => '(텍스트 없음)';

  @override
  String get shareDeleted => '게시물을 삭제했습니다';

  @override
  String get shareDeleteTitle => '이 게시물을 삭제할까요?';

  @override
  String get shareGuide1Title => 'X 앱에서 저장하고 싶은 게시물 열기';

  @override
  String get shareGuide1Body => '일기 재료로 쓰고 싶은 게시물을 X 앱에서 표시합니다.';

  @override
  String get shareGuide2Title => '게시물의 「공유」 버튼 누르기';

  @override
  String get shareGuide2Body =>
      '게시물 아래에 있는 버튼 중 가장 오른쪽에 있는, 다음과 같은 모양의 버튼을 누릅니다.';

  @override
  String get shareGuide3Title => '공유 대상 목록에서 이 앱 선택하기';

  @override
  String shareGuide3Body(String appName) {
    return '공유 대상 목록에서 「$appName」을 선택합니다.\n목록에 없으면 「더보기」 등으로 앱 목록을 펼쳐 주세요.';
  }

  @override
  String get shareGuide4Title => '게시물 내용 확인하기';

  @override
  String get shareGuide4Body =>
      '이 앱이 열리고 「게시물 내용 확인」이 표시됩니다.\n게시물 본문이 맞는지 확인합니다.';

  @override
  String get shareGuide5Title => '날짜와 시간 선택하기';

  @override
  String get shareGuide5Body =>
      '「날짜와 시간 선택」을 눌러 이 게시물을 언제의 일로 저장할지 선택합니다.\n일기를 쓸 때는 선택한 날짜·시간의 게시물로 사용됩니다.';

  @override
  String get shareGuide6Title => 'OK를 눌러 저장하기';

  @override
  String get shareGuide6Body =>
      '저장한 게시물은 이 「X 게시물 목록」 화면에 표시됩니다.\n여기서 삭제, 내용 수정, 날짜·시간 변경을 할 수 있습니다.';

  @override
  String get shareGuideIntro => 'X 게시물을 이 앱에 저장해 일기 재료로 쓸 수 있습니다.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes분';
  }

  @override
  String get tlUnknownPlace => '장소 이름을 가져오지 못했습니다';

  @override
  String tlEstimated(String name) {
    return '$name(추정)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name(통신에 실패했습니다)';
  }

  @override
  String tlNotFound(String name) {
    return '$name(가져오지 못했습니다. 직접 등록할 수도 있습니다)';
  }

  @override
  String get tlMove => '이동';

  @override
  String tlMoveBy(String mode) {
    return '$mode(으)로 이동';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return '$mode(으)로 이동(추정)';
  }

  @override
  String tlAbout(String distance) {
    return '약 $distance';
  }

  @override
  String get tlRecordingOff => '행동 기록 꺼짐';

  @override
  String get transportWalk => '도보';

  @override
  String get transportBicycle => '자전거';

  @override
  String get transportVehicle => '탈것';

  @override
  String get transportCar => '자동차';

  @override
  String get transportBus => '버스';

  @override
  String get transportTrain => '전철';

  @override
  String get transportOther => '기타';

  @override
  String get permLater => '나중에';

  @override
  String get activityPermTitle => '신체 활동 허용에 대해';

  @override
  String get activityPermBody =>
      '행동 기록에 「걷는 중」「자전거를 타는 중」「탈것을 타는 중」 등 이동 수단을 자동으로 기록하기 위해 기기의 「신체 활동」 정보를 사용합니다.\n\n이어서 표시되는 확인 창에서 「허용」을 선택해 주세요.\n\n허용하지 않아도 행동 기록은 쓸 수 있습니다. 그 경우 이동 수단은 이동 속도로 추정합니다.';

  @override
  String get locationPermTitle => '위치 정보 이용에 대해';

  @override
  String get locationPermBody =>
      '「행동 기록하기」를 켜 둔 동안에는 앱을 닫아도 백그라운드에서 위치 정보를 가져옵니다.\n\n가져온 위치 정보는 머문 장소와 이동의 기록(행동 기록)을 만드는 데 사용하며, 기기 안에 저장합니다. 행동 기록은 「AI에게 일기 쓰기 맡기기」의 재료로 쓸 수 있습니다.\n\n행동 기록은 당신이 재료로 선택해 AI에게 일기를 맡길 때만 AI 서비스로 보냅니다. 선택하지 않으면 보내지 않습니다.\n\n기록 중에는 알림에 「위치 정보를 기록하고 있습니다」라고 표시합니다. 설정에서 언제든지 끌 수 있습니다.\n\n이어서 표시되는 확인 창에서 위치 정보를 허용해 주세요.\n・「앱 사용 중에만 허용」을 선택하면 앱을 닫아도 기록이 계속됩니다.\n・앱을 열지 않았을 때는 가져오지 않기를 원하면 「이번만 허용」을 선택해 주세요(앱을 닫으면 기록이 멈춥니다).';

  @override
  String get locationPermBodyIos =>
      '위치 정보를 허용하는 동안에는 앱을 닫아도 백그라운드에서 위치 정보를 가져옵니다.\n\n가져온 위치 정보는 머문 장소와 이동의 기록(행동 기록)을 만드는 데 사용하며, 기기 안에 저장합니다. 행동 기록은 「AI에게 일기 쓰기 맡기기」의 재료로 쓸 수 있습니다.\n\n행동 기록은 당신이 재료로 선택해 AI에게 일기를 맡길 때만 AI 서비스로 보냅니다. 선택하지 않으면 보내지 않습니다.\n\n기록 중에는 화면 위쪽에 위치 정보를 사용 중임을 나타내는 표시가 나옵니다. 기록을 멈추려면 기기의 설정에서 이 앱의 위치 정보 사용을 허용하지 않도록 바꿔 주세요.\n\n이어서 표시되는 확인 창에서 위치 정보를 허용해 주세요.\n・앱을 사용하는 동안 허용하는 선택지를 고르면 앱을 닫아도 기록이 계속됩니다.\n・그 후 항상 허용으로 바꿀지 묻는 확인 창이 표시될 수 있습니다. 항상 허용으로 바꾸면 앱을 완전히 종료한 뒤에도 기록이 계속됩니다.\n・앱을 열지 않았을 때는 가져오지 않기를 원하면 한 번만 허용하는 선택지를 골라 주세요(앱을 닫으면 기록이 멈춥니다).';

  @override
  String get permAgreeContinue => '동의하고 계속';

  @override
  String get recordStartTitle => '행동 기록을 기록할까요?';

  @override
  String get recordStartBody =>
      '켜면 머문 장소와 이동의 기록(행동 기록)을 기기 안에 저장합니다. 앱을 닫아도 기록이 계속됩니다(허용할 때 「앱 사용 중에만 허용」을 선택한 경우).\n\n기록 중에는 알림에 「위치 정보를 기록하고 있습니다」라고 표시합니다. 설정의 「행동 기록하기」에서 언제든지 끌 수 있습니다.\n\n「나중에」를 선택하면 기록하지 않습니다. 설정에서 언제든지 켤 수 있습니다.';

  @override
  String get recordTurnOn => '기록 켜기';

  @override
  String get notifRecording => '위치 정보를 기록하고 있습니다';

  @override
  String placeFloor(String floors) {
    return '$floors층';
  }

  @override
  String placeBasement(String floors) {
    return '지하 $floors층';
  }

  @override
  String get placeCatStation => '역';

  @override
  String get placeCatCafe => '카페';

  @override
  String get placeCatRestaurant => '레스토랑';

  @override
  String get placeCatFastFood => '패스트푸드';

  @override
  String get placeCatBar => '바';

  @override
  String get placeCatPub => '주점';

  @override
  String get placeCatConvenience => '편의점';

  @override
  String get placeCatSupermarket => '슈퍼마켓';

  @override
  String get placeCatDepartmentStore => '백화점';

  @override
  String get placeCatMall => '쇼핑몰';

  @override
  String get placeCatBakery => '빵집';

  @override
  String get placeCatBooks => '서점';

  @override
  String get placeCatClothes => '옷가게';

  @override
  String get placeCatHairdresser => '미용실';

  @override
  String get placeCatChemist => '드럭스토어';

  @override
  String get placeCatPharmacy => '약국';

  @override
  String get placeCatHospital => '병원';

  @override
  String get placeCatClinic => '의원';

  @override
  String get placeCatDentist => '치과';

  @override
  String get placeCatSchool => '학교';

  @override
  String get placeCatUniversity => '대학교';

  @override
  String get placeCatLibrary => '도서관';

  @override
  String get placeCatBank => '은행';

  @override
  String get placeCatPostOffice => '우체국';

  @override
  String get placeCatCinema => '영화관';

  @override
  String get placeCatWorship => '종교 시설';

  @override
  String get placeCatFuel => '주유소';

  @override
  String get placeCatHotel => '호텔';

  @override
  String get placeCatMuseum => '박물관・미술관';

  @override
  String get placeCatAttraction => '관광 명소';

  @override
  String get placeCatPark => '공원';

  @override
  String get placeCatGym => '헬스장';

  @override
  String get placeCatSports => '스포츠 시설';

  @override
  String get placeCatShop => '가게';

  @override
  String get placeCatOffice => '사무실';

  @override
  String get mapWidgetAskTitle => '홈 화면에 버튼을 표시할까요?';

  @override
  String get mapWidgetAskBody =>
      '행동 기록을 켜고 끄는 버튼을 홈 화면에 표시할 수 있습니다.\n표시하면 바로 전환할 수 있습니다.\n\n나중에 설정 화면에서도 표시할 수 있습니다.';

  @override
  String get mapDontShow => '표시 안 함';

  @override
  String get mapTutorialBody =>
      '지도에 현재 위치와 선택한 날의 이동 궤적이 표시됩니다.\n※행동 기록을 가져오려면 위치 정보 허용이 필요합니다.';

  @override
  String get mapTimeline => '타임라인';

  @override
  String get mapTimelineTutorialBody =>
      '그날의 머묾과 이동이 나열됩니다.\n행동 기록은 정확하지 않을 수 있으니, 연필 버튼으로 장소 이름이나 이동 수단을 고칠 수 있습니다.\n이 타임라인 정보는 AI에게 일기를 맡길 때 사용할 수 있습니다.';

  @override
  String mapStayNumber(int number) {
    return '$number번째 머묾';
  }

  @override
  String get mapNoHistory => '이날의 행동 기록이 없습니다';

  @override
  String get mapDeleteStayTitle => '이 머묾을 삭제할까요?';

  @override
  String get mapDeleteMoveTitle => '이 이동을 삭제할까요?';

  @override
  String get mapDeleteMessage => '그 시간대의 위치 정보 데이터도 기기에서 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get mapEditTransport => '이동 수단 편집';

  @override
  String get mapEditPlace => '장소 편집';

  @override
  String get mapPlacesLoading => '방문한 장소를 가져오고 있습니다. 잠시 기다려 주세요';

  @override
  String get mapChoosePlace => '방문한 장소 선택';

  @override
  String get mapNotInList => '이 중에 없음';

  @override
  String mapKeepName(String name) {
    return '「$name」 그대로 두기';
  }

  @override
  String get mapEnterManually => '직접 입력';

  @override
  String get mapResetAuto => '자동으로 되돌리기';

  @override
  String get mapOsmCredit => '시설 정보: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => '통신에 실패했습니다';

  @override
  String get mapPlacesFailedBody =>
      '방문한 장소를 가져오지 못했습니다.\n통신 가능한 상태에서 다시 가져와 주세요.';

  @override
  String get mapRetry => '다시 가져오기';

  @override
  String get mapRegisterTitle => '이 장소로 등록할까요?';

  @override
  String mapRegisterRenameBody(String name) {
    return '등록하면 등록된 이름을 「$name」(으)로 바꿉니다.\n등록하지 않으면 이번 머묾만 「$name」(으)로 합니다.';
  }

  @override
  String mapRegisterNewBody(String name) {
    return '다음부터도 이 장소를 방문하면 「$name」(으)로 표시합니다.\n등록하지 않으면 이번 머묾만 「$name」(으)로 하고, 다음부터는 방문한 장소를 가져옵니다.';
  }

  @override
  String get commonNo => '아니요';

  @override
  String get commonYes => '예';

  @override
  String get mapChooseTransport => '이동 수단 선택';

  @override
  String get mapWriteOwnText => '문장 직접 입력';

  @override
  String get mapTransportExample => '예: ○○ 씨의 차로 이동';

  @override
  String get mapResetEstimate => '자동 추정으로 되돌리기';

  @override
  String get mapEditMoveText => '이동 설명 편집';

  @override
  String get mapEditPlaceName => '장소 이름 편집';

  @override
  String get mapPlaceExample => '예: 집, ○○ 카페';

  @override
  String get mapPreviousDay => '이전 날';

  @override
  String get mapNextDay => '다음 날';

  @override
  String get mapPlacesFetching => '방문한 장소를 가져오는 중…';

  @override
  String get mapSomePlacesFailed => '방문한 장소 일부를 가져오지 못했습니다';

  @override
  String get xRecallNotifTitle => '지난날의 내 게시물(트윗)';

  @override
  String get xRecallNotifBody => '예전에 이런 게시물(트윗)을 올렸어요. 탭해서 확인해 보세요';

  @override
  String get xRecallChannel => '지난 게시물(트윗)';

  @override
  String get xFilterYear => '연도';

  @override
  String get xFilterMonth => '월';

  @override
  String get xFilterDay => '일';

  @override
  String get xFilterAll => '전체';

  @override
  String xDayNumber(int day) {
    return '$day일';
  }

  @override
  String get xSearchHint => '게시물 검색';

  @override
  String get xGuide1Title => 'X에서 아카이브 요청하기';

  @override
  String get xGuide1Body =>
      'X의 「설정 및 개인정보」에서 「계정」 안의 「데이터 아카이브 다운로드」를 엽니다.\n본인 확인을 하고 아카이브를 요청합니다.';

  @override
  String get xGuide2Title => '준비될 때까지 기다리기';

  @override
  String get xGuide2Body =>
      '아카이브 준비에는 하루 이상 걸릴 수 있습니다.\n준비되면 X에서 알림이나 메일이 옵니다.';

  @override
  String get xGuide3Title => '아카이브 다운로드하기';

  @override
  String get xGuide3Body =>
      '같은 화면에서 아카이브(ZIP 파일)를 다운로드합니다.\n게시물이 많으면 파일이 커집니다. 데이터 사용량과 저장 공간에 주의해 주세요.';

  @override
  String get xGuide4Title => 'ZIP 파일에서 tweets.js만 꺼내기';

  @override
  String get xGuide4Body =>
      '기기의 파일 앱 등으로 다운로드한 ZIP 파일을 열고, 안의 「data」 폴더에 있는 「tweets.js」만 꺼냅니다.\n다른 파일은 쓰지 않습니다. 전부 압축을 풀면 시간이 꽤 걸릴 수 있으니 「tweets.js」만 꺼내는 것을 권장합니다.';

  @override
  String get xGuide5Title => '이 앱에서 tweets.js 선택하기';

  @override
  String get xGuide5Body =>
      '「X 아카이브 가져오기」 화면에서 「tweets.js 선택」을 눌러 꺼낸 「tweets.js」를 선택합니다.';

  @override
  String get xGuide6Title => '가져올 연도 선택하기';

  @override
  String get xGuide6Body =>
      '찾은 게시물 수가 연도별로 표시됩니다.\n가져올 연도를 선택하고 「가져오기」를 누릅니다.\n같은 게시물은 여러 번 가져와도 늘어나지 않습니다.';

  @override
  String get xGuideTitle => '아카이브 가져오는 방법';

  @override
  String get xGuideIntro =>
      'X에서는 지난 게시물을 모은 파일(아카이브)을 다운로드할 수 있습니다.\n이 앱에 가져오면 지난 게시물을 일기 재료로 쓸 수 있습니다.';

  @override
  String get xGuideNote => 'X의 화면 이름이나 절차는 바뀔 수 있습니다.';

  @override
  String get xImportTutorialBody =>
      'X에서 다운로드한 지난 게시물(트윗) 파일을 이 앱에 가져옵니다.\n\n가져온 게시물은 일기 재료나 매일 알림에 쓸 수 있습니다.';

  @override
  String get xImportTutorialHelp =>
      '아카이브 가져오는 방법은 화면 오른쪽 위의 「?」에서 언제든지 확인할 수 있습니다.';

  @override
  String get xNoPostsFound => '게시물을 찾지 못했습니다. tweets.js를 선택해 주세요.';

  @override
  String get xBadFormat => 'tweets.js 형식이 아닙니다. 파일을 확인해 주세요.';

  @override
  String xReadFailed(String error) {
    return '파일을 읽지 못했습니다: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added개를 가져왔습니다(이미 가져와서 건너뛴 것: $skipped개)\n일기 기간 등은 $date부터 선택할 수 있습니다';
  }

  @override
  String xImportFailed(String error) {
    return '가져오지 못했습니다: $error';
  }

  @override
  String get xChooseIn => 'X에서 다운로드한 아카이브 안의 ';

  @override
  String get xChooseAfter => ' 를 선택해 주세요.';

  @override
  String get xChooseFile => 'tweets.js 선택';

  @override
  String get xSeeHowTo => '가져오는 방법 보기';

  @override
  String get xLoadingLarge => '불러오는 중…(큰 파일은 시간이 걸립니다)';

  @override
  String xFoundPosts(int count) {
    return '게시물 $count개를 찾았습니다. 가져올 연도를 선택해 주세요.';
  }

  @override
  String xCount(int count) {
    return '$count개';
  }

  @override
  String xImportCount(int count) {
    return '$count개 가져오기';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total개';
  }

  @override
  String get xDeletePostTitle => '이 게시물을 삭제할까요?';

  @override
  String get xDeletePostBody => '앱에 가져온 것만 지워집니다. X의 게시물은 지워지지 않습니다.';

  @override
  String get xPost => '게시물';

  @override
  String get xNoText => '(본문 없음)';

  @override
  String get xPhotoCandidates =>
      '사진은 게시물의 날짜·시간 등으로 찾은 후보입니다. 다르면 다시 선택할 수 있습니다.';

  @override
  String get xPhotosChosen => '당신이 선택한 사진입니다.';

  @override
  String get xResetPhotos => '자동 후보로 되돌리기';

  @override
  String get xReply => '답글';

  @override
  String xReplyTo(String name) {
    return '@$name에게 답글';
  }

  @override
  String get xRetweet => '재게시';

  @override
  String get xQuote => '인용';

  @override
  String xImages(int count) {
    return '이미지 $count장';
  }

  @override
  String get xHasVideo => '동영상 있음';

  @override
  String get xDeleteAllTitle => '가져온 게시물을 모두 지울까요?';

  @override
  String get xDeleteAllBody => '앱에 가져온 것만 지워집니다. X의 게시물이나 아카이브 파일은 지워지지 않습니다.';

  @override
  String get xDeleteAllConfirm => '지우기';

  @override
  String get xDeleteAll => '모두 지우기';

  @override
  String get xCountUnit => '개';

  @override
  String get xNoImported => '가져온 게시물이 없습니다';

  @override
  String get xNoMatch => '조건에 맞는 게시물이 없습니다';

  @override
  String get xRecallEmpty => '소개할 게시물(트윗)이 없습니다\n설정의 「X 아카이브 가져오기」에서 가져와 주세요';

  @override
  String get xRecallNoSameDay => '이날과 같은 월일의 게시물(트윗)을 찾지 못했습니다';

  @override
  String get xYearsAgoUnit => '년';

  @override
  String xYearsAgoToday(int years) {
    return '$years년 전 오늘';
  }

  @override
  String get xRecallMore => '이런 게시물도 있어요';

  @override
  String get xRecallRandom => '지난 게시물에서 무작위로 골랐습니다';

  @override
  String get xRecallSettingsIntro =>
      'X 아카이브에서 가져온 게시물(트윗)을 매일 알려 드립니다.\n알림을 탭하면 1년 전・2년 전… 오늘의 게시물(트윗)과 무작위 게시물(트윗)을 볼 수 있습니다.';

  @override
  String get xRecallNotImported =>
      '아직 X 아카이브를 가져오지 않아 알림을 쓸 수 없습니다.\n가져오면 매일 알림을 켤 수 있습니다.';

  @override
  String get xNotifyDaily => '매일 알림';

  @override
  String get xNeedImport => 'X 아카이브를 가져오면 쓸 수 있습니다';

  @override
  String get xNotifyTime => '알림 시각';

  @override
  String get xNotifNotReady => '알림이 준비되지 않았습니다. 앱을 다시 연 뒤 다시 시도해 주세요';

  @override
  String get xNotifDenied => '알림이 허용되지 않았습니다. 기기 설정에서 알림을 허용해 주세요';

  @override
  String get xNotifFailed => '알림을 설정하지 못했습니다. 다시 시도해 주세요';

  @override
  String get dcDiaryDate => '일기 날짜';

  @override
  String get dcDiaryDateBody => '작성할 일기의 날짜를 선택합니다.';

  @override
  String get dcPeriod => '일기로 쓸 기간';

  @override
  String get dcPeriodBody => '언제부터 언제까지의 일을 일기로 쓸지 선택합니다.';

  @override
  String get dcModelTitle => '사용할 AI';

  @override
  String get dcModelBody => '일기를 쓸 AI를 선택합니다.\n「차이 보기」를 탭하면 자세한 내용을 볼 수 있습니다.';

  @override
  String get dcUsageTitle => '토큰 사용량';

  @override
  String get dcUsageBody =>
      '이번 달 사용량과 사용 가능한 한도가 표시됩니다.\n매달 무료 한도가 부족해지면 설정의 「포인트・게임」에서 계속 쓰는 방법을 확인할 수 있습니다.';

  @override
  String get dcPhotos => '사진';

  @override
  String get dcPhotosBody =>
      'AI에 넘길 사진을 선택합니다. 이 사진을 바탕으로 AI가 일기를 씁니다.\n선택한 사진은 AI 서비스로 전송됩니다.\n주소나 서류 등 개인정보가 찍힌 사진은 선택하지 마세요.\n자세한 내용은 개인정보 처리방침을 확인해 주세요.';

  @override
  String get dcSourcesTitle => 'X 게시물・한마디・행동 기록';

  @override
  String get dcSourcesBody =>
      'AI에게 일기를 맡길 때 넘길 데이터를 선택합니다.\n선택한 것은 AI 서비스로 전송됩니다.\n행동 기록에는 집 등 장소 정보가 포함됩니다.\n개인정보 등이 담긴 것은 선택하지 마세요.';

  @override
  String get dcStyle => '글쓰기 방식';

  @override
  String get dcStyleBody =>
      'AI에게 일기를 맡길 때의 글쓰기 방식을 선택합니다.\n블로그풍이나 글머리 기호 외에 직접 지정할 수도 있습니다.';

  @override
  String get dcLengthTitle => '글자 수 기준';

  @override
  String get dcLengthBody => '일기 길이의 기준을 지정할 수 있습니다. 지정하지 않아도 작성할 수 있습니다.';

  @override
  String get dcNoteTitle => 'AI에게 추가로 전하고 싶은 것';

  @override
  String get dcNoteBody => '그날의 일이나 글쓰기에 대한 바람 등을 AI에게 추가로 전할 수 있습니다.';

  @override
  String get dcGenerateTitle => '일기 맡기기';

  @override
  String get dcGenerateBody =>
      'AI가 일기 작성을 시작합니다.\n예상 소모 토큰이 남은 사용 가능 토큰보다 많으면 작성할 수 없습니다.';

  @override
  String dcWriteWith(String model) {
    return '$model에게 맡기기';
  }

  @override
  String get dcWhichDay => '언제의 일기?';

  @override
  String get dcMaterials => '일기 재료';

  @override
  String get dcMaterialsNote => '쓸 수 있는 재료만 반영됩니다';

  @override
  String get dcNoPosts => '이날의 게시물이 없습니다';

  @override
  String get dcMemos => '한마디 메모';

  @override
  String get dcNoMemos => '이날의 메모가 없습니다';

  @override
  String dcAddressCount(int count) {
    return '주소도 보내기: $count개';
  }

  @override
  String get dcCustomLabel => '어떤 방식으로 쓰고 싶은지';

  @override
  String get dcCustomHint => '예: 먹은 것 중심으로, 존댓말로, 300자 정도로 써 주세요';

  @override
  String dcNoteLabel(String model) {
    return '$model에게 추가로 전하고 싶은 것';
  }

  @override
  String get dcNoteHint => '예: 즐거웠던 기분을 중심으로. 목차를 붙여서';

  @override
  String dcGenerateWith(String model) {
    return '$model에게 일기 맡기기';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return '예상 소모 토큰 약 $estimate(남은 $remaining)';
  }

  @override
  String get commonLoading => '불러오는 중…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$total개 중 $selected개 선택';
  }

  @override
  String get dcWriteSelfTitle => '직접 일기 쓰기';

  @override
  String get dcWriteSelfBody => '일기 날짜를 고르고, 제목과 본문을 쓰고, 사진을 붙여 저장합니다.';

  @override
  String get dcAiTitle => 'AI에게 일기 맡기기';

  @override
  String get dcAiBody =>
      'AI에게 일기를 맡기는 화면으로 이동합니다. 행동 기록, 사진, X 게시물, 한마디 등을 고르면 AI가 일기를 씁니다.';

  @override
  String get dcReviewTitle => '돌아보기 만들기';

  @override
  String get dcReviewBody =>
      '돌아보기 작성 화면으로 이동합니다. 작성한 여러 일기에서 블로그풍이나 일 목록 등의 형태로 돌아보기를 만들 수 있습니다.';

  @override
  String get dcCreateTitle => '일기 작성';

  @override
  String get dcTitleHint => '오늘의 일을 한마디로';

  @override
  String get dcBodyHint => '오늘 있었던 일과 느낀 점을 자유롭게';

  @override
  String get dcSaved => '일기를 저장했습니다';

  @override
  String get dcAiHelp => 'AI의 힘을 빌리기';

  @override
  String get styleDiary => '일기';

  @override
  String get styleDiaryDesc => '그날의 일을 한 편의 일기로 씁니다';

  @override
  String get styleBlog => '블로그풍';

  @override
  String get styleBlogDesc => '소제목을 붙여 읽을거리처럼 씁니다(여행이나 여러 날에 적합)';

  @override
  String get styleRecord => '시간순 기록';

  @override
  String get styleRecordDesc => '시각 순서대로 일을 담담하게 나열합니다';

  @override
  String get styleBullets => '글머리 기호';

  @override
  String get styleBulletsDesc => '일을 글머리 기호로 나열합니다';

  @override
  String get styleCustom => '직접 지정';

  @override
  String get styleCustomDesc => '원하는 방식을 직접 써서 지정합니다';

  @override
  String get summaryChronicle => '일기 이어 붙이기';

  @override
  String get summaryChronicleDesc =>
      'AI를 쓰지 않고 일기를 날짜순으로 그대로 이어 붙입니다(토큰을 쓰지 않습니다)';

  @override
  String get summaryList => '일 목록';

  @override
  String get summaryListDesc => '날짜별 일을 글머리 기호로 나열합니다';

  @override
  String get summaryBrief => '읽을거리(간단한 블로그풍)';

  @override
  String get summaryBriefDesc => '블로그풍을 간결하게 하여 인상 깊은 일을 날짜와 함께 씁니다';

  @override
  String get summaryReading => '읽을거리(블로그풍)';

  @override
  String get summaryReadingDesc => '테마별로 장을 나누어 생략 없이 블로그처럼 자세히 씁니다';

  @override
  String get lengthLabel => '글자 수 기준(선택)';

  @override
  String lengthHint(int example) {
    return '예: $example';
  }

  @override
  String get lengthHelper => '어디까지나 기준입니다. 이 글자 수가 된다고는 할 수 없습니다';

  @override
  String photosSelected(int count) {
    return '$count장 선택';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start~$end($days일간)';
  }

  @override
  String get sdDiaries => '돌아보기에 쓸 일기';

  @override
  String get sdDiariesBody =>
      '작성한 일기 중에서 돌아보기에 쓸 일기를 선택합니다.\n2개 이상 선택하면 만들 수 있습니다. 한 달 치나 1년 치도 선택할 수 있습니다.\n선택한 일기 내용은 AI 서비스로 전송됩니다(「일기 이어 붙이기」는 AI를 쓰지 않으므로 전송되지 않습니다).';

  @override
  String get sdModelBody =>
      '돌아보기를 쓸 AI를 선택합니다.\n「차이 보기」를 탭하면 자세한 내용을 볼 수 있습니다.';

  @override
  String get sdStyleBody =>
      '돌아보기의 글쓰기 방식을 선택합니다.\n블로그풍이나 글머리 기호 외에 직접 지정할 수도 있습니다.\n「일기 이어 붙이기」는 AI 없이 일기를 이어 붙이므로 토큰을 쓰지 않습니다.';

  @override
  String get sdConsult => '구성 상담하기';

  @override
  String get sdConsultBody => '선택한 일기를 바탕으로 어떤 방식이 좋을지 AI에게 상담할 수 있습니다.';

  @override
  String get sdLengthBody => '돌아보기 길이의 기준을 지정할 수 있습니다. 지정하지 않아도 만들 수 있습니다.';

  @override
  String get sdNoteBody => '어떤 돌아보기를 원하는지, 글쓰기에 대한 바람 등을 AI에게 추가로 전할 수 있습니다.';

  @override
  String get sdGenerateBody =>
      'AI가 돌아보기 작성을 시작합니다.\n예상 소모 토큰이 남은 사용 가능 토큰보다 많으면 만들 수 없습니다.';

  @override
  String get sdTitle => '돌아보기 만들기';

  @override
  String get sdChosen => '선택한 일기';

  @override
  String get sdNoDiaries => '아직 일기가 없습니다';

  @override
  String get sdCustomHint => '예: 일 이야기만 중심으로, 존댓말로, 800자 정도로 써 주세요';

  @override
  String sdConsultWith(String model) {
    return '$model에게 구성 상담하기';
  }

  @override
  String get sdNoteHint => '예: 이 1년의 변화가 보이도록. 목차를 붙여서';

  @override
  String sdGenerateWith(String model) {
    return '$model에게 돌아보기 맡기기';
  }

  @override
  String sdMinCount(int count) {
    return '일기를 $count개 이상 선택해 주세요';
  }

  @override
  String get sdNeedCustom => '「직접 지정」을 선택했을 때는 방식을 써 주세요';

  @override
  String get sdNoTokens => 'AI를 쓰지 않으므로 토큰을 소모하지 않습니다';

  @override
  String get rsBackTitle => '정말 돌아갈까요?';

  @override
  String get rsBackMessage => '저장하지 않았으므로 AI가 쓴 일기는 사라집니다.\n사용한 토큰은 돌아오지 않습니다.';

  @override
  String get rsStay => '이 화면에 남기';

  @override
  String get rsCheckAi => 'AI 일기 확인';

  @override
  String get rsCheck => '일기 확인';

  @override
  String get rsCopy => '복사';

  @override
  String get rsSave => '이 내용으로 저장';

  @override
  String get rsCopied => '제목과 본문을 복사했습니다';

  @override
  String get rsBackToInput => '입력 화면으로 돌아가기';

  @override
  String get rsAiNote => 'AI가 쓴 내용입니다. 필요하면 고친 뒤 저장해 주세요.';

  @override
  String get rsJoinNote => '선택한 일기를 날짜순으로 이어 붙인 내용입니다. 필요하면 고친 뒤 저장해 주세요.';

  @override
  String rsCharCount(int count) {
    return '$count자';
  }

  @override
  String rsWordCount(int count) {
    return '$count단어';
  }

  @override
  String csTitle(String model) {
    return '$model에게 구성 상담';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return '이번 달 사용량 $used / $limit 토큰(남은 $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return '이번 상담에서 약 $tokens 토큰';
  }

  @override
  String csThisMessage(String tokens) {
    return '이번 대화에서 약 $tokens 토큰';
  }

  @override
  String get csProposal => '제안하는 글쓰기 방식';

  @override
  String get csUseThis => '이걸로 할까요?(이 방식 사용)';

  @override
  String csThinking(String model) {
    return '$model이(가) 생각 중…';
  }

  @override
  String get csResend => '다시 보내기';

  @override
  String get csLimitReached => '이번 달 AI 사용량 한도에 도달해 보낼 수 없습니다';

  @override
  String csHint(String model) {
    return '$model에게 전하고 싶은 것(예: 더 짧게 하고 싶어요)';
  }

  @override
  String get gfAdTitle => '광고를 볼까요?';

  @override
  String get gfAdBody => 'AI에게 일기를 맡기려면 광고(동영상)를 끝까지 봐야 합니다.';

  @override
  String gfAdHeavyNote(String tokens) {
    return '소모 토큰이 $tokens을 넘으면 일기를 저장한 뒤에도 광고가 표시될 수 있습니다.';
  }

  @override
  String get gfWatchAd => '광고 보기';

  @override
  String get gfAdIncomplete => '광고를 끝까지 보면 AI에게 일기를 맡길 수 있습니다';

  @override
  String gfRemaining(String tokens) {
    return '(이번 달 남은 $tokens)';
  }

  @override
  String get gfConsultTitle => 'AI에게 구성을 상담할까요?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return '선택한 일기 내용을 AI에 보냅니다. 예상 소모 토큰은 약 $estimate$remaining입니다.\n이어서 상담할 때는 일기 전문을 보내지 않아 소모가 줄지만, 도중에 토큰이 부족해지면 다음 전송부터 쓸 수 없습니다.\n상담을 시작하기 전에 광고가 표시될 수 있습니다.';
  }

  @override
  String get gfConsult => '상담하기';

  @override
  String get tsTitle => '토큰이 부족합니다';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return '이 일기에 필요한 토큰은 약 $estimated로 예상됩니다(기준). 이번 달 남은 양은 $remaining입니다.\n\n사진을 줄이거나 기간을 짧게 하면 필요한 양이 줄어듭니다. 사진은 1장에 약 $photo 토큰입니다.\n\n매달 무료 한도는 다음 달 1일에 돌아옵니다. 그때까지 기다리거나, 게임에서 포인트를 모아 토큰으로 교환해 주세요.';
  }

  @override
  String get gpWriting => '일기를 쓰고 있습니다…';

  @override
  String get gpProcessing => '처리 중…';

  @override
  String get gpBusy => 'AI가 붐비면 시간이 걸립니다. 그대로 기다려 주세요';

  @override
  String get gpGauge => '게이지는 기준입니다. 사진이나 개수가 많으면 시간이 걸립니다';

  @override
  String get joinDiary => '일기';

  @override
  String joinMonth(String month) {
    return '$month의 일기';
  }

  @override
  String joinRange(String start, String end) {
    return '$start~$end의 일기';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '일기 $count개. 제목 목록:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return '일기 ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return '한마디 메모 ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'X 게시물 ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return '행동 기록 ($selected/$total)';
  }

  @override
  String get selDeselectShown => '표시 중인 항목 해제';

  @override
  String get selSelectShown => '표시 중인 항목 선택';

  @override
  String get selDeselectAll => '모두 해제';

  @override
  String get selSelectAll => '모두 선택';

  @override
  String selTooLong(String chars, String limit) {
    return '선택한 일기가 너무 깁니다($chars자/상한 $limit자). 개수를 줄여 주세요';
  }

  @override
  String selConfirmCount(int count) {
    return '확정($count)';
  }

  @override
  String get selNoTitle => '(제목 없음)';

  @override
  String get selPhotosLoadFailed => '사진을 불러오지 못했습니다. 사진 접근을 허용해 주세요.';

  @override
  String selPhotosTitle(int count) {
    return '사진 선택($count장)';
  }

  @override
  String get selNoPhotos => '사진이 없습니다';

  @override
  String get selNoPhotosPeriod => '이 기간에 찍은 사진이 없습니다';

  @override
  String get selSendAddress => '주소도 보내기';

  @override
  String selSendContent(String address) {
    return '보낼 내용: $address';
  }

  @override
  String get selNoSendFacility => '보내지 않음(시설명만 보냅니다)';

  @override
  String get selNoSendPlace => '보내지 않음(장소는 AI에 전달되지 않습니다)';

  @override
  String get selAddressHelp =>
      '주소가 필요한 머묾만, 선택 후 나타나는 「주소도 보내기」를 켜 주세요.\n여행 갔을 때 등은 주소도 보내면 AI가 더 자세히 일기를 씁니다.\n집, 직장, 학교 등 개인정보에 해당하는 주소는 보내지 않도록 해 주세요.';

  @override
  String get selSendAllAddresses => '표시 중인 머묾의 주소를 모두 보내기';

  @override
  String get selDeselectDay => '이날 해제';

  @override
  String get selSelectDay => '이날 모두 선택';

  @override
  String get selDeselectMonth => '이 달 해제';

  @override
  String get selSelectMonth => '이 달 모두 선택';

  @override
  String get photoLoadFailed => '사진을 불러오지 못했습니다';

  @override
  String get errLimitReached => '이번 달 AI 사용량 한도에 도달했습니다';

  @override
  String get errTimeoutGenerate =>
      '시간이 너무 걸려 생성하지 못했습니다. 글자 수 기준을 줄이거나, 잠시 후 다시 시도해 주세요';

  @override
  String get errEmptyMaybeUsed =>
      'AI의 답변이 비어 있어 생성하지 못했습니다. 다시 시도해 주세요(토큰이 사용되었을 수 있습니다)';

  @override
  String get errEmptyNotUsed =>
      'AI의 답변이 비어 있어 생성하지 못했습니다. 토큰은 줄지 않았습니다. 다시 시도해 주세요';

  @override
  String get errBusy => 'AI가 붐비는 것 같습니다. 토큰은 줄지 않았습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get errUpload => '사진 업로드에 실패했습니다';

  @override
  String get errGenerate => '생성에 실패했습니다';

  @override
  String get errTimeoutSend => '시간이 너무 걸려 보내지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get errSend => '보내기에 실패했습니다';

  @override
  String get settingsNotificationSection => '알림';

  @override
  String get settingsNotificationAllow => '알림 허용';

  @override
  String get settingsNotificationAllowSubtitle => '문의 답변 등을 알려 드립니다';

  @override
  String get settingsLanguage => '언어';

  @override
  String get aiConsentTitle => 'AI에 보내기 전 확인';

  @override
  String get aiConsentBody =>
      'AI가 글을 쓰도록 다음 내용을 외부 AI 서비스로 보냅니다.\n\n■ 보내는 내용\n・고른 사진(이미지와 촬영 일시. 촬영 장소는 보내지 않습니다)\n・고른 한마디 메모와 X 게시물\n・고른 행동 기록(장소 이름, 시각, 이동. 주소를 보내기로 고른 경우 주소)\n・돌아보기나 상담에 쓰는 일기\n・쓰는 방식 지정 등 AI에 대한 지시\n\n■ 보내는 곳\n개발자의 서버(Amazon Web Services)를 거쳐, 고른 AI로 보냅니다.\n・Gemini를 고른 경우: Google\n・GPT를 고른 경우: OpenAI\n부적절한 내용이 없는지 확인하기 위해, 글은 OpenAI의 Moderation에도 보냅니다.\n\n보낸 내용은 AI 모델의 학습에 사용되지 않습니다. 부정 이용 확인을 위해 일정 기간 보관될 수 있습니다.\n동의하지 않으면 아무것도 보내지 않습니다.';

  @override
  String aiConsentRecipient(String recipient) {
    return '이번 전송 대상: $recipient';
  }

  @override
  String get aiConsentAgree => '동의하고 보내기';

  @override
  String get aiConsentAgreeAlways => '동의하고 보내기(다음부터 표시 안 함)';

  @override
  String get aiConsentDecline => '동의하지 않음';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return '고른 내용은 $recipient(으)로 전송됩니다';
  }

  @override
  String get settingsAiConfirm => 'AI에 보내기 전에 확인';

  @override
  String get settingsAiConfirmSubtitle => '보낼 내용과 보내는 곳을 매번 확인합니다';

  @override
  String get ageBlockedTitle => '이용할 수 없습니다';

  @override
  String get ageBlockedBody =>
      '이 앱은 만 13세 이상을 위한 앱입니다. 계정의 연령 정보에 따라 이용할 수 없는 것으로 확인되었습니다. 양해 부탁드립니다.';
}
