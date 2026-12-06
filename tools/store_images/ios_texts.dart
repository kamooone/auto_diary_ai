// iOSの掲載画像だけにある2枚(9枚目: ひとことメモ、10枚目: AIに相談)の文章。母語話者の確認なし
// copies: (見出し, 小見出し)。reply: AIの返答。proposal: AIが提案する書き方
import 'package:auto_diary_ai/core/language/app_language.dart';

class IosExtraTexts {
  const IosExtraTexts({required this.memo, required this.consult, required this.reply, required this.proposal});
  final (String, String) memo, consult;
  final String reply, proposal;
}

const iosExtraTexts = <AppLanguage, IosExtraTexts>{
  AppLanguage.en: IosExtraTexts(
    memo: ("Jot down a thought\nas a quick note", "Even on days too small for a diary"),
    consult: ("Decide how to write\nby chatting with AI", "Match the style and length to you"),
    reply: "Your diaries are mostly calm everyday moments: walks, cafes and reading. There is little repetition and a moderate amount, so a read organized into chapters by theme is a good fit.",
    proposal: "Write it as prose in three chapters: \"Walk\", \"Cafe\" and \"Night\". About 800 characters in total, in a polite tone, with a date on each event.",
  ),
  AppLanguage.zhHans: IosExtraTexts(
    memo: ("想到什么，\n随手记下来", "不到写日记的日子，也能留下"),
    consult: ("日记怎么写，\n和AI商量着定", "文体和长度，随你喜欢"),
    reply: "所选日记以散步、咖啡馆、读书等平静的日常为主。重复较少、篇幅适中，建议按主题分章，整理成一篇读物。",
    proposal: "请用文章形式，分成“散步”“咖啡馆”“夜晚”三章。全文约800字，用礼貌的语气，并为每件事标上日期。",
  ),
  AppLanguage.zhHant: IosExtraTexts(
    memo: ("想到什麼，\n隨手記下來", "不到寫日記的日子，也能留下"),
    consult: ("日記怎麼寫，\n和AI商量著定", "文體和長度，隨你喜歡"),
    reply: "所選日記以散步、咖啡廳、閱讀等平靜的日常為主。重複較少、篇幅適中，建議按主題分章，整理成一篇讀物。",
    proposal: "請用文章形式，分成「散步」「咖啡廳」「夜晚」三章。全文約800字，用禮貌的語氣，並為每件事標上日期。",
  ),
  AppLanguage.ko: IosExtraTexts(
    memo: ("떠오른 생각은\n한마디 메모로", "일기를 쓸 만큼은 아닌 날도 남겨요"),
    consult: ("일기 쓰는 방식은\nAI와 상의해서 정해요", "문체와 길이를 취향에 맞춰서"),
    reply: "선택한 일기는 산책, 카페, 독서 등 잔잔한 일상이 중심이에요. 반복이 적고 분량은 보통이라, 주제별로 장을 나눈 읽을거리로 만드는 것을 추천해요.",
    proposal: "글로, 장은 ‘산책’ ‘카페’ ‘밤’ 3장으로 나눠 주세요. 전체 약 800자, 존댓말로, 각 일에 날짜를 붙여 주세요.",
  ),
  AppLanguage.vi: IosExtraTexts(
    memo: ("Điều chợt nghĩ ra,\nghi nhanh thành ghi chú", "Cả những ngày chưa đủ để viết nhật ký"),
    consult: ("Cách viết nhật ký,\nbàn với AI rồi quyết", "Văn phong và độ dài theo ý bạn"),
    reply: "Các nhật ký đã chọn chủ yếu là những sự việc bình yên thường ngày như đi dạo, quán cà phê, đọc sách. Ít lặp lại và dung lượng vừa phải, nên nên làm thành một bài đọc chia chương theo chủ đề.",
    proposal: "Hãy viết thành văn xuôi, chia thành 3 chương: \"Đi dạo\", \"Quán cà phê\", \"Buổi tối\". Tổng cộng khoảng 800 chữ, giọng lịch sự, kèm ngày cho từng sự việc.",
  ),
  AppLanguage.ptBr: IosExtraTexts(
    memo: ("Uma ideia que surgiu?\nAnote como nota rápida", "Até os dias pequenos demais para um diário"),
    consult: ("Decida como escrever\nconversando com a IA", "Estilo e tamanho do seu jeito"),
    reply: "Os diários escolhidos tratam de momentos calmos do dia a dia: passeios, cafés e leitura. Há pouca repetição e o volume é médio, então vale organizar em capítulos por tema.",
    proposal: "Escreva em prosa, dividido em três capítulos: \"Passeio\", \"Café\" e \"Noite\". Cerca de 800 caracteres no total, em tom educado, com a data em cada acontecimento.",
  ),
  AppLanguage.es: IosExtraTexts(
    memo: ("¿Se te ocurrió algo?\nAnótalo como nota rápida", "Incluso los días que no dan para un diario"),
    consult: ("Decide cómo escribirlo\nconversando con la IA", "Estilo y extensión a tu gusto"),
    reply: "Los diarios elegidos tratan de momentos tranquilos del día a día: paseos, cafés y lectura. Hay poca repetición y un volumen medio, así que conviene hacer una lectura con capítulos por tema.",
    proposal: "Escríbelo en prosa, dividido en tres capítulos: «Paseo», «Café» y «Noche». Unos 800 caracteres en total, en tono cortés, con la fecha de cada suceso.",
  ),
  AppLanguage.id: IosExtraTexts(
    memo: ("Ide yang terlintas,\ncatat sebagai memo singkat", "Hari yang terlalu sederhana pun bisa disimpan"),
    consult: ("Cara menulis diari,\nputuskan bersama AI", "Gaya dan panjang sesuai seleramu"),
    reply: "Diari yang dipilih berisi hal-hal tenang sehari-hari seperti jalan-jalan, kafe, dan membaca. Sedikit pengulangan dan jumlahnya sedang, jadi cocok dijadikan bacaan berbab per tema.",
    proposal: "Tulis dalam bentuk prosa, bagi menjadi tiga bab: \"Jalan-jalan\", \"Kafe\", dan \"Malam\". Sekitar 800 karakter secara keseluruhan, nada sopan, dengan tanggal pada setiap kejadian.",
  ),
  AppLanguage.hi: IosExtraTexts(
    memo: ("जो मन में आए,\nझट से नोट कर लें", "डायरी लायक न लगने वाले दिन भी सहेजें"),
    consult: ("डायरी कैसे लिखनी है,\nAI से पूछकर तय करें", "शैली और लंबाई अपनी पसंद से"),
    reply: "चुनी हुई डायरी में टहलना, कैफ़े और पढ़ना जैसे शांत रोज़मर्रा के पल हैं। दोहराव कम है और मात्रा मध्यम है, इसलिए विषय के अनुसार अध्यायों में बाँटकर पढ़ने की सामग्री बनाना अच्छा रहेगा।",
    proposal: "गद्य में लिखें और \"टहलना\", \"कैफ़े\", \"रात\" तीन अध्यायों में बाँटें। कुल मिलाकर लगभग 800 अक्षर, विनम्र लहजे में, और हर घटना के साथ तारीख़ दें।",
  ),
  AppLanguage.de: IosExtraTexts(
    memo: ("Ein Gedanke?\nNotier ihn als Kurznotiz", "Auch für Tage, die kein Tagebuch füllen"),
    consult: ("Wie du schreibst,\nklärst du mit der KI", "Stil und Länge ganz nach Wunsch"),
    reply: "Die gewählten Tagebücher handeln von ruhigen Alltagsmomenten wie Spaziergängen, Cafés und Lesen. Es gibt wenig Wiederholung und eine mittlere Menge, daher passt ein Lesestück mit Kapiteln nach Themen.",
    proposal: "Schreibe es als Fließtext in drei Kapiteln: „Spaziergang“, „Café“ und „Abend“. Insgesamt etwa 800 Zeichen, höflicher Ton, mit Datum bei jedem Ereignis.",
  ),
  AppLanguage.fr: IosExtraTexts(
    memo: ("Une idée en tête ?\nNotez-la en note rapide", "Même les jours trop simples pour un journal"),
    consult: ("Choisissez comment écrire\nen discutant avec l'IA", "Style et longueur à votre goût"),
    reply: "Les journaux choisis parlent surtout de moments calmes du quotidien : balades, cafés et lecture. Il y a peu de répétitions et un volume moyen, donc une lecture en chapitres par thème convient bien.",
    proposal: "Écrivez en prose, en trois chapitres : « Balade », « Café » et « Soir ». Environ 800 caractères au total, sur un ton poli, avec la date de chaque événement.",
  ),
};
