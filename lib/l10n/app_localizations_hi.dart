// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'आपकी यात्रा';

  @override
  String get languageQualityNoticeTitle => 'ध्यान दें';

  @override
  String get languageQualityNoticeBody =>
      'इस ऐप के डेवलपर जापानी हैं, इसलिए हम AI द्वारा हिन्दी में लिखे गए पाठ की गुणवत्ता की गारंटी नहीं दे सकते। आप सेटिंग्स में \"言語 / Language\" से भाषा बदल सकते हैं।';

  @override
  String get languageQualityNoticeOk => 'ठीक है';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonPreviousMonth => 'पिछला महीना';

  @override
  String get commonNextMonth => 'अगला महीना';

  @override
  String get commonPreviousYear => 'पिछला साल';

  @override
  String get commonNextYear => 'अगला साल';

  @override
  String get commonRecorded => 'रिकॉर्ड';

  @override
  String commonDayCount(int count) {
    return '$count दिन';
  }

  @override
  String get commonLoadFailed => 'लोड नहीं हो सका';

  @override
  String get tutorialBack => 'पीछे';

  @override
  String get tutorialNext => 'आगे';

  @override
  String get tutorialDone => 'पूरा हुआ';

  @override
  String get tutorialHelpIconTitle => 'इस्तेमाल का तरीका \"?\" पर देखें';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get homeTutorialWelcomeTitle => 'ऐप इंस्टॉल करने के लिए धन्यवाद';

  @override
  String get homeTutorialWelcomeBody =>
      'इस ऐप से आप अपनी गतिविधियों का रिकॉर्ड, फ़ोटो और नोट्स जैसी डायरी की सामग्री आसानी से जुटा सकते हैं, ताकि डायरी लिखना आसान हो जाए।\n\nअब हम हर सुविधा को एक-एक करके संक्षेप में समझाएँगे।';

  @override
  String get homeTutorialCreateTitle => 'बनाएँ बटन';

  @override
  String get homeTutorialCreateBody =>
      'डायरी टैब में यह डायरी बनाने की स्क्रीन खोलता है, और नोट टैब में नोट बनाने की स्क्रीन।';

  @override
  String get homeTutorialDiaryTabTitle => 'डायरी टैब';

  @override
  String get homeTutorialDiaryTabBody => 'आपकी लिखी डायरी यहाँ दिखती है।';

  @override
  String get homeTutorialMemoTabTitle => 'नोट टैब';

  @override
  String get homeTutorialMemoTabBody =>
      'मन में आई बातें आसानी से लिख लें। डायरी लिखते समय ये सामग्री भी बनती हैं।';

  @override
  String get homeCalendar => 'कैलेंडर';

  @override
  String get homeTutorialCalendarBody => 'अपनी डायरी कैलेंडर पर देखें।';

  @override
  String get homeActivityHistory => 'गतिविधि इतिहास';

  @override
  String get homeTutorialHistoryBody =>
      'मैप और टाइमलाइन पर अपनी गतिविधियों का रिकॉर्ड देखें।';

  @override
  String get homeMenu => 'मेनू';

  @override
  String get homeTutorialMenuBody =>
      'सेटिंग्स और संपर्क जैसी स्क्रीन खोलता है।';

  @override
  String get homeMap => 'मैप';

  @override
  String get homeTabDiary => 'डायरी';

  @override
  String get homeTabMemo => 'नोट';

  @override
  String get homeNoDiaries =>
      'अभी कोई डायरी नहीं है\nनीचे दाईं ओर के बटन से डायरी लिखें';

  @override
  String get homeNoDiariesThisMonth =>
      'इस महीने अभी कोई डायरी नहीं है\nनीचे दाईं ओर के बटन से डायरी लिखें';

  @override
  String get homeTrailMessage =>
      'आपका लिखा हर दिन\nधीरे-धीरे आपका सफ़र बनता जाता है';

  @override
  String homeMonthStart(String month) {
    return '$month की शुरुआत';
  }

  @override
  String get homeCreateDiary => 'डायरी बनाएँ';

  @override
  String get homeWriteDiary => 'डायरी लिखें';

  @override
  String get homeAddMemo => 'नोट जोड़ें';

  @override
  String get calendarTutorialBody =>
      'जिस दिन डायरी है, वहाँ उसका शीर्षक दिखता है।\nटैप करके उस दिन की डायरी देखें।\nएक दिन में कई हों तो \"+1\" जैसी संख्या दिखती है।';

  @override
  String get commonBack => 'वापस';

  @override
  String get calendarToday => 'आज';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return '$date की डायरी ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return '$count और';
  }

  @override
  String get commonEdit => 'संपादित करें';

  @override
  String get commonDelete => 'हटाएँ';

  @override
  String get diaryWrittenByAi => 'AI द्वारा लिखी डायरी';

  @override
  String get diaryWrittenByMe => 'खुद लिखी डायरी';

  @override
  String get diaryDeleteTitle => 'क्या यह डायरी हटानी है?';

  @override
  String get diaryDeleteMessage => 'हटाई गई डायरी वापस नहीं लाई जा सकती।';

  @override
  String get commonSaveFailed => 'सेव नहीं हो सका';

  @override
  String get diaryUpdated => 'डायरी अपडेट हो गई';

  @override
  String get diaryEditTitle => 'डायरी संपादित करें';

  @override
  String diaryOfDate(String date) {
    return '$date की डायरी';
  }

  @override
  String get diaryTitleLabel => 'शीर्षक';

  @override
  String get diaryBodyLabel => 'मुख्य पाठ';

  @override
  String get diarySaveChanges => 'बदलाव सेव करें';

  @override
  String get memoEditTitle => 'नोट बदलें';

  @override
  String get memoHint => 'आज की घटनाओं या भावनाओं के बारे में कुछ शब्द';

  @override
  String get memoDateTimeLabel => 'तारीख़ और समय';

  @override
  String get commonChange => 'बदलें';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get memoAdd => 'जोड़ें';

  @override
  String get memoEmpty => 'अभी कोई नोट नहीं है\nनीचे दाईं ओर के बटन से जोड़ें';

  @override
  String get memoSearchHint => 'नोट खोजें';

  @override
  String get memoNoMatch => 'मिलता-जुलता कोई नोट नहीं';

  @override
  String get memoEmptyThisMonth =>
      'इस महीने अभी कोई नोट नहीं है\nनीचे दाईं ओर के बटन से जोड़ें';

  @override
  String get memoDeleteTitle => 'क्या यह नोट हटाना है?';

  @override
  String get memoDeleteMessage => 'हटाया गया नोट वापस नहीं लाया जा सकता।';

  @override
  String get commonDeleteAction => 'हटाएँ';

  @override
  String get memoEditAction => 'बदलें';

  @override
  String get inquiryCategoryBug => 'गड़बड़ी';

  @override
  String get inquiryCategoryRequest => 'सुझाव';

  @override
  String get inquiryCategoryOther => 'अन्य';

  @override
  String get inquirySent => 'भेज दिया गया। धन्यवाद!';

  @override
  String get inquiryTooMany =>
      'भेजने की सीमा पूरी हो गई है। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get inquirySendFailed =>
      'भेजा नहीं जा सका। अपना कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get inquiryTitle => 'संपर्क करें';

  @override
  String get inquiryLoadFailed => 'संदेश लोड नहीं हो सके';

  @override
  String get inquiryIntro =>
      'गड़बड़ियों की रिपोर्ट और सुझाव भेजें।\n\nआपकी भेजी बातों से हम ऐप को बेहतर बनाते हैं।\nजवाब आने पर वह इसी स्क्रीन पर दिखेगा (ऐप हटाने पर संदेश नहीं देखे जा सकेंगे)।\nडेवलपर जापानी हैं, इसलिए जवाब आसान अंग्रेज़ी या जापानी में हो सकता है।';

  @override
  String get inquiryFromDeveloper => 'डेवलपर का जवाब';

  @override
  String get inquiryYou => 'आप';

  @override
  String get inquiryHint => 'अपना संदेश लिखें';

  @override
  String get inquirySend => 'भेजें';
}
