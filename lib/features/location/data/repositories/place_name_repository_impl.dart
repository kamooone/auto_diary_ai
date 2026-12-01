import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:isar_community/isar.dart';
import '../../../../core/logging/app_log.dart';
import '../../domain/repositories/place_name_repository.dart';
import '../models/place_name_cache.dart';
import '../../../../core/language/app_language.dart';

class PlaceNameRepositoryImpl implements PlaceNameRepository {
  final Isar isar;

  PlaceNameRepositoryImpl(this.isar, {AppLanguage Function()? language})
    : _language = language ?? (() => AppLanguage.ja);

  /// 地名を書く言語(アプリの言語)
  final AppLanguage Function() _language;

  // 地名を問い合わせる言語。日本語は今までと同じ
  Locale get _locale {
    final language = _language();
    return language == AppLanguage.ja ? const Locale('ja', 'JP') : language.locale;
  }

  // 地名の変更を反映するため、古い結果は取り直す
  static const _maxAge = Duration(days: 180);

  // 端末の地名検索は、応答が返らないことがあるため、いつまでも待たない
  static const _geocodingTimeout = Duration(seconds: 10);

  final _geocoding = geocoding.Geocoding();

  // アプリ起動中は、端末への問い合わせも省く
  final _memory = <String, String>{};

  // 取得中の問い合わせ(同じ場所を同時に問い合わせない)
  final _inFlight = <String, Future<String?>>{};

  @override
  Future<String?> getPlaceName(double latitude, double longitude) {
    // 小数第4位(約10m)で丸めた座標をキーにする。日本語以外は、言語ごとに分ける
    final language = _language();
    final coordinate =
        '${latitude.toStringAsFixed(4)},${longitude.toStringAsFixed(4)}';
    final key = language == AppLanguage.ja
        ? coordinate
        : '${language.code}|$coordinate';

    final inMemory = _memory[key];
    if (inMemory != null) return Future.value(inMemory);

    return _inFlight[key] ??= _fetch(key, latitude, longitude)
        .whenComplete(() => _inFlight.remove(key));
  }

  Future<String?> _fetch(String key, double latitude, double longitude) async {
    // 一度取得した場所は、端末に保存した結果を使う
    final saved = await _load(key);
    if (saved != null) {
      _memory[key] = saved;
      return saved;
    }

    final stopwatch = Stopwatch()..start();

    try {
      final placemarks = await _geocoding
          .placemarkFromCoordinates(latitude, longitude, locale: _locale)
          .timeout(_geocodingTimeout);
      if (placemarks.isEmpty) {
        AppLog.add('地名', '$key: 該当なし ${stopwatch.elapsedMilliseconds}ms');
        return null;
      }

      final name = _format(placemarks.first, _language());
      if (name == null) return null;

      AppLog.add('地名', '$key: 端末に問い合わせ ${stopwatch.elapsedMilliseconds}ms');
      _memory[key] = name;
      await _save(key, name);
      return name;
    } catch (e) {
      AppLog.add('地名', '$key: 取得失敗 ${stopwatch.elapsedMilliseconds}ms ($e)');
      return null;
    }
  }

  Future<String?> _load(String key) async {
    final cache =
        await isar.placeNameCaches.filter().keyEqualTo(key).findFirst();

    if (cache == null) return null;
    if (DateTime.now().difference(cache.fetchedAt) > _maxAge) return null;

    return cache.name;
  }

  Future<void> _save(String key, String name) async {
    final cache = PlaceNameCache()
      ..key = key
      ..name = name
      ..fetchedAt = DateTime.now();

    await isar.writeTxn(() async {
      // 同じ座標の結果がすでにある場合は上書きする
      final existing =
          await isar.placeNameCaches.filter().keyEqualTo(key).findFirst();
      if (existing != null) {
        cache.id = existing.id;
      }

      await isar.placeNameCaches.put(cache);
    });
  }

  // 「都道府県 + 市区町村 + 町名」の形にまとめる。
  // 日本語・中国語は区切らずに大きい順、韓国語は空白で大きい順、ほかの言語は「, 」で小さい順
  String? _format(geocoding.Placemark placemark, AppLanguage language) {
    final parts = <String>[];
    final bigFirst = [
      placemark.administrativeArea,
      placemark.locality,
      placemark.subLocality,
      placemark.thoroughfare,
    ];
    final ordered = switch (language) {
      AppLanguage.ja || AppLanguage.zhHans || AppLanguage.zhHant || AppLanguage.ko =>
        bigFirst,
      _ => bigFirst.reversed.toList(),
    };

    for (final part in ordered) {
      if (part != null && part.isNotEmpty && !parts.contains(part)) {
        parts.add(part);
      }
    }

    if (parts.isEmpty) {
      final name = placemark.name;
      return (name == null || name.isEmpty) ? null : name;
    }

    return parts.join(switch (language) {
      AppLanguage.ja || AppLanguage.zhHans || AppLanguage.zhHant => '',
      AppLanguage.ko => ' ',
      _ => ', ',
    });
  }
}
