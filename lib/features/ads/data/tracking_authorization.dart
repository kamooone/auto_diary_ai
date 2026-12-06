import 'dart:io';
import 'package:flutter/services.dart';
import '../../../core/logging/app_log.dart';

/// 広告のためのトラッキングの許可(iOSのATT)
///
/// ダイアログの表示は、ios/Runner/AppDelegate.swift の TrackingAuthorization が行う
class TrackingAuthorization {
  TrackingAuthorization._();

  static const _channel = MethodChannel('auto_diary_ai/tracking_authorization');

  /// まだ選ばれていなければ、許可を求める(iOS以外では何もしない)
  ///
  /// 選ばれた後は、ダイアログを出さずにすぐ終わる
  static Future<void> request() async {
    if (!Platform.isIOS) return;

    try {
      final status = await _channel.invokeMethod<String>('request');
      AppLog.add('広告', 'トラッキングの許可: $status');
    } catch (error) {
      AppLog.add('広告', 'トラッキングの許可を求められません: $error');
    }
  }
}
