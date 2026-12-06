# App Store用の文言(listing_text_ios/)を作る。Play用の listing_text/ から、iOSに合わない行を外し、iOS用の項目を足す
#   python3 tools/make_ios_listing_text.py
import re, sys, pathlib
src = pathlib.Path('tools/store_images/listing_text')
out = pathlib.Path('tools/store_images/listing_text_ios')

# App Store Connectの言語名
store_lang = {
 'ja':'日本語','en-US':'英語(米国)','zh-CN':'中国語(簡体字)','zh-TW':'中国語(繁体字)','ko-KR':'韓国語','vi':'ベトナム語',
 'pt-BR':'ポルトガル語(ブラジル)','es-ES':'スペイン語(スペイン)','id':'インドネシア語','hi-IN':'ヒンディー語','de-DE':'ドイツ語','fr-FR':'フランス語(フランス)'}

# 各言語: subtitle(30), promo(170), keywords(100), new(最新情報), loc(位置情報の段落), x(Xの1行。共有ではなくアーカイブの取り込みだけ)
T = {
'en-US': dict(
 sub="Quick notes, diary & recaps",
 promo="AI writes your diary from your location history, photos and X posts. Look back on any day with the map and calendar, and keep every day as your trail.",
 kw="diary,journal,AI,lifelog,location,tracker,photo,memo,X,tweet,calendar,recap,timeline,log",
 new="First release.",
 loc="While you allow location access, the app records your activity in the background, even when it is closed. If you choose \"Allow Once\", recording stops when you close the app. You can change the permission at any time in Settings.",
 x="・Import past posts from your X archive"),
'zh-CN': dict(
 sub="轻松记录·日记·回顾",
 promo="AI根据行动记录、照片和X帖子为你写日记。用地图和日历轻松回顾每一天，让每天的记录汇成你的轨迹。",
 kw="日记,AI日记,记录,行动记录,位置,照片,备忘,X,推文,日历,回顾,时间线,生活记录",
 new="首次发布。",
 loc="在你允许位置信息期间，即使应用已关闭，也会在后台记录你的行动。选择“允许一次”时，关闭应用后记录会停止。你可以随时在设置中更改权限。",
 x="・可从X的存档导入过去的帖子"),
'zh-TW': dict(
 sub="輕鬆紀錄・日記・回顧",
 promo="AI根據行動紀錄、照片和X貼文為你寫日記。用地圖和日曆輕鬆回顧每一天，讓每天的紀錄匯成你的軌跡。",
 kw="日記,AI日記,紀錄,行動紀錄,位置,照片,備忘,X,推文,日曆,回顧,時間軸,生活紀錄",
 new="首次發布。",
 loc="在你允許位置資訊期間，即使應用程式已關閉，也會在背景紀錄你的行動。選擇「允許一次」時，關閉應用程式後紀錄會停止。你可以隨時在設定中變更權限。",
 x="・可從X的封存匯入過去的貼文"),
'ko-KR': dict(
 sub="가볍게 기록·일기·돌아보기",
 promo="AI가 행동 기록, 사진, X 게시물로 일기를 써 줍니다. 지도와 달력으로 그날을 쉽게 돌아보고, 매일의 기록을 당신의 발자취로 남기세요.",
 kw="일기,AI일기,라이프로그,행동기록,위치,사진,메모,X,트윗,달력,돌아보기,타임라인,기록",
 new="첫 번째 출시입니다.",
 loc="위치 정보를 허용하는 동안에는 앱을 닫아도 백그라운드에서 행동을 기록합니다. ‘한 번만 허용’을 선택하면 앱을 닫을 때 기록이 멈춥니다. 권한은 설정에서 언제든지 바꿀 수 있습니다.",
 x="・X 아카이브에서 과거 게시물을 가져올 수 있습니다"),
'vi': dict(
 sub="Ghi nhanh, nhật ký, nhìn lại",
 promo="AI viết nhật ký từ lịch sử hoạt động, ảnh và bài đăng X. Xem lại mọi ngày bằng bản đồ và lịch, để mỗi ngày trở thành hành trình của bạn.",
 kw="nhật ký,AI,lifelog,vị trí,ảnh,ghi chú,X,tweet,lịch,nhìn lại,dòng thời gian,hoạt động",
 new="Phiên bản đầu tiên.",
 loc="Trong thời gian bạn cho phép truy cập vị trí, ứng dụng ghi lại hoạt động của bạn ở chế độ nền, kể cả khi đã đóng. Nếu chọn \"Cho phép một lần\", việc ghi sẽ dừng khi bạn đóng ứng dụng. Bạn có thể đổi quyền bất cứ lúc nào trong Cài đặt.",
 x="・Nhập các bài đăng cũ từ kho lưu trữ X của bạn"),
'pt-BR': dict(
 sub="Registre, escreva e relembre",
 promo="A IA escreve seu diário com seu histórico de atividades, fotos e posts do X. Reveja cada dia no mapa e no calendário e transforme seus dias na sua trajetória.",
 kw="diário,IA,lifelog,localização,fotos,notas,X,tweet,calendário,resumo,linha do tempo,registro",
 new="Primeira versão.",
 loc="Enquanto você permitir o acesso à localização, o app registra sua atividade em segundo plano, mesmo fechado. Se você escolher \"Permitir uma vez\", o registro para quando você fecha o app. Você pode alterar a permissão quando quiser nos Ajustes.",
 x="・Importe posts antigos do seu arquivo do X"),
'es-ES': dict(
 sub="Registra, escribe y recuerda",
 promo="La IA escribe tu diario con tu historial de actividad, fotos y posts de X. Repasa cada día en el mapa y el calendario y convierte tus días en tu trayectoria.",
 kw="diario,IA,lifelog,ubicación,fotos,notas,X,tuit,calendario,resumen,cronología,registro",
 new="Primera versión.",
 loc="Mientras permitas el acceso a la ubicación, la aplicación registra tu actividad en segundo plano, incluso cerrada. Si eliges «Permitir una vez», el registro se detiene al cerrar la aplicación. Puedes cambiar el permiso cuando quieras en los ajustes.",
 x="・Importa publicaciones antiguas desde tu archivo de X"),
'id': dict(
 sub="Catat, diari, dan kilas balik",
 promo="AI menulis diarimu dari riwayat aktivitas, foto, dan post X. Lihat kembali setiap hari lewat peta dan kalender, dan jadikan harimu sebagai jejakmu.",
 kw="diari,jurnal,AI,lifelog,lokasi,foto,catatan,X,tweet,kalender,kilas balik,linimasa,aktivitas",
 new="Rilis pertama.",
 loc="Selama kamu mengizinkan akses lokasi, aplikasi mencatat aktivitasmu di latar belakang, bahkan saat ditutup. Jika kamu memilih \"Izinkan Sekali\", pencatatan berhenti saat aplikasi ditutup. Kamu dapat mengubah izin kapan saja di Pengaturan.",
 x="・Impor post lama dari arsip X-mu"),
'hi-IN': dict(
 sub="रिकॉर्ड, डायरी और यादें",
 promo="AI आपकी गतिविधि, फ़ोटो और X पोस्ट से डायरी लिखता है। नक्शे और कैलेंडर से हर दिन को देखें, और हर दिन को अपनी यात्रा बनाएँ।",
 kw="डायरी,जर्नल,AI,लाइफलॉग,लोकेशन,फ़ोटो,नोट,X,ट्वीट,कैलेंडर,समीक्षा,टाइमलाइन",
 new="पहला रिलीज़।",
 loc="जब तक आप लोकेशन की अनुमति देते हैं, ऐप बंद होने पर भी बैकग्राउंड में आपकी गतिविधि दर्ज करता है। \"एक बार अनुमति दें\" चुनने पर ऐप बंद करते ही रिकॉर्डिंग रुक जाती है। अनुमति सेटिंग में कभी भी बदल सकते हैं।",
 x="・X आर्काइव से पुराने पोस्ट इंपोर्ट करें"),
'de-DE': dict(
 sub="Notieren, Tagebuch, Rückblick",
 promo="Die KI schreibt dein Tagebuch aus Aktivitätsverlauf, Fotos und X-Posts. Blicke mit Karte und Kalender auf jeden Tag zurück und mach jeden Tag zu deiner Spur.",
 kw="Tagebuch,Journal,KI,Lifelog,Standort,Fotos,Notizen,X,Tweet,Kalender,Rückblick,Zeitleiste,Aktivität",
 new="Erste Version.",
 loc="Solange du den Standortzugriff erlaubst, zeichnet die App deine Aktivität im Hintergrund auf, auch wenn sie geschlossen ist. Wählst du „Einmal erlauben“, endet die Aufzeichnung, sobald du die App schließt. Die Berechtigung kannst du jederzeit in den Einstellungen ändern.",
 x="・Importiere frühere Posts aus deinem X-Archiv"),
'fr-FR': dict(
 sub="Notez, écrivez, revivez",
 promo="L’IA écrit ton journal avec ton historique, tes photos et tes posts X. Revois chaque jour sur la carte et le calendrier : chaque jour devient ton parcours.",
 kw="journal,IA,lifelog,position,photos,notes,X,tweet,calendrier,bilan,chronologie,activité",
 new="Première version.",
 loc="Tant que tu autorises l’accès à la position, l’application enregistre ton activité en arrière-plan, même fermée. Si tu choisis « Une fois », l’enregistrement s’arrête quand tu fermes l’application. Tu peux modifier l’autorisation à tout moment dans les réglages.",
 x="・Importe d’anciens posts depuis ton archive X"),
}

