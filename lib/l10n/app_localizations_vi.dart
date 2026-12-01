// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Hành trình của bạn';

  @override
  String get languageQualityNoticeTitle => 'Lưu ý';

  @override
  String get languageQualityNoticeBody =>
      'Nhà phát triển ứng dụng này là người Nhật, nên chúng tôi không thể đảm bảo chất lượng văn bản mà AI viết bằng tiếng Việt. Bạn có thể đổi ngôn ngữ trong Cài đặt, mục \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonPreviousMonth => 'Tháng trước';

  @override
  String get commonNextMonth => 'Tháng sau';

  @override
  String get commonPreviousYear => 'Năm trước';

  @override
  String get commonNextYear => 'Năm sau';

  @override
  String get commonRecorded => 'Đã ghi';

  @override
  String commonDayCount(int count) {
    return '$count ngày';
  }

  @override
  String get commonLoadFailed => 'Không thể tải';

  @override
  String get tutorialBack => 'Quay lại';

  @override
  String get tutorialNext => 'Tiếp';

  @override
  String get tutorialDone => 'Xong';

  @override
  String get tutorialHelpIconTitle => 'Nhấn \"?\" để xem cách sử dụng';

  @override
  String get privacyPolicyTitle => 'Chính sách quyền riêng tư';

  @override
  String get homeTutorialWelcomeTitle => 'Cảm ơn bạn đã cài đặt ứng dụng';

  @override
  String get homeTutorialWelcomeBody =>
      'Ứng dụng này giúp bạn dễ dàng thu thập tư liệu cho nhật ký như ghi nhận hoạt động, ảnh và ghi chú, nên bạn có thể viết nhật ký thật nhẹ nhàng.\n\nSau đây chúng tôi sẽ giới thiệu ngắn gọn từng tính năng.';

  @override
  String get homeTutorialCreateTitle => 'Nút tạo';

  @override
  String get homeTutorialCreateBody =>
      'Ở tab Nhật ký, nút này mở màn hình viết nhật ký; ở tab Ghi chú, nút này mở màn hình viết ghi chú.';

  @override
  String get homeTutorialDiaryTabTitle => 'Tab Nhật ký';

  @override
  String get homeTutorialDiaryTabBody =>
      'Các nhật ký bạn đã viết sẽ hiện ở đây.';

  @override
  String get homeTutorialMemoTabTitle => 'Tab Ghi chú';

  @override
  String get homeTutorialMemoTabBody =>
      'Ghi lại nhanh những điều chợt nghĩ. Chúng cũng sẽ thành tư liệu khi bạn viết nhật ký.';

  @override
  String get homeCalendar => 'Lịch';

  @override
  String get homeTutorialCalendarBody => 'Xem các nhật ký đã viết trên lịch.';

  @override
  String get homeActivityHistory => 'Lịch sử hoạt động';

  @override
  String get homeTutorialHistoryBody =>
      'Xem ghi nhận hoạt động trên bản đồ và dòng thời gian.';

  @override
  String get homeMenu => 'Menu';

  @override
  String get homeTutorialMenuBody => 'Mở các màn hình như Cài đặt và Liên hệ.';

  @override
  String get homeMap => 'Bản đồ';

  @override
  String get homeTabDiary => 'Nhật ký';

  @override
  String get homeTabMemo => 'Ghi chú';

  @override
  String get homeNoDiaries =>
      'Chưa có nhật ký nào\nHãy dùng nút ở góc dưới bên phải để viết';

  @override
  String get homeNoDiariesThisMonth =>
      'Tháng này chưa có nhật ký nào\nHãy dùng nút ở góc dưới bên phải để viết';

  @override
  String get homeTrailMessage =>
      'Mỗi ngày bạn viết\nsẽ dần trở thành hành trình của bạn';

  @override
  String homeMonthStart(String month) {
    return 'Đầu $month';
  }

  @override
  String get homeCreateDiary => 'Tạo nhật ký';

  @override
  String get homeWriteDiary => 'Viết nhật ký';

  @override
  String get homeAddMemo => 'Thêm ghi chú';

  @override
  String get calendarTutorialBody =>
      'Những ngày có nhật ký sẽ hiện tiêu đề.\nNhấn vào để xem nhật ký của ngày đó.\nNếu một ngày có nhiều nhật ký, số lượng sẽ hiện như \"+1\".';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get calendarToday => 'Hôm nay';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Nhật ký ngày $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return 'Thêm $count';
  }

  @override
  String get commonEdit => 'Sửa';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get diaryWrittenByAi => 'Nhật ký do AI viết';

  @override
  String get diaryWrittenByMe => 'Nhật ký tự viết';

  @override
  String get diaryDeleteTitle => 'Xóa nhật ký này?';

  @override
  String get diaryDeleteMessage => 'Nhật ký đã xóa không thể khôi phục.';

  @override
  String get commonSaveFailed => 'Không thể lưu';

  @override
  String get diaryUpdated => 'Đã cập nhật nhật ký';

  @override
  String get diaryEditTitle => 'Sửa nhật ký';

  @override
  String diaryOfDate(String date) {
    return 'Nhật ký ngày $date';
  }

  @override
  String get diaryTitleLabel => 'Tiêu đề';

  @override
  String get diaryBodyLabel => 'Nội dung';

  @override
  String get diarySaveChanges => 'Lưu thay đổi';

  @override
  String get memoEditTitle => 'Sửa ghi chú';

  @override
  String get memoHint => 'Vài lời về chuyện hôm nay hay cảm xúc của bạn';

  @override
  String get memoDateTimeLabel => 'Ngày giờ ghi';

  @override
  String get commonChange => 'Đổi';

  @override
  String get commonSave => 'Lưu';

  @override
  String get memoAdd => 'Thêm';

  @override
  String get memoEmpty =>
      'Chưa có ghi chú nào\nHãy dùng nút ở góc dưới bên phải để thêm';

  @override
  String get memoSearchHint => 'Tìm ghi chú';

  @override
  String get memoNoMatch => 'Không có ghi chú phù hợp';

  @override
  String get memoEmptyThisMonth =>
      'Tháng này chưa có ghi chú nào\nHãy dùng nút ở góc dưới bên phải để thêm';

  @override
  String get memoDeleteTitle => 'Xóa ghi chú này?';

  @override
  String get memoDeleteMessage => 'Ghi chú đã xóa không thể khôi phục.';

  @override
  String get commonDeleteAction => 'Xóa';

  @override
  String get memoEditAction => 'Sửa';

  @override
  String get inquiryCategoryBug => 'Lỗi';

  @override
  String get inquiryCategoryRequest => 'Đề xuất';

  @override
  String get inquiryCategoryOther => 'Khác';

  @override
  String get inquirySent => 'Đã gửi. Cảm ơn bạn!';

  @override
  String get inquiryTooMany => 'Bạn đã đạt giới hạn gửi. Vui lòng thử lại sau.';

  @override
  String get inquirySendFailed =>
      'Không thể gửi. Hãy kiểm tra kết nối và thử lại.';

  @override
  String get inquiryTitle => 'Liên hệ';

  @override
  String get inquiryLoadFailed => 'Không thể tải các tin nhắn';

  @override
  String get inquiryIntro =>
      'Hãy gửi cho chúng tôi báo lỗi và đề xuất.\n\nNội dung bạn gửi sẽ được dùng để cải thiện ứng dụng.\nNếu có phản hồi, phản hồi sẽ hiện ở màn hình này (nếu xóa ứng dụng, bạn sẽ không xem được các tin nhắn nữa).\nNhà phát triển là người Nhật nên phản hồi có thể bằng tiếng Anh đơn giản hoặc tiếng Nhật.';

  @override
  String get inquiryFromDeveloper => 'Phản hồi từ nhà phát triển';

  @override
  String get inquiryYou => 'Bạn';

  @override
  String get inquiryHint => 'Nhập nội dung';

  @override
  String get inquirySend => 'Gửi';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsPointsGame => 'Điểm & trò chơi';

  @override
  String get settingsPointsGameSubtitle =>
      'Điểm tích lũy trong trò chơi có thể đổi thành token';

  @override
  String get settingsXSection => 'Bài đăng X';

  @override
  String get settingsXPostList => 'Danh sách bài đăng X';

  @override
  String get settingsXPostListSubtitle =>
      'Xem, xóa, sửa nội dung hoặc đổi ngày giờ của các bài đăng đã lưu';

  @override
  String get settingsXImport => 'Nhập kho lưu trữ X';

  @override
  String get settingsXImportSubtitle =>
      'Nhập các bài đăng cũ từ kho lưu trữ đã tải về từ X';

  @override
  String get settingsXImported => 'Bài đăng X đã nhập';

  @override
  String get settingsXImportedSubtitle =>
      'Xem, xóa, sửa nội dung hoặc đổi ngày giờ của các bài đăng cũ đã nhập';

  @override
  String get settingsXRecall => 'Thông báo bài đăng (tweet) cũ';

  @override
  String get settingsXRecallSubtitle =>
      'Mỗi ngày thông báo cho bạn các bài đăng (tweet) cũ đã nhập';

  @override
  String get settingsLocationPermission => 'Cho phép truy cập vị trí';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Cần để ghi lịch sử hoạt động';

  @override
  String get settingsRecord => 'Ghi lịch sử hoạt động';

  @override
  String get settingsRecordSubtitle => 'Chỉ ghi vị trí và hoạt động khi bật';

  @override
  String get settingsActivity =>
      'Ghi phương tiện di chuyển (hoạt động thể chất)';

  @override
  String get settingsActivitySubtitle =>
      'Ghi bạn đi bộ, đạp xe, đi xe hay phương tiện khác';

  @override
  String get settingsWidget =>
      'Hiện nút bật/tắt lịch sử hoạt động trên màn hình chính';

  @override
  String get settingsWidgetShown => 'Đang hiện trên màn hình chính';

  @override
  String get settingsWidgetSubtitle =>
      'Bật/tắt ghi hoạt động ngay từ màn hình chính';

  @override
  String get settingsHide => 'Ẩn';

  @override
  String get settingsShow => 'Hiện';

  @override
  String get settingsSupport => 'Hỗ trợ';

  @override
  String get settingsNewReply => 'Có phản hồi mới';

  @override
  String get settingsInquirySubtitle => 'Gửi báo lỗi và đề xuất cho chúng tôi';

  @override
  String get settingsPrivacySubtitle =>
      'Thông tin chúng tôi thu thập và cách sử dụng';

  @override
  String get settingsTutorialAgain => 'Xem lại hướng dẫn';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Hiện lại phần giải thích của từng màn hình';

  @override
  String settingsVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'Xem lại\nhướng dẫn?';

  @override
  String get settingsTutorialConfirmMessage =>
      'Hướng dẫn sẽ bắt đầu khi bạn quay về trang chủ.\nHướng dẫn của các màn hình khác cũng sẽ hiện lại khi bạn mở chúng.';

  @override
  String get settingsTutorialConfirmButton => 'Xem';

  @override
  String get settingsRecordFailed =>
      'Không thể bắt đầu ghi. Vui lòng cho phép truy cập vị trí.';

  @override
  String get settingsAllowInDeviceSettings =>
      'Hãy cho phép trong cài đặt thiết bị';

  @override
  String get settingsChangeInDeviceSettings =>
      'Thay đổi trong cài đặt thiết bị';

  @override
  String get settingsLocationAllowHelp =>
      'Không thể bắt đầu ghi vì chưa cho phép truy cập vị trí. Trong cài đặt thiết bị, mở \"Quyền\" → \"Vị trí\" và chọn \"Chỉ cho phép khi đang dùng ứng dụng\".\n\nKhi chọn tùy chọn này, việc ghi vẫn tiếp tục kể cả khi bạn đóng ứng dụng.';

  @override
  String get settingsLocationRevokeHelp =>
      'Hãy tắt quyền vị trí trong cài đặt thiết bị: đặt \"Quyền\" → \"Vị trí\" thành Không cho phép. Khi tắt, lịch sử hoạt động sẽ không được ghi.';

  @override
  String get commonClose => 'Đóng';

  @override
  String get settingsOpenSettings => 'Mở cài đặt';

  @override
  String get settingsActivityAllowHelp =>
      'Hãy bật quyền hoạt động thể chất trong cài đặt thiết bị: đặt \"Quyền\" → \"Hoạt động thể chất\" thành Cho phép.';

  @override
  String get settingsActivityRevokeHelp =>
      'Hãy tắt quyền hoạt động thể chất trong cài đặt thiết bị: đặt \"Quyền\" → \"Hoạt động thể chất\" thành Không cho phép. Khi tắt, bạn vẫn dùng được lịch sử hoạt động; phương tiện di chuyển sẽ được ước đoán từ tốc độ.';

  @override
  String get settingsWidgetAddTitle => 'Hãy thêm từ màn hình chính';

  @override
  String get settingsWidgetAddHelp =>
      'Nhấn giữ vào chỗ trống trên màn hình chính, rồi thêm nút \"Lịch sử hoạt động\" của ứng dụng này từ danh sách tiện ích.';

  @override
  String get settingsWidgetRemoveTitle => 'Hãy xóa khỏi màn hình chính';

  @override
  String get settingsWidgetRemoveHelp =>
      'Nhấn giữ nút bật/tắt lịch sử hoạt động trên màn hình chính rồi chọn \"Xóa\".';

  @override
  String get planAiUsage => 'Mức dùng AI';

  @override
  String get usageQuotaUsedUp =>
      'Bạn đã dùng hết hạn mức tháng này. Hạn mức sẽ được đặt lại vào đầu tháng sau.';

  @override
  String get usageQuotaPointsHint =>
      'Tích điểm trong trò chơi rồi đổi thành token ở trang điểm để tiếp tục sử dụng.';

  @override
  String get usageSeePoints => 'Xem điểm & token';

  @override
  String get usageNotLoaded => 'Chưa lấy được mức dùng tháng này';

  @override
  String get usageThisMonth => 'Mức dùng AI tháng này';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit token';
  }

  @override
  String usageResetsOn(String date) {
    return 'Đặt lại vào $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Token đổi từ điểm: còn $count';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Được dùng sau khi hết hạn mức miễn phí hằng tháng)';

  @override
  String get aiGeminiFeature =>
      'Mô hình nhanh, tốn ít token. Nếu tạm thời không dùng được (ví dụ khi có nhiều người dùng), ứng dụng sẽ đợi một chút rồi tự động thử lại.';

  @override
  String get aiGeminiWriting =>
      'Có xu hướng bám sát các sự việc trong nhật ký và ít thêm điều không có. Với khoảng thời gian dài, phần sau có thể gần với cách viết trong nhật ký gốc.';

  @override
  String get aiGeminiData =>
      'Nội dung nhật ký bạn gửi không được dùng để huấn luyện mô hình của Google (có thể được lưu trong một thời gian để kiểm tra lạm dụng).';

  @override
  String get aiGptFeature =>
      'Mô hình nhỏ của OpenAI. Ít nhầm lẫn ngày tháng hay sự việc, và dự kiến tốn nhiều token hơn Gemini.';

  @override
  String get aiGptWriting =>
      'Có xu hướng viết trôi chảy, mạch lạc. Có thể thêm một câu không có trong nhật ký, nên hãy kiểm tra trước khi lưu.';

  @override
  String get aiGptData =>
      'Nội dung nhật ký bạn gửi không được dùng để huấn luyện mô hình của OpenAI (có thể được lưu tối đa 30 ngày để kiểm tra lạm dụng).';

  @override
  String aiModelWritesWith(String model) {
    return 'Viết bằng $model';
  }

  @override
  String get aiDifferenceTitle => 'Khác biệt giữa Gemini và GPT';

  @override
  String get aiSeePrivacyPolicy =>
      'Xem Chính sách quyền riêng tư để biết chi tiết';

  @override
  String get aiFeature => 'Đặc điểm';

  @override
  String get aiWritingStyle => 'Văn bản viết ra';

  @override
  String get aiDataHandling => 'Cách xử lý nhật ký đã gửi';

  @override
  String get aiChooseAi => 'AI sử dụng';

  @override
  String get aiSeeDifference => 'Xem khác biệt';

  @override
  String get aiBlockedGeneric =>
      'Nội dung bạn chọn có thể chứa điều không gửi được cho AI (như hỏi cách thực hiện hành vi phạm pháp hay bạo lực). Hãy xem lại nội dung đã chọn.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources có thể chứa nội dung không gửi được cho AI (như hỏi cách thực hiện hành vi phạm pháp hay bạo lực). Hãy xem lại nội dung.';
  }

  @override
  String get aiBlockedJoin => ' và ';

  @override
  String get aiBlockedNote => '\"Điều muốn nói thêm\"';

  @override
  String get aiBlockedCustom => '\"Chỉ định cách viết\"';

  @override
  String get aiBlockedMemos => '\"Ghi chú\"';

  @override
  String get aiBlockedPosts => '\"Bài đăng X\" đã chọn';

  @override
  String get aiBlockedTimeline => '\"Lịch sử hoạt động\" đã chọn';

  @override
  String get aiBlockedDiaries => 'Nội dung \"nhật ký\" đã chọn';

  @override
  String get aiBlockedMessage => '\"Tin nhắn\" đã gửi';

  @override
  String get pointsTitle => 'Điểm & trò chơi';

  @override
  String get pointsTutorialBody =>
      'Điểm bạn tích lũy khi chơi trò chơi có thể đổi thành \"token\" mà AI dùng để viết nhật ký.\n\nỞ màn hình này, bạn có thể liên kết với tài khoản.';

  @override
  String get pointsTutorialHelp =>
      'Bạn có thể xem chi tiết về điểm và token bất cứ lúc nào từ \"?\" ở góc trên bên phải.';

  @override
  String get pointsHowTo => 'Cách dùng điểm và token';

  @override
  String get pointsPlayGames => 'Chơi trò chơi để tích điểm';

  @override
  String get pointsNeedAccount => 'Bạn cần có tài khoản để tích điểm.';

  @override
  String get pointsExchangeInfo =>
      'Điểm tích lũy có thể đổi thành \"token\" mà AI dùng để viết nhật ký.';

  @override
  String get pointsEarnByPlaying => 'Bạn tích điểm bằng cách chơi trò chơi.';

  @override
  String get pointsOpenFailed => 'Không thể mở trang';

  @override
  String get pointsLinked => 'Đã liên kết với tài khoản';

  @override
  String get pointsBalanceNotLoaded => 'Chưa lấy được số dư token';

  @override
  String pointsBalance(String count) {
    return 'Số dư token: $count';
  }

  @override
  String get pointsExchange => 'Đổi điểm';

  @override
  String get pointsUnlinkDevice => 'Hủy liên kết thiết bị này';

  @override
  String get pointsUnlinkTitle => 'Hủy liên kết?';

  @override
  String get pointsUnlinkMessage =>
      'Thiết bị này sẽ không dùng được token của tài khoản nữa. Số dư token vẫn còn trong tài khoản. Thiết bị này cũng sẽ biến mất khỏi danh sách thiết bị trên trang điểm.';

  @override
  String get pointsCancelAction => 'Hủy';

  @override
  String get pointsUnlinkConfirm => 'Hủy liên kết';

  @override
  String get pointsLinkAccount => 'Liên kết với tài khoản';

  @override
  String get pointsCodeExpired => 'Mã đã hết hạn. Vui lòng lấy mã mới.';

  @override
  String get pointsCodeFailed =>
      'Không thể lấy mã. Hãy kiểm tra kết nối và thử lại.';

  @override
  String get pointsStep1 => 'Lấy mã 6 chữ số bằng nút bên dưới';

  @override
  String get pointsStep2 =>
      'Đăng nhập trang điểm (tạo tài khoản nếu chưa có) rồi nhập mã';

  @override
  String get pointsStep3 =>
      'Ở màn hình xác nhận, kiểm tra đúng là thiết bị này rồi liên kết';

  @override
  String get pointsGetCode => 'Lấy mã';

  @override
  String get pointsOpenPage => 'Mở trang điểm';

  @override
  String get pointsEnterCode => 'Hãy đăng nhập trang điểm và nhập mã này.';

  @override
  String get pointsCopyCode => 'Sao chép mã';

  @override
  String get pointsCodeValid => 'Mã có hiệu lực trong 10 phút. ';

  @override
  String get pointsCodeNote =>
      'Màn hình này sẽ tự chuyển khi liên kết xong. Đừng nhập mã không phải do chính bạn lấy.';

  @override
  String get pointsOpenAndLink => 'Mở trang điểm để liên kết';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Mã $digits';
  }

  @override
  String get guideStep1Title => 'Tạo tài khoản trên trang điểm';

  @override
  String get guideStep1Body =>
      'Nhấn \"Mở trang điểm\" để mở trang.\nTạo tài khoản ở đó.';

  @override
  String get guideStep2Title => 'Tích điểm trong trò chơi';

  @override
  String get guideStep2Body =>
      'Chơi các trò chơi do nhà phát triển ứng dụng này làm, liên kết cùng một tài khoản, để tích điểm.\nDanh sách trò chơi có trên trang điểm.';

  @override
  String get guideStep3Title => 'Đổi điểm thành token';

  @override
  String get guideStep3Body =>
      'Bạn có thể đổi điểm thành token trên trang điểm.';

  @override
  String get guideStep4Title => 'Lấy mã trong ứng dụng';

  @override
  String get guideStep4Body =>
      'Ở màn hình \"Điểm & trò chơi\" của ứng dụng, nhấn \"Lấy mã\" để hiện mã 6 chữ số.\nMã có hiệu lực trong 10 phút.';

  @override
  String get guideStep5Title => 'Nhập mã trên trang điểm';

  @override
  String get guideStep5Body =>
      'Đăng nhập trang điểm và nhập mã để liên kết ứng dụng với tài khoản.';

  @override
  String get guideStep6Title => 'Bạn có thể dùng token';

  @override
  String get guideStep6Body =>
      'Sau khi liên kết, số dư token sẽ hiện trên màn hình này.';

  @override
  String get guideIntro =>
      'Bạn tích điểm bằng cách chơi trò chơi.\nĐiểm có thể đổi thành \"token\" mà AI dùng để viết nhật ký.\nBạn cần có tài khoản để tích điểm.';
}
