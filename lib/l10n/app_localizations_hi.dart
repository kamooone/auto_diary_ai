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

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsPointsGame => 'पॉइंट और गेम';

  @override
  String get settingsPointsGameSubtitle =>
      'गेम में जमा किए पॉइंट को टोकन से बदला जा सकता है';

  @override
  String get settingsXSection => 'X पोस्ट';

  @override
  String get settingsXPostList => 'X पोस्ट की सूची';

  @override
  String get settingsXPostListSubtitle =>
      'सेव की गई पोस्ट देखें, हटाएँ, बदलें या उनकी तारीख़-समय बदलें';

  @override
  String get settingsXImport => 'X आर्काइव इंपोर्ट करें';

  @override
  String get settingsXImportSubtitle =>
      'X से डाउनलोड किए आर्काइव से पुरानी पोस्ट इंपोर्ट करें';

  @override
  String get settingsXImported => 'इंपोर्ट की गई X पोस्ट';

  @override
  String get settingsXImportedSubtitle =>
      'इंपोर्ट की गई पुरानी पोस्ट देखें, हटाएँ, बदलें या उनकी तारीख़-समय बदलें';

  @override
  String get settingsXRecall => 'पुरानी पोस्ट (ट्वीट) की सूचनाएँ';

  @override
  String get settingsXRecallSubtitle =>
      'इंपोर्ट की गई पुरानी पोस्ट (ट्वीट) की रोज़ सूचना पाएँ';

  @override
  String get settingsLocationPermission => 'लोकेशन की अनुमति दें';

  @override
  String get settingsLocationPermissionSubtitle =>
      'गतिविधि इतिहास रिकॉर्ड करने के लिए ज़रूरी';

  @override
  String get settingsRecord => 'गतिविधि इतिहास रिकॉर्ड करें';

  @override
  String get settingsRecordSubtitle =>
      'चालू रहने तक ही लोकेशन और गतिविधि रिकॉर्ड होती है';

  @override
  String get settingsActivity =>
      'यात्रा का तरीका रिकॉर्ड करें (शारीरिक गतिविधि)';

  @override
  String get settingsActivitySubtitle =>
      'पैदल, साइकिल, वाहन आदि से यात्रा का तरीका रिकॉर्ड करता है';

  @override
  String get settingsWidget => 'होम स्क्रीन पर गतिविधि इतिहास का स्विच दिखाएँ';

  @override
  String get settingsWidgetShown => 'होम स्क्रीन पर दिख रहा है';

  @override
  String get settingsWidgetSubtitle =>
      'होम स्क्रीन से ही रिकॉर्डिंग चालू या बंद करें';

  @override
  String get settingsHide => 'छिपाएँ';

  @override
  String get settingsShow => 'दिखाएँ';

  @override
  String get settingsSupport => 'सहायता';

  @override
  String get settingsNewReply => 'नया जवाब आया है';

  @override
  String get settingsInquirySubtitle => 'गड़बड़ियों की रिपोर्ट और सुझाव भेजें';

  @override
  String get settingsPrivacySubtitle =>
      'हम कौन-सी जानकारी लेते हैं और उसका उपयोग कैसे करते हैं';

  @override
  String get settingsTutorialAgain => 'गाइड फिर से देखें';

  @override
  String get settingsTutorialAgainSubtitle =>
      'हर स्क्रीन की जानकारी फिर से दिखाता है';

  @override
  String settingsVersion(String version) {
    return 'वर्शन $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'गाइड फिर से\nदेखना है?';

  @override
  String get settingsTutorialConfirmMessage =>
      'होम पर लौटते ही गाइड शुरू होगी।\nदूसरी स्क्रीन की गाइड भी उन्हें खोलने पर फिर से दिखेगी।';

  @override
  String get settingsTutorialConfirmButton => 'देखें';

  @override
  String get settingsRecordFailed =>
      'रिकॉर्डिंग शुरू नहीं हो सकी। कृपया लोकेशन की अनुमति दें।';

  @override
  String get settingsAllowInDeviceSettings => 'डिवाइस की सेटिंग में अनुमति दें';

  @override
  String get settingsChangeInDeviceSettings => 'डिवाइस की सेटिंग में बदलें';

  @override
  String get settingsLocationAllowHelp =>
      'लोकेशन की अनुमति नहीं है, इसलिए रिकॉर्डिंग शुरू नहीं हो सकती। डिवाइस की सेटिंग में \"अनुमतियाँ\" → \"लोकेशन\" खोलें और \"सिर्फ़ ऐप इस्तेमाल करते समय अनुमति दें\" चुनें।\n\nयह चुनने पर ऐप बंद करने के बाद भी रिकॉर्डिंग जारी रहती है।';

  @override
  String get settingsLocationRevokeHelp =>
      'डिवाइस की सेटिंग में लोकेशन की अनुमति बंद करें: \"अनुमतियाँ\" → \"लोकेशन\" को \"अनुमति न दें\" पर रखें। बंद करने पर गतिविधि इतिहास रिकॉर्ड नहीं होगा।';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get settingsOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get settingsActivityAllowHelp =>
      'डिवाइस की सेटिंग में शारीरिक गतिविधि की अनुमति चालू करें: \"अनुमतियाँ\" → \"शारीरिक गतिविधि\" को \"अनुमति दें\" पर रखें।';

  @override
  String get settingsActivityRevokeHelp =>
      'डिवाइस की सेटिंग में शारीरिक गतिविधि की अनुमति बंद करें: \"अनुमतियाँ\" → \"शारीरिक गतिविधि\" को \"अनुमति न दें\" पर रखें। बंद होने पर भी गतिविधि इतिहास काम करता है; यात्रा का तरीका रफ़्तार से अनुमानित होगा।';

  @override
  String get settingsWidgetAddTitle => 'होम स्क्रीन से जोड़ें';

  @override
  String get settingsWidgetAddHelp =>
      'होम स्क्रीन पर किसी ख़ाली जगह को देर तक दबाएँ, फिर विजेट की सूची से इस ऐप का \"गतिविधि इतिहास\" बटन जोड़ें।';

  @override
  String get settingsWidgetRemoveTitle => 'होम स्क्रीन से हटाएँ';

  @override
  String get settingsWidgetRemoveHelp =>
      'होम स्क्रीन पर गतिविधि इतिहास के बटन को देर तक दबाएँ और \"हटाएँ\" चुनें।';

  @override
  String get planAiUsage => 'AI उपयोग';

  @override
  String get usageQuotaUsedUp =>
      'इस महीने की सीमा पूरी हो गई है। अगले महीने की शुरुआत में यह फिर मिलेगी।';

  @override
  String get usageQuotaPointsHint =>
      'गेम में पॉइंट जमा करें और पॉइंट वाले पेज पर उन्हें टोकन से बदलें, ताकि इस्तेमाल जारी रख सकें।';

  @override
  String get usageSeePoints => 'पॉइंट और टोकन देखें';

  @override
  String get usageNotLoaded => 'इस महीने का उपयोग नहीं मिल सका';

  @override
  String get usageThisMonth => 'इस महीने का AI उपयोग';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit टोकन';
  }

  @override
  String usageResetsOn(String date) {
    return '$date को रीसेट';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'पॉइंट से बदले गए टोकन: $count बाकी';
  }

  @override
  String get usageExchangedTokensNote =>
      '(हर महीने की मुफ़्त सीमा पूरी होने के बाद इस्तेमाल होते हैं)';

  @override
  String get aiGeminiFeature =>
      'तेज़ मॉडल, जो कम टोकन इस्तेमाल करता है। अगर यह कुछ देर के लिए उपलब्ध न हो, जैसे बहुत लोग इस्तेमाल कर रहे हों, तो ऐप थोड़ा रुककर अपने-आप फिर कोशिश करता है।';

  @override
  String get aiGeminiWriting =>
      'डायरी में लिखी घटनाओं के प्रति वफ़ादार रहता है और जो नहीं लिखा, उसे कम ही जोड़ता है। लंबी अवधि में बाद का हिस्सा मूल डायरी जैसा लग सकता है।';

  @override
  String get aiGeminiData =>
      'भेजी गई डायरी की सामग्री Google के मॉडल को ट्रेन करने में इस्तेमाल नहीं होती (दुरुपयोग की जाँच के लिए कुछ समय तक रखी जा सकती है)।';

  @override
  String get aiGptFeature =>
      'OpenAI का छोटा मॉडल। तारीख़ों या घटनाओं में कम गड़बड़ करता है, और Gemini से ज़्यादा टोकन इस्तेमाल करने की उम्मीद है।';

  @override
  String get aiGptWriting =>
      'सहज और जुड़ा हुआ लेख लिखता है। कभी-कभी डायरी में न लिखी कोई बात जोड़ सकता है, इसलिए सेव करने से पहले जाँच लें।';

  @override
  String get aiGptData =>
      'भेजी गई डायरी की सामग्री OpenAI के मॉडल को ट्रेन करने में इस्तेमाल नहीं होती (दुरुपयोग की जाँच के लिए 30 दिनों तक रखी जा सकती है)।';

  @override
  String aiModelWritesWith(String model) {
    return '$model से लिखता है';
  }

  @override
  String get aiDifferenceTitle => 'Gemini और GPT में अंतर';

  @override
  String get aiSeePrivacyPolicy => 'विवरण के लिए गोपनीयता नीति देखें';

  @override
  String get aiFeature => 'विशेषताएँ';

  @override
  String get aiWritingStyle => 'लिखा गया लेख';

  @override
  String get aiDataHandling => 'भेजी गई डायरी का क्या होता है';

  @override
  String get aiChooseAi => 'इस्तेमाल होने वाला AI';

  @override
  String get aiSeeDifference => 'अंतर देखें';

  @override
  String get aiBlockedGeneric =>
      'आपके चुने हुए में ऐसी सामग्री हो सकती है जो AI को नहीं भेजी जा सकती (जैसे गैरकानूनी या हिंसक काम का तरीका पूछना)। कृपया चुनी हुई सामग्री दोबारा देखें।';

  @override
  String aiBlockedIn(String sources) {
    return '$sources में ऐसी सामग्री हो सकती है जो AI को नहीं भेजी जा सकती (जैसे गैरकानूनी या हिंसक काम का तरीका पूछना)। कृपया सामग्री दोबारा देखें।';
  }

  @override
  String get aiBlockedJoin => ' और ';

  @override
  String get aiBlockedNote => '\"और कुछ जोड़ना हो\"';

  @override
  String get aiBlockedCustom => '\"लिखने के निर्देश\"';

  @override
  String get aiBlockedMemos => '\"नोट\"';

  @override
  String get aiBlockedPosts => 'चुनी गई \"X पोस्ट\"';

  @override
  String get aiBlockedTimeline => 'चुना गया \"गतिविधि इतिहास\"';

  @override
  String get aiBlockedDiaries => 'चुनी गई \"डायरी\" की सामग्री';

  @override
  String get aiBlockedMessage => 'भेजा गया \"संदेश\"';

  @override
  String get pointsTitle => 'पॉइंट और गेम';

  @override
  String get pointsTutorialBody =>
      'गेम खेलकर जमा किए पॉइंट को \"टोकन\" से बदला जा सकता है, जिनसे AI आपकी डायरी लिखता है।\n\nइस स्क्रीन पर आप ऐप को अपने अकाउंट से जोड़ सकते हैं।';

  @override
  String get pointsTutorialHelp =>
      'पॉइंट और टोकन की पूरी जानकारी ऊपर दाईं ओर \"?\" से कभी भी देखें।';

  @override
  String get pointsHowTo => 'पॉइंट और टोकन कैसे काम करते हैं';

  @override
  String get pointsPlayGames => 'गेम खेलकर पॉइंट जमा करें';

  @override
  String get pointsNeedAccount => 'पॉइंट जमा करने के लिए अकाउंट चाहिए।';

  @override
  String get pointsExchangeInfo =>
      'जमा पॉइंट को \"टोकन\" से बदला जा सकता है, जिनसे AI डायरी लिखता है।';

  @override
  String get pointsEarnByPlaying => 'गेम खेलने पर पॉइंट मिलते हैं।';

  @override
  String get pointsOpenFailed => 'पेज नहीं खुल सका';

  @override
  String get pointsLinked => 'अकाउंट से जुड़ा है';

  @override
  String get pointsBalanceNotLoaded => 'टोकन बैलेंस नहीं मिल सका';

  @override
  String pointsBalance(String count) {
    return 'टोकन बैलेंस: $count';
  }

  @override
  String get pointsExchange => 'पॉइंट बदलें';

  @override
  String get pointsUnlinkDevice => 'इस डिवाइस को अलग करें';

  @override
  String get pointsUnlinkTitle => 'क्या डिवाइस अलग करना है?';

  @override
  String get pointsUnlinkMessage =>
      'यह डिवाइस अब आपके अकाउंट के टोकन इस्तेमाल नहीं कर पाएगा। टोकन बैलेंस अकाउंट में ही रहेगा। पॉइंट वाले पेज की डिवाइस सूची से भी यह डिवाइस हट जाएगा।';

  @override
  String get pointsCancelAction => 'रद्द करें';

  @override
  String get pointsUnlinkConfirm => 'अलग करें';

  @override
  String get pointsLinkAccount => 'अकाउंट से जोड़ें';

  @override
  String get pointsCodeExpired =>
      'कोड की समय-सीमा खत्म हो गई। कृपया नया कोड बनाएँ।';

  @override
  String get pointsCodeFailed =>
      'कोड नहीं बन सका। अपना कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get pointsStep1 => 'नीचे के बटन से 6 अंकों का कोड बनाएँ';

  @override
  String get pointsStep2 =>
      'पॉइंट वाले पेज पर लॉग इन करें (अकाउंट न हो तो बनाएँ) और कोड डालें';

  @override
  String get pointsStep3 =>
      'पुष्टि वाली स्क्रीन पर देखें कि यह यही डिवाइस है, फिर जोड़ें';

  @override
  String get pointsGetCode => 'कोड बनाएँ';

  @override
  String get pointsOpenPage => 'पॉइंट वाला पेज खोलें';

  @override
  String get pointsEnterCode => 'पॉइंट वाले पेज पर लॉग इन करके यह कोड डालें।';

  @override
  String get pointsCopyCode => 'कोड कॉपी करें';

  @override
  String get pointsCodeValid => 'कोड 10 मिनट तक मान्य है। ';

  @override
  String get pointsCodeNote =>
      'जुड़ते ही यह स्क्रीन अपने-आप बदल जाएगी। जो कोड आपने खुद नहीं बनाया, उसे कभी न डालें।';

  @override
  String get pointsOpenAndLink => 'पॉइंट वाला पेज खोलकर जोड़ें';

  @override
  String pointsCodeSemantics(String digits) {
    return 'कोड $digits';
  }

  @override
  String get guideStep1Title => 'पॉइंट वाले पेज पर अकाउंट बनाएँ';

  @override
  String get guideStep1Body =>
      '\"पॉइंट वाला पेज खोलें\" दबाने पर पेज खुलेगा।\nवहाँ अकाउंट बनाएँ।';

  @override
  String get guideStep2Title => 'गेम में पॉइंट जमा करें';

  @override
  String get guideStep2Body =>
      'इस ऐप के डेवलपर के बनाए गेम उसी अकाउंट से जोड़कर खेलें, तो पॉइंट जमा होते हैं।\nगेम की सूची पॉइंट वाले पेज पर है।';

  @override
  String get guideStep3Title => 'पॉइंट को टोकन से बदलें';

  @override
  String get guideStep3Body =>
      'जमा पॉइंट को पॉइंट वाले पेज पर टोकन से बदल सकते हैं।';

  @override
  String get guideStep4Title => 'ऐप में कोड बनाएँ';

  @override
  String get guideStep4Body =>
      'इस ऐप की \"पॉइंट और गेम\" स्क्रीन पर \"कोड बनाएँ\" दबाने पर 6 अंकों का कोड दिखेगा।\nकोड 10 मिनट तक मान्य है।';

  @override
  String get guideStep5Title => 'पॉइंट वाले पेज पर कोड डालें';

  @override
  String get guideStep5Body =>
      'पॉइंट वाले पेज पर लॉग इन करके कोड डालें, तो यह ऐप आपके अकाउंट से जुड़ जाएगा।';

  @override
  String get guideStep6Title => 'टोकन इस्तेमाल के लिए तैयार';

  @override
  String get guideStep6Body =>
      'जुड़ने के बाद इस स्क्रीन पर टोकन बैलेंस दिखेगा।';

  @override
  String get guideIntro =>
      'गेम खेलने पर पॉइंट मिलते हैं।\nजमा पॉइंट को \"टोकन\" से बदला जा सकता है, जिनसे AI डायरी लिखता है।\nपॉइंट जमा करने के लिए अकाउंट चाहिए।';
}
