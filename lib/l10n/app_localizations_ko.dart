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
}
