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
      'इस ऐप के डेवलपर जापानी हैं, इसलिए हम AI द्वारा हिन्दी में लिखे गए पाठ की गुणवत्ता की गारंटी नहीं दे सकते। आप सेटिंग्स में \"भाषा\" से भाषा बदल सकते हैं।';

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
  String get tutorialSkip => 'छोड़ें';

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
  String get settingsAdPrivacy => 'विज्ञापन निजता सेटिंग';

  @override
  String get settingsAdPrivacySubtitle => 'विज्ञापन की सहमति बदलें';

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
  String get settingsLocationAllowHelpIos =>
      'लोकेशन की अनुमति नहीं है, इसलिए रिकॉर्डिंग नहीं हो सकती। \"सेटिंग्स खोलें\" दबाएँ और दिखने वाली स्क्रीन पर \"लोकेशन\" में ऐप इस्तेमाल करते समय या हमेशा अनुमति देने वाला विकल्प चुनें।\n\nहमेशा अनुमति देने पर ऐप को पूरी तरह बंद करने के बाद भी रिकॉर्डिंग जारी रहती है।';

  @override
  String get settingsLocationRevokeHelpIos =>
      'लोकेशन की अनुमति डिवाइस की सेटिंग्स से बंद करें। \"सेटिंग्स खोलें\" दबाएँ और दिखने वाली स्क्रीन पर \"लोकेशन\" में अनुमति न देने वाला विकल्प चुनें। बंद करने पर गतिविधि इतिहास रिकॉर्ड नहीं होगा।';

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
      'तेज़ मॉडल, जो कम फ़ोटो होने पर कम टोकन इस्तेमाल करता है। बहुत सारी फ़ोटो होने पर GPT कम टोकन इस्तेमाल कर सकता है। अगर यह कुछ देर के लिए उपलब्ध न हो, जैसे बहुत लोग इस्तेमाल कर रहे हों, तो ऐप थोड़ा रुककर अपने-आप फिर कोशिश करता है।';

  @override
  String get aiGeminiWriting =>
      'डायरी में लिखी घटनाओं के प्रति वफ़ादार रहता है और जो नहीं लिखा, उसे कम ही जोड़ता है। लंबी अवधि में बाद का हिस्सा मूल डायरी जैसा लग सकता है।';

  @override
  String get aiGeminiData =>
      'भेजी गई डायरी की सामग्री Google के मॉडल को ट्रेन करने में इस्तेमाल नहीं होती (दुरुपयोग की जाँच के लिए कुछ समय तक रखी जा सकती है)।';

  @override
  String get aiGptFeature =>
      'OpenAI का मॉडल। यह Gemini से अलग कंपनी का AI है, और इसका लिखने का तरीका भी अलग है। बहुत सारी फ़ोटो होने पर यह Gemini से कम टोकन इस्तेमाल कर सकता है।';

  @override
  String get aiGptWriting =>
      'Gemini से अलग तरीके से लिखता है। कभी-कभी डायरी में न लिखी कोई बात जोड़ सकता है, इसलिए सेव करने से पहले जाँच लें।';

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

  @override
  String get shareSaved => 'सेव हो गया';

  @override
  String get sharePickDateTime => 'कृपया तारीख़ और समय चुनें';

  @override
  String get shareConfirmTitle => 'पोस्ट जाँचें';

  @override
  String get shareText => 'टेक्स्ट';

  @override
  String get shareTextUnavailable => '(नहीं मिल सका)';

  @override
  String get sharePickDateTimeButton => 'तारीख़ और समय चुनें';

  @override
  String get shareEditTitle => 'पोस्ट संपादित करें';

  @override
  String get sharePostContent => 'पोस्ट का टेक्स्ट';

  @override
  String get shareDate => 'तारीख़';

  @override
  String get shareTime => 'समय';

  @override
  String get commonSaveAction => 'सेव करें';

  @override
  String get shareNoFuture => 'भविष्य की तारीख़ और समय नहीं चुना जा सकता';

  @override
  String get commonCouldNotSave => 'सेव नहीं हो सका';

  @override
  String get commonCouldNotDelete => 'हटाया नहीं जा सका';

  @override
  String get shareListTutorialBody =>
      'X से शेयर करके सेव की गई पोस्ट यहाँ दिखती हैं।\n\nआप उन्हें बदल सकते हैं, तारीख़-समय बदल सकते हैं या हटा सकते हैं।';

  @override
  String get shareListTutorialHelp =>
      'X से शेयर करने का तरीका ऊपर दाईं ओर \"?\" से कभी भी देखें।';

  @override
  String get shareHowTo => 'X से शेयर कैसे करें';

  @override
  String get shareLoadFailed => 'पोस्ट लोड नहीं हो सकीं';

  @override
  String get shareEmpty => 'कोई सेव की गई X पोस्ट नहीं';

  @override
  String get shareNoText => '(कोई टेक्स्ट नहीं)';

  @override
  String get shareDeleted => 'पोस्ट हटा दी गई';

  @override
  String get shareDeleteTitle => 'क्या यह पोस्ट हटानी है?';

  @override
  String get shareGuide1Title => 'X ऐप में वह पोस्ट खोलें जिसे सेव करना है';

  @override
  String get shareGuide1Body =>
      'जिस पोस्ट को डायरी की सामग्री बनाना है, उसे X ऐप में खोलें।';

  @override
  String get shareGuide2Title => 'पोस्ट का \"शेयर\" बटन दबाएँ';

  @override
  String get shareGuide2Body =>
      'पोस्ट के नीचे के बटनों में सबसे दाईं ओर वाला, इस आकार का बटन दबाएँ।';

  @override
  String get shareGuide3Title => 'शेयर की सूची से यह ऐप चुनें';

  @override
  String shareGuide3Body(String appName) {
    return 'शेयर की सूची से \"$appName\" चुनें।\nन मिले तो \"और देखें\" जैसे विकल्प से ऐप की सूची बढ़ाएँ।';
  }

  @override
  String get shareGuide4Title => 'पोस्ट जाँचें';

  @override
  String get shareGuide4Body =>
      'यह ऐप खुलकर \"पोस्ट जाँचें\" दिखाएगा।\nदेखें कि पोस्ट का टेक्स्ट सही है।';

  @override
  String get shareGuide5Title => 'तारीख़ और समय चुनें';

  @override
  String get shareGuide5Body =>
      '\"तारीख़ और समय चुनें\" दबाकर चुनें कि यह पोस्ट किस समय की मानी जाए।\nडायरी लिखते समय यह उसी तारीख़-समय की पोस्ट मानी जाएगी।';

  @override
  String get shareGuide6Title => 'सेव करने के लिए OK दबाएँ';

  @override
  String get shareGuide6Body =>
      'सेव की गई पोस्ट इस \"X पोस्ट की सूची\" स्क्रीन पर दिखती हैं।\nयहाँ से आप उन्हें हटा, बदल या उनकी तारीख़-समय बदल सकते हैं।';

  @override
  String get shareGuideIntro =>
      'X पोस्ट को इस ऐप में सेव करके डायरी की सामग्री बनाएँ।';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours घं $minutes मि';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes मि';
  }

  @override
  String get tlUnknownPlace => 'जगह का नाम नहीं मिल सका';

  @override
  String tlEstimated(String name) {
    return '$name (अनुमानित)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (कनेक्शन विफल)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (नहीं मिला; आप इसे खुद भी जोड़ सकते हैं)';
  }

  @override
  String get tlMove => 'आवाजाही';

  @override
  String tlMoveBy(String mode) {
    return '$mode से आवाजाही';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return '$mode से आवाजाही (अनुमानित)';
  }

  @override
  String tlAbout(String distance) {
    return 'लगभग $distance';
  }

  @override
  String get tlRecordingOff => 'गतिविधि रिकॉर्डिंग बंद';

  @override
  String get transportWalk => 'पैदल';

  @override
  String get transportBicycle => 'साइकिल';

  @override
  String get transportVehicle => 'वाहन';

  @override
  String get transportCar => 'कार';

  @override
  String get transportBus => 'बस';

  @override
  String get transportTrain => 'ट्रेन';

  @override
  String get transportOther => 'अन्य';

  @override
  String get permLater => 'बाद में';

  @override
  String get activityPermTitle => 'शारीरिक गतिविधि की अनुमति के बारे में';

  @override
  String get activityPermBody =>
      'पैदल, साइकिल, वाहन जैसे यात्रा के तरीके अपने-आप रिकॉर्ड करने के लिए ऐप डिवाइस की \"शारीरिक गतिविधि\" जानकारी इस्तेमाल करता है।\n\nआगे दिखने वाली पुष्टि में \"अनुमति दें\" चुनें।\n\nअनुमति न देने पर भी गतिविधि इतिहास इस्तेमाल कर सकते हैं। तब यात्रा का तरीका रफ़्तार से अनुमानित होगा।';

  @override
  String get locationPermTitle => 'लोकेशन के इस्तेमाल के बारे में';

  @override
  String get locationPermBody =>
      '\"गतिविधि इतिहास रिकॉर्ड करें\" चालू रहने तक, ऐप बंद होने पर भी बैकग्राउंड में लोकेशन ली जाती है।\n\nली गई लोकेशन से आपके ठहरने की जगहों और आवाजाही का रिकॉर्ड (गतिविधि इतिहास) बनता है, जो डिवाइस में ही सेव होता है। AI से डायरी लिखवाते समय इसे सामग्री के रूप में इस्तेमाल कर सकते हैं।\n\nगतिविधि इतिहास AI सेवा को तभी भेजा जाता है, जब आप इसे सामग्री के रूप में चुनकर AI से डायरी लिखवाते हैं। न चुनें तो नहीं भेजा जाता।\n\nरिकॉर्डिंग के दौरान सूचना में \"आपकी लोकेशन रिकॉर्ड हो रही है\" दिखता है। सेटिंग्स में इसे कभी भी बंद कर सकते हैं।\n\nआगे दिखने वाली पुष्टि में लोकेशन की अनुमति दें।\n• \"ऐप इस्तेमाल करते समय\" चुनने पर ऐप बंद करने के बाद भी रिकॉर्डिंग जारी रहती है।\n• अगर ऐप न खुला हो तब लोकेशन नहीं लेनी है, तो \"सिर्फ़ इस बार\" चुनें (ऐप बंद करने पर रिकॉर्डिंग रुक जाएगी)।';

  @override
  String get locationPermBodyIos =>
      'जब तक आप लोकेशन की अनुमति देते हैं, ऐप बंद होने पर भी बैकग्राउंड में लोकेशन ली जाती है।\n\nली गई लोकेशन से आपके ठहरने की जगहों और आवाजाही का रिकॉर्ड (गतिविधि इतिहास) बनता है, जो डिवाइस में ही सेव होता है। AI से डायरी लिखवाते समय इसे सामग्री के रूप में इस्तेमाल कर सकते हैं।\n\nगतिविधि इतिहास AI सेवा को तभी भेजा जाता है, जब आप इसे सामग्री के रूप में चुनकर AI से डायरी लिखवाते हैं। न चुनें तो नहीं भेजा जाता।\n\nरिकॉर्डिंग के दौरान स्क्रीन के ऊपर एक संकेत दिखता है कि लोकेशन इस्तेमाल हो रही है। रिकॉर्डिंग रोकने के लिए डिवाइस की सेटिंग्स में इस ऐप की लोकेशन की अनुमति बंद करें।\n\nआगे दिखने वाली पुष्टि में लोकेशन की अनुमति दें।\n• \"ऐप का उपयोग करते समय अनुमति दें\" चुनने पर ऐप बंद करने के बाद भी रिकॉर्डिंग जारी रहती है।\n• इसके बाद \"हमेशा अनुमति दें\" में बदलने के बारे में पूछा जा सकता है। \"हमेशा अनुमति दें\" चुनने पर ऐप को पूरी तरह बंद करने के बाद भी रिकॉर्डिंग जारी रहती है।\n• अगर ऐप न खुला हो तब लोकेशन नहीं लेनी है, तो \"एक बार अनुमति दें\" चुनें (ऐप बंद करने पर रिकॉर्डिंग रुक जाएगी)।';

  @override
  String get permAgreeContinue => 'सहमत होकर आगे बढ़ें';

  @override
  String get recordStartTitle => 'क्या गतिविधि इतिहास रिकॉर्ड करना है?';

  @override
  String get recordStartBody =>
      'चालू करने पर आपके ठहरने की जगहों और आवाजाही का रिकॉर्ड (गतिविधि इतिहास) डिवाइस में सेव होता है। ऐप बंद होने पर भी रिकॉर्डिंग जारी रहती है (अगर अनुमति देते समय \"ऐप इस्तेमाल करते समय\" चुना हो)।\n\nरिकॉर्डिंग के दौरान सूचना में \"आपकी लोकेशन रिकॉर्ड हो रही है\" दिखता है। सेटिंग्स में \"गतिविधि इतिहास रिकॉर्ड करें\" से इसे कभी भी बंद कर सकते हैं।\n\n\"बाद में\" चुनने पर कुछ रिकॉर्ड नहीं होगा। सेटिंग्स से इसे कभी भी चालू कर सकते हैं।';

  @override
  String get recordTurnOn => 'रिकॉर्डिंग चालू करें';

  @override
  String get notifRecording => 'आपकी लोकेशन रिकॉर्ड हो रही है';

  @override
  String placeFloor(String floors) {
    return 'मंज़िल $floors';
  }

  @override
  String placeBasement(String floors) {
    return 'बेसमेंट $floors';
  }

  @override
  String get placeCatStation => 'स्टेशन';

  @override
  String get placeCatCafe => 'कैफ़े';

  @override
  String get placeCatRestaurant => 'रेस्टोरेंट';

  @override
  String get placeCatFastFood => 'फ़ास्ट फ़ूड';

  @override
  String get placeCatBar => 'बार';

  @override
  String get placeCatPub => 'पब';

  @override
  String get placeCatConvenience => 'सुविधा स्टोर';

  @override
  String get placeCatSupermarket => 'सुपरमार्केट';

  @override
  String get placeCatDepartmentStore => 'डिपार्टमेंट स्टोर';

  @override
  String get placeCatMall => 'शॉपिंग मॉल';

  @override
  String get placeCatBakery => 'बेकरी';

  @override
  String get placeCatBooks => 'किताबों की दुकान';

  @override
  String get placeCatClothes => 'कपड़ों की दुकान';

  @override
  String get placeCatHairdresser => 'हेयर सैलून';

  @override
  String get placeCatChemist => 'दवा की दुकान';

  @override
  String get placeCatPharmacy => 'फ़ार्मेसी';

  @override
  String get placeCatHospital => 'अस्पताल';

  @override
  String get placeCatClinic => 'क्लिनिक';

  @override
  String get placeCatDentist => 'डेंटिस्ट';

  @override
  String get placeCatSchool => 'स्कूल';

  @override
  String get placeCatUniversity => 'विश्वविद्यालय';

  @override
  String get placeCatLibrary => 'पुस्तकालय';

  @override
  String get placeCatBank => 'बैंक';

  @override
  String get placeCatPostOffice => 'डाकघर';

  @override
  String get placeCatCinema => 'सिनेमाघर';

  @override
  String get placeCatWorship => 'पूजा स्थल';

  @override
  String get placeCatFuel => 'पेट्रोल पंप';

  @override
  String get placeCatHotel => 'होटल';

  @override
  String get placeCatMuseum => 'संग्रहालय';

  @override
  String get placeCatAttraction => 'पर्यटन स्थल';

  @override
  String get placeCatPark => 'पार्क';

  @override
  String get placeCatGym => 'जिम';

  @override
  String get placeCatSports => 'खेल केंद्र';

  @override
  String get placeCatShop => 'दुकान';

  @override
  String get placeCatOffice => 'दफ़्तर';

  @override
  String get mapWidgetAskTitle => 'होम स्क्रीन पर बटन दिखाना है?';

  @override
  String get mapWidgetAskBody =>
      'होम स्क्रीन पर रिकॉर्डिंग चालू/बंद करने का बटन दिखा सकते हैं।\nइससे तुरंत बदल सकते हैं।\n\nबाद में सेटिंग्स से भी जोड़ सकते हैं।';

  @override
  String get mapDontShow => 'न दिखाएँ';

  @override
  String get mapTutorialBody =>
      'मैप पर आपकी मौजूदा लोकेशन और चुने गए दिन का रास्ता दिखता है।\n* गतिविधि इतिहास रिकॉर्ड करने के लिए लोकेशन की अनुमति ज़रूरी है।';

  @override
  String get mapTimeline => 'टाइमलाइन';

  @override
  String get mapTimelineTutorialBody =>
      'यहाँ उस दिन के ठहराव और आवाजाही दिखती है।\nगतिविधि इतिहास हमेशा सही नहीं होता, इसलिए पेंसिल बटन से जगह का नाम और यात्रा का तरीका ठीक कर सकते हैं।\nAI से डायरी लिखवाते समय इस टाइमलाइन की जानकारी इस्तेमाल हो सकती है।';

  @override
  String mapStayNumber(int number) {
    return 'ठहराव $number';
  }

  @override
  String get mapNoHistory => 'इस दिन का कोई गतिविधि इतिहास नहीं';

  @override
  String get mapDeleteStayTitle => 'क्या यह ठहराव हटाना है?';

  @override
  String get mapDeleteMoveTitle => 'क्या यह आवाजाही हटानी है?';

  @override
  String get mapDeleteMessage =>
      'उस समय का लोकेशन डेटा भी डिवाइस से हट जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get mapEditTransport => 'यात्रा का तरीका बदलें';

  @override
  String get mapEditPlace => 'जगह बदलें';

  @override
  String get mapPlacesLoading =>
      'आपकी गई जगहें लाई जा रही हैं। कृपया इंतज़ार करें।';

  @override
  String get mapChoosePlace => 'गई हुई जगह चुनें';

  @override
  String get mapNotInList => 'इस सूची में नहीं';

  @override
  String mapKeepName(String name) {
    return '\"$name\" ही रखें';
  }

  @override
  String get mapEnterManually => 'खुद लिखें';

  @override
  String get mapResetAuto => 'अपने-आप पर लौटें';

  @override
  String get mapOsmCredit => 'जगह की जानकारी: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'कनेक्शन विफल';

  @override
  String get mapPlacesFailedBody =>
      'गई हुई जगहें नहीं मिल सकीं।\nइंटरनेट चालू होने पर फिर कोशिश करें।';

  @override
  String get mapRetry => 'फिर से लाएँ';

  @override
  String get mapRegisterTitle => 'क्या यह जगह दर्ज करनी है?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'दर्ज करने पर सेव किया नाम \"$name\" हो जाएगा।\nदर्ज न करने पर सिर्फ़ यही ठहराव \"$name\" होगा।';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'अब से जब भी आप यहाँ आएँगे, \"$name\" दिखेगा।\nदर्ज न करने पर सिर्फ़ यही ठहराव \"$name\" होगा, और अगली बार जगह फिर से खोजी जाएगी।';
  }

  @override
  String get commonNo => 'नहीं';

  @override
  String get commonYes => 'हाँ';

  @override
  String get mapChooseTransport => 'यात्रा का तरीका चुनें';

  @override
  String get mapWriteOwnText => 'अपना विवरण लिखें';

  @override
  String get mapTransportExample => 'उदा.: राहुल की कार से गए';

  @override
  String get mapResetEstimate => 'अपने-आप अनुमान पर लौटें';

  @override
  String get mapEditMoveText => 'आवाजाही का विवरण बदलें';

  @override
  String get mapEditPlaceName => 'जगह का नाम बदलें';

  @override
  String get mapPlaceExample => 'उदा.: घर, ब्लू कैफ़े';

  @override
  String get mapPreviousDay => 'पिछला दिन';

  @override
  String get mapNextDay => 'अगला दिन';

  @override
  String get mapPlacesFetching => 'गई हुई जगहें लाई जा रही हैं…';

  @override
  String get mapSomePlacesFailed => 'कुछ गई हुई जगहें नहीं मिल सकीं';

  @override
  String get xRecallNotifTitle => 'आपकी पुरानी पोस्ट (ट्वीट)';

  @override
  String get xRecallNotifBody =>
      'आपने पहले ऐसी पोस्ट (ट्वीट) की थी। देखने के लिए टैप करें।';

  @override
  String get xRecallChannel => 'पुरानी पोस्ट (ट्वीट)';

  @override
  String get xFilterYear => 'साल';

  @override
  String get xFilterMonth => 'महीना';

  @override
  String get xFilterDay => 'दिन';

  @override
  String get xFilterAll => 'सभी';

  @override
  String xDayNumber(int day) {
    return '$day';
  }

  @override
  String get xSearchHint => 'पोस्ट खोजें';

  @override
  String get xGuide1Title => 'X पर अपना आर्काइव मँगाएँ';

  @override
  String get xGuide1Body =>
      'X पर \"सेटिंग्स और गोपनीयता\" → \"आपका अकाउंट\" → \"अपने डेटा का आर्काइव डाउनलोड करें\" खोलें।\nपहचान की पुष्टि करके आर्काइव मँगाएँ।';

  @override
  String get xGuide2Title => 'तैयार होने तक इंतज़ार करें';

  @override
  String get xGuide2Body =>
      'आर्काइव तैयार होने में एक दिन या उससे ज़्यादा लग सकता है।\nतैयार होने पर X सूचना या ईमेल भेजेगा।';

  @override
  String get xGuide3Title => 'आर्काइव डाउनलोड करें';

  @override
  String get xGuide3Body =>
      'उसी स्क्रीन से आर्काइव (ZIP फ़ाइल) डाउनलोड करें।\nपोस्ट ज़्यादा हों तो फ़ाइल बड़ी होगी। डेटा और ख़ाली जगह का ध्यान रखें।';

  @override
  String get xGuide4Title => 'ZIP फ़ाइल से सिर्फ़ tweets.js निकालें';

  @override
  String get xGuide4Body =>
      'डिवाइस के फ़ाइल ऐप वगैरह से डाउनलोड की गई ZIP फ़ाइल खोलें और \"data\" फ़ोल्डर से सिर्फ़ \"tweets.js\" निकालें।\nबाकी फ़ाइलें काम नहीं आतीं। सब कुछ निकालने में काफ़ी समय लग सकता है, इसलिए सिर्फ़ \"tweets.js\" निकालें।';

  @override
  String get xGuide5Title => 'इस ऐप में tweets.js चुनें';

  @override
  String get xGuide5Body =>
      '\"X आर्काइव इंपोर्ट करें\" स्क्रीन पर \"tweets.js चुनें\" दबाकर निकाली गई \"tweets.js\" चुनें।';

  @override
  String get xGuide6Title => 'इंपोर्ट करने के साल चुनें';

  @override
  String get xGuide6Body =>
      'मिली पोस्ट की संख्या हर साल के हिसाब से दिखती है।\nसाल चुनकर \"इंपोर्ट करें\" दबाएँ।\nएक ही पोस्ट दोबारा इंपोर्ट करने पर दोहराव नहीं होगा।';

  @override
  String get xGuideTitle => 'आर्काइव कैसे इंपोर्ट करें';

  @override
  String get xGuideIntro =>
      'X पर आप अपनी पुरानी पोस्ट वाली फ़ाइल (आर्काइव) डाउनलोड कर सकते हैं।\nइसे इस ऐप में इंपोर्ट करके पुरानी पोस्ट को डायरी की सामग्री बना सकते हैं।';

  @override
  String get xGuideNote => 'X की स्क्रीन के नाम और तरीके बदल सकते हैं।';

  @override
  String get xImportTutorialBody =>
      'X से डाउनलोड की गई पुरानी पोस्ट (ट्वीट) की फ़ाइल इस ऐप में इंपोर्ट करें।\n\nइंपोर्ट की गई पोस्ट डायरी की सामग्री और रोज़ की सूचनाओं में काम आती हैं।';

  @override
  String get xImportTutorialHelp =>
      'आर्काइव इंपोर्ट करने का तरीका ऊपर दाईं ओर \"?\" से कभी भी देखें।';

  @override
  String get xNoPostsFound => 'कोई पोस्ट नहीं मिली। कृपया tweets.js चुनें।';

  @override
  String get xBadFormat => 'यह tweets.js फ़ाइल नहीं है। कृपया फ़ाइल जाँचें।';

  @override
  String xReadFailed(String error) {
    return 'फ़ाइल पढ़ी नहीं जा सकी: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added पोस्ट इंपोर्ट हुईं (पहले से होने के कारण छोड़ी गईं: $skipped)\nडायरी की अवधि $date से चुन सकते हैं';
  }

  @override
  String xImportFailed(String error) {
    return 'इंपोर्ट नहीं हो सका: $error';
  }

  @override
  String get xChooseIn => 'X से डाउनलोड किए आर्काइव में से ';

  @override
  String get xChooseAfter => 'चुनें।';

  @override
  String get xChooseFile => 'tweets.js चुनें';

  @override
  String get xSeeHowTo => 'इंपोर्ट का तरीका देखें';

  @override
  String get xLoadingLarge => 'लोड हो रहा है… (बड़ी फ़ाइलों में समय लगता है)';

  @override
  String xFoundPosts(int count) {
    return '$count पोस्ट मिलीं। इंपोर्ट करने के साल चुनें।';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return '$count पोस्ट इंपोर्ट करें';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'क्या यह पोस्ट हटानी है?';

  @override
  String get xDeletePostBody =>
      'सिर्फ़ ऐप में इंपोर्ट की गई कॉपी हटेगी। X पर पोस्ट बनी रहेगी।';

  @override
  String get xPost => 'पोस्ट';

  @override
  String get xNoText => '(कोई टेक्स्ट नहीं)';

  @override
  String get xPhotoCandidates =>
      'फ़ोटो पोस्ट की तारीख़-समय से खोजे गए सुझाव हैं। ग़लत हों तो फिर से चुनें।';

  @override
  String get xPhotosChosen => 'ये आपकी चुनी हुई फ़ोटो हैं।';

  @override
  String get xResetPhotos => 'अपने-आप सुझावों पर लौटें';

  @override
  String get xReply => 'जवाब';

  @override
  String xReplyTo(String name) {
    return '@$name को जवाब';
  }

  @override
  String get xRetweet => 'रीपोस्ट';

  @override
  String get xQuote => 'कोट';

  @override
  String xImages(int count) {
    return '$count इमेज';
  }

  @override
  String get xHasVideo => 'वीडियो है';

  @override
  String get xDeleteAllTitle => 'क्या इंपोर्ट की गई सभी पोस्ट हटानी हैं?';

  @override
  String get xDeleteAllBody =>
      'सिर्फ़ ऐप में इंपोर्ट की गई कॉपियाँ हटेंगी। X की पोस्ट और आर्काइव फ़ाइल बनी रहेंगी।';

  @override
  String get xDeleteAllConfirm => 'हटाएँ';

  @override
  String get xDeleteAll => 'सब हटाएँ';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'कोई इंपोर्ट की गई पोस्ट नहीं';

  @override
  String get xNoMatch => 'मिलती-जुलती कोई पोस्ट नहीं';

  @override
  String get xRecallEmpty =>
      'दिखाने के लिए कोई पोस्ट (ट्वीट) नहीं है\nसेटिंग्स में \"X आर्काइव इंपोर्ट करें\" से इंपोर्ट करें';

  @override
  String get xRecallNoSameDay => 'इसी तारीख़ की कोई पोस्ट (ट्वीट) नहीं मिली';

  @override
  String get xYearsAgoUnit => 'साल';

  @override
  String xYearsAgoToday(int years) {
    return '$years साल पहले आज';
  }

  @override
  String get xRecallMore => 'ऐसी और पोस्ट';

  @override
  String get xRecallRandom => 'पुरानी पोस्ट में से अपने-आप चुनी गई';

  @override
  String get xRecallSettingsIntro =>
      'X आर्काइव से इंपोर्ट की गई पोस्ट (ट्वीट) की रोज़ सूचना पाएँ।\nटैप करके 1 साल, 2 साल… पहले आज की पोस्ट और कुछ बेतरतीब पोस्ट देखें।';

  @override
  String get xRecallNotImported =>
      'अभी X आर्काइव इंपोर्ट नहीं किया है, इसलिए सूचनाएँ उपलब्ध नहीं हैं।\nइंपोर्ट करने के बाद रोज़ की सूचना चालू कर सकते हैं।';

  @override
  String get xNotifyDaily => 'रोज़ सूचना दें';

  @override
  String get xNeedImport => 'X आर्काइव इंपोर्ट करने के बाद उपलब्ध';

  @override
  String get xNotifyTime => 'सूचना का समय';

  @override
  String get xNotifNotReady =>
      'सूचनाएँ तैयार नहीं हैं। ऐप फिर से खोलकर दोबारा कोशिश करें।';

  @override
  String get xNotifDenied =>
      'सूचनाओं की अनुमति नहीं है। डिवाइस की सेटिंग में अनुमति दें।';

  @override
  String get xNotifFailed => 'सूचना सेट नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get dcDiaryDate => 'डायरी की तारीख़';

  @override
  String get dcDiaryDateBody => 'डायरी की तारीख़ चुनें।';

  @override
  String get dcPeriod => 'डायरी की अवधि';

  @override
  String get dcPeriodBody =>
      'चुनें कि किस दिन से किस दिन तक की घटनाएँ डायरी में हों।';

  @override
  String get dcModelTitle => 'इस्तेमाल होने वाला AI';

  @override
  String get dcModelBody =>
      'डायरी लिखने वाला AI चुनें।\nविवरण के लिए \"अंतर देखें\" पर टैप करें।';

  @override
  String get dcUsageTitle => 'टोकन उपयोग';

  @override
  String get dcUsageBody =>
      'इस महीने का उपयोग और सीमा दिखती है।\nमुफ़्त सीमा पूरी हो जाए, तो सेटिंग्स में \"पॉइंट और गेम\" से इस्तेमाल जारी रखने का तरीका देखें।';

  @override
  String get dcPhotos => 'फ़ोटो';

  @override
  String get dcPhotosBody =>
      'AI को देने के लिए फ़ोटो चुनें। AI इन्हीं के आधार पर डायरी लिखता है।\nचुनी गई फ़ोटो AI सेवा को भेजी जाती हैं।\nपता या दस्तावेज़ जैसी निजी जानकारी वाली फ़ोटो न चुनें।\nविवरण के लिए गोपनीयता नीति देखें।';

  @override
  String get dcSourcesTitle => 'X पोस्ट, नोट और गतिविधि इतिहास';

  @override
  String get dcSourcesBody =>
      'डायरी लिखवाते समय AI को कौन-सा डेटा देना है, चुनें।\nचुनी गई चीज़ें AI सेवा को भेजी जाती हैं।\nगतिविधि इतिहास में घर जैसी जगहों की जानकारी होती है।\nनिजी जानकारी वाली चीज़ें न चुनें।';

  @override
  String get dcStyle => 'लिखने का तरीका';

  @override
  String get dcStyleBody =>
      'चुनें कि AI डायरी कैसे लिखे।\nब्लॉग जैसा या बिंदुवार के अलावा, आप अपना तरीका भी बता सकते हैं।';

  @override
  String get dcLengthTitle => 'लगभग लंबाई';

  @override
  String get dcLengthBody =>
      'आप लगभग लंबाई तय कर सकते हैं। खाली भी छोड़ सकते हैं।';

  @override
  String get dcNoteTitle => 'AI को और क्या बताना है';

  @override
  String get dcNoteBody =>
      'आप AI को उस दिन के बारे में या लिखने के तरीके के बारे में और बता सकते हैं।';

  @override
  String get dcGenerateTitle => 'AI से लिखवाएँ';

  @override
  String get dcGenerateBody =>
      'AI डायरी लिखना शुरू करता है।\nअगर अनुमानित टोकन बाकी टोकन से ज़्यादा हों, तो नहीं लिखा जा सकता।';

  @override
  String dcWriteWith(String model) {
    return '$model से लिखवाएँ';
  }

  @override
  String get dcWhichDay => 'किस दिन की डायरी?';

  @override
  String get dcMaterials => 'डायरी की सामग्री';

  @override
  String get dcMaterialsNote => 'सिर्फ़ इस्तेमाल लायक सामग्री शामिल होती है';

  @override
  String get dcNoPosts => 'इस दिन कोई पोस्ट नहीं';

  @override
  String get dcMemos => 'नोट';

  @override
  String get dcNoMemos => 'इस दिन कोई नोट नहीं';

  @override
  String dcAddressCount(int count) {
    return 'पता भी भेजें: $count';
  }

  @override
  String get dcCustomLabel => 'आप कैसे लिखवाना चाहते हैं';

  @override
  String get dcCustomHint =>
      'उदा.: जो खाया उस पर ध्यान दें, विनम्र लहजे में, लगभग 120 शब्द';

  @override
  String dcNoteLabel(String model) {
    return '$model को और क्या बताना है';
  }

  @override
  String get dcNoteHint => 'उदा.: मज़े पर ध्यान दें। विषय-सूची जोड़ें';

  @override
  String dcGenerateWith(String model) {
    return '$model से डायरी लिखवाएँ';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'अनुमानित टोकन: लगभग $estimate ($remaining बाकी)';
  }

  @override
  String get commonLoading => 'लोड हो रहा है…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$total में से $selected चुने गए';
  }

  @override
  String get dcWriteSelfTitle => 'खुद डायरी लिखें';

  @override
  String get dcWriteSelfBody =>
      'तारीख़ चुनें, शीर्षक और पाठ लिखें, फ़ोटो जोड़ें और सेव करें।';

  @override
  String get dcAiTitle => 'AI से डायरी लिखवाएँ';

  @override
  String get dcAiBody =>
      'AI से डायरी लिखवाने वाली स्क्रीन खुलती है। गतिविधि इतिहास, फ़ोटो, X पोस्ट, नोट वगैरह चुनें, AI डायरी लिख देगा।';

  @override
  String get dcReviewTitle => 'सिंहावलोकन बनाएँ';

  @override
  String get dcReviewBody =>
      'सिंहावलोकन वाली स्क्रीन खुलती है। लिखी हुई कई डायरियों से ब्लॉग जैसा या घटनाओं की सूची जैसा सिंहावलोकन बनाएँ।';

  @override
  String get dcCreateTitle => 'डायरी बनाएँ';

  @override
  String get dcTitleHint => 'आज का दिन कुछ शब्दों में';

  @override
  String get dcBodyHint => 'आज क्या हुआ और कैसा लगा, खुलकर लिखें';

  @override
  String get dcSaved => 'डायरी सेव हो गई';

  @override
  String get dcAiHelp => 'AI की मदद लें';

  @override
  String get styleDiary => 'डायरी';

  @override
  String get styleDiaryDesc => 'दिन की घटनाओं को एक डायरी में लिखता है';

  @override
  String get styleBlog => 'ब्लॉग जैसा';

  @override
  String get styleBlogDesc =>
      'शीर्षकों के साथ लेख की तरह लिखता है (यात्रा या कई दिनों के लिए अच्छा)';

  @override
  String get styleRecord => 'समय के क्रम में';

  @override
  String get styleRecordDesc => 'घटनाओं को समय के क्रम में सीधे-सीधे लिखता है';

  @override
  String get styleBullets => 'बिंदुवार';

  @override
  String get styleBulletsDesc => 'घटनाओं को बिंदुओं में लिखता है';

  @override
  String get styleCustom => 'अपना तरीका';

  @override
  String get styleCustomDesc => 'लिखने का तरीका खुद बताएँ';

  @override
  String get summaryChronicle => 'डायरियाँ जोड़ें';

  @override
  String get summaryChronicleDesc =>
      'AI के बिना, डायरियों को तारीख़ के क्रम में वैसे ही जोड़ता है (टोकन नहीं लगते)';

  @override
  String get summaryList => 'घटनाओं की सूची';

  @override
  String get summaryListDesc => 'हर दिन की घटनाएँ बिंदुओं में लिखता है';

  @override
  String get summaryBrief => 'लेख (छोटा ब्लॉग)';

  @override
  String get summaryBriefDesc =>
      'छोटा ब्लॉग, जिसमें यादगार घटनाएँ तारीख़ के साथ हों';

  @override
  String get summaryReading => 'लेख (ब्लॉग जैसा)';

  @override
  String get summaryReadingDesc =>
      'विषयों के हिसाब से अध्याय बनाकर, बिना छोड़े, ब्लॉग की तरह विस्तार से';

  @override
  String get lengthLabel => 'लगभग लंबाई शब्दों में (वैकल्पिक)';

  @override
  String lengthHint(int example) {
    return 'उदा.: $example';
  }

  @override
  String get lengthHelper =>
      'यह सिर्फ़ अंदाज़ा है। नतीजा बिल्कुल इतना ही हो, ज़रूरी नहीं।';

  @override
  String photosSelected(int count) {
    return '$count चुनी गईं';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days दिन)';
  }

  @override
  String get sdDiaries => 'सिंहावलोकन के लिए डायरी';

  @override
  String get sdDiariesBody =>
      'सिंहावलोकन के लिए लिखी हुई डायरियाँ चुनें।\nकम से कम 2 चाहिए। पूरा महीना या साल भी चुन सकते हैं।\nचुनी गई डायरियों की सामग्री AI सेवा को भेजी जाती है (\"डायरियाँ जोड़ें\" में AI नहीं लगता, इसलिए कुछ नहीं भेजा जाता)।';

  @override
  String get sdModelBody =>
      'सिंहावलोकन लिखने वाला AI चुनें।\nविवरण के लिए \"अंतर देखें\" पर टैप करें।';

  @override
  String get sdStyleBody =>
      'सिंहावलोकन लिखने का तरीका चुनें।\nब्लॉग जैसा या बिंदुवार के अलावा, अपना तरीका भी बता सकते हैं।\n\"डायरियाँ जोड़ें\" AI के बिना जोड़ता है, इसलिए टोकन नहीं लगते।';

  @override
  String get sdConsult => 'ढाँचे पर सलाह लें';

  @override
  String get sdConsultBody =>
      'चुनी गई डायरियों के लिए कौन-सा तरीका ठीक रहेगा, AI से पूछें।';

  @override
  String get sdLengthBody =>
      'सिंहावलोकन की लगभग लंबाई तय कर सकते हैं। खाली भी छोड़ सकते हैं।';

  @override
  String get sdNoteBody =>
      'आप AI को बता सकते हैं कि कैसा सिंहावलोकन चाहिए या कैसे लिखा जाए।';

  @override
  String get sdGenerateBody =>
      'AI सिंहावलोकन लिखना शुरू करता है।\nअगर अनुमानित टोकन बाकी टोकन से ज़्यादा हों, तो नहीं बन सकता।';

  @override
  String get sdTitle => 'सिंहावलोकन बनाएँ';

  @override
  String get sdChosen => 'चुनी गई डायरियाँ';

  @override
  String get sdNoDiaries => 'अभी कोई डायरी नहीं';

  @override
  String get sdCustomHint =>
      'उदा.: सिर्फ़ काम पर, विनम्र लहजे में, लगभग 300 शब्द';

  @override
  String sdConsultWith(String model) {
    return '$model से ढाँचे पर सलाह लें';
  }

  @override
  String get sdNoteHint => 'उदा.: इस साल क्या बदला, यह दिखे। विषय-सूची जोड़ें';

  @override
  String sdGenerateWith(String model) {
    return '$model से सिंहावलोकन बनवाएँ';
  }

  @override
  String sdMinCount(int count) {
    return 'कम से कम $count डायरियाँ चुनें';
  }

  @override
  String get sdNeedCustom => '\"अपना तरीका\" चुनने पर लिखने का तरीका बताएँ';

  @override
  String get sdNoTokens => 'AI नहीं लगता, इसलिए टोकन खर्च नहीं होते';

  @override
  String get rsBackTitle => 'क्या सच में वापस जाना है?';

  @override
  String get rsBackMessage =>
      'सेव नहीं किया है, इसलिए AI की लिखी डायरी मिट जाएगी।\nइस्तेमाल हुए टोकन वापस नहीं मिलेंगे।';

  @override
  String get rsStay => 'यहीं रहें';

  @override
  String get rsCheckAi => 'AI डायरी जाँचें';

  @override
  String get rsCheck => 'डायरी जाँचें';

  @override
  String get rsCopy => 'कॉपी';

  @override
  String get rsSave => 'ऐसे ही सेव करें';

  @override
  String get rsCopied => 'शीर्षक और पाठ कॉपी हो गए';

  @override
  String get rsBackToInput => 'इनपुट स्क्रीन पर लौटें';

  @override
  String get rsAiNote => 'यह AI ने लिखा है। ज़रूरत हो तो बदलकर सेव करें।';

  @override
  String get rsJoinNote =>
      'चुनी गई डायरियाँ तारीख़ के क्रम में जुड़ी हैं। ज़रूरत हो तो बदलकर सेव करें।';

  @override
  String rsCharCount(int count) {
    return '$count अक्षर';
  }

  @override
  String rsWordCount(int count) {
    return '$count शब्द';
  }

  @override
  String csTitle(String model) {
    return '$model से ढाँचे पर सलाह';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'इस महीने: $used / $limit टोकन ($remaining बाकी)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'इस सलाह में लगभग $tokens टोकन';
  }

  @override
  String csThisMessage(String tokens) {
    return 'इस बातचीत में लगभग $tokens टोकन';
  }

  @override
  String get csProposal => 'सुझाया गया तरीका';

  @override
  String get csUseThis => 'यही तरीका इस्तेमाल करें';

  @override
  String csThinking(String model) {
    return '$model सोच रहा है…';
  }

  @override
  String get csResend => 'फिर भेजें';

  @override
  String get csLimitReached =>
      'इस महीने की AI सीमा पूरी हो गई, इसलिए भेज नहीं सकते';

  @override
  String csHint(String model) {
    return '$model को संदेश (उदा.: और छोटा करें)';
  }

  @override
  String get gfAdTitle => 'विज्ञापन देखना है?';

  @override
  String get gfAdBody =>
      'AI से डायरी लिखवाने के लिए विज्ञापन (वीडियो) पूरा देखना होगा।';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'अगर $tokens से ज़्यादा टोकन खर्च हों, तो डायरी सेव करने के बाद भी विज्ञापन दिख सकता है।';
  }

  @override
  String get gfWatchAd => 'विज्ञापन देखें';

  @override
  String get gfAdIncomplete => 'विज्ञापन पूरा देखने पर AI डायरी लिखेगा';

  @override
  String gfRemaining(String tokens) {
    return ' (इस महीने $tokens बाकी)';
  }

  @override
  String get gfConsultTitle => 'AI से ढाँचे पर सलाह लेनी है?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'चुनी गई डायरियों की सामग्री AI को भेजी जाएगी। अनुमानित टोकन: लगभग $estimate$remaining।\nआगे के संदेशों में पूरा पाठ नहीं भेजा जाता, इसलिए कम टोकन लगते हैं, पर बीच में टोकन खत्म हुए तो आगे नहीं भेज पाएँगे।\nबातचीत शुरू होने से पहले विज्ञापन दिख सकता है।';
  }

  @override
  String get gfConsult => 'सलाह लें';

  @override
  String get tsTitle => 'टोकन कम हैं';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'इस डायरी के लिए लगभग $estimated टोकन लगने का अनुमान है (अंदाज़ा)। इस महीने $remaining बाकी हैं।\n\nकम फ़ोटो या छोटी अवधि से ज़रूरत घटती है। हर फ़ोटो में लगभग $photo टोकन लगते हैं।\n\nहर महीने की मुफ़्त सीमा अगले महीने की 1 तारीख़ को लौटती है। तब तक इंतज़ार करें, या गेम में पॉइंट जमा करके टोकन से बदलें।';
  }

  @override
  String get gpWriting => 'डायरी लिखी जा रही है…';

  @override
  String get gpProcessing => 'प्रोसेस हो रहा है…';

  @override
  String get gpBusy =>
      'AI व्यस्त है, इसलिए समय लग सकता है। कृपया इंतज़ार करें।';

  @override
  String get gpGauge =>
      'प्रगति पट्टी अंदाज़ा है। ज़्यादा फ़ोटो या डायरियों में ज़्यादा समय लगता है।';

  @override
  String get joinDiary => 'डायरी';

  @override
  String joinMonth(String month) {
    return '$month की डायरी';
  }

  @override
  String joinRange(String start, String end) {
    return '$start – $end की डायरी';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count डायरियाँ। शीर्षकों की सूची:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'डायरी ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'नोट ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'X पोस्ट ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'गतिविधि इतिहास ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'दिख रहे हटाएँ';

  @override
  String get selSelectShown => 'दिख रहे चुनें';

  @override
  String get selDeselectAll => 'सब हटाएँ';

  @override
  String get selSelectAll => 'सब चुनें';

  @override
  String selTooLong(String chars, String limit) {
    return 'चुनी गई डायरियाँ बहुत लंबी हैं ($chars/$limit अक्षर)। कम चुनें।';
  }

  @override
  String selConfirmCount(int count) {
    return 'पूरा ($count)';
  }

  @override
  String get selNoTitle => '(कोई शीर्षक नहीं)';

  @override
  String get selPhotosLoadFailed =>
      'फ़ोटो लोड नहीं हो सकीं। फ़ोटो की अनुमति दें।';

  @override
  String selPhotosTitle(int count) {
    return 'फ़ोटो चुनें ($count)';
  }

  @override
  String get selNoPhotos => 'कोई फ़ोटो नहीं';

  @override
  String get selNoPhotosPeriod => 'इस अवधि में कोई फ़ोटो नहीं ली गई';

  @override
  String get selSendAddress => 'पता भी भेजें';

  @override
  String selSendContent(String address) {
    return 'भेजा जाएगा: $address';
  }

  @override
  String get selNoSendFacility => 'नहीं भेजेंगे (सिर्फ़ जगह का नाम जाएगा)';

  @override
  String get selNoSendPlace => 'नहीं भेजेंगे (AI को जगह पता नहीं चलेगी)';

  @override
  String get selAddressHelp =>
      '\"पता भी भेजें\" (चुनने के बाद दिखता है) सिर्फ़ उन ठहरावों के लिए चालू करें जिन्हें ज़रूरत हो।\nयात्रा वगैरह में पता भेजने से AI ज़्यादा विस्तार से लिखता है।\nघर, दफ़्तर, स्कूल जैसे निजी जानकारी वाले पते न भेजें।';

  @override
  String get selSendAllAddresses => 'दिख रहे सभी ठहरावों के पते भेजें';

  @override
  String get selDeselectDay => 'यह दिन हटाएँ';

  @override
  String get selSelectDay => 'पूरा दिन चुनें';

  @override
  String get selDeselectMonth => 'यह महीना हटाएँ';

  @override
  String get selSelectMonth => 'पूरा महीना चुनें';

  @override
  String get photoLoadFailed => 'फ़ोटो लोड नहीं हो सकी';

  @override
  String get errLimitReached => 'इस महीने की AI उपयोग सीमा पूरी हो गई';

  @override
  String get errTimeoutGenerate =>
      'बहुत समय लगा, इसलिए नहीं बन सका। लंबाई कम करें या थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errEmptyMaybeUsed =>
      'AI का जवाब ख़ाली था, इसलिए नहीं बना। फिर कोशिश करें (टोकन इस्तेमाल हुए हो सकते हैं)।';

  @override
  String get errEmptyNotUsed =>
      'AI का जवाब ख़ाली था, इसलिए नहीं बना। टोकन नहीं घटे। फिर कोशिश करें।';

  @override
  String get errBusy =>
      'AI व्यस्त लग रहा है। टोकन नहीं घटे। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errUpload => 'फ़ोटो अपलोड नहीं हो सकीं';

  @override
  String get errGenerate => 'नहीं बन सका';

  @override
  String get errTimeoutSend =>
      'बहुत समय लगा, इसलिए नहीं भेजा जा सका। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errSend => 'भेजा नहीं जा सका';

  @override
  String get settingsNotificationSection => 'सूचनाएँ';

  @override
  String get settingsNotificationAllow => 'सूचनाओं की अनुमति दें';

  @override
  String get settingsNotificationAllowSubtitle =>
      'पूछताछ के जवाब आदि की सूचना पाएँ';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get aiConsentTitle => 'AI को भेजने से पहले';

  @override
  String get aiConsentBody =>
      'AI से लिखवाने के लिए, नीचे दी गई जानकारी एक बाहरी AI सेवा को भेजी जाती है।\n\n■ क्या भेजा जाता है\n• आपकी चुनी हुई फ़ोटो (इमेज और खींचने की तारीख़ व समय; जगह नहीं भेजी जाती)\n• आपके चुने हुए नोट और X पोस्ट\n• आपका चुना हुआ गतिविधि इतिहास (जगहों के नाम, समय और सफ़र; पता भेजना चुनने पर पता भी)\n• समीक्षा या सलाह के लिए इस्तेमाल होने वाली डायरियाँ\n• AI के लिए आपके निर्देश, जैसे लिखने का तरीका\n\n■ किसे भेजा जाता है\nडेवलपर के सर्वर (Amazon Web Services) के ज़रिए आपके चुने हुए AI को:\n• Gemini: Google\n• GPT: OpenAI\nअनुचित सामग्री की जाँच के लिए, टेक्स्ट OpenAI की Moderation सेवा को भी भेजा जाता है।\n\nभेजी गई सामग्री AI मॉडल को प्रशिक्षित करने में इस्तेमाल नहीं होती। दुरुपयोग की जाँच के लिए इसे कुछ समय तक रखा जा सकता है।\nअगर आप सहमत नहीं हैं, तो कुछ भी नहीं भेजा जाएगा।';

  @override
  String aiConsentRecipient(String recipient) {
    return 'इस बार भेजा जाएगा: $recipient';
  }

  @override
  String get aiConsentAgree => 'सहमत हूँ और भेजें';

  @override
  String get aiConsentAgreeAlways => 'सहमत हूँ और भेजें (फिर से न पूछें)';

  @override
  String get aiConsentDecline => 'सहमत नहीं हूँ';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'आपकी चुनी हुई सामग्री $recipient को भेजी जाएगी';
  }

  @override
  String get settingsAiConfirm => 'AI को भेजने से पहले पुष्टि करें';

  @override
  String get settingsAiConfirmSubtitle =>
      'हर बार देखें कि क्या और किसे भेजा जा रहा है';

  @override
  String get ageBlockedTitle => 'इस ऐप का उपयोग नहीं किया जा सकता';

  @override
  String get ageBlockedBody =>
      'यह ऐप 13 वर्ष या उससे अधिक उम्र के लोगों के लिए है। आपके खाते की आयु की जानकारी के आधार पर, आप इसका उपयोग नहीं कर सकते। आपकी समझ के लिए धन्यवाद।';
}
