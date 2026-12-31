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
      'Nhà phát triển ứng dụng này là người Nhật, nên chúng tôi không thể đảm bảo chất lượng văn bản mà AI viết bằng tiếng Việt. Bạn có thể đổi ngôn ngữ trong Cài đặt, mục \"Ngôn ngữ\".';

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
  String get tutorialSkip => 'Bỏ qua';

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
  String get settingsAdPrivacy => 'Quyền riêng tư quảng cáo';

  @override
  String get settingsAdPrivacySubtitle => 'Thay đổi sự đồng ý về quảng cáo';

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
  String get settingsLocationAllowHelpIos =>
      'Không thể ghi vì chưa cho phép truy cập vị trí. Hãy nhấn \"Mở cài đặt\", rồi ở mục \"Vị trí\" trên màn hình hiện ra, chọn cho phép khi dùng ứng dụng hoặc luôn cho phép.\n\nNếu luôn cho phép, việc ghi vẫn tiếp tục kể cả sau khi thoát hẳn ứng dụng.';

  @override
  String get settingsLocationRevokeHelpIos =>
      'Hãy tắt quyền vị trí trong Cài đặt của thiết bị. Nhấn \"Mở cài đặt\", rồi ở mục \"Vị trí\" trên màn hình hiện ra, chọn không cho phép. Khi tắt, sẽ không thể ghi lịch sử hoạt động.';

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
      'Mô hình nhanh, tốn ít token khi có ít ảnh. Khi có nhiều ảnh, GPT có thể tốn ít hơn. Nếu tạm thời không dùng được (ví dụ khi có nhiều người dùng), ứng dụng sẽ đợi một chút rồi tự động thử lại.';

  @override
  String get aiGeminiWriting =>
      'Có xu hướng bám sát các sự việc trong nhật ký và ít thêm điều không có. Với khoảng thời gian dài, phần sau có thể gần với cách viết trong nhật ký gốc.';

  @override
  String get aiGeminiData =>
      'Nội dung nhật ký bạn gửi không được dùng để huấn luyện mô hình của Google (có thể được lưu trong một thời gian để kiểm tra lạm dụng).';

  @override
  String get aiGptFeature =>
      'Mô hình của OpenAI. Đây là AI của một công ty khác với Gemini, và cách viết cũng khác. Khi có nhiều ảnh, có thể tốn ít token hơn Gemini.';

  @override
  String get aiGptWriting =>
      'Cách viết khác với Gemini. Có thể thêm một câu không có trong nhật ký, nên hãy kiểm tra trước khi lưu.';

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

  @override
  String get shareSaved => 'Đã lưu';

  @override
  String get sharePickDateTime => 'Vui lòng chọn ngày giờ';

  @override
  String get shareConfirmTitle => 'Kiểm tra bài đăng';

  @override
  String get shareText => 'Văn bản';

  @override
  String get shareTextUnavailable => '(Không lấy được)';

  @override
  String get sharePickDateTimeButton => 'Chọn ngày giờ';

  @override
  String get shareEditTitle => 'Sửa bài đăng';

  @override
  String get sharePostContent => 'Nội dung bài đăng';

  @override
  String get shareDate => 'Ngày';

  @override
  String get shareTime => 'Giờ';

  @override
  String get commonSaveAction => 'Lưu';

  @override
  String get shareNoFuture => 'Không thể chọn ngày giờ trong tương lai';

  @override
  String get commonCouldNotSave => 'Không thể lưu';

  @override
  String get commonCouldNotDelete => 'Không thể xóa';

  @override
  String get shareListTutorialBody =>
      'Các bài đăng bạn chia sẻ từ X và đã lưu sẽ hiện ở đây.\n\nBạn cũng có thể sửa nội dung, đổi ngày giờ hoặc xóa.';

  @override
  String get shareListTutorialHelp =>
      'Bạn có thể xem cách chia sẻ từ X bất cứ lúc nào từ \"?\" ở góc trên bên phải.';

  @override
  String get shareHowTo => 'Cách chia sẻ từ X';

  @override
  String get shareLoadFailed => 'Không thể tải bài đăng';

  @override
  String get shareEmpty => 'Chưa có bài đăng X nào được lưu';

  @override
  String get shareNoText => '(Không có văn bản)';

  @override
  String get shareDeleted => 'Đã xóa bài đăng';

  @override
  String get shareDeleteTitle => 'Xóa bài đăng này?';

  @override
  String get shareGuide1Title => 'Mở bài đăng muốn lưu trong ứng dụng X';

  @override
  String get shareGuide1Body =>
      'Hiển thị bài đăng bạn muốn dùng làm tư liệu nhật ký trong ứng dụng X.';

  @override
  String get shareGuide2Title => 'Nhấn nút \"Chia sẻ\" của bài đăng';

  @override
  String get shareGuide2Body =>
      'Trong các nút bên dưới bài đăng, nhấn nút ngoài cùng bên phải có hình như sau.';

  @override
  String get shareGuide3Title => 'Chọn ứng dụng này trong danh sách chia sẻ';

  @override
  String shareGuide3Body(String appName) {
    return 'Chọn \"$appName\" trong danh sách chia sẻ.\nNếu không thấy, hãy mở rộng danh sách ứng dụng bằng \"Thêm\" hoặc tương tự.';
  }

  @override
  String get shareGuide4Title => 'Kiểm tra nội dung bài đăng';

  @override
  String get shareGuide4Body =>
      'Ứng dụng này mở ra và hiện \"Kiểm tra bài đăng\".\nHãy kiểm tra nội dung bài đăng có đúng không.';

  @override
  String get shareGuide5Title => 'Chọn ngày giờ';

  @override
  String get shareGuide5Body =>
      'Nhấn \"Chọn ngày giờ\" để chọn thời điểm lưu bài đăng này.\nKhi viết nhật ký, bài đăng sẽ được dùng theo ngày giờ đã chọn.';

  @override
  String get shareGuide6Title => 'Nhấn OK để lưu';

  @override
  String get shareGuide6Body =>
      'Bài đăng đã lưu sẽ hiện ở màn hình \"Danh sách bài đăng X\".\nTại đây bạn có thể xóa, sửa nội dung hoặc đổi ngày giờ.';

  @override
  String get shareGuideIntro =>
      'Lưu bài đăng X vào ứng dụng này để làm tư liệu nhật ký.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes phút';
  }

  @override
  String get tlUnknownPlace => 'Không lấy được tên địa điểm';

  @override
  String tlEstimated(String name) {
    return '$name (ước đoán)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (kết nối thất bại)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (không tìm thấy; bạn có thể tự thêm)';
  }

  @override
  String get tlMove => 'Di chuyển';

  @override
  String tlMoveBy(String mode) {
    return 'Di chuyển bằng $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Di chuyển bằng $mode (ước đoán)';
  }

  @override
  String tlAbout(String distance) {
    return 'khoảng $distance';
  }

  @override
  String get tlRecordingOff => 'Tắt ghi hoạt động';

  @override
  String get transportWalk => 'đi bộ';

  @override
  String get transportBicycle => 'xe đạp';

  @override
  String get transportVehicle => 'phương tiện';

  @override
  String get transportCar => 'ô tô';

  @override
  String get transportBus => 'xe buýt';

  @override
  String get transportTrain => 'tàu';

  @override
  String get transportOther => 'khác';

  @override
  String get permLater => 'Để sau';

  @override
  String get activityPermTitle => 'Về quyền hoạt động thể chất';

  @override
  String get activityPermBody =>
      'Để tự động ghi phương tiện di chuyển như đi bộ, đạp xe hay đi xe, ứng dụng dùng thông tin \"hoạt động thể chất\" của thiết bị.\n\nHãy chọn \"Cho phép\" ở hộp xác nhận hiện ra tiếp theo.\n\nBạn vẫn dùng được lịch sử hoạt động nếu không cho phép. Khi đó, phương tiện di chuyển sẽ được ước đoán từ tốc độ.';

  @override
  String get locationPermTitle => 'Về việc sử dụng vị trí';

  @override
  String get locationPermBody =>
      'Khi bật \"Ghi lịch sử hoạt động\", ứng dụng sẽ lấy vị trí ở chế độ nền, kể cả khi đã đóng ứng dụng.\n\nVị trí được dùng để tạo bản ghi nơi bạn dừng chân và di chuyển (lịch sử hoạt động), và được lưu trên thiết bị. Lịch sử hoạt động có thể dùng làm tư liệu khi nhờ AI viết nhật ký.\n\nLịch sử hoạt động chỉ được gửi cho dịch vụ AI khi bạn chọn nó làm tư liệu và nhờ AI viết nhật ký. Nếu không chọn thì sẽ không gửi.\n\nKhi đang ghi, thông báo sẽ hiện \"Đang ghi vị trí\". Bạn có thể tắt bất cứ lúc nào trong Cài đặt.\n\nHãy cho phép truy cập vị trí ở hộp xác nhận hiện ra tiếp theo.\n• Chọn \"Trong khi dùng ứng dụng\" thì việc ghi vẫn tiếp tục kể cả khi đóng ứng dụng.\n• Nếu không muốn lấy vị trí khi không mở ứng dụng, hãy chọn \"Chỉ lần này\" (đóng ứng dụng thì việc ghi sẽ dừng).';

  @override
  String get locationPermBodyIos =>
      'Trong thời gian bạn cho phép truy cập vị trí, ứng dụng sẽ lấy vị trí ở chế độ nền, kể cả khi đã đóng ứng dụng.\n\nVị trí được dùng để tạo bản ghi nơi bạn dừng chân và di chuyển (lịch sử hoạt động), và được lưu trên thiết bị. Lịch sử hoạt động có thể dùng làm tư liệu khi nhờ AI viết nhật ký.\n\nLịch sử hoạt động chỉ được gửi cho dịch vụ AI khi bạn chọn nó làm tư liệu và nhờ AI viết nhật ký. Nếu không chọn thì sẽ không gửi.\n\nKhi đang ghi, phía trên màn hình sẽ có dấu hiệu cho biết vị trí đang được sử dụng. Muốn dừng ghi, hãy đổi quyền truy cập vị trí của ứng dụng này thành không cho phép trong Cài đặt của thiết bị.\n\nHãy cho phép truy cập vị trí ở hộp xác nhận hiện ra tiếp theo.\n• Chọn \"Cho phép khi dùng ứng dụng\" thì việc ghi vẫn tiếp tục kể cả khi đóng ứng dụng.\n• Sau đó, có thể sẽ hiện câu hỏi có đổi sang \"Luôn cho phép\" hay không. Với \"Luôn cho phép\", việc ghi vẫn tiếp tục kể cả sau khi thoát hẳn ứng dụng.\n• Nếu không muốn lấy vị trí khi không mở ứng dụng, hãy chọn \"Cho phép một lần\" (đóng ứng dụng thì việc ghi sẽ dừng).';

  @override
  String get permAgreeContinue => 'Đồng ý và tiếp tục';

  @override
  String get recordStartTitle => 'Ghi lịch sử hoạt động?';

  @override
  String get recordStartBody =>
      'Khi bật, bản ghi nơi bạn dừng chân và di chuyển (lịch sử hoạt động) sẽ được lưu trên thiết bị. Việc ghi vẫn tiếp tục khi đóng ứng dụng (nếu bạn chọn \"Trong khi dùng ứng dụng\" khi cấp quyền).\n\nKhi đang ghi, thông báo sẽ hiện \"Đang ghi vị trí\". Bạn có thể tắt bất cứ lúc nào bằng \"Ghi lịch sử hoạt động\" trong Cài đặt.\n\nNếu chọn \"Để sau\", sẽ không ghi gì. Bạn có thể bật bất cứ lúc nào trong Cài đặt.';

  @override
  String get recordTurnOn => 'Bật ghi';

  @override
  String get notifRecording => 'Đang ghi vị trí';

  @override
  String placeFloor(String floors) {
    return 'Tầng $floors';
  }

  @override
  String placeBasement(String floors) {
    return 'Tầng hầm $floors';
  }

  @override
  String get placeCatStation => 'Ga';

  @override
  String get placeCatCafe => 'Quán cà phê';

  @override
  String get placeCatRestaurant => 'Nhà hàng';

  @override
  String get placeCatFastFood => 'Đồ ăn nhanh';

  @override
  String get placeCatBar => 'Quán bar';

  @override
  String get placeCatPub => 'Quán nhậu';

  @override
  String get placeCatConvenience => 'Cửa hàng tiện lợi';

  @override
  String get placeCatSupermarket => 'Siêu thị';

  @override
  String get placeCatDepartmentStore => 'Trung tâm thương mại';

  @override
  String get placeCatMall => 'Trung tâm mua sắm';

  @override
  String get placeCatBakery => 'Tiệm bánh';

  @override
  String get placeCatBooks => 'Hiệu sách';

  @override
  String get placeCatClothes => 'Cửa hàng quần áo';

  @override
  String get placeCatHairdresser => 'Tiệm làm tóc';

  @override
  String get placeCatChemist => 'Cửa hàng mỹ phẩm và thuốc';

  @override
  String get placeCatPharmacy => 'Nhà thuốc';

  @override
  String get placeCatHospital => 'Bệnh viện';

  @override
  String get placeCatClinic => 'Phòng khám';

  @override
  String get placeCatDentist => 'Nha khoa';

  @override
  String get placeCatSchool => 'Trường học';

  @override
  String get placeCatUniversity => 'Trường đại học';

  @override
  String get placeCatLibrary => 'Thư viện';

  @override
  String get placeCatBank => 'Ngân hàng';

  @override
  String get placeCatPostOffice => 'Bưu điện';

  @override
  String get placeCatCinema => 'Rạp chiếu phim';

  @override
  String get placeCatWorship => 'Nơi thờ tự';

  @override
  String get placeCatFuel => 'Cây xăng';

  @override
  String get placeCatHotel => 'Khách sạn';

  @override
  String get placeCatMuseum => 'Bảo tàng';

  @override
  String get placeCatAttraction => 'Điểm tham quan';

  @override
  String get placeCatPark => 'Công viên';

  @override
  String get placeCatGym => 'Phòng gym';

  @override
  String get placeCatSports => 'Trung tâm thể thao';

  @override
  String get placeCatShop => 'Cửa hàng';

  @override
  String get placeCatOffice => 'Văn phòng';

  @override
  String get mapWidgetAskTitle => 'Hiện nút trên màn hình chính?';

  @override
  String get mapWidgetAskBody =>
      'Bạn có thể hiện nút bật/tắt ghi hoạt động trên màn hình chính.\nKhi hiện, bạn có thể chuyển ngay.\n\nBạn cũng có thể thêm sau trong Cài đặt.';

  @override
  String get mapDontShow => 'Không hiện';

  @override
  String get mapTutorialBody =>
      'Bản đồ hiện vị trí hiện tại và quãng đường bạn đi trong ngày đã chọn.\n* Cần cho phép truy cập vị trí để ghi lịch sử hoạt động.';

  @override
  String get mapTimeline => 'Dòng thời gian';

  @override
  String get mapTimelineTutorialBody =>
      'Các lần dừng chân và di chuyển trong ngày được liệt kê ở đây.\nLịch sử hoạt động không phải lúc nào cũng chính xác, nên bạn có thể sửa tên địa điểm và phương tiện bằng nút bút chì.\nThông tin dòng thời gian này có thể dùng khi nhờ AI viết nhật ký.';

  @override
  String mapStayNumber(int number) {
    return 'Lần dừng chân thứ $number';
  }

  @override
  String get mapNoHistory => 'Không có lịch sử hoạt động ngày này';

  @override
  String get mapDeleteStayTitle => 'Xóa lần dừng chân này?';

  @override
  String get mapDeleteMoveTitle => 'Xóa lần di chuyển này?';

  @override
  String get mapDeleteMessage =>
      'Dữ liệu vị trí của khoảng thời gian đó cũng sẽ bị xóa khỏi thiết bị. Không thể hoàn tác.';

  @override
  String get mapEditTransport => 'Sửa phương tiện';

  @override
  String get mapEditPlace => 'Sửa địa điểm';

  @override
  String get mapPlacesLoading =>
      'Đang lấy các địa điểm bạn đã ghé. Vui lòng đợi.';

  @override
  String get mapChoosePlace => 'Chọn địa điểm đã ghé';

  @override
  String get mapNotInList => 'Không có trong danh sách';

  @override
  String mapKeepName(String name) {
    return 'Giữ \"$name\"';
  }

  @override
  String get mapEnterManually => 'Tự nhập';

  @override
  String get mapResetAuto => 'Trở về tự động';

  @override
  String get mapOsmCredit => 'Dữ liệu địa điểm: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Kết nối thất bại';

  @override
  String get mapPlacesFailedBody =>
      'Không lấy được các địa điểm đã ghé.\nHãy thử lại khi có kết nối mạng.';

  @override
  String get mapRetry => 'Thử lại';

  @override
  String get mapRegisterTitle => 'Đăng ký địa điểm này?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'Nếu đăng ký, tên đã lưu sẽ đổi thành \"$name\".\nNếu không, chỉ lần dừng chân này là \"$name\".';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'Từ nay, mỗi khi bạn đến nơi này sẽ hiện \"$name\".\nNếu không, chỉ lần dừng chân này là \"$name\" và lần sau sẽ tìm lại địa điểm.';
  }

  @override
  String get commonNo => 'Không';

  @override
  String get commonYes => 'Có';

  @override
  String get mapChooseTransport => 'Chọn phương tiện';

  @override
  String get mapWriteOwnText => 'Tự viết mô tả';

  @override
  String get mapTransportExample => 'VD: Đi xe của anh A';

  @override
  String get mapResetEstimate => 'Trở về ước đoán tự động';

  @override
  String get mapEditMoveText => 'Sửa mô tả di chuyển';

  @override
  String get mapEditPlaceName => 'Sửa tên địa điểm';

  @override
  String get mapPlaceExample => 'VD: Nhà, quán cà phê A';

  @override
  String get mapPreviousDay => 'Ngày trước';

  @override
  String get mapNextDay => 'Ngày sau';

  @override
  String get mapPlacesFetching => 'Đang lấy các địa điểm đã ghé…';

  @override
  String get mapSomePlacesFailed => 'Không lấy được một số địa điểm đã ghé';

  @override
  String get xRecallNotifTitle => 'Bài đăng (tweet) cũ của bạn';

  @override
  String get xRecallNotifBody =>
      'Ngày xưa bạn từng đăng (tweet) như thế này. Nhấn để xem nhé.';

  @override
  String get xRecallChannel => 'Bài đăng (tweet) cũ';

  @override
  String get xFilterYear => 'Năm';

  @override
  String get xFilterMonth => 'Tháng';

  @override
  String get xFilterDay => 'Ngày';

  @override
  String get xFilterAll => 'Tất cả';

  @override
  String xDayNumber(int day) {
    return 'Ngày $day';
  }

  @override
  String get xSearchHint => 'Tìm bài đăng';

  @override
  String get xGuide1Title => 'Yêu cầu kho lưu trữ trên X';

  @override
  String get xGuide1Body =>
      'Trên X, mở \"Cài đặt và quyền riêng tư\" → \"Tài khoản của bạn\" → \"Tải xuống kho lưu trữ dữ liệu\".\nXác minh danh tính rồi yêu cầu kho lưu trữ.';

  @override
  String get xGuide2Title => 'Chờ đến khi sẵn sàng';

  @override
  String get xGuide2Body =>
      'Việc chuẩn bị kho lưu trữ có thể mất một ngày trở lên.\nKhi sẵn sàng, X sẽ gửi thông báo hoặc email.';

  @override
  String get xGuide3Title => 'Tải kho lưu trữ về';

  @override
  String get xGuide3Body =>
      'Tải kho lưu trữ (tệp ZIP) từ cùng màn hình.\nNếu có nhiều bài đăng, tệp có thể rất lớn. Hãy chú ý dung lượng mạng và bộ nhớ trống.';

  @override
  String get xGuide4Title => 'Chỉ lấy tweets.js ra khỏi tệp ZIP';

  @override
  String get xGuide4Body =>
      'Mở tệp ZIP đã tải bằng ứng dụng Tệp của thiết bị, rồi chỉ lấy \"tweets.js\" trong thư mục \"data\".\nCác tệp khác không dùng đến. Giải nén toàn bộ có thể mất nhiều thời gian, nên chỉ lấy \"tweets.js\".';

  @override
  String get xGuide5Title => 'Chọn tweets.js trong ứng dụng này';

  @override
  String get xGuide5Body =>
      'Ở màn hình \"Nhập kho lưu trữ X\", nhấn \"Chọn tweets.js\" rồi chọn tệp \"tweets.js\" đã lấy ra.';

  @override
  String get xGuide6Title => 'Chọn năm cần nhập';

  @override
  String get xGuide6Body =>
      'Số bài đăng tìm thấy sẽ hiện theo từng năm.\nChọn năm cần nhập rồi nhấn \"Nhập\".\nNhập lại cùng một bài đăng sẽ không bị trùng.';

  @override
  String get xGuideTitle => 'Cách nhập kho lưu trữ';

  @override
  String get xGuideIntro =>
      'Trên X, bạn có thể tải về tệp (kho lưu trữ) chứa các bài đăng cũ.\nNhập vào ứng dụng này để dùng bài đăng cũ làm tư liệu nhật ký.';

  @override
  String get xGuideNote => 'Tên màn hình và các bước của X có thể thay đổi.';

  @override
  String get xImportTutorialBody =>
      'Nhập tệp chứa các bài đăng (tweet) cũ tải từ X vào ứng dụng này.\n\nBài đăng đã nhập có thể dùng làm tư liệu nhật ký và thông báo hằng ngày.';

  @override
  String get xImportTutorialHelp =>
      'Bạn có thể xem cách nhập kho lưu trữ bất cứ lúc nào từ \"?\" ở góc trên bên phải.';

  @override
  String get xNoPostsFound => 'Không tìm thấy bài đăng. Hãy chọn tweets.js.';

  @override
  String get xBadFormat =>
      'Đây không phải tệp tweets.js. Hãy kiểm tra lại tệp.';

  @override
  String xReadFailed(String error) {
    return 'Không đọc được tệp: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return 'Đã nhập $added bài (bỏ qua vì đã nhập: $skipped)\nBạn có thể chọn khoảng thời gian nhật ký từ $date';
  }

  @override
  String xImportFailed(String error) {
    return 'Không thể nhập: $error';
  }

  @override
  String get xChooseIn => 'Hãy chọn trong kho lưu trữ tải từ X tệp ';

  @override
  String get xChooseAfter => '.';

  @override
  String get xChooseFile => 'Chọn tweets.js';

  @override
  String get xSeeHowTo => 'Xem cách nhập';

  @override
  String get xLoadingLarge => 'Đang tải… (tệp lớn sẽ mất thời gian)';

  @override
  String xFoundPosts(int count) {
    return 'Tìm thấy $count bài đăng. Hãy chọn năm cần nhập.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return 'Nhập $count bài';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'Xóa bài đăng này?';

  @override
  String get xDeletePostBody =>
      'Chỉ bản đã nhập vào ứng dụng bị xóa. Bài đăng trên X vẫn còn.';

  @override
  String get xPost => 'Bài đăng';

  @override
  String get xNoText => '(Không có nội dung)';

  @override
  String get xPhotoCandidates =>
      'Ảnh là các ứng viên tìm theo ngày giờ của bài đăng. Nếu sai, bạn có thể chọn lại.';

  @override
  String get xPhotosChosen => 'Đây là ảnh bạn đã chọn.';

  @override
  String get xResetPhotos => 'Trở về gợi ý tự động';

  @override
  String get xReply => 'Trả lời';

  @override
  String xReplyTo(String name) {
    return 'Trả lời @$name';
  }

  @override
  String get xRetweet => 'Đăng lại';

  @override
  String get xQuote => 'Trích dẫn';

  @override
  String xImages(int count) {
    return '$count ảnh';
  }

  @override
  String get xHasVideo => 'Có video';

  @override
  String get xDeleteAllTitle => 'Xóa tất cả bài đăng đã nhập?';

  @override
  String get xDeleteAllBody =>
      'Chỉ các bản đã nhập vào ứng dụng bị xóa. Bài đăng trên X và tệp lưu trữ vẫn còn.';

  @override
  String get xDeleteAllConfirm => 'Xóa';

  @override
  String get xDeleteAll => 'Xóa tất cả';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'Chưa có bài đăng đã nhập';

  @override
  String get xNoMatch => 'Không có bài đăng phù hợp';

  @override
  String get xRecallEmpty =>
      'Không có bài đăng (tweet) nào để hiển thị\nHãy nhập từ \"Nhập kho lưu trữ X\" trong Cài đặt';

  @override
  String get xRecallNoSameDay =>
      'Không tìm thấy bài đăng (tweet) nào cùng ngày tháng này';

  @override
  String get xYearsAgoUnit => 'năm';

  @override
  String xYearsAgoToday(int years) {
    return 'Hôm nay $years năm trước';
  }

  @override
  String get xRecallMore => 'Còn có những bài đăng như thế này';

  @override
  String get xRecallRandom => 'Được chọn ngẫu nhiên từ các bài đăng cũ';

  @override
  String get xRecallSettingsIntro =>
      'Mỗi ngày thông báo các bài đăng (tweet) đã nhập từ kho lưu trữ X.\nNhấn thông báo để xem bài đăng ngày này 1 năm trước, 2 năm trước… và vài bài ngẫu nhiên.';

  @override
  String get xRecallNotImported =>
      'Chưa dùng được thông báo vì bạn chưa nhập kho lưu trữ X.\nSau khi nhập, bạn có thể bật thông báo hằng ngày.';

  @override
  String get xNotifyDaily => 'Thông báo hằng ngày';

  @override
  String get xNeedImport => 'Dùng được sau khi nhập kho lưu trữ X';

  @override
  String get xNotifyTime => 'Giờ thông báo';

  @override
  String get xNotifNotReady =>
      'Thông báo chưa sẵn sàng. Hãy mở lại ứng dụng rồi thử lại.';

  @override
  String get xNotifDenied =>
      'Chưa cho phép thông báo. Hãy cho phép trong cài đặt thiết bị.';

  @override
  String get xNotifFailed => 'Không thể cài đặt thông báo. Vui lòng thử lại.';

  @override
  String get dcDiaryDate => 'Ngày nhật ký';

  @override
  String get dcDiaryDateBody => 'Chọn ngày của nhật ký.';

  @override
  String get dcPeriod => 'Khoảng thời gian';

  @override
  String get dcPeriodBody =>
      'Chọn khoảng thời gian các sự việc sẽ được viết thành nhật ký.';

  @override
  String get dcModelTitle => 'AI sử dụng';

  @override
  String get dcModelBody =>
      'Chọn AI viết nhật ký.\nNhấn \"Xem khác biệt\" để xem chi tiết.';

  @override
  String get dcUsageTitle => 'Mức dùng token';

  @override
  String get dcUsageBody =>
      'Hiển thị mức dùng tháng này và giới hạn.\nKhi hết hạn mức miễn phí hằng tháng, xem cách tiếp tục dùng ở \"Điểm & trò chơi\" trong Cài đặt.';

  @override
  String get dcPhotos => 'Ảnh';

  @override
  String get dcPhotosBody =>
      'Chọn ảnh để đưa cho AI. AI sẽ viết nhật ký dựa trên các ảnh này.\nẢnh đã chọn sẽ được gửi đến dịch vụ AI.\nĐừng chọn ảnh có thông tin cá nhân như địa chỉ hay giấy tờ.\nXem Chính sách quyền riêng tư để biết chi tiết.';

  @override
  String get dcSourcesTitle => 'Bài đăng X, ghi chú và lịch sử hoạt động';

  @override
  String get dcSourcesBody =>
      'Chọn dữ liệu đưa cho AI khi viết nhật ký.\nNhững gì bạn chọn sẽ được gửi đến dịch vụ AI.\nLịch sử hoạt động có thông tin vị trí như nhà bạn.\nĐừng chọn nội dung có thông tin cá nhân.';

  @override
  String get dcStyle => 'Cách viết';

  @override
  String get dcStyleBody =>
      'Chọn cách AI viết nhật ký.\nNgoài kiểu blog hay gạch đầu dòng, bạn cũng có thể tự chỉ định.';

  @override
  String get dcLengthTitle => 'Độ dài ước chừng';

  @override
  String get dcLengthBody =>
      'Bạn có thể đặt độ dài ước chừng. Cũng có thể để trống.';

  @override
  String get dcNoteTitle => 'Điều muốn nói thêm với AI';

  @override
  String get dcNoteBody =>
      'Bạn có thể nói thêm với AI về ngày hôm đó hoặc cách viết mong muốn.';

  @override
  String get dcGenerateTitle => 'Nhờ AI viết';

  @override
  String get dcGenerateBody =>
      'AI bắt đầu viết nhật ký.\nNếu số token ước tính vượt quá số token còn lại thì không thể viết.';

  @override
  String dcWriteWith(String model) {
    return 'Viết bằng $model';
  }

  @override
  String get dcWhichDay => 'Nhật ký ngày nào?';

  @override
  String get dcMaterials => 'Tư liệu nhật ký';

  @override
  String get dcMaterialsNote => 'Chỉ dùng tư liệu có thể dùng';

  @override
  String get dcNoPosts => 'Không có bài đăng ngày này';

  @override
  String get dcMemos => 'Ghi chú';

  @override
  String get dcNoMemos => 'Không có ghi chú ngày này';

  @override
  String dcAddressCount(int count) {
    return 'Gửi cả địa chỉ: $count';
  }

  @override
  String get dcCustomLabel => 'Bạn muốn viết thế nào';

  @override
  String get dcCustomHint =>
      'VD: Tập trung vào món đã ăn, giọng lịch sự, khoảng 120 từ';

  @override
  String dcNoteLabel(String model) {
    return 'Điều muốn nói thêm với $model';
  }

  @override
  String get dcNoteHint => 'VD: Tập trung vào niềm vui. Thêm mục lục';

  @override
  String dcGenerateWith(String model) {
    return 'Nhờ $model viết nhật ký';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'Token ước tính: khoảng $estimate (còn $remaining)';
  }

  @override
  String get commonLoading => 'Đang tải…';

  @override
  String dcSelectedOf(int total, int selected) {
    return 'Đã chọn $selected/$total';
  }

  @override
  String get dcWriteSelfTitle => 'Tự viết nhật ký';

  @override
  String get dcWriteSelfBody =>
      'Chọn ngày, viết tiêu đề và nội dung, thêm ảnh rồi lưu.';

  @override
  String get dcAiTitle => 'Nhờ AI viết nhật ký';

  @override
  String get dcAiBody =>
      'Mở màn hình nhờ AI viết nhật ký. Chọn lịch sử hoạt động, ảnh, bài đăng X, ghi chú… và AI sẽ viết.';

  @override
  String get dcReviewTitle => 'Tạo bài nhìn lại';

  @override
  String get dcReviewBody =>
      'Mở màn hình tạo bài nhìn lại. Tạo từ nhiều nhật ký đã viết, theo kiểu blog hoặc danh sách sự việc.';

  @override
  String get dcCreateTitle => 'Tạo nhật ký';

  @override
  String get dcTitleHint => 'Hôm nay trong vài chữ';

  @override
  String get dcBodyHint => 'Tự do viết về chuyện hôm nay và cảm xúc của bạn';

  @override
  String get dcSaved => 'Đã lưu nhật ký';

  @override
  String get dcAiHelp => 'Nhờ AI giúp';

  @override
  String get styleDiary => 'Nhật ký';

  @override
  String get styleDiaryDesc =>
      'Viết các sự việc trong ngày thành một bài nhật ký';

  @override
  String get styleBlog => 'Kiểu blog';

  @override
  String get styleBlogDesc =>
      'Viết như bài đọc, có đề mục (hợp với chuyến đi hoặc nhiều ngày)';

  @override
  String get styleRecord => 'Ghi theo thời gian';

  @override
  String get styleRecordDesc => 'Liệt kê các sự việc theo thứ tự thời gian';

  @override
  String get styleBullets => 'Gạch đầu dòng';

  @override
  String get styleBulletsDesc => 'Liệt kê sự việc bằng gạch đầu dòng';

  @override
  String get styleCustom => 'Tự chỉ định';

  @override
  String get styleCustomDesc => 'Tự viết cách bạn muốn';

  @override
  String get summaryChronicle => 'Nối các nhật ký';

  @override
  String get summaryChronicleDesc =>
      'Nối các nhật ký theo ngày, giữ nguyên, không dùng AI (không tốn token)';

  @override
  String get summaryList => 'Danh sách sự việc';

  @override
  String get summaryListDesc => 'Liệt kê sự việc từng ngày bằng gạch đầu dòng';

  @override
  String get summaryBrief => 'Bài đọc (kiểu blog ngắn)';

  @override
  String get summaryBriefDesc =>
      'Kiểu blog ngắn gọn, viết các sự việc đáng nhớ kèm ngày';

  @override
  String get summaryReading => 'Bài đọc (kiểu blog)';

  @override
  String get summaryReadingDesc =>
      'Chia chương theo chủ đề, viết chi tiết như blog, không lược bỏ';

  @override
  String get lengthLabel => 'Độ dài ước chừng theo số từ (không bắt buộc)';

  @override
  String lengthHint(int example) {
    return 'VD: $example';
  }

  @override
  String get lengthHelper =>
      'Chỉ là ước chừng. Kết quả có thể không đúng chính xác.';

  @override
  String photosSelected(int count) {
    return 'Đã chọn $count';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days ngày)';
  }

  @override
  String get sdDiaries => 'Nhật ký dùng để nhìn lại';

  @override
  String get sdDiariesBody =>
      'Chọn các nhật ký đã viết để nhìn lại.\nCần ít nhất 2 bài. Có thể chọn cả tháng hoặc cả năm.\nNội dung nhật ký đã chọn sẽ được gửi đến dịch vụ AI (\"Nối các nhật ký\" không dùng AI nên không gửi).';

  @override
  String get sdModelBody =>
      'Chọn AI viết bài nhìn lại.\nNhấn \"Xem khác biệt\" để xem chi tiết.';

  @override
  String get sdStyleBody =>
      'Chọn cách viết bài nhìn lại.\nNgoài kiểu blog hay gạch đầu dòng, bạn cũng có thể tự chỉ định.\n\"Nối các nhật ký\" nối mà không dùng AI nên không tốn token.';

  @override
  String get sdConsult => 'Hỏi ý kiến về bố cục';

  @override
  String get sdConsultBody =>
      'Hỏi AI cách viết nào hợp với các nhật ký đã chọn.';

  @override
  String get sdLengthBody =>
      'Bạn có thể đặt độ dài ước chừng cho bài nhìn lại. Cũng có thể để trống.';

  @override
  String get sdNoteBody =>
      'Bạn có thể nói thêm với AI muốn bài nhìn lại thế nào hoặc cách viết mong muốn.';

  @override
  String get sdGenerateBody =>
      'AI bắt đầu viết bài nhìn lại.\nNếu số token ước tính vượt quá số token còn lại thì không thể viết.';

  @override
  String get sdTitle => 'Tạo bài nhìn lại';

  @override
  String get sdChosen => 'Nhật ký đã chọn';

  @override
  String get sdNoDiaries => 'Chưa có nhật ký nào';

  @override
  String get sdCustomHint =>
      'VD: Chỉ tập trung vào công việc, giọng lịch sự, khoảng 300 từ';

  @override
  String sdConsultWith(String model) {
    return 'Hỏi $model về bố cục';
  }

  @override
  String get sdNoteHint => 'VD: Thể hiện sự thay đổi trong năm. Thêm mục lục';

  @override
  String sdGenerateWith(String model) {
    return 'Nhờ $model viết bài nhìn lại';
  }

  @override
  String sdMinCount(int count) {
    return 'Hãy chọn ít nhất $count nhật ký';
  }

  @override
  String get sdNeedCustom => 'Khi chọn \"Tự chỉ định\", hãy viết cách bạn muốn';

  @override
  String get sdNoTokens => 'Không dùng AI nên không tốn token';

  @override
  String get rsBackTitle => 'Bạn có chắc muốn quay lại?';

  @override
  String get rsBackMessage =>
      'Chưa lưu nên nhật ký do AI viết sẽ mất.\nToken đã dùng sẽ không được hoàn lại.';

  @override
  String get rsStay => 'Ở lại';

  @override
  String get rsCheckAi => 'Kiểm tra nhật ký AI';

  @override
  String get rsCheck => 'Kiểm tra nhật ký';

  @override
  String get rsCopy => 'Sao chép';

  @override
  String get rsSave => 'Lưu nội dung này';

  @override
  String get rsCopied => 'Đã sao chép tiêu đề và nội dung';

  @override
  String get rsBackToInput => 'Quay lại màn hình nhập';

  @override
  String get rsAiNote => 'Nội dung do AI viết. Sửa nếu cần rồi lưu.';

  @override
  String get rsJoinNote =>
      'Các nhật ký đã chọn được nối theo ngày. Sửa nếu cần rồi lưu.';

  @override
  String rsCharCount(int count) {
    return '$count ký tự';
  }

  @override
  String rsWordCount(int count) {
    return '$count từ';
  }

  @override
  String csTitle(String model) {
    return 'Hỏi $model về bố cục';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'Tháng này: $used / $limit token (còn $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'Lần hỏi này khoảng $tokens token';
  }

  @override
  String csThisMessage(String tokens) {
    return 'Lượt này khoảng $tokens token';
  }

  @override
  String get csProposal => 'Cách viết đề xuất';

  @override
  String get csUseThis => 'Dùng cách viết này';

  @override
  String csThinking(String model) {
    return '$model đang suy nghĩ…';
  }

  @override
  String get csResend => 'Gửi lại';

  @override
  String get csLimitReached =>
      'Đã đạt giới hạn dùng AI tháng này nên không thể gửi';

  @override
  String csHint(String model) {
    return 'Nhắn cho $model (VD: Viết ngắn hơn)';
  }

  @override
  String get gfAdTitle => 'Xem quảng cáo?';

  @override
  String get gfAdBody =>
      'Để AI viết nhật ký, bạn cần xem hết quảng cáo (video).';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'Nếu tốn hơn $tokens token, quảng cáo cũng có thể hiển thị sau khi bạn lưu nhật ký.';
  }

  @override
  String get gfWatchAd => 'Xem quảng cáo';

  @override
  String get gfAdIncomplete => 'Xem hết quảng cáo để AI viết nhật ký';

  @override
  String gfRemaining(String tokens) {
    return ' (còn $tokens trong tháng)';
  }

  @override
  String get gfConsultTitle => 'Hỏi AI về bố cục?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'Nội dung các nhật ký đã chọn sẽ được gửi cho AI. Token ước tính: khoảng $estimate$remaining.\nKhi hỏi tiếp sẽ không gửi lại toàn văn nên tốn ít hơn, nhưng nếu giữa chừng hết token thì không gửi tiếp được.\nQuảng cáo có thể hiển thị trước khi bắt đầu trao đổi.';
  }

  @override
  String get gfConsult => 'Hỏi';

  @override
  String get tsTitle => 'Không đủ token';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'Nhật ký này dự kiến cần khoảng $estimated token (ước tính). Tháng này bạn còn $remaining.\n\nGiảm số ảnh hoặc rút ngắn khoảng thời gian sẽ giảm lượng cần. Mỗi ảnh khoảng $photo token.\n\nHạn mức miễn phí hằng tháng sẽ đặt lại vào ngày 1 tháng sau. Hãy chờ đến lúc đó, hoặc tích điểm trong trò chơi rồi đổi thành token.';
  }

  @override
  String get gpWriting => 'Đang viết nhật ký…';

  @override
  String get gpProcessing => 'Đang xử lý…';

  @override
  String get gpBusy => 'AI đang bận nên có thể mất thời gian. Vui lòng chờ.';

  @override
  String get gpGauge =>
      'Thanh tiến trình chỉ là ước tính. Nhiều ảnh hoặc nhiều bài sẽ lâu hơn.';

  @override
  String get joinDiary => 'Nhật ký';

  @override
  String joinMonth(String month) {
    return 'Nhật ký $month';
  }

  @override
  String joinRange(String start, String end) {
    return 'Nhật ký $start – $end';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count nhật ký. Danh sách tiêu đề:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'Nhật ký ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'Ghi chú ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'Bài đăng X ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'Lịch sử hoạt động ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'Bỏ chọn mục đang hiện';

  @override
  String get selSelectShown => 'Chọn mục đang hiện';

  @override
  String get selDeselectAll => 'Bỏ chọn tất cả';

  @override
  String get selSelectAll => 'Chọn tất cả';

  @override
  String selTooLong(String chars, String limit) {
    return 'Nhật ký đã chọn quá dài ($chars/$limit ký tự). Hãy chọn ít hơn.';
  }

  @override
  String selConfirmCount(int count) {
    return 'Xong ($count)';
  }

  @override
  String get selNoTitle => '(Không có tiêu đề)';

  @override
  String get selPhotosLoadFailed =>
      'Không thể tải ảnh. Hãy cho phép truy cập ảnh.';

  @override
  String selPhotosTitle(int count) {
    return 'Chọn ảnh ($count)';
  }

  @override
  String get selNoPhotos => 'Không có ảnh';

  @override
  String get selNoPhotosPeriod =>
      'Không có ảnh chụp trong khoảng thời gian này';

  @override
  String get selSendAddress => 'Gửi cả địa chỉ';

  @override
  String selSendContent(String address) {
    return 'Sẽ gửi: $address';
  }

  @override
  String get selNoSendFacility => 'Không gửi (chỉ gửi tên địa điểm)';

  @override
  String get selNoSendPlace => 'Không gửi (AI sẽ không biết địa điểm)';

  @override
  String get selAddressHelp =>
      'Chỉ bật \"Gửi cả địa chỉ\" (hiện sau khi chọn) cho những lần dừng chân cần địa chỉ.\nKhi đi du lịch, gửi địa chỉ giúp AI viết nhật ký chi tiết hơn.\nĐừng gửi địa chỉ là thông tin cá nhân như nhà, nơi làm việc hay trường học.';

  @override
  String get selSendAllAddresses =>
      'Gửi địa chỉ của tất cả lần dừng chân đang hiện';

  @override
  String get selDeselectDay => 'Bỏ chọn ngày này';

  @override
  String get selSelectDay => 'Chọn cả ngày này';

  @override
  String get selDeselectMonth => 'Bỏ chọn tháng này';

  @override
  String get selSelectMonth => 'Chọn cả tháng này';

  @override
  String get photoLoadFailed => 'Không thể tải ảnh';

  @override
  String get errLimitReached => 'Đã đạt giới hạn dùng AI tháng này';

  @override
  String get errTimeoutGenerate =>
      'Mất quá nhiều thời gian nên không thể tạo. Hãy giảm độ dài hoặc đợi một chút rồi thử lại.';

  @override
  String get errEmptyMaybeUsed =>
      'Câu trả lời của AI trống nên không thể tạo. Vui lòng thử lại (có thể đã tốn token).';

  @override
  String get errEmptyNotUsed =>
      'Câu trả lời của AI trống nên không thể tạo. Không tốn token. Vui lòng thử lại.';

  @override
  String get errBusy =>
      'AI có vẻ đang bận. Không tốn token. Hãy đợi một chút rồi thử lại.';

  @override
  String get errUpload => 'Tải ảnh lên thất bại';

  @override
  String get errGenerate => 'Tạo thất bại';

  @override
  String get errTimeoutSend =>
      'Mất quá nhiều thời gian nên không thể gửi. Hãy đợi một chút rồi thử lại.';

  @override
  String get errSend => 'Gửi thất bại';

  @override
  String get settingsNotificationSection => 'Thông báo';

  @override
  String get settingsNotificationAllow => 'Cho phép thông báo';

  @override
  String get settingsNotificationAllowSubtitle =>
      'Nhận thông báo về phản hồi cho yêu cầu của bạn và hơn thế nữa';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get aiConsentTitle => 'Xác nhận trước khi gửi cho AI';

  @override
  String get aiConsentBody =>
      'Để AI viết giúp bạn, các nội dung sau sẽ được gửi đến dịch vụ AI bên ngoài.\n\n■ Nội dung được gửi\n• Ảnh bạn chọn (hình ảnh và ngày giờ chụp; không gửi địa điểm chụp)\n• Ghi chú và bài đăng X bạn chọn\n• Lịch sử hoạt động bạn chọn (tên địa điểm, thời gian, di chuyển; cả địa chỉ nếu bạn chọn gửi)\n• Nhật ký dùng để nhìn lại hoặc tham khảo\n• Chỉ dẫn cho AI, như cách viết\n\n■ Nơi nhận\nNội dung được gửi qua máy chủ của nhà phát triển (Amazon Web Services) đến AI bạn chọn:\n• Gemini: Google\n• GPT: OpenAI\nVăn bản cũng được gửi đến dịch vụ Moderation của OpenAI để kiểm tra nội dung không phù hợp.\n\nNội dung đã gửi không được dùng để huấn luyện mô hình AI. Nội dung có thể được lưu trong một thời gian để phát hiện lạm dụng.\nNếu bạn không đồng ý, sẽ không có gì được gửi.';

  @override
  String aiConsentRecipient(String recipient) {
    return 'Lần này gửi đến: $recipient';
  }

  @override
  String get aiConsentAgree => 'Đồng ý và gửi';

  @override
  String get aiConsentAgreeAlways => 'Đồng ý và gửi (không hỏi lại)';

  @override
  String get aiConsentDecline => 'Không đồng ý';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'Nội dung bạn chọn sẽ được gửi đến $recipient';
  }

  @override
  String get settingsAiConfirm => 'Xác nhận trước khi gửi cho AI';

  @override
  String get settingsAiConfirmSubtitle =>
      'Mỗi lần đều xác nhận nội dung gửi và nơi nhận';

  @override
  String get ageBlockedTitle => 'Không thể sử dụng ứng dụng';

  @override
  String get ageBlockedBody =>
      'Ứng dụng này dành cho người từ 13 tuổi trở lên. Dựa trên thông tin độ tuổi của tài khoản, bạn không thể sử dụng ứng dụng. Cảm ơn bạn đã thông cảm.';
}
