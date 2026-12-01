import '../../../../core/language/app_language.dart';
import '../../../location/domain/entities/transport_mode.dart';

/// AIに渡す材料の、言語ごとの書き方(日付と、行動履歴の言葉)
///
/// サーバーの指示文(server/ai_chat/diary_prompts_<コード>.py)の言葉と合わせてある
/// (日付の形、「推定」に当たる言葉など)。日本語は、timeline_text.dart と summary_text.dart が
/// 今までの書き方を持つので、ここの日本語は日付だけに使う。
class MaterialText {
  const MaterialText._({
    required this.date,
    required this.stay,
    required this.move,
    required this.noRecord,
    required this.estimated,
    required this.about,
    required this.noPlace,
    required this.coordinates,
    required this.address,
    required this.transport,
    this.listSeparator = ', ',
    this.addressSeparator = '; ',
  });

  /// 日付(年, 月, 日)
  final String Function(int year, int month, int day) date;

  final String stay;
  final String move;
  final String noRecord;

  /// 「推定」に当たる言葉(サーバーの指示文で、間違っていることがあると説明している)
  final String estimated;

  /// 距離(「約1.2km」に当たる形)
  final String Function(String distance) about;

  final String noPlace;

  /// 座標(住所が分からないとき)
  final String Function(String latitude, String longitude) coordinates;

  final String address;
  final Map<TransportMode, String> transport;

  /// 「自転車, 推定」の区切り
  final String listSeparator;

  /// 「推定; 住所: …」の区切り
  final String addressSeparator;

  String formatDate(DateTime d) => date(d.year, d.month, d.day);

  static MaterialText of(AppLanguage language) => switch (language) {
    AppLanguage.ja => _ja,
    AppLanguage.en => _en,
    AppLanguage.zhHans => _zhHans,
    AppLanguage.zhHant => _zhHant,
    AppLanguage.ko => _ko,
    AppLanguage.vi => _vi,
    AppLanguage.ptBr => _ptBr,
    AppLanguage.es => _es,
    AppLanguage.id => _id,
    AppLanguage.hi => _hi,
    AppLanguage.de => _de,
    AppLanguage.fr => _fr,
  };

  static Map<TransportMode, String> _modes(List<String> labels) => {
    for (final (i, mode) in TransportMode.values.indexed) mode: labels[i],
  };

  // ---- 言語ごと(移動手段は TransportMode の順: 徒歩, 自転車, 乗り物, 車, バス, 電車, その他)

  // 日本語(日付だけに使う。行動履歴は timeline_text.dart の今までの書き方)
  static final _ja = MaterialText._(
    date: (y, m, d) => '$y年$m月$d日',
    stay: '滞在',
    move: '移動',
    noRecord: '記録なし',
    estimated: '推定',
    about: (d) => '約$d',
    noPlace: '場所の情報なし',
    coordinates: (lat, lon) => '緯度$lat 経度$lon付近',
    address: '住所',
    transport: {for (final m in TransportMode.values) m: m.label},
  );

  static const _enMonths = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  static final _en = MaterialText._(
    date: (y, m, d) => '${_enMonths[m - 1]} $d, $y',
    stay: 'Stay',
    move: 'Move',
    noRecord: 'No record',
    estimated: 'estimated',
    about: (d) => 'about $d',
    noPlace: 'no place information',
    coordinates: (lat, lon) => 'near latitude $lat, longitude $lon',
    address: 'address',
    transport: _modes(
      ['walking', 'bicycle', 'vehicle', 'car', 'bus', 'train', 'other'],
    ),
  );

  static final _zhHans = MaterialText._(
    date: (y, m, d) => '$y年$m月$d日',
    stay: '停留',
    move: '移动',
    noRecord: '无记录',
    estimated: '推测',
    about: (d) => '约$d',
    noPlace: '无地点信息',
    coordinates: (lat, lon) => '纬度$lat 经度$lon附近',
    address: '地址',
    transport: _modes(['步行', '自行车', '交通工具', '汽车', '公交车', '电车', '其他']),
    listSeparator: '，',
    addressSeparator: '；',
  );

  static final _zhHant = MaterialText._(
    date: (y, m, d) => '$y年$m月$d日',
    stay: '停留',
    move: '移動',
    noRecord: '無紀錄',
    estimated: '推測',
    about: (d) => '約$d',
    noPlace: '無地點資訊',
    coordinates: (lat, lon) => '緯度$lat 經度$lon附近',
    address: '地址',
    transport: _modes(['步行', '腳踏車', '交通工具', '汽車', '公車', '電車', '其他']),
    listSeparator: '，',
    addressSeparator: '；',
  );

  static final _ko = MaterialText._(
    date: (y, m, d) => '$y년 $m월 $d일',
    stay: '머묾',
    move: '이동',
    noRecord: '기록 없음',
    estimated: '추정',
    about: (d) => '약 $d',
    noPlace: '장소 정보 없음',
    coordinates: (lat, lon) => '위도 $lat 경도 $lon 부근',
    address: '주소',
    transport: _modes(['도보', '자전거', '탈것', '자동차', '버스', '전철', '기타']),
  );

