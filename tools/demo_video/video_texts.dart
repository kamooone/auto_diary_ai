// iOSのアプリのプレビュー(動画)の、日本語以外の文言
// 画面の文言は arb から、日記の一覧・Xの投稿などは tools/store_images/texts.dart から出る。
// ここには、動画の中だけで使う字幕と見本の文を置く(日本語は frames_test.dart に直接書いてある)
import 'package:auto_diary_ai/core/language/app_language.dart';

class VideoTexts {
  const VideoTexts({
    required this.pick,
    required this.writes,
    required this.ready,
    required this.recap,
    required this.activity,
    required this.notes,
    required this.xTitle,
    required this.xSub,
    required this.calendar,
    required this.shared,
    required this.memos,
    required this.places,
    required this.longTitle,
    required this.longBody,
    required this.months,
    required this.summaryTitle,
    required this.summaryBody,
  });

  // 字幕
  final String pick, writes, ready, recap, activity, notes, xTitle, xSub, calendar;

  /// 共有したXの投稿(6つ)・ひとことメモ(6つ)
  final List<String> shared, memos;

  /// 自宅・公園・カフェ・本屋
  final List<String> places;

  /// AIが書いた日記
  final String longTitle, longBody;

  /// 振り返りに足す、10月の日記の題(8つ)
  final List<String> months;

  /// 振り返り日記
  final String summaryTitle, summaryBody;
}

