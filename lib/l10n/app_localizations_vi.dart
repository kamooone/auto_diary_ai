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
}
