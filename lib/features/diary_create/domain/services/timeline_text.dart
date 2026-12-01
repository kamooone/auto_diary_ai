import '../../../../core/language/app_language.dart';
import '../../../location/domain/entities/timeline_item.dart';
import '../../../location/domain/entities/transport_mode.dart';
import 'material_date.dart';

/// 行動履歴(滞在した場所と移動)を、AIに渡す文章にする
class TimelineText {
  const TimelineText._();

  /// [addressStays]に入れた滞在だけ、住所(住所が分からないときは座標)も渡す。
  /// 入れなかった滞在は、住所も座標も渡さない(利用者が、送ると決めたものだけを送る)
  ///
  /// 日ごとに、日付の見出し(「2026年1月1日」)をつける。時刻だけでは、どの日の履歴か
  /// 分からず、AIが日記の日付の出来事だと取り違えるため(複数日を選んだときに、起きた)
  ///
  /// [language]は、AIに書いてもらう言語。言語に合わせた言葉で書く(サーバーの指示文と合わせる)
  static String format(
    List<TimelineItem> timeline, {
    Set<TimelineItem> addressStays = const {},
    AppLanguage language = AppLanguage.ja,
  }) {
    final lines = <String>[];
    DateTime? currentDay;

    for (final e in timeline) {
      final day = DateTime(e.start.year, e.start.month, e.start.day);

      if (currentDay != day) {
        lines.add(MaterialDate.format(day, language));
        currentDay = day;
      }

      final withAddress = addressStays.contains(e);

      lines.add(switch (language) {
        AppLanguage.ja => _lineJa(e, withAddress: withAddress),
        AppLanguage.en => _lineEn(e, withAddress: withAddress),
      });
    }

    return lines.join("\n");
  }

  static String _lineJa(TimelineItem e, {required bool withAddress}) {
    final time = "${_time(e.start)}〜${_time(e.end)}";

    return switch (e) {
      Stay() => "$time 滞在: ${_place(e, withAddress: withAddress)}",
      Move() => "$time 移動${_transport(e)}: 約${_distance(e.distanceMeters)}",
      RecordingOff() => "$time 記録なし",
    };
  }

  static String _lineEn(TimelineItem e, {required bool withAddress}) {
    final time = "${_time(e.start)}-${_time(e.end)}";

    return switch (e) {
      Stay() => "$time Stay: ${_placeEn(e, withAddress: withAddress)}",
      Move() =>
        "$time Move${_transportEn(e)}: about ${_distance(e.distanceMeters)}",
      RecordingOff() => "$time No record",
    };
  }

  /// 住所(分からないときは、座標)。AIに渡す前に、利用者に見せるときにも使う
  static String addressOf(Stay stay) {
    return stay.placeName ??
        "緯度${stay.latitude.toStringAsFixed(4)} 経度${stay.longitude.toStringAsFixed(4)}付近";
  }

  // 滞在した場所(ユーザーが確認したものと、周辺の施設からの推定を区別して伝える)
  static String _place(Stay stay, {required bool withAddress}) {
    // ユーザーが書いた・登録した名前は、そのまま伝える(住所は含まない)
    if (stay.isPlaceNameEdited) return stay.placeName ?? "場所の情報なし";

    if (stay.isPlaceEstimated) {
      return withAddress
          ? "${stay.estimatedPlaceName}(推定。住所: ${addressOf(stay)})"
          : "${stay.estimatedPlaceName}(推定)";
    }

    // 施設の推定がなく、住所や座標だけが分かっているとき
    return withAddress ? addressOf(stay) : "場所の情報なし";
  }

  // 移動手段(ユーザーが選んだものと、速度からの推定を区別して伝える)
  static String _transport(Move move) {
    // ユーザーが書いた説明があれば、それをそのまま伝える
    final text = move.transportText;
    if (text != null) return "($text)";

    final transport = move.transport;
    if (transport == null) return "";

    return move.isTransportEdited
        ? "(${transport.label})"
        : "(${transport.label}と推定)";
  }

  // 英語の住所(分からないときは、座標)
  static String _addressEn(Stay stay) {
    return stay.placeName ??
        "near latitude ${stay.latitude.toStringAsFixed(4)}, "
            "longitude ${stay.longitude.toStringAsFixed(4)}";
  }

  // _place の英語版(同じ規則)
  static String _placeEn(Stay stay, {required bool withAddress}) {
    if (stay.isPlaceNameEdited) return stay.placeName ?? "no place information";

    if (stay.isPlaceEstimated) {
      return withAddress
          ? "${stay.estimatedPlaceName} (estimated; address: ${_addressEn(stay)})"
          : "${stay.estimatedPlaceName} (estimated)";
    }

    return withAddress ? _addressEn(stay) : "no place information";
  }

  // _transport の英語版(同じ規則)
  static String _transportEn(Move move) {
    final text = move.transportText;
    if (text != null) return " ($text)";

    final transport = move.transport;
    if (transport == null) return "";

    final label = _transportLabelEn(transport);

    return move.isTransportEdited ? " ($label)" : " ($label, estimated)";
  }

  static String _transportLabelEn(TransportMode mode) {
    return switch (mode) {
      TransportMode.walk => "walking",
      TransportMode.bicycle => "bicycle",
      TransportMode.vehicle => "vehicle",
      TransportMode.car => "car",
      TransportMode.bus => "bus",
      TransportMode.train => "train",
      TransportMode.other => "other",
    };
  }

  static String _time(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return "$hour:$minute";
  }

  static String _distance(double meters) {
    return meters >= 1000
        ? "${(meters / 1000).toStringAsFixed(1)}km"
        : "${meters.round()}m";
  }
}