JA_DESC = """「あなたの軌跡」は、その日どこへ行き、何をしたかを、日記に残すアプリです。行動履歴・写真・Xの投稿・ひとことメモを材料に、AIが日記を書いてくれます。自分で書くことも、もちろんできます。

■ こんなことができます

【AIに日記を書いてもらう】
・その日の行動履歴、写真、Xの投稿、ひとことメモから、AIが日記を作ります
・書き方は、日記、ブログ風、時系列の記録、箇条書き、自分で指定、から選べます
・文字数の目安や、「楽しかった気持ちを中心に」などの指示も伝えられます
・AIは、GeminiとGPTから選べます
・AIが書いた日記は、確認して、直してから保存できます

【行動履歴を自動で記録】
・位置情報から、滞在した場所と、移動を記録します
・移動の手段(徒歩・自転車・乗り物)も、記録します
・地図で、1日の動きを見られます

【写真と投稿を、日記に】
・撮影した写真を、撮影日時とともに、日記の材料にできます
・Xのアーカイブから、過去の投稿を取り込めます
・取り込んだ過去のポスト(ツイート)を、毎日、お知らせする機能もあります

【振り返りを作る】
・作成済みの日記を選んで、月の振り返りや、1年の振り返りを、AIが作ります
・出来事の一覧、読み物など、形を選べます
・どんな形にするか、AIに相談することもできます

■ 日記は、あなたの端末に
日記、ひとこと、行動履歴、Xの投稿は、あなたの端末の中に保存します。AIに送るのは、「AIに日記を書いてもらう」「振り返りを作成する」を実行したとき、あなたが選んだ材料だけです。住所は、初めは送りません。送る内容は、画面で確認できます。

■ AIの利用について
・毎月、一定の量まで、無料でAIを使えます
・使い切ったあとは、翌月の1日に戻ります

■ 位置情報について
位置情報を許可している間は、アプリを閉じていても、バックグラウンドで、行動を記録します。「1度だけ許可」を選ぶと、アプリを閉じたときに、記録が止まります。許可は、端末の設定から、いつでも変更できます。

■ ご注意
・AIが書く内容は、間違っていることがあります。必ず、確認して、使ってください
・広告を表示します。AIに日記を書いてもらうときなどに、動画の広告を、最後まで見る必要があります
・住所や書類など、個人情報が写った写真や、他の人の個人情報は、選ばないでください

プライバシーポリシー: https://dq2edjyr3ccb9.cloudfront.net/privacy.html
"""
JA = dict(
 name="あなたの軌跡 サクッと記録・日記・振り返り",
 sub="AIが、毎日の軌跡を日記に",
 promo="行動履歴・写真・Xの投稿から、AIが日記を書いてくれる。毎日の軌跡を、日記に残そう。地図やカレンダーで、あの日をかんたんに振り返れます。",
 kw="日記,AI日記,ライフログ,行動履歴,位置情報,記録,振り返り,写真,メモ,X,ツイート,ジャーナル,カレンダー,足あと",
 new="初めてのリリースです。",
 desc=JA_DESC)

