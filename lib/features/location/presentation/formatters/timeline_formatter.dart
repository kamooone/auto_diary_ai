import 'package:flutter/material.dart';
import '../../domain/entities/timeline_item.dart';
import '../../domain/entities/transport_mode.dart';
import '../../../../l10n/app_localizations.dart';

/// タイムライン(滞在と移動)の表示用の文言
///
/// [l10n]を渡さないときは、日本語にする。
class TimelineFormatter {
  static AppLocalizations _ja() => lookupAppLocalizations(const Locale('ja'));

  /// 移動手段の名前(画面の言語)
  static String transportLabel(TransportMode mode, [AppLocalizations? l10n]) {
    final t = l10n ?? _ja();
    return switch (mode) {
      TransportMode.walk => t.transportWalk,
      TransportMode.bicycle => t.transportBicycle,
      TransportMode.vehicle => t.transportVehicle,
      TransportMode.car => t.transportCar,
      TransportMode.bus => t.transportBus,
      TransportMode.train => t.transportTrain,
      TransportMode.other => t.transportOther,
    };
  }

  static String time(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return "$hour:$minute";
  }

  static String timeRange(TimelineItem item) {
    return "${time(item.start)}〜${time(item.end)}";
  }

  static String duration(Duration duration, [AppLocalizations? l10n]) {
    final t = l10n ?? _ja();
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return hours > 0 ? t.tlDurationHm(hours, minutes) : t.tlDurationM(minutes);
  }

  static String distance(double meters) {
    return meters >= 1000
        ? "${(meters / 1000).toStringAsFixed(1)}km"
        : "${meters.round()}m";
  }

  /// 滞在の場所名(推定の場合はその旨を添える)
  ///
  /// [showNotFound]がtrueの場合、訪れた場所を取得できず地名のまま表示しているときは、
  /// その旨を添える。通信に失敗した場合と、検索した結果、訪れた場所がなかった場合で、
  /// 添える文言を分ける(取得の途中では、取得できなかったのかまだ分からないため、falseにする)
  static String stayTitle(
    Stay stay, {
    bool showNotFound = false,
    AppLocalizations? l10n,
  }) {
    final t = l10n ?? _ja();
    final name = stay.displayName ?? t.tlUnknownPlace;
    if (stay.isPlaceEstimated) return t.tlEstimated(name);

    final isUnresolved =
        showNotFound &&
        stay.displayName != null &&
        !stay.isPlaceNameEdited &&
        stay.estimatedPlaceName == null;
    if (!isUnresolved) return name;

    return stay.isPlaceSearchFailed ? t.tlSearchFailed(name) : t.tlNotFound(name);
  }

  /// 移動の名前(距離は含めない)。「自転車で移動（推定）」の形
  static String moveName(Move move, [AppLocalizations? l10n]) {
    final t = l10n ?? _ja();

    // ユーザーが書いた説明があれば、それをそのまま表示する
    final text = move.transportText;
    if (text != null) return text;

    final transport = move.transport;
    if (transport == null) return t.tlMove;

    final label = transportLabel(transport, t);
    return move.isTransportEdited ? t.tlMoveBy(label) : t.tlMoveByEstimated(label);
  }

  static String moveTitle(Move move, [AppLocalizations? l10n]) {
    final t = l10n ?? _ja();
    return "${moveName(move, t)} ${t.tlAbout(distance(move.distanceMeters))}";
  }

  /// 行動履歴の記録をオフにしていた時間帯の見出し
  static const recordingOffTitle = "行動履歴の記録オフ";

  /// 行動履歴の記録をオフにしていた時間帯の見出し(画面の言語)
  static String recordingOff([AppLocalizations? l10n]) =>
      (l10n ?? _ja()).tlRecordingOff;

  static IconData transportIcon(TransportMode? transport) {
    return switch (transport) {
      TransportMode.walk => Icons.directions_walk,
      TransportMode.bicycle => Icons.directions_bike,
      TransportMode.vehicle => Icons.commute,
      TransportMode.car => Icons.directions_car,
      TransportMode.bus => Icons.directions_bus,
      TransportMode.train => Icons.train,
      TransportMode.other => Icons.more_horiz,
      null => Icons.more_vert,
    };
  }
}
