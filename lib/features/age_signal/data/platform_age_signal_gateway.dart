import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import '../../../core/logging/app_log.dart';
import '../domain/age_group.dart';
import '../domain/age_signal_gateway.dart';

/// 年齢の区分を、OSの機能から受け取る
///
/// - Android: Play Age Signals API(android/.../AgeSignalProvider.kt)
/// - iOS: Declared Age Range API(ios/Runner/AppDelegate.swift など。仕様は docs/age_signal.md)
///
/// チャンネル `auto_diary_ai/age_signal` の `get` は、次の形で返す
/// `{"lower": 整数かnull, "upper": 整数かnull}`(年齢の範囲。両端を含む。分からないときはnull)
/// 信号がない・使えないときは、`null` を返してよい
class PlatformAgeSignalGateway implements AgeSignalGateway {
  PlatformAgeSignalGateway({
    MethodChannel? channel,
    this.timeout = const Duration(seconds: 3),
    bool? isSupportedPlatform,
  }) : _channel = channel ?? const MethodChannel(channelName),
       _isSupportedPlatform =
           isSupportedPlatform ?? (Platform.isAndroid || Platform.isIOS);

  static const channelName = 'auto_diary_ai/age_signal';

  final MethodChannel _channel;
  final bool _isSupportedPlatform;

  /// 待つ時間(超えたら、いつもどおり使えるようにする)
  final Duration timeout;

  Future<AgeGroup>? _cached;

  @override
  Future<AgeGroup> fetch() => _cached ??= _fetch();

  Future<AgeGroup> _fetch() async {
    if (!_isSupportedPlatform) return AgeGroup.adultOrUnknown;

    try {
      final result = await _channel
          .invokeMapMethod<String, Object?>('get')
          .timeout(timeout);
      if (result == null) return AgeGroup.adultOrUnknown;

      final group = ageGroupFromRange(
        lower: _asInt(result['lower']),
        upper: _asInt(result['upper']),
      );
      AppLog.add('年齢', '年齢の区分: ${group.name}');
      return group;
    } catch (error) {
      AppLog.add('年齢', '年齢の信号を受け取れません: $error');
      return AgeGroup.adultOrUnknown;
    }
  }

  static int? _asInt(Object? value) => value is int ? value : null;
}
