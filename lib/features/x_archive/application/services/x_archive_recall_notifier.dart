import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'package:auto_diary_ai/l10n/app_localizations.dart';

/// 過去のツイートを、毎日決まった時刻に知らせる端末内の通知
///
/// 通知の文言は固定。ツイートの内容は、通知をタップして開く画面で、その場で作る。
/// (「毎日この時刻」と1度予約すれば、アプリを開かなくても続く)
class XArchiveRecallNotifier {
  XArchiveRecallNotifier([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  /// 通知をタップしたときに渡す印
  static const payload = 'x_archive_recall';

  static const _notificationId = 7001;
  static const _channelId = 'x_archive_recall';

  static const title = '過去のあなたのポスト(ツイート)';
  static const body = '過去にこんなポスト(ツイート)をしていました。タップして見てみましょう';

  bool _initialized = false;

  /// 通知の準備が終わっているか(終わっていないと、予約できない)
  bool get isReady => _initialized;

  /// 通知の準備。[onTap] は、通知をタップしたとき(アプリが動いている間)に呼ばれる
  Future<void> initialize({required ValueChanged<String?> onTap}) async {
    tzdata.initializeTimeZones();
    // 日付はすべて日本時間で扱うので、通知の時刻も日本時間にそろえる
    tz.setLocalLocation(tz.getLocation('Asia/Tokyo'));

    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_notification'),
        // iOSは、準備のときに許可を求めない(起動直後に、説明なしでダイアログが出ないように)。
        // 許可は、Xの通知をオンにするときに、[requestPermission]で求める
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) => onTap(response.payload),
    );
    _initialized = true;
  }

  /// 通知をタップして、アプリが起動したときの印(そうでなければnull)
  Future<String?> launchPayload() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp != true) return null;
    return details?.notificationResponse?.payload;
  }

  /// 通知が、いま許可されているか(ダイアログは出さない)
  Future<bool> isPermissionGranted() async {
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) return (await ios.checkPermissions())?.isEnabled ?? false;

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) return true;
    return await android.areNotificationsEnabled() ?? false;
  }

  /// 通知を出してよいか、許可を求める。許可されたらtrue
  ///
  /// まだ尋ねていなければOSのダイアログを出す。すでに答えていれば、ダイアログは出さずに結果を返す
  Future<bool> requestPermission() async {
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      return await ios.requestPermissions(alert: true, sound: true) ?? false;
    }

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) return true;
    return await android.requestNotificationsPermission() ?? false;
  }

  /// 毎日 [hour]:[minute] (日本時間)に通知する。すでに予約があれば置き換える
  ///
  /// [l10n]は、通知の文言の言語(渡さなければ日本語)
  Future<void> schedule({
    required int hour,
    required int minute,
    AppLocalizations? l10n,
  }) async {
    if (!_initialized) return;

    final now = tz.TZDateTime.now(tz.local);
    var first = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!first.isAfter(now)) first = first.add(const Duration(days: 1));

    await _plugin.zonedSchedule(
      _notificationId,
      l10n?.xRecallNotifTitle ?? title,
      l10n?.xRecallNotifBody ?? body,
      first,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          l10n?.xRecallChannel ?? '過去のポスト(ツイート)',
          channelDescription:
              l10n?.settingsXRecallSubtitle ?? '過去のポスト(ツイート)を、毎日お知らせします',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          color: const Color(0xFF3F5879),
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: payload,
      // 時刻は少しずれてもよい。正確なアラームの許可は使わない
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  /// 予約した通知を取り消す
  Future<void> cancel() async {
    if (!_initialized) return;
    await _plugin.cancel(_notificationId);
  }
}