def build_desc(lang):
    lines = (src / f'{lang}.txt').read_text(encoding='utf-8').split('\n')
    # 52行の同じ形(0始まりの行番号)。22,23行目: 記録のオン・オフ/ホームのボタン(Androidだけ)
    # 27行目: Xの共有(iOSには共有の拡張がない)。41行目: ポイント。44行目: 位置情報の段落
    assert len(lines) in (52, 53), (lang, len(lines))
    t = T[lang]
    lines[27] = t['x']
    lines[44] = t['loc']
    drop = {22, 23, 41}
    desc = [l for i, l in enumerate(lines) if i not in drop and i >= 7]
    text = '\n'.join(desc).strip('\n') + '\n'
    # プライバシーポリシーのURLは、日本語以外は英語版
    return text

problems = []
def check(lang, name, sub, promo, kw, desc):
    for label, value, limit in [('アプリ名', name, 30), ('サブタイトル', sub, 30), ('プロモーション用テキスト', promo, 170), ('キーワード', kw, 100), ('概要', desc, 4000)]:
        n = len(value)
        flag = '' if n <= limit else '  ← 超過'
        if n > limit: problems.append((lang, label, n, limit))
        print(f'{lang:6} {label:12} {n:5}/{limit}{flag}')

def write(lang, name, sub, promo, kw, new, desc):
    body = f"""■言語(App Store Connect)
{store_lang[lang]}

■アプリ名(30文字まで)
{name}

■サブタイトル(30文字まで)
{sub}

■プロモーション用テキスト(170文字まで。いつでも変更できる)
{promo}

■キーワード(100文字まで。カンマ区切り)
{kw}

■このバージョンの最新情報
{new}

■概要(4000文字まで)
{desc}"""
    (out / f'{lang}.txt').write_text(body, encoding='utf-8')

write('ja', JA['name'], JA['sub'], JA['promo'], JA['kw'], JA['new'], JA['desc'])
check('ja', JA['name'], JA['sub'], JA['promo'], JA['kw'], JA['desc'])
for lang, t in T.items():
    name = (src / f'{lang}.txt').read_text(encoding='utf-8').split('\n')[1].strip()
    desc = build_desc(lang)
    write(lang, name, t['sub'], t['promo'], t['kw'], t['new'], desc)
    check(lang, name, t['sub'], t['promo'], t['kw'], desc)
print('超過:', problems)
