# 引き継ぎ:iOS版の申請(2026-12-03 作成)

別のPC・新しいセッションで作業するための引き継ぎ。**最初にこのファイルを読む。**
前のPCの Claude の記憶は引き継がれないので、必要なことはここに書いてある。

## ユーザーとの約束(必ず守る)

- 返事は日本語。
- 修正したら**コミットまで**。**プッシュはユーザーが行う。プッシュのコマンドも提案しない。**
- 内部テスト等へのアップロードは、頼まれたときだけ。
- 質問には答えるだけ。**実装は「実装して」などと言われてから。**
- `dart format` をプロジェクト全体にかけない。
- 画面の文言に「Web」を出さない(「ポイントのページ」と言う)。
- サンドボックスの外で実行する前に、目的・理由・影響を日本語で説明する。
- Lambdaのコードは、ユーザーが1ファイルずつ貼る(zipにしない)。
- サーバーの .py の分割は、提案も実行もしない(後で)。
- AIは選んだ言語で答える(指示文だけで行う。返答の言語をサーバーで調べない)。日本語以外の品質は保証しない。
- 利用規約は作らない。有料プランは今はなし(「有料のみ」と話さない)。

## 今の状態

- ブランチ `feature/localization`(main よりかなり先。**作成時点でリモートに無い**)。
- Android:**1.1.0(233)を製品版の審査に提出済み**(2026-12-03)。12言語、欧州向けの広告の同意画面(UMP)、ポリシー更新。
  - 配信国:欧州と韓国を含む。中国本土・香港・ロシア・イラン・キューバと「その他の地域」は外した。
  - 公開を確認したら(頼まれたら)、`main` への反映とタグ `v1.1.0`。
- 掲載情報:11言語を登録済み。文章は `tools/store_images/listing_text/`、画像の作成は `flutter test tools/store_images/store_images_test.dart`(出力は `build/` で、Gitに入らない。フォントは前のMacのパスを使っている)。全画面の途切れの調査は `tools/store_images/audit_test.dart`。
- ポリシー:`assets/privacy_policy.md`(日本語)と `docs/privacy_policy_en.md`(英語)。`python3 tools/make_privacy_html.py` でページを作り、ユーザーがS3に上げて CloudFront のキャッシュを削除する。
  https://dq2edjyr3ccb9.cloudfront.net/privacy.html(日本語以外の端末は privacy_en.html に移る)
- サーバー:ai_chat の Lambda は反映済み(言語ごとの指示文、写真は失敗時も削除)。貼るときは月の上限の2か所を直接入力する。ログの保持は3か月、写真のバケットは1日で削除のルールあり。

## 新しいPCで最初にすること

1. **macOS であることを確認**(iOSのビルドと申請には Mac と Xcode が必要。Windows ではできない)。
2. 前のMacで `feature/localization` をリモートに上げてから(ユーザーの作業)、新しいPCで取得する。
3. **Gitに入らないファイルを、安全な方法でコピーする**(チャットやメールに貼らない)。
   - `.env`(必須。無いと起動できない)
   - `android/app/google-services.json`(Androidもビルドする場合)
   - Androidの署名の鍵と `key.properties`、Playのサービスアカウント(Androidのアップロードもする場合。`tools/build_aab.sh`・`tools/deploy_play.sh` に場所が書いてある)
4. Flutter(前のPCは 3.47.3 stable)、Xcode、CocoaPods を入れる。空き容量は30GB以上が目安。

## iOS:決まっていること

- 申請は **2026-12-06 以降**(Apple Developer Program の登録がそれ以降)。
- Android の公開後に iOS を出す。

## iOS:必ずやること

1. **広告SDKの位置情報の収集を止める(最優先)。** `google_mobile_ads` 9.1.0 の iOS は `Google-Mobile-Ads-SDK ~> 13.7` を指定するので、13.12.0 以降(位置情報を集める版)が入りうる。ビルド後に `ios/Podfile.lock` で版を確認し、無効化の設定を入れる。**設定の名前は未確認**。AdMobの通知「Google Mobile Ads SDK でのおおよその位置情報の収集に関する今後の変更」(2026-12-01)のiOSのリンク先で確かめる(推測で書かない)。理由:アプリの位置情報の説明と食い違わせないため。
2. **ATT**(トラッキングの許可)と `NSUserTrackingUsageDescription`。
3. **iOSの広告ユニット**:`lib/features/ads/data/ad_unit_ids.dart` は iOS が null(広告を出さない)。AdMobで「既存のアプリに追加」を選んで作り、App Store にリンクする。`ios/Runner/Info.plist` の `GADApplicationIdentifier` も確認する。
   - 同意画面(UMP)の処理は `AdUnitIds.banner == null` だと何もしないので、ユニットを入れると iOS でも動き出す。AdMobの欧州の同意メッセージの対象に iOS アプリを追加する。
4. **プライバシーの申告**(App Store)と、ポリシーの食い違いがないか。ポリシーの「18歳未満」に関する修正も未了。
5. **app-ads.txt**:全アプリで共有の置き場所(ルーティン管理のS3の静的サイト)を使う。そのバケットは消さない。

## iOS:未確認・リスク

- **iOSではビルドも起動も確かめていない。** Bundle ID は `com.kazusa.autodiaryai.autoDiaryAi`(Androidの `com.kazusa.auto_diary_ai` と違う。登録前に、このままでよいかユーザーに確認)。対象は iOS 15.6 以降。
- Android向けに作った機能が iOS で動くか不明:ホーム画面の切り替えボタン、バックグラウンドの位置情報の記録、Xからの共有(Share Extensionが必要な可能性)、通知(Firebaseの iOS の設定ファイルは無い)。
- **ポイント・トークンの仕組みが審査で指摘される可能性**:別のゲームで貯めたポイントで機能の利用量が増える点が、アプリ内課金の決まりに触れると判断されるかもしれない。**指針は未調査**。着手の前に調べる。
- 多言語:Info.plist の許可の説明文の翻訳、ランチャーのアプリ名が未対応。
- EUのトレーダーの申告は Apple にもある。事業者だと住所などが公開される。
- 実機の iPhone があるか未確認。

## そのほかの残り

- Google Playの**トレーダーの申告は 2027-02-01 まで**(既存アカウント。検索で調べた情報なので、公式で確認)。連絡先の公開は 2027-03-01 ごろからとの情報。
- ほかのアプリ(ルーティン管理、ゲーム)を欧州で広告配信しているなら、同意画面が未対応(急ぎではない)。
- アプリ側の残り:時刻の範囲の「〜」が全言語で出る、Xのアーカイブの日付が日本時間固定、トークンの見積もりの係数が日本語向け。
- 前からのテストの失敗:`test/features/memo/memo_test.dart` の「修正すると、同じメモが更新される」(原因未調査)。`test/_preview` の画像比較も失敗する。
