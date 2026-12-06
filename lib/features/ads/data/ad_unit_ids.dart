import 'dart:io';

/// AdMobの広告ユニットID(本番)
///
/// IDを返さない(null)場合は、その広告を出さない。
/// - iOS: リワードは、まだ広告ユニットのIDを入れていないため、出さない
///
/// アプリIDは、AndroidManifest.xml(Android)と ios/Runner/Info.plist(iOS)にも入っている。
/// 開発の端末は、AdMobの管理画面で「テスト端末」に登録してあるため、本番のIDでも、
/// 自分の端末にはテスト広告が出る(自分の広告を押してしまう心配はない)。
class AdUnitIds {
  AdUnitIds._();

  /// バナー広告(diary_banner)
  static String? get banner => Platform.isAndroid
      ? 'ca-app-pub-2678597473306441/4955576993'
      : 'ca-app-pub-2678597473306441/5140498531';

  /// インタースティシャル広告(diary_map_interstitial)。地図を開く直前に出す
  static String? get interstitial => Platform.isAndroid
      ? 'ca-app-pub-2678597473306441/4813388025'
      : 'ca-app-pub-2678597473306441/3987198969';

  /// リワード広告(diary_ai_rewarded)。AIに日記を書いてもらう前に出す
  static String? get rewarded =>
      Platform.isAndroid ? 'ca-app-pub-2678597473306441/7745391867' : null;
}
