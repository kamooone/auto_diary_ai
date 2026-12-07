import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../../core/logging/app_log.dart';
import '../domain/services/push_messaging_gateway.dart';

/// [PushMessagingGateway]の、Firebase(FCM)による実装
///
/// 宛先は、従来のFCMトークンを使う(firebase_messaging 17で「非推奨」になった方式だが、
/// 新しい方式(FID)は、サーバーからの送り方も変わる新しい仕組みのため、実績のあるこちらにしている)
class FirebasePushMessagingGateway implements PushMessagingGateway {
  FirebaseMessaging get _messaging => FirebaseMessaging.instance;

  // iOSで、Appleから端末の宛先(APNsトークン)が届くのを待つ時間
  static const _apnsWait = Duration(seconds: 10);
  static const _apnsPollInterval = Duration(milliseconds: 500);

  @override
  Future<String?> getToken() async {
    // iOSは、APNsトークンが届く前にFCMトークンを求めると失敗する(起動の直後や、許可の直後に起きる)
    if (Platform.isIOS && !await _waitForApnsToken()) {
      AppLog.add('通知', 'APNsトークンが届かないため、宛先を登録しません');
      return null;
    }

    // ignore: deprecated_member_use
    return _messaging.getToken();
  }

  Future<bool> _waitForApnsToken() async {
    final deadline = DateTime.now().add(_apnsWait);

    while (true) {
      if (await _messaging.getAPNSToken() != null) return true;
      if (DateTime.now().isAfter(deadline)) return false;
      await Future<void>.delayed(_apnsPollInterval);
    }
  }

  @override
  // ignore: deprecated_member_use
  Stream<String> get onTokenRefresh => _messaging.onTokenRefresh;

  @override
  Stream<void> get onForegroundMessage => FirebaseMessaging.onMessage;

  @override
  Stream<void> get onNotificationOpened =>
      FirebaseMessaging.onMessageOpenedApp;

  @override
  Future<bool> openedFromNotification() async =>
      await _messaging.getInitialMessage() != null;

  // iOSは、許可されないと通知が表示されないため、お問い合わせを送ったときに求める。
  // (Androidは、これまでどおり、ここでは求めない)
  @override
  Future<void> requestPermission() async {
    if (!Platform.isIOS) return;
    await _messaging.requestPermission();
  }
}
