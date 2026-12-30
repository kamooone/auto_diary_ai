# 年齢の区分(カリフォルニア州 AB 1043 などへの対応)

2027-01-01 に、カリフォルニア州の AB 1043(Digital Age Assurance Act)が施行される。
OS(Apple・Google)が、利用者の年齢の区分を、アプリに教える。アプリは、それに合わせて扱いを変える。

## 方針(ユーザーが決めた。2026-12-30。13〜17歳は、同日の後で「AIは使えない」に変更)

| 区分 | 扱い |
|---|---|
| 13歳未満 | 使えない。アプリの代わりに、案内の画面(`AgeBlockedPage`)を出す。記録・通知なども始めない |
| 13〜17歳 | **AIの機能は使えない**(AIに日記を書いてもらう・相談する・ポイントのページ)。ほかの機能は使える。広告は、個人に合わせない設定(AdMob の `AgeRestrictedTreatment.teen`)で表示する |
| 18歳以上・信号なし・取得に失敗 | 今までどおり |

- 受け取った区分は、この目的だけに使う。サーバーに送らず、保存しない(メモリの中だけ)。広告・分析には使わない。
- 法律の最終判断は、専門家に確認すること。

## Dart側(実装済み)

| 場所 | 内容 |
|---|---|
| `lib/features/age_signal/domain/age_group.dart` | `AgeGroup`(adultOrUnknown / teen / under13)と、範囲から区分を決める `ageGroupFromRange` |
| `lib/features/age_signal/data/platform_age_signal_gateway.dart` | OSの機能を呼ぶ窓口(MethodChannel)。3秒で時間切れ。失敗は、今までどおりの扱い。起動中は1回だけ聞く |
| `lib/features/age_signal/application/age_signal_providers.dart` | `ageSignalGatewayProvider`、`ageGroupProvider` |
| `lib/features/age_signal/application/age_signal_providers.dart` の `aiAvailableProvider` | 18歳未満(teen・under13)のとき false。日記作成画面のAIボタン、振り返り画面のAI部分(連結だけ残す)、設定のAI・ポイント、`confirmBeforeGenerate`/`confirmBeforeConsult` で見ている |
| `lib/features/age_signal/presentation/age_gate.dart` | 13歳未満のとき、案内の画面に差し替える。`lib/app.dart` の `builder` で使っている |
| `lib/features/ads/data/admob_ad_gateway.dart` | 13〜17歳のとき、広告の初期化の前に `ageRestrictedTreatment: teen` を設定する |
| `lib/l10n/*.arb` | `ageBlockedTitle`、`ageBlockedBody`(12言語) |

## ネイティブとのやりとり(iOSで作るもの)

- チャンネル名: `auto_diary_ai/age_signal`
- メソッド: `get`(引数なし)
- 戻り値: `{"lower": 整数かnull, "upper": 整数かnull}`
  - **年齢の範囲。両端を含む。** 例: 13歳未満 → `{"lower": 0, "upper": 12}`、13〜15歳 → `{"lower": 13, "upper": 15}`、
    16〜17歳 → `{"lower": 16, "upper": 17}`、18歳以上 → `{"lower": 18, "upper": null}`
  - Dart側は、`upper` が 12 以下なら13歳未満、17 以下なら13〜17歳、それ以外(null を含む)は今までどおりと判断する
  - 信号がない・共有されなかった・使えない地域・失敗のときは、`nil`(null)を返す(**エラーにしない**。エラーでも、今までどおりに扱うが、ログが増える)
- 呼ばれるのは、起動のとき、1回だけ(Dart側で結果を覚える)

## Android(実装済み)

- `android/app/src/main/kotlin/com/kazusa/auto_diary_ai/AgeSignalProvider.kt`(Play Age Signals API。`com.google.android.play:age-signals:0.0.6`)
- `MainActivity.kt` で、上のチャンネルにつないでいる
- デバッグビルドが通ることは確認した。Playの実際の信号(カリフォルニアなど)は、実機では確認できていない

## iOSでやること(iMacのClaudeへ)

1. 上のチャンネルとメソッドを、`AppDelegate.swift`(または、既存のチャンネルと同じ置き場所)に作る。
   AppleのDeclared Age Range API(iOS 27.3以上で、カリフォルニアの新しいアカウントに、自動で共有される)を使う。
2. **法律で必要な地域・端末だけで呼ぶ。** それ以外(日本など)で、利用者に確認の画面が出ないようにする
   (Appleのドキュメントで、対象かを調べる方法を確認すること)。利用者が共有を断ったときも、`nil` を返す。
3. 範囲を、**両端を含む年齢**にそろえる(Appleの `lowerBound` / `upperBound` が、含むか含まないかを確認して、変換する)。
   年齢の区切りは、13・16・18 を指定する。
4. iOS 27.3 より前の端末では、`nil` を返す(使えない)。
5. App Store Connect の年齢制限の設定に、変更が要るかを確認する(Appleは、審査の変更はないと書いている)。
6. 動作確認: カリフォルニアの区分を、サンドボックスで試せるか(Appleのページに、26.2以降でテストできると書いてある)。
7. 広告は、Dart側が `ageRestrictedTreatment` を設定する(google_mobile_ads 9.1.0)。iOS側での追加の作業は、ないはず。

## 注意

- 13〜17歳は、AIに送らないので、AIに送る前の同意画面は、出ない。
- 18歳未満が使えないのは、AIの提供元(Googleなど)の規約と、未成年の保護のため(ユーザーの判断)。
- プライバシーポリシー(`assets/privacy_policy.md`、`docs/privacy_policy_en.md`、Webページ)に、年齢の区分の説明を足した。
  S3への上書きと、CloudFrontの無効化は、ユーザーが行う。Playのデータ セーフティと、App Storeのプライバシーの申告にも、
  必要なら反映する(年齢は、端末の中だけで使い、サーバーには送らない)。
- Google Play の年齢の信号は、広告・マーケティング・分析に使ってはいけない。
- 区分が来る地域は、限られる(カリフォルニアなど)。日本の利用者は、ほとんど、信号が来ないはず。