const videoTexts = <AppLanguage, VideoTexts>{
  AppLanguage.en: VideoTexts(
    pick: "Pick your material,\nlet the AI write",
    writes: "The AI writes\nyour diary",
    ready: "Your diary\nis ready",
    recap: "Turn your diaries\ninto a recap",
    activity: "Activity history\nRecords places and moves",
    notes: "Quick notes\nJot down ideas anytime",
    xTitle: "Import your past X posts\nand revisit them",
    xSub: "Just choose your X archive file",
    calendar: "Jump back to any day\nwith the calendar",
    shared: ["The autumn leaves in the park were beautiful.", "The smell of fresh bread.", "A short break at the cafe.", "Found the book I had been looking for.", "A long chat with an old friend.", "Stopped to watch the sunset."],
    memos: ["The cool morning air felt great.", "The autumn leaves were at their peak.", "Sat on a bench for a while.", "Read slowly at the cafe by the station.", "The sandwich for lunch was great.", "Bought small flowers on the way home."],
    places: ["Home", "Central Park", "Station Cafe", "Station Bookstore"],
    longTitle: "Autumn leaves in the park, and a day with a friend",
    longBody: "The cool morning air felt wonderful, so I walked to Central Park. The autumn leaves were at their peak, and the red and yellow trees were beautiful. I sat on a bench and watched the leaves sway in the wind for a while.\n\n"
        "Then I went to the cafe by the station. It smelled of fresh bread, and I chose a sandwich for lunch. Reading slowly over a warm cup of coffee felt like more of a luxury than I expected.\n\n"
        "In the afternoon, I stopped by the bookstore and found a book I had wanted for a long time. I also met an old friend for the first time in a while, and we talked about everything from recent news to old memories.\n\n"
        "On the way home, I stopped to watch the sunset. I bought some small flowers and put them in my room, and the afterglow of the day seemed to last a little longer. An ordinary day that I want to remember again and again.",
    months: ["A walk on a clear autumn day", "A long walk in new shoes", "Two movies at home", "The scent of sweet olive", "Helped a friend move", "Day trip to a hot spring", "Rearranged my room on a rainy day", "Seasonal fruit at the morning market"],
    summaryTitle: "Looking back on October and November 2026",
    summaryBody: "■ Two months through the seasons\nIn October, the scent of sweet olive told me autumn had come, and I walked through the shopping street on clear days. One day I went a little farther in my new shoes. In November, the leaves turned, and I went to the park to enjoy the colors.\n\n"
        "■ Places I went\nA day trip to a hot spring, a short trip to the sea, and a museum with my family. None of them were far, but each one gave me a fresh start.\n\n"
        "■ People and food\nI helped a friend move and enjoyed a long-awaited lunch. I picked seasonal fruit at the morning market and visited the bakery between meetings. Finding a new cafe was a happy surprise.\n\n"
        "■ Quiet time\nRearranging my room on a rainy day, movies at home, and reading at the library. Some nights I went to bed early, and I found time to take care of myself.\n\n"
        "■ Looking ahead\nThese two months had a good balance of days out and days at home. I want to keep noting small discoveries next season too.",
  ),
  AppLanguage.zhHans: VideoTexts(
    pick: "选好素材，\n交给AI来写",
    writes: "AI为你\n写日记",
    ready: "日记\n完成了",
    recap: "把积累的日记，\n整理成回顾",
    activity: "行动记录\n记下去过的地方和移动",
    notes: "随手记\n想到什么，马上记下",
    xTitle: "过去的X帖子，\n也能导入重温",
    xSub: "只需选择X的存档文件，轻松导入",
    calendar: "打开日历，\n马上回到那一天",
    shared: ["公园的红叶很美。", "刚出炉的面包好香。", "在咖啡馆歇一会儿。", "在书店找到了一直想要的书。", "和老朋友聊了很久。", "忍不住停下来看晚霞。"],
    memos: ["早晨的空气凉爽，很舒服。", "公园的红叶正是最美的时候。", "在长椅上发了一会儿呆。", "在车站前的咖啡馆安静地看书。", "午饭的三明治很好吃。", "回家路上在花店买了小花。"],
    places: ["家", "中央公园", "车站前的咖啡馆", "车站前的书店"],
    longTitle: "红叶公园，与朋友共度的一天",
    longBody: "早晨的空气凉爽宜人，我步行去了中央公园。公园的红叶正是最美的时候，红色和黄色的树叶非常漂亮。我坐在长椅上，静静地看着树叶在风中摇曳。\n\n"
        "之后去了车站前的咖啡馆。店里飘着刚出炉的面包香，午饭我选了三明治。一边喝着热咖啡一边慢慢看书，比想象中还要奢侈。\n\n"
        "下午顺路去了书店，找到了一直想要的那本书。还和好久不见的朋友见了面，从近况聊到往事，不知不觉聊了很久。\n\n"
        "回家的路上，我忍不住停下来看晚霞。在花店买了小花带回家，摆在房间里，今天的余韵好像也延长了一些。看似平凡，却想一再回味的一天。",
    months: ["秋高气爽，逛商店街", "穿着新鞋走得远一些", "在家看了两部电影", "闻到了桂花香", "帮朋友搬家", "温泉一日游", "雨天重新布置房间", "在早市买了时令水果"],
    summaryTitle: "2026年10月〜11月的回顾",
    summaryBody: "■ 走过季节的两个月\n10月，桂花香告诉我秋天来了，我在晴朗的日子里逛了商店街，也穿着新鞋走得远一些。11月红叶渐深，我去公园慢慢欣赏了缤纷的景色。\n\n"
        "■ 去过的地方\n温泉一日游、去海边的小旅行、和家人一起去的美术馆。都不算远，却都让心情焕然一新。\n\n"
        "■ 人与美食\n帮朋友搬了家，也享受了久违的午餐。在早市挑选时令水果，开会间隙去了车站前的面包店。发现一家新咖啡馆，也是件开心的事。\n\n"
        "■ 安静的时光\n雨天重新布置房间、在家看电影、在图书馆读书。也有早早睡下的夜晚，在忙碌之中给自己留出了调整的时间。\n\n"
        "■ 接下来\n这两个月，出门的日子和在家的日子平衡得很好。下一个季节，也想继续记录小小的发现。",
  ),
  AppLanguage.zhHant: VideoTexts(
    pick: "選好素材，\n交給AI來寫",
    writes: "AI為你\n寫日記",
    ready: "日記\n完成了",
    recap: "把累積的日記，\n整理成回顧",
    activity: "行動紀錄\n記下去過的地方和移動",
    notes: "隨手記\n想到什麼，馬上記下",
    xTitle: "過去的X貼文，\n也能匯入重溫",
    xSub: "只要選擇X的封存檔案，輕鬆匯入",
    calendar: "打開日曆，\n馬上回到那一天",
    shared: ["公園的紅葉很美。", "剛出爐的麵包好香。", "在咖啡廳歇一會兒。", "在書店找到了一直想要的書。", "和老朋友聊了很久。", "忍不住停下來看晚霞。"],
    memos: ["早晨的空氣涼爽，很舒服。", "公園的紅葉正是最美的時候。", "在長椅上發了一會兒呆。", "在車站前的咖啡廳安靜地看書。", "午餐的三明治很好吃。", "回家路上在花店買了小花。"],
    places: ["家", "中央公園", "車站前的咖啡廳", "車站前的書店"],
    longTitle: "紅葉公園，與朋友共度的一天",
    longBody: "早晨的空氣涼爽宜人，我步行去了中央公園。公園的紅葉正是最美的時候，紅色和黃色的樹葉非常漂亮。我坐在長椅上，靜靜地看著樹葉在風中搖曳。\n\n"
        "之後去了車站前的咖啡廳。店裡飄著剛出爐的麵包香，午餐我選了三明治。一邊喝著熱咖啡一邊慢慢看書，比想像中還要奢侈。\n\n"
        "下午順路去了書店，找到了一直想要的那本書。還和好久不見的朋友見了面，從近況聊到往事，不知不覺聊了很久。\n\n"
        "回家的路上，我忍不住停下來看晚霞。在花店買了小花帶回家，擺在房間裡，今天的餘韻好像也延長了一些。看似平凡，卻想一再回味的一天。",
    months: ["秋高氣爽，逛商店街", "穿著新鞋走得遠一些", "在家看了兩部電影", "聞到了桂花香", "幫朋友搬家", "溫泉一日遊", "雨天重新佈置房間", "在早市買了當季水果"],
    summaryTitle: "2026年10月〜11月的回顧",
    summaryBody: "■ 走過季節的兩個月\n10月，桂花香告訴我秋天來了，我在晴朗的日子裡逛了商店街，也穿著新鞋走得遠一些。11月紅葉漸深，我去公園慢慢欣賞了繽紛的景色。\n\n"
        "■ 去過的地方\n溫泉一日遊、去海邊的小旅行、和家人一起去的美術館。都不算遠，卻都讓心情煥然一新。\n\n"
        "■ 人與美食\n幫朋友搬了家，也享受了久違的午餐。在早市挑選當季水果，開會空檔去了車站前的麵包店。發現一家新咖啡廳，也是件開心的事。\n\n"
        "■ 安靜的時光\n雨天重新佈置房間、在家看電影、在圖書館讀書。也有早早睡下的夜晚，在忙碌之中給自己留出了調整的時間。\n\n"
        "■ 接下來\n這兩個月，出門的日子和在家的日子平衡得很好。下一個季節，也想繼續記錄小小的發現。",
  ),
  AppLanguage.ko: VideoTexts(
    pick: "재료를 고르고\nAI에게 맡겨요",
    writes: "AI가\n일기를 써요",
    ready: "일기\n완성",
    recap: "쌓인 일기로\n돌아보기 일기도",
    activity: "행동 기록\n다녀온 곳과 이동을 기록",
    notes: "한마디 메모\n떠오를 때 바로",
    xTitle: "X의 지난 게시물도\n가져와서 다시 보기",
    xSub: "X 아카이브 파일만 고르면 간단히 가져오기",
    calendar: "달력에서 그날로\n바로 돌아가요",
    shared: ["공원의 단풍이 예뻤다.", "갓 구운 빵 냄새가 좋다.", "카페에서 잠시 한숨 돌렸다.", "서점에서 찾던 책을 발견했다.", "오랜만에 친구와 긴 수다.", "노을에 저절로 발길이 멈췄다."],
    memos: ["아침 공기가 서늘해서 기분 좋다.", "공원의 단풍이 한창이었다.", "벤치에서 한동안 멍하니 있었다.", "역 앞 카페에서 느긋하게 독서.", "점심 샌드위치가 맛있었다.", "돌아오는 길에 꽃집에서 작은 꽃을 샀다."],
    places: ["집", "중앙공원", "역 앞 카페", "역 앞 서점"],
    longTitle: "단풍 든 공원과 친구와 보낸 하루",
    longBody: "아침 공기가 서늘하고 상쾌해서 중앙공원까지 걸어갔다. 공원의 단풍은 마침 한창이었고, 빨갛고 노랗게 물든 잎이 정말 예뻤다. 벤치에 앉아 바람에 흔들리는 잎을 한동안 멍하니 바라보았다.\n\n"
        "그다음에는 역 앞 카페로 갔다. 갓 구운 빵 냄새가 좋아서 점심으로 샌드위치를 골랐다. 따뜻한 커피를 마시며 천천히 책을 읽는 시간은 생각보다 훨씬 사치스러웠다.\n\n"
        "오후에는 역 앞 서점에 들러 계속 궁금했던 책을 찾았다. 오랜만에 친구도 만나서 근황부터 옛날이야기까지, 정신을 차려 보니 한참을 이야기하고 있었다.\n\n"
        "돌아오는 길에는 노을에 저절로 발길이 멈췄다. 꽃집에서 작은 꽃을 사 와서 방에 꽂아 두니 오늘의 여운이 조금 더 길게 이어지는 것 같았다. 별것 아닌 듯해도 몇 번이고 떠올리고 싶은 하루였다.",
    months: ["맑은 가을날 상점가 산책", "새 신발로 조금 멀리까지", "집에서 영화 두 편", "금목서 향기를 느꼈다", "친구의 이사를 도왔다", "온천 당일치기 여행", "비 오는 날 방 꾸미기", "아침 시장에서 제철 과일"],
    summaryTitle: "2026년 10월~11월 돌아보기",
    summaryBody: "■ 계절을 걸은 두 달\n10월에는 금목서 향기로 가을이 온 것을 느끼고, 맑은 날 상점가를 걸었다. 새 신발을 신고 조금 멀리 나간 날도 있었다. 11월에 들어서자 단풍이 짙어져, 공원까지 가서 물든 풍경을 천천히 바라보았다.\n\n"
        "■ 다녀온 곳\n온천 당일치기 여행, 바다로의 짧은 나들이, 가족과 함께 간 미술관. 모두 멀지 않은 곳이었지만 기분을 바꾸는 계기가 되었다.\n\n"
        "■ 사람과 음식\n친구의 이사를 돕고, 오랜만의 점심도 즐겼다. 아침 시장에서 제철 과일을 고르고, 회의 사이에는 역 앞 빵집에 들렀다. 새로운 카페를 발견한 것도 기쁜 일이었다.\n\n"
        "■ 조용한 시간\n비 오는 날의 방 꾸미기, 집에서 본 영화, 도서관에서의 독서. 일찍 잠든 밤도 있었고, 바쁜 와중에도 나를 돌보는 시간을 가질 수 있었다.\n\n"
        "■ 앞으로\n밖에 나가는 날과 집에서 보내는 날의 균형이 좋은 두 달이었다. 다음 계절에도 작은 발견을 남겨 가고 싶다.",
  ),
  AppLanguage.vi: VideoTexts(
    pick: "Chọn tư liệu,\nđể AI viết giúp",
    writes: "AI viết\nnhật ký cho bạn",
    ready: "Nhật ký\nđã xong",
    recap: "Từ nhật ký đã viết,\ntạo bản nhìn lại",
    activity: "Lịch sử hoạt động\nGhi lại nơi đến, đường đi",
    notes: "Ghi chú nhanh\nChợt nghĩ ra là ghi ngay",
    xTitle: "Nhập bài đăng X cũ\nđể xem lại",
    xSub: "Chỉ cần chọn tệp lưu trữ X",
    calendar: "Trở về ngày bất kỳ\nbằng lịch",
    shared: ["Lá mùa thu trong công viên thật đẹp.", "Mùi bánh mì mới nướng thơm quá.", "Nghỉ chân một chút ở quán cà phê.", "Tìm được cuốn sách mình muốn ở hiệu sách.", "Trò chuyện thật lâu với bạn cũ.", "Dừng chân ngắm hoàng hôn."],
    memos: ["Không khí buổi sáng mát lạnh, thật dễ chịu.", "Lá thu trong công viên đang đẹp nhất.", "Ngồi thẩn thơ trên ghế đá một lúc.", "Đọc sách thong thả ở quán cà phê gần ga.", "Bánh sandwich bữa trưa rất ngon.", "Trên đường về mua mấy bông hoa nhỏ."],
    places: ["Nhà", "Công viên Trung tâm", "Quán cà phê gần ga", "Hiệu sách gần ga"],
    longTitle: "Công viên mùa lá đỏ và một ngày bên bạn",
    longBody: "Buổi sáng không khí mát lạnh thật dễ chịu, nên tôi đi bộ đến Công viên Trung tâm. Lá thu đang vào độ đẹp nhất, những tán cây đỏ và vàng thật rực rỡ. Tôi ngồi trên ghế đá, lặng ngắm lá đung đưa trong gió một lúc lâu.\n\n"
        "Sau đó tôi đến quán cà phê gần ga. Mùi bánh mì mới nướng thơm lừng, bữa trưa tôi chọn bánh sandwich. Vừa nhâm nhi cà phê nóng vừa thong thả đọc sách là một sự xa xỉ hơn tôi tưởng.\n\n"
        "Buổi chiều tôi ghé hiệu sách và tìm được cuốn sách mình mong từ lâu. Tôi còn gặp lại một người bạn cũ, hai đứa nói từ chuyện gần đây đến chuyện ngày xưa, chẳng mấy chốc đã rất lâu.\n\n"
        "Trên đường về, tôi dừng chân ngắm hoàng hôn. Tôi mua vài bông hoa nhỏ mang về cắm trong phòng, và dư âm của ngày hôm nay như kéo dài thêm một chút. Một ngày bình thường nhưng muốn nhớ lại mãi.",
    months: ["Dạo phố ngày thu trong xanh", "Đi xa hơn với đôi giày mới", "Xem hai bộ phim ở nhà", "Hương hoa mộc thoảng qua", "Giúp bạn chuyển nhà", "Tắm suối nước nóng trong ngày", "Sắp xếp lại phòng ngày mưa", "Trái cây theo mùa ở chợ sáng"],
    summaryTitle: "Nhìn lại tháng 10 – 11/2026",
    summaryBody: "■ Hai tháng đi qua mùa\nTháng 10, hương hoa mộc báo hiệu mùa thu đã đến, tôi dạo phố trong những ngày trời trong. Có hôm tôi còn đi xa hơn với đôi giày mới. Sang tháng 11, lá đỏ dần, tôi ra công viên ngắm cảnh sắc thật chậm rãi.\n\n"
        "■ Những nơi đã đến\nMột chuyến tắm suối nước nóng trong ngày, chuyến đi biển ngắn và bảo tàng cùng gia đình. Không nơi nào quá xa, nhưng nơi nào cũng giúp tôi đổi gió.\n\n"
        "■ Con người và ẩm thực\nTôi giúp bạn chuyển nhà và có một bữa trưa mong đợi đã lâu. Ở chợ sáng tôi chọn trái cây theo mùa, giữa các cuộc họp thì ghé tiệm bánh gần ga. Tìm được một quán cà phê mới cũng là niềm vui.\n\n"
        "■ Những phút giây tĩnh lặng\nSắp xếp lại phòng ngày mưa, xem phim ở nhà, đọc sách ở thư viện. Có những đêm đi ngủ sớm, và giữa bận rộn tôi vẫn có thời gian chăm sóc bản thân.\n\n"
        "■ Sắp tới\nHai tháng cân bằng giữa những ngày ra ngoài và những ngày ở nhà. Mùa tới, tôi vẫn muốn ghi lại những khám phá nhỏ.",
  ),
  AppLanguage.ptBr: VideoTexts(
    pick: "Escolha o material,\ne a IA escreve",
    writes: "A IA escreve\nseu diário",
    ready: "Seu diário\nestá pronto",
    recap: "Transforme seus diários\nem uma retrospectiva",
    activity: "Histórico de atividades\nRegistra lugares e trajetos",
    notes: "Notas rápidas\nAnote ideias na hora",
    xTitle: "Importe seus posts\nantigos do X e reveja",
    xSub: "É só escolher o arquivo do X",
    calendar: "Volte a qualquer dia\npelo calendário",
    shared: ["As folhas de outono no parque estavam lindas.", "O cheiro de pão fresquinho.", "Uma pausa no café.", "Achei o livro que eu procurava.", "Uma longa conversa com um velho amigo.", "Parei para ver o pôr do sol."],
    memos: ["O ar fresco da manhã estava ótimo.", "As folhas de outono estavam no auge.", "Fiquei um tempo sentado no banco.", "Li com calma no café perto da estação.", "O sanduíche do almoço estava ótimo.", "Comprei flores pequenas na volta."],
    places: ["Casa", "Parque Central", "Café da Estação", "Livraria da Estação"],
    longTitle: "Folhas de outono no parque e um dia com um amigo",
    longBody: "O ar fresco da manhã estava uma delícia, então fui a pé até o Parque Central. As folhas de outono estavam no auge, e as árvores vermelhas e amarelas estavam lindas. Sentei num banco e fiquei um bom tempo vendo as folhas balançarem ao vento.\n\n"
        "Depois fui ao café perto da estação. Tinha cheiro de pão fresquinho, e pedi um sanduíche no almoço. Ler com calma tomando um café quente foi um luxo maior do que eu esperava.\n\n"
        "À tarde passei na livraria e encontrei um livro que eu queria havia muito tempo. Também revi um velho amigo depois de um bom tempo, e conversamos sobre tudo, das novidades às lembranças antigas.\n\n"
        "No caminho de volta, parei para ver o pôr do sol. Comprei umas flores pequenas e coloquei no quarto, e a sensação do dia pareceu durar um pouco mais. Um dia comum que eu quero lembrar muitas vezes.",
    months: ["Passeio num dia claro de outono", "Mais longe com sapatos novos", "Dois filmes em casa", "O perfume do osmanto", "Ajudei um amigo na mudança", "Bate-volta a uma fonte termal", "Mudei o quarto num dia de chuva", "Frutas da estação na feira"],
    summaryTitle: "Retrospectiva de outubro e novembro de 2026",
    summaryBody: "■ Dois meses pelas estações\nEm outubro, o perfume do osmanto anunciou o outono, e caminhei pelas ruas de comércio em dias claros. Num dia fui um pouco mais longe com sapatos novos. Em novembro, as folhas mudaram de cor, e fui ao parque apreciar as cores com calma.\n\n"
        "■ Lugares que visitei\nUm bate-volta a uma fonte termal, uma pequena viagem ao mar e um museu com a família. Nenhum era longe, mas cada um me deu um novo ânimo.\n\n"
        "■ Pessoas e comida\nAjudei um amigo na mudança e aproveitei um almoço muito esperado. Escolhi frutas da estação na feira e passei na padaria entre reuniões. Descobrir um café novo foi uma alegria.\n\n"
        "■ Momentos tranquilos\nMudar o quarto num dia de chuva, filmes em casa e leitura na biblioteca. Em algumas noites dormi cedo e consegui cuidar de mim no meio da correria.\n\n"
        "■ Daqui para frente\nForam dois meses com um bom equilíbrio entre dias fora e dias em casa. Na próxima estação, quero continuar registrando pequenas descobertas.",
  ),
  AppLanguage.es: VideoTexts(
    pick: "Elige el material\ny la IA escribe",
    writes: "La IA escribe\ntu diario",
    ready: "Tu diario\nestá listo",
    recap: "Convierte tus diarios\nen un resumen",
    activity: "Historial de actividad\nGuarda lugares y trayectos",
    notes: "Notas rápidas\nApunta tus ideas al momento",
    xTitle: "Importa tus posts\nantiguos de X",
    xSub: "Solo elige tu archivo de X",
    calendar: "Vuelve a cualquier día\ncon el calendario",
    shared: ["Las hojas de otoño del parque estaban preciosas.", "El olor a pan recién hecho.", "Una pausa en la cafetería.", "Encontré el libro que buscaba.", "Una larga charla con un viejo amigo.", "Me detuve a ver el atardecer."],
    memos: ["El aire fresco de la mañana era agradable.", "Las hojas de otoño estaban en su mejor momento.", "Me quedé un rato en un banco.", "Leí tranquilo en el café de la estación.", "El sándwich del almuerzo estaba buenísimo.", "Compré unas flores al volver."],
    places: ["Casa", "Parque Central", "Café de la estación", "Librería de la estación"],
    longTitle: "Hojas de otoño en el parque y un día con un amigo",
    longBody: "El aire fresco de la mañana era tan agradable que fui caminando al Parque Central. Las hojas de otoño estaban en su mejor momento, y los árboles rojos y amarillos eran preciosos. Me senté en un banco y miré un buen rato cómo las hojas se mecían con el viento.\n\n"
        "Después fui al café de la estación. Olía a pan recién hecho, y para almorzar elegí un sándwich. Leer con calma con un café caliente fue un lujo mayor de lo que esperaba.\n\n"
        "Por la tarde pasé por la librería y encontré un libro que quería desde hacía tiempo. También vi a un viejo amigo después de mucho tiempo, y hablamos de todo, desde novedades hasta viejos recuerdos.\n\n"
        "De camino a casa, me detuve a ver el atardecer. Compré unas flores pequeñas y las puse en mi habitación, y la sensación del día pareció durar un poco más. Un día normal que quiero recordar una y otra vez.",
    months: ["Paseo en un día claro de otoño", "Más lejos con zapatos nuevos", "Dos películas en casa", "El aroma del osmanto", "Ayudé a un amigo a mudarse", "Excursión a unas aguas termales", "Cambié mi cuarto un día de lluvia", "Fruta de temporada en el mercado"],
    summaryTitle: "Resumen de octubre y noviembre de 2026",
    summaryBody: "■ Dos meses a través de las estaciones\nEn octubre, el aroma del osmanto me anunció el otoño, y caminé por las calles comerciales en días despejados. Un día fui un poco más lejos con zapatos nuevos. En noviembre cambiaron las hojas, y fui al parque a disfrutar de los colores con calma.\n\n"
        "■ Lugares que visité\nUna excursión a unas aguas termales, un pequeño viaje al mar y un museo con mi familia. Ninguno estaba lejos, pero cada uno me ayudó a desconectar.\n\n"
        "■ Personas y comida\nAyudé a un amigo a mudarse y disfruté de un almuerzo muy esperado. Elegí fruta de temporada en el mercado y pasé por la panadería entre reuniones. Descubrir un café nuevo fue una alegría.\n\n"
        "■ Momentos tranquilos\nCambiar mi cuarto un día de lluvia, películas en casa y lectura en la biblioteca. Algunas noches me acosté temprano y encontré tiempo para cuidarme.\n\n"
        "■ Lo que viene\nFueron dos meses con un buen equilibrio entre días fuera y días en casa. La próxima estación también quiero seguir anotando pequeños descubrimientos.",
  ),
  AppLanguage.id: VideoTexts(
    pick: "Pilih bahannya,\nbiar AI yang menulis",
    writes: "AI menulis\ndiarimu",
    ready: "Diarimu\nsudah jadi",
    recap: "Rangkum diarimu\nmenjadi kilas balik",
    activity: "Riwayat aktivitas\nMencatat tempat dan perjalanan",
    notes: "Catatan singkat\nTulis ide kapan saja",
    xTitle: "Impor post X lama\nuntuk dilihat lagi",
    xSub: "Cukup pilih file arsip X",
    calendar: "Kembali ke hari apa pun\nlewat kalender",
    shared: ["Daun musim gugur di taman indah sekali.", "Aroma roti yang baru dipanggang.", "Istirahat sebentar di kafe.", "Menemukan buku yang kucari di toko buku.", "Mengobrol lama dengan teman lama.", "Berhenti sejenak melihat matahari terbenam."],
    memos: ["Udara pagi yang sejuk terasa nyaman.", "Daun musim gugur sedang indah-indahnya.", "Duduk melamun di bangku sebentar.", "Membaca santai di kafe dekat stasiun.", "Sandwich makan siang enak sekali.", "Beli bunga kecil saat pulang."],
    places: ["Rumah", "Taman Pusat", "Kafe dekat stasiun", "Toko buku dekat stasiun"],
    longTitle: "Daun musim gugur di taman dan sehari bersama teman",
    longBody: "Udara pagi yang sejuk terasa sangat nyaman, jadi aku berjalan kaki ke Taman Pusat. Daun musim gugur sedang indah-indahnya, pepohonan merah dan kuning tampak begitu cantik. Aku duduk di bangku dan lama memandangi daun yang bergoyang tertiup angin.\n\n"
        "Setelah itu aku pergi ke kafe dekat stasiun. Tercium aroma roti yang baru dipanggang, dan untuk makan siang aku memilih sandwich. Membaca dengan santai sambil minum kopi hangat terasa jauh lebih mewah dari yang kukira.\n\n"
        "Sore harinya aku mampir ke toko buku dan menemukan buku yang sudah lama kuinginkan. Aku juga bertemu teman lama setelah sekian lama, dan kami mengobrol tentang banyak hal, dari kabar terbaru sampai kenangan lama.\n\n"
        "Dalam perjalanan pulang, aku berhenti sejenak melihat matahari terbenam. Aku membeli beberapa bunga kecil dan menaruhnya di kamar, dan rasanya suasana hari ini bertahan sedikit lebih lama. Hari biasa yang ingin kuingat lagi dan lagi.",
    months: ["Jalan-jalan di hari musim gugur yang cerah", "Lebih jauh dengan sepatu baru", "Dua film di rumah", "Harum bunga osmanthus", "Membantu teman pindahan", "Sehari ke pemandian air panas", "Menata ulang kamar saat hujan", "Buah musiman di pasar pagi"],
    summaryTitle: "Kilas balik Oktober–November 2026",
    summaryBody: "■ Dua bulan melewati musim\nDi bulan Oktober, harum bunga osmanthus menandai datangnya musim gugur, dan aku berjalan-jalan di kawasan pertokoan saat cuaca cerah. Suatu hari aku pergi sedikit lebih jauh dengan sepatu baru. Di bulan November daun mulai berubah warna, dan aku pergi ke taman untuk menikmatinya dengan tenang.\n\n"
        "■ Tempat yang dikunjungi\nPerjalanan sehari ke pemandian air panas, jalan-jalan singkat ke laut, dan museum bersama keluarga. Tidak ada yang jauh, tapi semuanya memberi suasana baru.\n\n"
        "■ Orang dan makanan\nAku membantu teman pindahan dan menikmati makan siang yang sudah lama dinanti. Aku memilih buah musiman di pasar pagi dan mampir ke toko roti di sela rapat. Menemukan kafe baru juga jadi kejutan menyenangkan.\n\n"
        "■ Waktu yang tenang\nMenata ulang kamar saat hujan, menonton film di rumah, dan membaca di perpustakaan. Ada malam-malam aku tidur lebih awal, dan aku tetap punya waktu untuk merawat diri di tengah kesibukan.\n\n"
        "■ Ke depan\nDua bulan ini seimbang antara hari di luar dan hari di rumah. Di musim berikutnya, aku ingin terus mencatat penemuan-penemuan kecil.",
  ),
  AppLanguage.hi: VideoTexts(
    pick: "सामग्री चुनें,\nबाकी AI पर छोड़ें",
    writes: "AI आपकी\nडायरी लिखता है",
    ready: "आपकी डायरी\nतैयार है",
    recap: "अपनी डायरियों से\nसमीक्षा बनाएँ",
    activity: "गतिविधि इतिहास\nगई जगहें और सफ़र दर्ज",
    notes: "झटपट नोट\nजब सूझे, तुरंत लिखें",
    xTitle: "पुरानी X पोस्ट भी\nलाकर फिर से देखें",
    xSub: "बस X की आर्काइव फ़ाइल चुनें",
    calendar: "कैलेंडर से\nकिसी भी दिन पर लौटें",
    shared: ["पार्क में पतझड़ के पत्ते बहुत सुंदर थे।", "ताज़ी ब्रेड की खुशबू।", "कैफ़े में थोड़ा आराम।", "किताबों की दुकान में वह किताब मिल गई।", "पुराने दोस्त से लंबी बातचीत।", "सूर्यास्त देखने के लिए रुक गया।"],
    memos: ["सुबह की ठंडी हवा बहुत अच्छी लगी।", "पार्क में पतझड़ के रंग अपने चरम पर थे।", "कुछ देर बेंच पर बैठा रहा।", "स्टेशन के पास कैफ़े में आराम से पढ़ा।", "दोपहर का सैंडविच बहुत स्वादिष्ट था।", "लौटते समय छोटे फूल खरीदे।"],
    places: ["घर", "सेंट्रल पार्क", "स्टेशन वाला कैफ़े", "स्टेशन वाली किताब दुकान"],
    longTitle: "पार्क के रंगीन पत्ते और दोस्त के साथ एक दिन",
    longBody: "सुबह की ठंडी हवा बहुत सुहानी थी, इसलिए मैं पैदल सेंट्रल पार्क गया। पतझड़ के पत्ते अपने सबसे सुंदर रंग में थे, लाल और पीले पेड़ बहुत खूबसूरत लग रहे थे। मैं एक बेंच पर बैठकर काफ़ी देर तक हवा में हिलते पत्तों को देखता रहा।\n\n"
        "फिर मैं स्टेशन के पास वाले कैफ़े गया। वहाँ ताज़ी ब्रेड की खुशबू थी, और दोपहर के खाने में मैंने सैंडविच लिया। गरम कॉफ़ी के साथ आराम से किताब पढ़ना उम्मीद से कहीं ज़्यादा सुकून भरा था।\n\n"
        "दोपहर बाद मैं किताबों की दुकान पर रुका और वह किताब मिल गई जिसे मैं लंबे समय से ढूँढ रहा था। बहुत दिनों बाद एक पुराने दोस्त से भी मिला, और हम हाल-चाल से लेकर पुरानी यादों तक, देर तक बातें करते रहे।\n\n"
        "घर लौटते हुए मैं सूर्यास्त देखने के लिए रुक गया। छोटे फूल खरीदकर कमरे में सजाए, तो लगा जैसे आज का एहसास थोड़ा और लंबा चल रहा है। एक साधारण दिन, जिसे बार-बार याद करने का मन करे।",
    months: ["साफ़ शरद दिन में बाज़ार की सैर", "नए जूतों में थोड़ा दूर तक", "घर पर दो फ़िल्में", "ओस्मैन्थस की खुशबू", "दोस्त की शिफ़्टिंग में मदद", "गर्म पानी के झरने की सैर", "बारिश के दिन कमरा सजाया", "सुबह के बाज़ार से मौसमी फल"],
    summaryTitle: "अक्टूबर–नवंबर 2026 की समीक्षा",
    summaryBody: "■ मौसमों के साथ दो महीने\nअक्टूबर में ओस्मैन्थस की खुशबू ने शरद के आने का एहसास कराया, और साफ़ दिनों में मैं बाज़ार की गलियों में घूमा। एक दिन नए जूतों में थोड़ा दूर तक भी गया। नवंबर में पत्तों के रंग बदले, और मैं पार्क जाकर आराम से उन रंगों को देखता रहा।\n\n"
        "■ जहाँ गया\nगर्म पानी के झरने की एक दिन की सैर, समुद्र की छोटी यात्रा और परिवार के साथ संग्रहालय। कोई भी जगह दूर नहीं थी, पर हर एक ने मन को ताज़ा कर दिया।\n\n"
        "■ लोग और खाना\nएक दोस्त की शिफ़्टिंग में मदद की और लंबे इंतज़ार के बाद साथ में लंच किया। सुबह के बाज़ार से मौसमी फल चुने और मीटिंग के बीच बेकरी गया। एक नया कैफ़े मिलना भी खुशी की बात थी।\n\n"
        "■ शांत पल\nबारिश के दिन कमरा सजाना, घर पर फ़िल्में और लाइब्रेरी में पढ़ना। कुछ रातें जल्दी सोया, और व्यस्तता के बीच भी अपने लिए समय निकाल पाया।\n\n"
        "■ आगे\nये दो महीने बाहर बिताए दिनों और घर के दिनों के बीच अच्छे संतुलन वाले रहे। अगले मौसम में भी छोटी-छोटी खोजें दर्ज करते रहना चाहता हूँ।",
  ),
  AppLanguage.de: VideoTexts(
    pick: "Material wählen,\ndie KI schreibt",
    writes: "Die KI schreibt\ndein Tagebuch",
    ready: "Dein Tagebuch\nist fertig",
    recap: "Aus Tagebüchern wird\nein Rückblick",
    activity: "Aktivitätsverlauf\nOrte und Wege festhalten",
    notes: "Schnelle Notizen\nIdeen sofort festhalten",
    xTitle: "Alte X-Posts\nimportieren und ansehen",
    xSub: "Einfach dein X-Archiv auswählen",
    calendar: "Mit dem Kalender\nzu jedem Tag zurück",
    shared: ["Das Herbstlaub im Park war wunderschön.", "Der Duft von frischem Brot.", "Eine kleine Pause im Café.", "Das Buch gefunden, das ich gesucht hatte.", "Langes Gespräch mit einem alten Freund.", "Für den Sonnenuntergang stehen geblieben."],
    memos: ["Die kühle Morgenluft tat gut.", "Das Herbstlaub war auf dem Höhepunkt.", "Eine Weile auf der Bank gesessen.", "Gemütlich im Café am Bahnhof gelesen.", "Das Sandwich zum Mittag war lecker.", "Auf dem Heimweg kleine Blumen gekauft."],
    places: ["Zuhause", "Stadtpark", "Café am Bahnhof", "Buchladen am Bahnhof"],
    longTitle: "Herbstlaub im Park und ein Tag mit einem Freund",
    longBody: "Die kühle Morgenluft tat so gut, dass ich zu Fuß zum Stadtpark ging. Das Herbstlaub war auf dem Höhepunkt, und die roten und gelben Bäume waren wunderschön. Ich setzte mich auf eine Bank und sah eine Weile zu, wie sich die Blätter im Wind wiegten.\n\n"
        "Danach ging ich ins Café am Bahnhof. Es duftete nach frischem Brot, und zum Mittag nahm ich ein Sandwich. In Ruhe bei einem warmen Kaffee zu lesen, war ein größerer Luxus, als ich gedacht hatte.\n\n"
        "Am Nachmittag schaute ich im Buchladen vorbei und fand ein Buch, das ich schon lange haben wollte. Ich traf auch einen alten Freund nach langer Zeit wieder, und wir redeten über alles, von Neuigkeiten bis zu alten Erinnerungen.\n\n"
        "Auf dem Heimweg blieb ich für den Sonnenuntergang stehen. Ich kaufte ein paar kleine Blumen und stellte sie ins Zimmer, und das Gefühl des Tages schien noch etwas länger anzuhalten. Ein gewöhnlicher Tag, an den ich mich immer wieder erinnern möchte.",
    months: ["Bummel an einem klaren Herbsttag", "Mit neuen Schuhen etwas weiter", "Zwei Filme zu Hause", "Der Duft der Duftblüte", "Einem Freund beim Umzug geholfen", "Tagesausflug in die Therme", "Zimmer umgestellt an einem Regentag", "Obst der Saison vom Wochenmarkt"],
    summaryTitle: "Rückblick auf Oktober und November 2026",
    summaryBody: "■ Zwei Monate durch die Jahreszeiten\nIm Oktober kündigte der Duft der Duftblüte den Herbst an, und ich bummelte an klaren Tagen durch die Einkaufsstraße. Einmal ging ich mit neuen Schuhen etwas weiter. Im November färbte sich das Laub, und ich genoss die Farben in Ruhe im Park.\n\n"
        "■ Orte, an denen ich war\nEin Tagesausflug in die Therme, ein kurzer Ausflug ans Meer und ein Museum mit der Familie. Nichts davon war weit, aber jeder Ausflug brachte frischen Wind.\n\n"
        "■ Menschen und Essen\nIch half einem Freund beim Umzug und genoss ein lang ersehntes Mittagessen. Auf dem Wochenmarkt suchte ich Obst der Saison aus, und zwischen Terminen ging ich zum Bäcker. Ein neues Café zu entdecken, war eine schöne Überraschung.\n\n"
        "■ Ruhige Zeit\nDas Zimmer an einem Regentag umstellen, Filme zu Hause und Lesen in der Bibliothek. An manchen Abenden ging ich früh schlafen und fand Zeit, auf mich zu achten.\n\n"
        "■ Ausblick\nDiese zwei Monate hatten eine gute Balance zwischen Tagen draußen und Tagen zu Hause. Auch in der nächsten Jahreszeit möchte ich kleine Entdeckungen festhalten.",
  ),
  AppLanguage.fr: VideoTexts(
    pick: "Choisissez le contenu,\nl'IA écrit",
    writes: "L'IA écrit\nvotre journal",
    ready: "Votre journal\nest prêt",
    recap: "Faites de vos journaux\nune rétrospective",
    activity: "Historique des activités\nLieux et trajets enregistrés",
    notes: "Notes rapides\nNotez vos idées sur le vif",
    xTitle: "Importez vos anciens\nposts X pour les revoir",
    xSub: "Choisissez simplement votre archive X",
    calendar: "Retrouvez chaque jour\ngrâce au calendrier",
    shared: ["Les feuilles d'automne du parc étaient magnifiques.", "L'odeur du pain tout chaud.", "Une petite pause au café.", "J'ai trouvé le livre que je cherchais.", "Une longue discussion avec un vieil ami.", "Arrêté pour admirer le coucher de soleil."],
    memos: ["L'air frais du matin faisait du bien.", "Les feuilles d'automne étaient à leur apogée.", "Assis un moment sur un banc.", "Lecture tranquille au café de la gare.", "Le sandwich du midi était délicieux.", "Acheté de petites fleurs en rentrant."],
    places: ["Maison", "Parc central", "Café de la gare", "Librairie de la gare"],
    longTitle: "Feuilles d'automne au parc et une journée avec un ami",
    longBody: "L'air frais du matin était si agréable que je suis allé à pied jusqu'au parc central. Les feuilles d'automne étaient à leur apogée, et les arbres rouges et jaunes étaient magnifiques. Assis sur un banc, j'ai longtemps regardé les feuilles se balancer dans le vent.\n\n"
        "Ensuite, je suis allé au café de la gare. Ça sentait le pain tout chaud, et j'ai pris un sandwich pour le déjeuner. Lire tranquillement avec un café chaud était un luxe plus grand que je ne l'imaginais.\n\n"
        "L'après-midi, je suis passé à la librairie et j'ai trouvé un livre que je voulais depuis longtemps. J'ai aussi revu un vieil ami après longtemps, et nous avons parlé de tout, des nouvelles récentes aux vieux souvenirs.\n\n"
        "Sur le chemin du retour, je me suis arrêté pour admirer le coucher de soleil. J'ai acheté quelques petites fleurs pour ma chambre, et l'écho de la journée a semblé durer un peu plus longtemps. Une journée ordinaire dont je veux me souvenir encore et encore.",
    months: ["Balade par un beau jour d'automne", "Plus loin avec mes nouvelles chaussures", "Deux films à la maison", "Le parfum de l'osmanthe", "Aidé un ami à déménager", "Journée aux sources chaudes", "Chambre réaménagée un jour de pluie", "Fruits de saison au marché"],
    summaryTitle: "Rétrospective d'octobre et novembre 2026",
    summaryBody: "■ Deux mois au fil des saisons\nEn octobre, le parfum de l'osmanthe a annoncé l'automne, et je me suis promené dans la rue commerçante par beau temps. Un jour, je suis allé un peu plus loin avec mes nouvelles chaussures. En novembre, les feuilles ont changé de couleur, et je suis allé au parc pour les admirer tranquillement.\n\n"
        "■ Les lieux visités\nUne journée aux sources chaudes, une petite escapade à la mer et un musée en famille. Rien de très loin, mais chaque sortie m'a fait du bien.\n\n"
        "■ Rencontres et repas\nJ'ai aidé un ami à déménager et savouré un déjeuner très attendu. J'ai choisi des fruits de saison au marché et suis passé à la boulangerie entre deux réunions. Découvrir un nouveau café a été une belle surprise.\n\n"
        "■ Moments calmes\nRéaménager ma chambre un jour de pluie, des films à la maison et de la lecture à la bibliothèque. Certains soirs, je me suis couché tôt, et j'ai pris le temps de prendre soin de moi.\n\n"
        "■ La suite\nCes deux mois ont trouvé un bon équilibre entre sorties et journées à la maison. La saison prochaine aussi, je veux garder une trace des petites découvertes.",
  ),
};