  static final _vi = MaterialText._(
    date: (y, m, d) => 'ngày $d tháng $m năm $y',
    stay: 'Dừng chân',
    move: 'Di chuyển',
    noRecord: 'Không có ghi nhận',
    estimated: 'ước đoán',
    about: (d) => 'khoảng $d',
    noPlace: 'không có thông tin địa điểm',
    coordinates: (lat, lon) => 'gần vĩ độ $lat, kinh độ $lon',
    address: 'địa chỉ',
    transport: _modes(
      ['đi bộ', 'xe đạp', 'phương tiện', 'ô tô', 'xe buýt', 'tàu', 'khác'],
    ),
  );

  static const _ptMonths = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
    'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];

  static final _ptBr = MaterialText._(
    date: (y, m, d) => '$d de ${_ptMonths[m - 1]} de $y',
    stay: 'Parada',
    move: 'Deslocamento',
    noRecord: 'Sem registro',
    estimated: 'estimado',
    about: (d) => 'cerca de $d',
    noPlace: 'sem informação de lugar',
    coordinates: (lat, lon) => 'perto da latitude $lat, longitude $lon',
    address: 'endereço',
    transport: _modes(
      ['a pé', 'bicicleta', 'veículo', 'carro', 'ônibus', 'trem', 'outro'],
    ),
  );

  static const _esMonths = [
    'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
    'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ];

  static final _es = MaterialText._(
    date: (y, m, d) => '$d de ${_esMonths[m - 1]} de $y',
    stay: 'Estancia',
    move: 'Desplazamiento',
    noRecord: 'Sin registro',
    estimated: 'estimado',
    about: (d) => 'unos $d',
    noPlace: 'sin información del lugar',
    coordinates: (lat, lon) => 'cerca de la latitud $lat, longitud $lon',
    address: 'dirección',
    transport: _modes(
      ['a pie', 'bicicleta', 'vehículo', 'coche', 'autobús', 'tren', 'otro'],
    ),
  );

  static const _idMonths = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
  ];

  static final _id = MaterialText._(
    date: (y, m, d) => '$d ${_idMonths[m - 1]} $y',
    stay: 'Singgah',
    move: 'Perpindahan',
    noRecord: 'Tidak ada catatan',
    estimated: 'perkiraan',
    about: (d) => 'sekitar $d',
    noPlace: 'tidak ada informasi tempat',
    coordinates: (lat, lon) => 'dekat lintang $lat, bujur $lon',
    address: 'alamat',
    transport: _modes(
      ['jalan kaki', 'sepeda', 'kendaraan', 'mobil', 'bus', 'kereta', 'lainnya'],
    ),
  );

  static const _hiMonths = [
    'जनवरी', 'फ़रवरी', 'मार्च', 'अप्रैल', 'मई', 'जून',
    'जुलाई', 'अगस्त', 'सितंबर', 'अक्टूबर', 'नवंबर', 'दिसंबर',
  ];

  static final _hi = MaterialText._(
    date: (y, m, d) => '$d ${_hiMonths[m - 1]} $y',
    stay: 'ठहराव',
    move: 'आवाजाही',
    noRecord: 'कोई रिकॉर्ड नहीं',
    estimated: 'अनुमानित',
    about: (d) => 'लगभग $d',
    noPlace: 'जगह की जानकारी नहीं',
    coordinates: (lat, lon) => 'अक्षांश $lat, देशांतर $lon के पास',
    address: 'पता',
    transport: _modes(['पैदल', 'साइकिल', 'वाहन', 'कार', 'बस', 'ट्रेन', 'अन्य']),
  );

  static const _deMonths = [
    'Januar', 'Februar', 'März', 'April', 'Mai', 'Juni',
    'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember',
  ];

  static final _de = MaterialText._(
    date: (y, m, d) => '$d. ${_deMonths[m - 1]} $y',
    stay: 'Aufenthalt',
    move: 'Fortbewegung',
    noRecord: 'Keine Aufzeichnung',
    estimated: 'geschätzt',
    about: (d) => 'etwa $d',
    noPlace: 'keine Ortsangabe',
    coordinates: (lat, lon) => 'nahe Breitengrad $lat, Längengrad $lon',
    address: 'Adresse',
    transport: _modes(
      ['zu Fuß', 'Fahrrad', 'Fahrzeug', 'Auto', 'Bus', 'Zug', 'Sonstiges'],
    ),
  );

  static const _frMonths = [
    'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
    'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
  ];

  static final _fr = MaterialText._(
    date: (y, m, d) => '${d == 1 ? '1er' : d} ${_frMonths[m - 1]} $y',
    stay: 'Séjour',
    move: 'Déplacement',
    noRecord: 'Aucun enregistrement',
    estimated: 'estimé',
    about: (d) => 'environ $d',
    noPlace: 'aucune information sur le lieu',
    coordinates: (lat, lon) => 'près de latitude $lat, longitude $lon',
    address: 'adresse',
    transport: _modes(
      ['à pied', 'vélo', 'véhicule', 'voiture', 'bus', 'train', 'autre'],
    ),
  );
}
