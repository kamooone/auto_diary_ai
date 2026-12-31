import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../core/logging/app_log.dart';
import '../../age_signal/domain/age_group.dart';
import '../../age_signal/domain/age_signal_gateway.dart';
import '../domain/ad_gateway.dart';
import 'ad_unit_ids.dart';
import 'tracking_authorization.dart';

/// AdMobの広告を表示する
///
/// 表示するときに待たされないよう、広告はあらかじめ読み込んでおく
class AdMobAdGateway implements AdGateway {
  AdMobAdGateway({AgeSignalGateway? ageSignal})
    : _ageSignal = ageSignal ?? const NoAgeSignalGateway();

  /// 利用者の年齢の区分(13〜17歳のときは、広告を個人に合わせない設定にする)
  final AgeSignalGateway _ageSignal;

  // 読み込み中の広告を待つ時間(これを過ぎたら、広告なしで先へ進む)
  static const _waitLoad = Duration(seconds: 3);

  Future<InterstitialAd?>? _interstitial;
  Future<RewardedAd?>? _rewarded;

  // 同意の情報の確認を待つ時間(通信が遅くても、アプリの操作を待たせない)
  static const _waitConsent = Duration(seconds: 5);

  // テスト用: 指定した端末を、欧州にあるように扱う
  // --dart-define=UMP_TEST_DEVICE=(logcatに出る、端末のID)
  static const _testDevice = String.fromEnvironment('UMP_TEST_DEVICE');

  Future<void>? _starting;
  Future<void>? _initializing;

  @override
  final ValueNotifier<bool> ready = ValueNotifier(false);

  @override
  Future<void> start() => _starting ??= _start();

  Future<void> _start() async {
    // 広告ユニットがない環境(iOSなど)では、何もしない
    if (AdUnitIds.banner == null) return;

    try {
      final updated = _updateConsentInfo();
      // 前の起動で同意の確認が済んでいれば、確認を待たずに広告を準備する
      unawaited(_prepare());

      final inTime = await updated
          .then((_) => true)
          .timeout(_waitConsent, onTimeout: () => false);

      // 遅いときは、待たずに先へ進み、確認できた時点で、同意の画面を出す
      final form = updated.then((_) => _showConsentFormIfRequired());
      if (inTime) {
        await form;
      } else {
        unawaited(form);
      }
    } catch (error) {
      AppLog.add('広告', '同意の確認ができません: $error');
    }
  }

  Future<void> _updateConsentInfo() {
    final completer = Completer<void>();

    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(
        consentDebugSettings: _testDevice.isEmpty
            ? null
            : ConsentDebugSettings(
                debugGeography: DebugGeography.debugGeographyEea,
                testIdentifiers: [_testDevice],
              ),
      ),
      completer.complete,
      (error) {
        AppLog.add('広告', '同意の情報を取得できません: ${error.message}');
        completer.complete();
      },
    );

