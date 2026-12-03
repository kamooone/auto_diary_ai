import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../core/logging/app_log.dart';
import '../../../common/constants/app_colors.dart';
import '../application/ads_provider.dart';
import '../data/ad_unit_ids.dart';

/// バナー広告(読み込めるまで、広告を表示しない)
class BannerAdView extends ConsumerStatefulWidget {
  const BannerAdView({
    super.key,
    this.band = false,
    this.hideWithKeyboard = false,
  });

  /// trueのとき、広告を、白い帯(上に細い線)の中に置く(ホーム画面用)
  final bool band;

  /// trueのとき、キーボードが出ている間は、広告を隠す
  /// (文字を入力する画面で、キーボードのすぐ上の広告を、押し間違えないようにする)
  final bool hideWithKeyboard;

  @override
  ConsumerState<BannerAdView> createState() => _BannerAdViewState();
}

class _BannerAdViewState extends ConsumerState<BannerAdView> {
  BannerAd? _ad;
  bool _isLoaded = false;
  ValueListenable<bool>? _ready;

  @override
  void initState() {
    super.initState();

    if (!ref.read(adsEnabledProvider)) return;

    // 同意の確認が済むまで、読み込まない
    final ready = ref.read(adGatewayProvider).ready;
    if (ready.value) {
      _load();
    } else {
      _ready = ready..addListener(_onReady);
    }
  }

  void _onReady() {
    if (!(_ready?.value ?? false)) return;

    _ready?.removeListener(_onReady);
    _ready = null;
    _load();
  }

  void _load() {

    // 広告ユニットがない環境(iOSなど)では、広告を出さない
    final adUnitId = AdUnitIds.banner;
    if (adUnitId == null) return;

    _ad = BannerAd(
      adUnitId: adUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          AppLog.add('広告', 'バナー広告を読み込めません: ${error.message}');
          ad.dispose();
          if (mounted) setState(() => _ad = null);
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _ready?.removeListener(_onReady);
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (ad == null || !_isLoaded) return const SizedBox.shrink();

    if (widget.hideWithKeyboard &&
        MediaQuery.viewInsetsOf(context).bottom > 0) {
      return const SizedBox.shrink();
    }

    final adView = SizedBox(
      width: ad.size.width.toDouble(),
      height: ad.size.height.toDouble(),
      child: AdWidget(ad: ad),
    );
    if (!widget.band) return adView;

    return Container(
      width: double.infinity,
      // 高さは広告の分だけにする(alignmentを付けると、画面いっぱいに広がってしまう)
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Center(heightFactor: 1, child: adView),
    );
  }
}
