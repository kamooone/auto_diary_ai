import '../../../../core/language/app_language.dart';
import '../../../location/domain/entities/timeline_item.dart';
import 'material_text.dart';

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
        lines.add(MaterialText.of(language).formatDate(day));
        currentDay = day;
      }

      final withAddress = addressStays.contains(e);

      // 日本語は、今までの書き方のまま
      lines.add(
        language == AppLanguage.ja
            ? _lineJa(e, withAddress: withAddress)
            : _line(e, MaterialText.of(language), withAddress: withAddress),
      );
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

  // 日本語以外(言葉は MaterialText。形は英語と同じ: 「09:00-10:00 Stay: 場所」)
  static String _line(
    TimelineItem e,
    MaterialText t, {
    required bool withAddress,
  }) {
    final time = "${_time(e.start)}-${_time(e.end)}";

    return switch (e) {
      Stay() => "$time ${t.stay}: ${_placeIntl(e, t, withAddress: withAddress)}",
      Move() =>
        "$time ${t.move}${_transportIntl(e, t)}: ${t.about(_distance(e.distanceMeters))}",
      RecordingOff() => "$time ${t.noRecord}",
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

  // 日本語以外の住所(分からないときは、座標)
  static String _addressIntl(Stay stay, MaterialText t) {
    return stay.placeName ??
        t.coordinates(
          stay.latitude.toStringAsFixed(4),
          stay.longitude.toStringAsFixed(4),
        );
  }

  // _place の日本語以外の版(同じ規則)
  static String _placeIntl(
    Stay stay,
    MaterialText t, {
    required bool withAddress,
  }) {
    if (stay.isPlaceNameEdited) return stay.placeName ?? t.noPlace;

    if (stay.isPlaceEstimated) {
      return withAddress
          ? "${stay.estimatedPlaceName} (${t.estimated}${t.addressSeparator}"
                "${t.address}: ${_addressIntl(stay, t)})"
          : "${stay.estimatedPlaceName} (${t.estimated})";
    }

    return withAddress ? _addressIntl(stay, t) : t.noPlace;
  }

  // _transport の日本語以外の版(同じ規則)
  static String _transportIntl(Move move, MaterialText t) {
    final text = move.transportText;
    if (text != null) return " ($text)";

    final transport = move.transport;
    if (transport == null) return "";

    final label = t.transport[transport]!;

    return move.isTransportEdited
        ? " ($label)"
        : " ($label${t.listSeparator}${t.estimated})";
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
