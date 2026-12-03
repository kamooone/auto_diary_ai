import 'package:flutter/foundation.dart';

/// リワード広告の結果
enum RewardedResult {
  /// 最後まで見て、報酬を得た
  earned,

  /// 広告を用意できなかった(通信できない、表示できる広告がないなど)
  unavailable,

  /// 報酬を得る前に閉じた
  dismissed,
}

/// 広告の表示(AdMobなど、広告の提供元に依存する部分)
abstract class AdGateway {
  /// 広告を使えるように準備する(欧州などでは、先に同意の画面を出し、閉じられるまで待つ)
  /// 何度呼んでもよい
  Future<void> start();

  /// 広告を読み込んでよくなったらtrue(バナー広告は、これを待って読み込む)
  ValueListenable<bool> get ready;

  /// 同意を後から選び直す入口が、必要な地域か
  Future<bool> isPrivacyOptionsRequired();

  /// 同意を選び直す画面を出す
  Future<void> showPrivacyOptions();

  /// インタースティシャル広告を表示し、閉じられるまで待つ
  /// 広告を用意できていない場合は、待たずに何もしない
  Future<void> showInterstitial();

  /// リワード広告を表示し、閉じられるまで待つ
  Future<RewardedResult> showRewarded();
}

/// 広告を表示しない(広告を使えない環境や、テスト用)
class NoAdGateway implements AdGateway {
  @override
  Future<void> start() async {}

  @override
  final ValueNotifier<bool> ready = ValueNotifier(false);

  @override
  Future<bool> isPrivacyOptionsRequired() async => false;

  @override
  Future<void> showPrivacyOptions() async {}

  @override
  Future<void> showInterstitial() async {}

  @override
  Future<RewardedResult> showRewarded() async => RewardedResult.unavailable;
}
