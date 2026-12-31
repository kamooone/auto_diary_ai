import 'dart:io';

/// AdMobの広告ユニットID(本番)
///
/// IDを返さない(null)場合は、その広告を出さない。
///
/// アプリIDは、AndroidManifest.xml(Android)と ios/Runner/Info.plist(iOS)にも入っている。
/// 開発の端末は、AdMobの管理画面で「テスト端末」に登録してあるため、本番のIDでも、
/// 自分の端末にはテスト広告が出る(自分の広告を押してしまう心配はない)。
class AdUnitIds {
  AdUnitIds._();

  /// 開発者の端末を、テスト端末として扱うためのID(テスト広告が出る)
  ///
  /// iOSでは、AdMobの管理画面に登録した端末は、広告ID(IDFA)で見分けられるため、
  /// トラッキングの許可(ATT)で「許可しない」を選ぶと、本番の広告が出てしまう。
  /// ここに入れたIDの端末は、ATTの選び方に関係なく、テスト広告になる。
  ///
  /// IDは、App Storeの署名のアプリ(TestFlightか本番)を、ATTで「許可しない」にして
  /// 広告を読み込んだときに、端末のログに出る(「To get test ads on this device」の行)。
  /// 同じチームのアプリを、端末からすべて削除すると、IDが変わる。
  static const testDeviceIds = <String>[];

  /// バナー広告(diary_banner)
  static String? get banner => Platform.isAndroid
      ? 'ca-app-pub-2678597473306441/4955576993'
      : 'ca-app-pub-2678597473306441/5140498531';

  /// インタースティシャル広告(diary_map_interstitial)。AIに書き方を相談する直前と、
  /// トークンを多く使った日記を保存したあとに出す
  /// (名前が「map」なのは、以前、地図を開く直前に出していたため。同じ広告ユニットを使っている)
  static String? get interstitial => Platform.isAndroid
      ? 'ca-app-pub-2678597473306441/4813388025'
      : 'ca-app-pub-2678597473306441/3987198969';

  /// リワード広告(diary_ai_rewarded)。AIに日記を書いてもらう前に出す
  static String? get rewarded => Platform.isAndroid
      ? 'ca-app-pub-2678597473306441/7745391867'
      : 'ca-app-pub-2678597473306441/9308467548';
}
