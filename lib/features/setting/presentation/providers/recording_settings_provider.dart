import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../location/application/providers/location_providers.dart';
import '../../../location/data/services/activity_recording_service.dart';

class RecordingSettingsState {
  /// 行動履歴の記録のオン・オフを切り替えられる端末かどうか
  final bool isSupported;

  /// 行動履歴を記録しているかどうか
  final bool isEnabled;

  /// 位置情報が許可されているかどうか
  final bool isLocationGranted;

  /// 身体活動(移動手段の記録)が許可されているかどうか
  final bool isActivityGranted;

  /// アプリからホーム画面へのウィジェットの追加を求められるかどうか
  final bool isWidgetPinSupported;

  /// ホーム画面にウィジェットが置かれているかどうか
  final bool isWidgetPinned;

  const RecordingSettingsState({
    required this.isSupported,
    required this.isEnabled,
    required this.isLocationGranted,
    required this.isActivityGranted,
    required this.isWidgetPinSupported,
    required this.isWidgetPinned,
  });
}

/// 行動履歴の記録のオン・オフと、ホーム画面のウィジェットの状態
///
/// ウィジェットからも切り替えられるため、アプリに戻ってきたときは読み込み直すこと
final recordingSettingsProvider =
    AsyncNotifierProvider.autoDispose<
      RecordingSettingsNotifier,
      RecordingSettingsState
    >(RecordingSettingsNotifier.new);

class RecordingSettingsNotifier
    extends AutoDisposeAsyncNotifier<RecordingSettingsState> {
  @override
  Future<RecordingSettingsState> build() async {
    final dataSource = ref.watch(recordingStateDataSourceProvider);

    return RecordingSettingsState(
      isSupported: dataSource.isSupported,
      isEnabled: await dataSource.isEnabled(),
      isLocationGranted: await ref
          .read(gpsLocationDataSourceProvider)
          .hasPermission(),
      isActivityGranted: await hasActivityPermission(),
      isWidgetPinSupported: await dataSource.isWidgetPinSupported(),
      isWidgetPinned: await dataSource.isWidgetPinned(),
    );
  }

  /// 記録のオン・オフを切り替える
  /// オンにできなかった場合(位置情報が許可されなかった場合など)はfalseを返す
  ///
  /// [explainActivity]を渡すと、身体活動の許可をOSに尋ねる前(まだ許可しておらず、尋ねられるとき)に
  /// 呼ぶ。何のために使うのかの説明を出して、「次へ」ならtrue、「あとで」ならfalseを返す
  /// (falseのときは、OSのダイアログを出さない。記録は、身体活動なしでオンになる)
  Future<bool> setEnabled(
    bool enabled, {
    Future<bool> Function()? explainActivity,
    Future<bool> Function()? explainLocation,
  }) async {
    final dataSource = ref.read(recordingStateDataSourceProvider);

    if (enabled) {
      // 起動時に許可していなかった場合は、ここでもう一度求める
      // ([explainLocation]は、位置情報のOSのダイアログの前の説明。「あとで」なら許可を求めない)
      final granted = await ref
          .read(gpsLocationDataSourceProvider)
          .requestPermission(explain: explainLocation);

      if (!granted) return false;

      var askActivity = true;
      if (explainActivity != null && await canAskActivityPermission()) {
        askActivity = await explainActivity();
      }
      if (askActivity) await requestActivityPermission();
    }

    final result = await dataSource.setEnabled(enabled);

    ref.invalidateSelf();
    await future;

    return result == enabled;
  }

  /// ウィジェットをホーム画面に追加するよう求める
  /// 求められなかった場合はfalseを返す
  Future<bool> requestPinWidget() {
    return ref.read(recordingStateDataSourceProvider).requestPinWidget();
  }

  /// 位置情報の許可を、OSに尋ねる。許可されたら true
  ///
  /// [explain]は、OSのダイアログの前の説明。「あとで」(false)なら、尋ねない
  Future<bool> requestLocation({Future<bool> Function()? explain}) async {
    final granted = await ref
        .read(gpsLocationDataSourceProvider)
        .requestPermission(explain: explain);

    ref.invalidateSelf();
    await future;

    return granted;
  }

  /// 身体活動の許可を、OSに尋ねる(尋ねられるときだけ)。許可されたら true
  ///
  /// 記録がオンのときは、許可の直後から、移動手段の記録も始める
  Future<bool> requestActivity() async {
    if (!await canAskActivityPermission()) return false;

    await requestActivityPermission();
    final granted = await hasActivityPermission();

    if (granted) {
      final dataSource = ref.read(recordingStateDataSourceProvider);
      if (await dataSource.isEnabled()) await dataSource.setEnabled(true);
    }

    ref.invalidateSelf();
    await future;

    return granted;
  }
}
