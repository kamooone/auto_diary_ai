import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'app.dart';
import 'core/app_info/install_date_provider.dart';
import 'core/database/isar_provider.dart';
import 'core/database/isar_schemas.dart';
import 'features/ads/application/ads_provider.dart';
import 'features/ads/data/admob_ad_gateway.dart';
import 'features/age_signal/application/age_signal_providers.dart';
import 'features/age_signal/data/platform_age_signal_gateway.dart';
import 'features/location/data/datasources/isar_location_datasource.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {

    // Flutterエンジンを初期化する
    // runApp() より前で async 処理やプラグイン（Isar / path_provider など）を使う場合は必ず呼び出す必要がある
    WidgetsFlutterBinding.ensureInitialized();

    // .env読み込み
    await dotenv.load(fileName: ".env");

    // 日付の書き方(言語ごと)を使えるようにする(端末の中のデータを読むだけ)
    await initializeDateFormatting();

    // アプリのドキュメントディレクトリを取得
    // DBファイルなど永続データを保存するための安全なアプリ専用領域
    final dir = await getApplicationDocumentsDirectory();

    // Isarデータベースを開く
    // LocationLogSchema は保存するテーブル（コレクション）の定義
    // directory にDBファイルの保存場所を指定
    final isar = await Isar.open(
        isarSchemas,
        directory: dir.path,
    );

    // アプリを使い始めた日(日記や地図で選べる日付の下限)
    final earliestLocation = await IsarLocationDataSource(isar).getEarliest();
    final installDate = await loadInstallDate(
        isar,
        earliestRecord: earliestLocation?.timestamp,
    );

    // Firebase(お問い合わせの返信のプッシュ通知に使う)。使えなくても、アプリは動かす
    // (iOSは、GoogleService-Info.plist がないと失敗するが、そのときも、アプリは動かす)
    if (Platform.isAndroid || Platform.isIOS) {
        try {
            await Firebase.initializeApp();
        } catch (_) {}
    }

    // 広告の準備は、ホーム画面で、言語を選んだあとに始める(同意の画面を出すことがあるため)
    // 年齢の区分は、OSから受け取る(広告の設定と、13歳未満の案内に使う。起動中は同じ値)
    final ageSignal = PlatformAgeSignalGateway();
    final ads = AdMobAdGateway(ageSignal: ageSignal);

    runApp(
        ProviderScope(

            // isarProvider が返す値を、ここで作成した Isar インスタンスに差し替える
            // これによりアプリ全体で同じ Isar インスタンスを使用できる
            overrides: [
                isarProvider.overrideWithValue(isar),
                adGatewayProvider.overrideWithValue(ads),
                ageSignalGatewayProvider.overrideWithValue(ageSignal),
                installDateProvider.overrideWith((ref) => installDate),
            ],

            child: const App(),
        ),
    );
}