    return completer.future;
  }

  Future<void> _showConsentFormIfRequired() async {
    final closed = Completer<void>();

    await ConsentForm.loadAndShowConsentFormIfRequired((error) {
      if (error != null) {
        AppLog.add('広告', '同意の画面を表示できません: ${error.message}');
      }
      closed.complete();
    });
    await closed.future;

    await _prepare();
  }

  /// 広告を読み込んでよければ、SDKを初期化して、広告を先に読み込む
  Future<bool> _prepare() async {
    if (!await ConsentInformation.instance.canRequestAds()) return false;

    // iOSでは、広告を読み込む前に、トラッキングの許可(ATT)を求める。
    // 欧州では、同意の画面で選ぶまで canRequestAds が false なので、同意の画面のあとになる
    await TrackingAuthorization.request();

    await (_initializing ??= _initialize());
    return true;
  }

  Future<void> _initialize() async {
    // 13〜17歳のときは、広告を個人に合わせない設定にする(広告は、これまでどおり表示する)。
    // 広告を読み込む前に、設定しておく
    final isTeen = await _ageSignal.fetch() == AgeGroup.teen;

    if (AdUnitIds.testDeviceIds.isNotEmpty || isTeen) {
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(
          testDeviceIds: AdUnitIds.testDeviceIds.isEmpty
              ? null
              : AdUnitIds.testDeviceIds,
          ageRestrictedTreatment: isTeen ? AgeRestrictedTreatment.teen : null,
        ),
      );
      if (isTeen) AppLog.add('広告', '13〜17歳向けの設定で、広告を読み込みます');
    }

    await MobileAds.instance.initialize();
    AppLog.add('広告', 'AdMobを初期化しました');

    _interstitial = _loadInterstitial();
    _rewarded = _loadRewarded();
    ready.value = true;
  }

  @override
  Future<bool> isPrivacyOptionsRequired() async {
    if (AdUnitIds.banner == null) return false;

    final status = await ConsentInformation.instance
        .getPrivacyOptionsRequirementStatus();
    return status == PrivacyOptionsRequirementStatus.required;
  }

  @override
  Future<void> showPrivacyOptions() async {
    final closed = Completer<void>();

    await ConsentForm.showPrivacyOptionsForm((error) {
      if (error != null) {
        AppLog.add('広告', '同意の画面を表示できません: ${error.message}');
      }
      closed.complete();
    });
    await closed.future;

    // 選び直す前に読み込んだ広告は使わない
    _interstitial = null;
    _rewarded = null;
    if (await _prepare()) {
      _interstitial ??= _loadInterstitial();
      _rewarded ??= _loadRewarded();
    }
  }

  Future<InterstitialAd?> _loadInterstitial() {
    // 広告ユニットがない環境(iOSなど)では、広告を出さない
    final adUnitId = AdUnitIds.interstitial;
    if (adUnitId == null) return Future.value(null);

    final completer = Completer<InterstitialAd?>();

    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          AppLog.add('広告', 'インタースティシャル広告を読み込みました');
          completer.complete(ad);
        },
        onAdFailedToLoad: (error) {
          AppLog.add('広告', 'インタースティシャル広告を読み込めません: ${error.message}');
          completer.complete(null);
        },
      ),
    );

    return completer.future;
  }

  Future<RewardedAd?> _loadRewarded() {
    // 広告ユニットがない環境(iOSなど)では、広告を出さない
    final adUnitId = AdUnitIds.rewarded;
    if (adUnitId == null) return Future.value(null);

    final completer = Completer<RewardedAd?>();

    RewardedAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          AppLog.add('広告', 'リワード広告を読み込みました');
          completer.complete(ad);
        },
        onAdFailedToLoad: (error) {
          AppLog.add('広告', 'リワード広告を読み込めません: ${error.message}');
          completer.complete(null);
        },
      ),
    );

    return completer.future;
  }

  @override
  Future<void> showInterstitial() async {
    if (AdUnitIds.interstitial == null || !await _prepare()) return;

    // 読み込みが始まっていなければ、次の表示に備えて始める
    final pending = _interstitial ??= _loadInterstitial();

    final ad = await pending.timeout(_waitLoad, onTimeout: () => null);

    // 使う広告は、次の表示のために読み込み直す
    _interstitial = _loadInterstitial();

    if (ad == null) {
      AppLog.add('広告', 'インタースティシャル広告を用意できていないため、表示しません');
      return;
    }

    final closed = Completer<void>();

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        AppLog.add('広告', 'インタースティシャル広告を表示できません: ${error.message}');
        ad.dispose();
        closed.complete();
      },
    );

    await ad.show();
    await closed.future;
  }

  @override
  Future<RewardedResult> showRewarded() async {
    if (AdUnitIds.rewarded == null || !await _prepare()) {
      return RewardedResult.unavailable;
    }

    final pending = _rewarded ??= _loadRewarded();

    final ad = await pending.timeout(_waitLoad, onTimeout: () => null);

    _rewarded = _loadRewarded();

    if (ad == null) {
      AppLog.add('広告', 'リワード広告を用意できていないため、表示しません');
      return RewardedResult.unavailable;
    }

    final closed = Completer<void>();
    var earned = false;
    var failed = false;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        AppLog.add('広告', 'リワード広告を表示できません: ${error.message}');
        failed = true;
        ad.dispose();
        closed.complete();
      },
    );

    await ad.show(onUserEarnedReward: (_, __) => earned = true);
    await closed.future;

    if (failed) return RewardedResult.unavailable;
    return earned ? RewardedResult.earned : RewardedResult.dismissed;
  }
}
