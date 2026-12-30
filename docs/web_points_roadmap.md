# ポイント・トークンのWeb側 構築手順(AWS)

進め方: 手順を1つずつ示し、AWSのコンソールはあなたが操作する。
各手順の最後に「確認すること」があるので、結果を伝えてもらう。

## 全体の構成(最小・サーバーレス)

```
[ブラウザ] ─ 静的なWebページ(S3 + CloudFront)
    │  ログイン/アカウント作成: Cognito のホストUI(自作の入力フォームは作らない)
    ▼
[API Gateway(HTTP API)] ─ Cognito のJWTで認証 ─ [Lambda(Python)] ─ [DynamoDB]
                                                         ▲
[日記アプリ / ゲーム] ───── 端末用トークンで認証 ───────────┘
```

- リージョンは、既存と同じ `ap-northeast-1`(東京)にそろえる。
- 言語は、既存のLambdaと同じPython。Webページは、フレームワークなしのHTML+JavaScript。
- 費用は、小さい規模ならほぼ無料枠に収まる。最初に予算アラートを入れる。

## 手順(モックから始める)

| 手順 | 内容 | できあがるもの |
|---|---|---|
| 0 | 準備: 予算アラート、名前の決定 | 使いすぎの通知 |
| 1 | Cognito: アカウントの作成・ログインの土台 | ホストUIでサインアップ/ログインできる |
| 2 | Webページ(S3 + CloudFront) | ログインして「ログイン中: メールアドレス」と出るページ |
| 3 | DynamoDB + Lambda + API: ポイント残高(モック) | ページに残高が出る。テスト用にポイントを付ける口(開発用) |
| 4 | ポイント → トークンの交換 | Webで交換でき、残高が増減する |
| 5 | ペアリング: 端末とアカウントの紐づけ | アプリのコードをWebに入れると紐づく |
| 6 | `/ai/chat` との連携 | AI利用時にトークンが引かれる。使用量APIが残高を返す |
| 7 | 本番化: ゲームからの付与、不正対策、退会ページ、プライバシー | 公開できる状態 |
| 8 | ポイントの履歴 | Webに、いつ何のポイントが入った・使ったかの一覧が出る |

手順1〜4は、日記アプリと独立して作れる。5以降で、アプリ側の実装(私が行う)と合流する。

---

## 手順0: 準備

### 0-1. 予算アラート(必須。最初にやる)

誤って費用が増えたときに、気づくための設定。

1. AWSコンソール右上のアカウント名 → 「Billing and Cost Management」
2. 左メニュー「Budgets」→「Create budget」
3. 「Use a template (simplified)」→「Monthly cost budget」
4. 予算額は、例えば `1,000円` 相当(USDで `7` くらい)。通知先に自分のメールアドレスを入れる
5. 作成する

### 0-2. 名前を決める

- Webサービスの名前(仮でよい)。例: `auto-diary-points`
- 以後のリソース名の接頭辞に使う。

### 確認すること
- 予算アラートを作成できたか。
- サービス名の候補。

---

## 手順1: Cognito(アカウント)

### 作るもの
ユーザープール(メールアドレス+パスワード)と、Webページ用のアプリクライアント。

### 手順(画面の表記は、AWSの更新で少し変わることがある)

1. コンソール右上のリージョンを「アジアパシフィック(東京) ap-northeast-1」にする
2. 「Cognito」→「ユーザープールを作成」
3. アプリケーションタイプ: **シングルページアプリケーション(SPA)**
4. 名前: `auto-diary-points-web` など
5. サインイン識別子: **メールアドレス**
6. 必須の属性: メールアドレス
7. 戻りURL(リダイレクト先): いまは仮に `http://localhost:8080/callback`(手順2でCloudFrontのURLに変える)
8. 作成する
9. 作成後、ユーザープールの設定で次を確認する
   - 「アプリケーションクライアント」: クライアントシークレットが**ない**こと(SPAなので不要)
   - 「ブランディング/ドメイン」: Cognitoのドメイン(例: `https://xxxx.auth.ap-northeast-1.amazoncognito.com`)があること
   - MFA(多要素認証)は、いまは「なし」でよい(本番化の前に再検討)
10. ホストUIの確認: 「アプリケーションクライアント」→ ログインページを表示 で、画面が出ることを確認し、テスト用のアカウントを1つ作ってみる(メールに確認コードが届く)

### 確認すること(私に教えてほしい値。どれも秘密ではない)
- ユーザープールID(例: `ap-northeast-1_XXXXXXXXX`)
- アプリクライアントID
- Cognitoのドメイン
- テスト用のアカウントを作成できたか

### この手順で学ぶこと
- ユーザープール = アカウントの入れ物。ホストUI = Cognitoが用意するログイン画面。
- クライアントシークレットがない理由: ブラウザのコードは公開されるため、秘密を置けない。

---

## 手順2: ログインできるWebページ

ページは `server/points_web/` に用意してある(Flutterの `web/` とは別のフォルダ)。

### 2-1. 設定ファイルに値を入れる

`server/points_web/config.js` の2つの値を、手順1で控えた値にする。
- `cognitoDomain`: Cognito のドメイン(`https://….auth.ap-northeast-1.amazoncognito.com`。末尾に `/` は付けない)
- `clientId`: アプリクライアントID

### 2-2. 自分のパソコンで動かして確認する

1. Cognito のアプリクライアントの設定で、**許可されている戻りURL**に `http://localhost:8080/index.html` を追加する
   (「ログインページ」の欄を編集)。
2. ターミナルで次を実行する。

```
cd server/points_web
python3 -m http.server 8080
```

3. ブラウザで `http://localhost:8080/index.html` を開く。
4. 「ログイン / アカウント作成」を押す → 手順1で作ったアカウントでログイン →
   ページに戻り、「ログイン中: メールアドレス」と出れば成功。
5. 「ログアウト」を押すと、ログイン前の表示に戻る。
   ログアウトが「redirect」系のエラーになるときは、アプリクライアントの
   「許可されているサインアウトURL」に同じURLを追加する。

### 2-3. インターネットに公開する(S3 + CloudFront)

ファイルをS3(置き場)に置き、CloudFront(配信の窓口)から、HTTPSで公開する。
S3は非公開のままにして、CloudFront経由でだけ見られるようにする(OAC)。

1. **S3のバケットを作る**
   - S3 → 「バケットを作成」。リージョンは東京。名前は世界で一意にする
     (例: `auto-diary-points-web-<ランダムな数字>`)。
   - 「パブリックアクセスをすべてブロック」は、**オンのまま**(既定)。
   - 作成後、バケットを開いて `index.html`、`app.js`、`config.js` をアップロードする
     (`config.js` は、値を入れたもの)。
2. **CloudFrontのディストリビューションを作る**
   - CloudFront → 「ディストリビューションを作成」。
   - オリジン: 作ったS3バケットを選ぶ(「S3の静的ウェブサイトのエンドポイント」ではなく、通常のS3バケット)。
   - オリジンへのアクセス: **Origin access control (OAC)**。「新しいOACを作成」で、既定のまま作る。
   - ビューワープロトコルポリシー: **Redirect HTTP to HTTPS**。
   - デフォルトルートオブジェクト: `index.html`。
   - WAFは、有効にしない(費用が増える)。料金プランを選ぶ画面が出たら、無料のプランでよい。
3. **S3にバケットポリシーを入れる**
   - ディストリビューションを作ると、「ポリシーをコピー」と書かれたメッセージが出る。
     コピーして、S3のバケット → 「アクセス許可」→「バケットポリシー」に貼り付けて保存する。
     (CloudFrontだけがS3を読めるようにする設定)
4. **公開URLを確かめる**
   - ディストリビューションの状態が「デプロイ済み」になるのを待つ(数分)。
   - 「ディストリビューションのドメイン名」(`dxxxxxxxx.cloudfront.net`)を控える。
5. **Cognitoに、公開URLを登録する**(2-2のAと同じ場所)
   - 許可するコールバックURLに、次の**2つ**を追加する。
     - `https://dxxxxxxxx.cloudfront.net/index.html`
     - `https://dxxxxxxxx.cloudfront.net/`
   - 許可するサインアウトURLにも、同じ2つを追加する。
   - (ページは、開いたURLそのものを戻り先に使うため、`/` で開いても動くように、両方登録する)
6. **試す**
   - `https://dxxxxxxxx.cloudfront.net/index.html` を開き、ログイン・ログアウトできることを確認する。

### 後でファイルを更新するとき
CloudFrontは、ファイルを一定時間キャッシュする。S3に新しいファイルを上げたあと、
CloudFrontの「無効化」タブで、`/*` を指定して作成すると、すぐに反映される。

### ログイン・サインアップ画面の見た目(Cognito「マネージドログイン」)

ログイン画面とサインアップ画面は、Cognitoが出す画面で、見た目の設定は、このプロジェクトのファイルではなく、
**AWSコンソール**にある。アプリの色に合わせてあるので、やり直すときは、次の値を入れる。

場所: Cognito → ユーザープール → ブランディング → マネージドログイン → スタイルを編集
(適用対象のアプリクライアント: `auto-diary-points-web`。画面の左上の「すべての設定を表示」→ 設定メニューから、項目を選ぶ)

| 場所 | 項目 | 値 |
|---|---|---|
| 基盤 → 一般的なスタイル | ディスプレイモード | ライトモードのみ |
| 基盤 → 一般的なスタイル | 間隔 / ヘッダー・フッター | 通常 / どちらもチェックなし |
| コンポーネント → ページの背景 | 背景タイプ | 「画像を表示」のチェックを外す |
| コンポーネント → ページの背景 | 背景色 | `FFF7F5` |
| コンポーネント → ボタン | border-radius | 16(最大) |
| コンポーネント → ボタン(プライマリ) | デフォルト状態の背景 / テキスト | `C75A22` / `FFFFFF` |
| コンポーネント → ボタン(プライマリ) | ホバー状態の背景 | `E06A2E` |
| コンポーネント → ボタン(プライマリ) | 無効状態の背景 / テキスト | `EFE3E0` / `9A9FA9` |
| コンポーネント → ボタン(セカンダリ) | 背景 / テキスト / 枠 | `FFFFFF` / `2E4260` / `F0DAD5` |
| コンポーネント → フォームコンテナ | 背景 / 角の丸み | `FFFFFF` / 16 |
| コンポーネント → フォーカス状態 | 枠の色 | `3F5879` |

- 色は、アプリの `lib/common/constants/app_colors.dart` と同じ値。
- 変更したら、右上の「変更を保存」を押す(押さないと、公開用の画面に反映されない)。
- ログイン画面の言語は、`server/points_web/app.js` の `login()` が付ける `lang`(日本語か英語。ページと同じ)。
- ページの言語は `server/points_web/i18n.js` が決める(アドレスの `?lang=` → 前に決めた値 → ブラウザの言語)。
  文を足すときは、HTMLは `data-en`、JSは `t("日本語", "英語")`。ゲームを足すときは `games_data.js` の英語の項目と `eventLabelEn` も。
- スマホでは、カードなしの全面表示になるので、ページの背景色(`FFF7F5`)は、PCの画面で、カードの後ろに見える。
- まだ変えていないところ: リンク(「アカウントを作成」など)は、既定の青のまま。
  アプリの紺(`3F5879`)にしたいときは、同じ編集画面の、リンクや文字の色の項目を探して変える。
- 「E メールアドレス」の言い方は、Cognitoの日本語訳そのもので、見た目の設定では変えられない。

### 確認すること
- 2-2で、「ログイン中: メールアドレス」が表示されたか。
- 表示されなかった場合は、画面に出たメッセージと、ブラウザのアドレス欄のURL
  (`code=` や `state=` の値は、伏せてよい)。

---

## 手順3: ポイント残高のAPI(モック)

ログインしたアカウントの残高を、DynamoDBに持ち、APIで返す。
コードは `server/points_api/lambda_function.py`(Lambda)と、`server/points_web/`(ページ)に用意してある。

### 3-1. DynamoDBのテーブル
- DynamoDB → 「テーブルの作成」。リージョンは東京。
- テーブル名: `auto-diary-points-accounts`
- パーティションキー: `accountId`(文字列)
- 設定: 「デフォルト設定」でよい(オンデマンド)。
- 1アカウントが1行。項目は `points`(ポイント)、`tokens`(トークン)、`createdAt`。
  `accountId` には、Cognito の `sub`(アカウント固有のID)を使う。メールアドレスは保存しない。

### 3-2. Lambda関数
- Lambda → 「関数の作成」→「一から作成」。名前: `auto-diary-points-api`、ランタイム: Python(最新)、
  実行ロール: 「基本的なLambdaアクセス権限で新しいロールを作成」。
- コード: `server/points_api/lambda_function.py` の中身を、エディタに貼って「Deploy」。
- 「設定」→「環境変数」: `TABLE_NAME` = `auto-diary-points-accounts`。(以前は、動作確認用の `ENABLE_DEV_GRANT` も使っていたが、その機能は、なくなった)
- 「設定」→「アクセス権限」→ 実行ロールを開き、インラインポリシーを追加して、
  対象のテーブルにだけ `dynamodb:UpdateItem` を許可する(リソースは、テーブルのARN)。

### 3-3. API Gateway(HTTP API)
- API Gateway → 「APIを作成」→ **HTTP API**。統合: 上のLambda。
- ルート: `GET /me`。(以前の `POST /dev/grant` は、削除した)ステージ: `$default`(自動デプロイ)。
- 認可 → 「オーソライザーを作成」(JWT): 発行者 `https://cognito-idp.ap-northeast-1.amazonaws.com/<ユーザープールID>`、
  対象者 = アプリクライアントID。2つのルートに割り当てる。
- CORS: 許可するオリジンに `https://dq2edjyr3ccb9.cloudfront.net` と `http://localhost:8080`、
  ヘッダーは `authorization,content-type`、メソッドは `GET,POST,OPTIONS`。
- 「呼び出しURL」(`https://xxxx.execute-api.ap-northeast-1.amazonaws.com`)を控える。

### 3-4. ページを動かす
- `server/points_web/config.js` の `apiBase` に、呼び出しURLを入れる。
- ローカル(`python3 -m http.server 8080`)で確認してから、S3へ上げ直し、CloudFrontで `/*` を無効化する。
- ログイン後、ポイント0・トークン0が出て、「テスト用: ポイントを10追加」で10ずつ増えれば成功。

---

## 手順4: ポイント → トークンの交換

### ルール(コードの先頭の定数。変えるときはここだけ直す)
- 1ポイント = 1トークン(`TOKENS_PER_POINT`)
- 1回の交換に、最低ポイントはない(`MIN_EXCHANGE_POINTS` = 1。1ポイントから交換できる)。上限は、持っているポイントまで。
  最低ポイントを決めたくなったら、この値を上げる。
- 紐づけが済んでいるアプリのトークンにだけ、交換できる(詳しくは `docs/token_api.md`)。

### 仕組み
- `POST /exchange` に `{"points": 12000, "requestId": "..."}` を送る。
- 残高の更新(ポイントを引き、トークンを足す)と、履歴(ledgerテーブル)への記録を、
  DynamoDBのトランザクションで同時に行う。
- 「ポイントが足りているときだけ更新する」条件を付けてあるので、
  同時に2回押されても、残高がマイナスにならない。
- `requestId` が同じリクエストは、約10分間、1回しか実行されない(送り直しの二重実行を防ぐ)。

### 作業
1. DynamoDBに、履歴のテーブルを作る
   - テーブル名: `auto-diary-points-ledger`
   - パーティションキー: `accountId`(文字列)、ソートキー: `entryId`(文字列)
2. Lambdaの環境変数に `LEDGER_TABLE_NAME` = `auto-diary-points-ledger` を追加する
3. Lambdaの実行ロールのインラインポリシーを、2つのテーブルに合わせて直す
   - accountsテーブル: `dynamodb:UpdateItem`、`dynamodb:GetItem`
   - ledgerテーブル: `dynamodb:PutItem`
4. Lambdaのコードを `server/points_api/lambda_function.py` の内容に置き換えて、Deploy
5. API Gatewayに、ルート `POST /exchange` を追加し、統合(Lambda)とオーソライザー(`cognito`)を付ける
6. ページ(`index.html`、`app.js`)を、ローカルで確認してから、S3へ上げてCloudFrontのキャッシュを削除する

### 確認
- ポイントを持っているアカウント(ゲームで貯めたもの)で「トークンに交換」を押すと、ポイントが減り、トークンが増える。
- 最低ポイントはない(1ポイントから交換できる)。0以下や、小数を入れると、「ポイントは、1以上の整数で入力してください」と出る。
- ポイントより多く入れると、「ポイントが足りません」と出る。
- ledgerテーブルに、`exchange` の履歴が1行増える。

### Lambdaの単体テスト(AWSにつながない)
```
python3 -m unittest server/points_api/test_lambda_function.py
```

---

## 手順5: アプリとの紐づけ

### 流れ
1. アプリが `POST /pairing/start` を呼ぶ → サーバーが **6桁のコード** と **合言葉(claimSecret)** を返す(コードは10分で失効)。
2. アプリの画面にコードを表示する。合言葉は、アプリの中だけに持つ(画面には出さない)。
3. ユーザーがWebにログインして、コードを入力する → `POST /pairing/lookup` で端末の名前を確認し、
   確認ダイアログで本人に確かめてから、`POST /pairing/confirm` で端末とアカウントを結ぶ。
   このとき、**端末の行を、先に作る**(トークンはまだ入れない。「受け取り前」の印 `pendingUntil` を付ける。
   期限は、紐づけコード自身の期限と同じ)。
   コードの確定と、端末の行の作成は、1回のトランザクションで行う。
   → アプリが背面で止まっていても、Webの端末一覧には、すぐ出る(「ゲームに戻ると、紐づけが完了します」と表示する)。
4. アプリは、`POST /pairing/claim`(コードと合言葉)を、数秒おきに呼ぶ。
   確定済みになると、先に作った端末の行にトークンのハッシュを入れて(`pendingUntil` を消す)、
   **端末用のトークン**(`<端末ID>.<秘密の文字列>`)が1回だけ返る。
   受け取り前の端末は、トークンが使えない(`device_of_token` が、tokenHashのない行を断る)。
5. アプリはトークンを安全な場所(Keychain/Keystore)に保存する。手順6で、`/ai/chat` に付ける。

### セキュリティ上の約束
- サーバーに保存するのは、合言葉と、端末の秘密の文字列の **ハッシュだけ**(漏れても元の値は分からない)。
- コードは使い切り。トークンを渡したら、コードの行は削除する。
- 「画面を見ただけの人」は、合言葉を知らないので、トークンを横取りできない。
- 想定される攻撃: 「このコードをWebに入力して」と言われて、ログイン中の人が他人のアプリを紐づけてしまう。
  → Webは、確認ダイアログで端末の名前を見せ、「ご自身のアプリのコードだけ」と注意書きを出す。
- 端末は、アカウントごとに3台まで(`MAX_DEVICES`)。Webから解除できる。

### 作業
1. DynamoDBのテーブルを2つ作る(東京)
   - `auto-diary-points-pairing`: パーティションキー `code`(文字列)。
     作成後、「追加の設定」→「有効期限 (TTL)」を有効にして、属性名は `expiresAt`
     (期限切れの行を、DynamoDBが自動で削除する)。
   - `auto-diary-points-devices`: パーティションキー `deviceId`(文字列)。
     作成後、「インデックス」→「インデックスを作成」: パーティションキー `accountId`(文字列)、
     名前 `accountId-index`、射影は「すべて」。
     「追加の設定」→「有効期限 (TTL)」を有効にして、属性名は **`pendingUntil`**
     (受け取り前のまま期限が過ぎた端末の行を、DynamoDBが自動で削除する。
     トークンを受け取ると `pendingUntil` が消えるので、使用中の端末は消えない。
     削除は、期限から最大48時間ほど遅れることがあるが、期限が過ぎた行は、一覧にも数にも入れない)。
2. Lambdaの環境変数に追加
   - `PAIRING_TABLE_NAME` = `auto-diary-points-pairing`
   - `DEVICES_TABLE_NAME` = `auto-diary-points-devices`
3. 実行ロールのインラインポリシーに、次を追加する(ARNは自分のもの)
   - pairingテーブル: `dynamodb:PutItem`、`dynamodb:GetItem`、`dynamodb:UpdateItem`、`dynamodb:DeleteItem`
   - devicesテーブル: `dynamodb:PutItem`、`dynamodb:DeleteItem`、**`dynamodb:UpdateItem`**
     (`UpdateItem` は、アプリがトークンを受け取るとき、確定のときに作っておいた端末の行を更新するのに使う。
     足し忘れると、受け取りが500で失敗し、紐づけコードは消えているので、紐づけをやり直すことになる)
   - devicesテーブルのインデックス(`<devicesのARN>/index/accountId-index`): `dynamodb:Query`
4. Lambdaのコードを `server/points_api/lambda_function.py` の内容に置き換えて、Deploy
5. API Gatewayにルートを追加する
   - ログインが必要(オーソライザー `cognito` を付ける):
     `POST /pairing/lookup`、`POST /pairing/confirm`、`GET /devices`、`DELETE /devices/{deviceId}`
   - ログイン不要(**オーソライザーを付けない**): `POST /pairing/start`、`POST /pairing/claim`
   - 6つとも、統合はLambda(`auto-diary-points-api`)。
6. ログイン不要の2つに、呼び出し回数の制限をかける
   - コンソールには、ルートごとのスロットリングの設定が見当たらなかったため、**公開前の宿題**とする
     (手順の最後の「本番に向けた総点検」で、AWS CLIの `update-stage --route-settings` などで設定する)。
   - 目安は、`POST /pairing/start` と `POST /pairing/claim` を、毎秒5回・バースト10回くらい。
7. ページ(`index.html`、`app.js`)をS3へ上げて、CloudFrontのキャッシュを削除する

### 確認(アプリの実装前は、`curl` で試せる)
```
# アプリの代わり: コードを発行する(ログイン不要)
curl -s -X POST https://<API>/pairing/start -H 'Content-Type: application/json' -d '{"label":"テスト端末"}'
```
返ってきた `code` を、Webの「アプリを紐づける」に入力する → 端末が一覧に出る。
その後、`code` と `claimSecret` で、次を呼ぶと、`deviceToken` が返る。
```
curl -s -X POST https://<API>/pairing/claim -H 'Content-Type: application/json' -d '{"code":"<code>","claimSecret":"<claimSecret>"}'
```
- 2回目の `claim` は、404になる(トークンは1回しか渡さない)。
- Webの「解除」で、一覧から消える。

---

## 手順6: AIの使用量とトークンの消費

### 決めたこと
- 使用量は、**アカウントの有無に関わらず**、全員が減る。アプリには「残り○%」を表示する。
- 毎月の枠(環境変数 `MONTHLY_LIMIT_FREE_TOKENS`・`MONTHLY_LIMIT_PAID_TOKENS`。無料10,000・有料500,000。有料は仮の値)を使い切ると、
  紐づけ済みのアカウントのトークン残高から減る。**アカウントは、使える量を増やすだけ**。
- 使うAIは、プランだけで決まる(無料=Gemini、有料=GPT)。トークン残高があっても変わらない。
  アプリ内課金は一時やめたため、`PAID_ENABLED` が `true` でない間は、全員が無料(Gemini)として扱われる。
- 減らす量は、AIが返した **実際の使用量**(Geminiは `totalTokenCount`、OpenAIは `usage.total_tokens`)。
- 端末の識別は `X-Client-Id`、アカウントとの紐づけは `X-Device-Token`(正しくなければ401)。

### 作業(AWS)
1. DynamoDBに、使用量のテーブルを作る(東京)
   - テーブル名: `auto-diary-ai-usage`、パーティションキー: `usageKey`(文字列)
   - 作成後、「追加設定」→ TTL を有効にして、属性名は `expiresAt`
2. AIのLambdaの環境変数に追加(名前が違うときだけ。省略すると、下の値になる)
   - `USAGE_TABLE_NAME` = `auto-diary-ai-usage`
   - `ACCOUNTS_TABLE_NAME` = `auto-diary-points-accounts`
   - `DEVICES_TABLE_NAME` = `auto-diary-points-devices`
3. AIのLambdaの実行ロールに、権限を追加
   - usage: `dynamodb:GetItem`、`dynamodb:UpdateItem`
   - accounts: `dynamodb:GetItem`、`dynamodb:UpdateItem`
   - devices: `dynamodb:GetItem`
4. AIのLambdaのコードを `server/ai_chat/ai_chat_lambda.py` の内容に置き換えて、Deploy
5. `/ai/chat` を公開しているAPI Gatewayに、`GET /plan/usage`(AIのLambdaを統合)を追加する
   (オーソライザーは付けない)。`/ai/chat` のAPIは **REST API** のため、リソース `/plan` →
   `/usage` を作り、GETメソッド(Lambdaプロキシ統合)を作って、**APIをデプロイ**する。

### Lambdaの単体テスト(AWSにつながない)
```
python3 -m unittest server/ai_chat/test_ai_chat_lambda.py
```

---

## 手順7: ゲームアプリからのポイント(アプリごとの紐づけ)

### 決めたこと
- ポイントが貯まるのは、4つのゲームだけ(auto_diary では貯めない)。
- 紐づけは「アカウント × アプリ × 端末」。**同じアプリは、アカウントごとに3台まで**(アプリごとに数える)。
- ゲームごとに、秘密のキーを持つ。アプリIDはキーから決まる(名乗りでは決まらない)。
- ゲームは、成果の種類だけを送る。ポイントの量は、サーバーが決める。
- 上限: 成果ごとの回数(1日1回など)と、アカウントの1日の合計(通常届かない値)。
- 使い方の詳細は `docs/game_points_api.md`。

### 作業(AWS)
1. DynamoDBに、回数の記録のテーブルを作る(東京)
   - テーブル名: `auto-diary-points-grants`、パーティションキー: `counterKey`(文字列)
   - 作成後、「追加設定」→ TTL を有効にして、属性名は `expiresAt`
2. ポイントのLambdaの環境変数を追加
   - `GRANTS_TABLE_NAME` = `auto-diary-points-grants`
   - `APP_KEY_HASHES` = ゲームごとのキーのハッシュ(JSON)。作り方は下
3. ポイントのLambdaの実行ロールのポリシーに追加
   - grantsテーブル: `dynamodb:PutItem`、`dynamodb:UpdateItem`
   - devicesテーブル: `dynamodb:GetItem`(今までのPutItem、DeleteItemに加えて)
   - (accountsは `UpdateItem`、ledgerは `PutItem` と `TransactWriteItems` が使える状態。すでにあり)
4. Lambdaのコードを `server/points_api/lambda_function.py` の内容に置き換えて、Deploy
5. API Gateway(ポイントのAPI)に、ルート `POST /events` を追加する。
   統合はポイントのLambda、**オーソライザーは付けない**。
6. ページ(`index.html`、`app.js`)をS3へ上げて、CloudFrontのキャッシュを削除する

### キーの作り方
```
python3 tools/make_app_key.py kamoooneshot
```
- 「キー」はゲームに入れる(他人に見せない)。「ハッシュ」だけを、`APP_KEY_HASHES` に入れる。
- `APP_KEY_HASHES` は、次の形のJSONで、まとめて1つの環境変数にする。
```
{"kamoooneshot": "<ハッシュ>", "escape_2": "<ハッシュ>", "escape_3": "<ハッシュ>", "escape_4": "<ハッシュ>"}
```
- キーを入れていないゲームは、紐づけも成果の通知もできない(あとから足せる)。

### 確認(curlで試せる)
ゲームのキーを `KEY` として、次の順に試す。
1. `POST /pairing/start`(ヘッダー `X-App-Key`、本文 `{"appId":"kamoooneshot","label":"curl"}`)→ コード
2. Webでコードを入力して、確認画面にゲーム名が出ることを確認 → 紐づける
3. `POST /pairing/claim` → `deviceToken`
4. `POST /events`(ヘッダー `X-App-Key`・`X-Device-Token`、本文 `{"eventId":"test-0001","type":"stage_clear"}`)
   → `granted: 100`。同じ本文をもう一度送ると `duplicate`。別の `eventId` で送ると `event_limit`。
5. Webの画面で、ポイントが増えている。

### Lambdaの単体テスト(AWSにつながない)
```
python3 -m unittest server/points_api/test_lambda_function.py
```

---

## 手順8: ポイントの履歴

Webのポイント画面に、「ポイントの履歴」を出す。データは、手順4・7から、ledgerテーブルに記録済み。

### 決めたこと
- 新しい順に、1ページに10件ずつ表示し、「前へ」「次へ」とページ番号で移る(サーバーは50件ずつ返す。ページが覚えておき、足りなくなったら続きを読む)。
- 出す種類: ゲームで獲得(`game_grant`)、トークンへの交換(`exchange`)。
  (以前は、動作確認用の追加(`dev_grant`)もあった。その機能はなくなったが、残った履歴は、「テスト用のポイント追加」と表示する)
- 表示名はサーバーが決める: ゲームの獲得は「ゲーム名: 成果の名前」(例: `KamoooneShot: ステージクリア`)。
  成果の名前は、`EVENT_RULES` の `label`(Webの表示用。ゲームには関係しない)。成果を足すときは、`label` も付ける。
- 絞り込み(ゲームごと・期間)は作らない。日時は日本時間で表示する。

### API: `GET /history`(ログインが必要)
- クエリ `next`(省略可): 前回の応答の `next`。それより古い履歴を返す。
- 応答(200):

```json
{
  "entries": [
    {"id": "<entryId>", "type": "game_grant", "label": "KamoooneShot: ステージクリア",
     "points": 50, "tokens": 0, "createdAt": 1792422783}
  ],
  "next": "<entryId>"
}
```

- `points` と `tokens` は増減(交換は、ポイントが負・トークンが正)。`next` は、続きがあるときだけ付く。
- 400 `invalid_cursor`: `next` の形が正しくない。

### 作業(AWS)
1. Lambdaの実行ロールのインラインポリシーに、ledgerテーブル(`auto-diary-points-ledger`)への
   **`dynamodb:Query`** を足す(今は `PutItem` などだけ)。
2. Lambdaのコードを `server/points_api/lambda_function.py` の内容に置き換えて、Deploy。
   (環境変数は、変更なし)
3. API Gateway(HTTP API)に、ルート `GET /history` を足す。統合は同じLambda、オーソライザーは `cognito`
   (`GET /me` と同じ)。CORSは変更なし(`GET` は許可済み)。
4. Webのファイル(`index.html`、`app.js`)を、S3に上げ直して、CloudFrontのキャッシュを削除する。

### 確認
- ログインすると、残高の下に「ポイントの履歴」が出る。
- 「トークンに交換」を押すと、履歴の先頭に「トークンに交換(-ポイント・+トークン)」が増える。
- 50件を超えると、「もっと見る」が出て、続きが読み込める。
- ゲームからポイントが付くと(手順7の確認)、「ゲーム名: ステージクリア(+50ポイント)」が出る。

### Lambdaの単体テスト(AWSにつながない)
```
python3 -m unittest server/points_api/test_lambda_function.py
```

---

## 手順9: アカウントの削除

Webのページの一番下の「アカウントの削除」から、アカウントとデータを削除できる(アプリの画面には、削除専用のリンクは置いていない。「ポイント・トークン」画面の「Webを開く」から、そのページに移れる。ストアには、プライバシーポリシーと、Play Consoleの「データ セーフティ」の削除ページのアドレスで案内する)。

### 流れ
1. 「アカウントを削除する」を押す → 削除されるデータの説明と、メールアドレスの入力(ログイン中のものと一致したときだけ、次へ進める)。
2. 「パスワードを入力して続ける」を押す → Cognitoのログイン画面で、パスワードを入れてログインし直す(`prompt=login`)。
3. 戻ってきたら、最後の確認。「削除する」を押すと、`DELETE /me` を呼ぶ。
4. サーバーは、トークンの `auth_time`(ログインした時刻)が、**直近5分以内**のときだけ、削除する。古いときは `403 recent_login_required`(画面から直接APIを呼んでも消せない)。

パスワードは、自分たちのページやサーバーでは受け取らない(Cognitoの画面で入力する)。

### 削除されるもの
残高(accounts)、ポイントの履歴(ledger)、紐づけた端末(devices)、そのアカウントの紐づけコード(pairing)、Cognitoのアカウント。
成果の二重付与を防ぐ記録(grants)は、アカウントのIDだけが入っていて、保存期間(最長30日)で自動で消える。
お問い合わせは、アカウントとは別(端末の匿名のID)で管理しているので、削除の対象に入れていない。

### AWSでやること(コードを上げる前に)
1. **API Gateway**: ルート `DELETE /me` を追加する。統合は同じLambda、オーソライザーは `cognito`(`GET /me` と同じ)。CORSの許可メソッドに `DELETE` が入っていることを確認する(`DELETE /devices/{deviceId}` で、すでに入っているはず)。
2. **Lambda の環境変数**: `USER_POOL_ID` に、Cognitoのユーザープールの ID(`ap-northeast-1_…`)を入れる。入っていないと、削除は 500 になり、データも消えない。
3. **Lambda の権限(IAMのポリシー)**: 実行ロールに、次を足す。
   - `cognito-idp:AdminDeleteUser`(リソース: そのユーザープールのARN)
   - DynamoDBは、`BatchWriteItem`、`Query`、`Scan`(pairingテーブル)を、4つのテーブル(accounts、ledger、devices、pairing)に許可する。`devices` は、インデックス `accountId-index` の `Query` も必要。
4. `lambda_function.py` を上げる(`python3 -m unittest server/points_api/test_lambda_function.py` で確認できる)。
5. Webの `index.html` と `app.js` を、S3に上げて、CloudFrontの無効化をする。

### 確認
- 動作確認用のアカウントで、削除を最後まで試す。削除後に、同じメールアドレスでログインできず(新規作成になる)、DynamoDBの4つのテーブルに、そのアカウントの行が残っていないこと。
- 削除の確認画面で、時間を置いて(5分以上)「削除する」を押すと、「パスワードの確認ができませんでした…」と出て、削除されないこと。

---

## ゲームの紹介ページ(games.html)

ポイントのWebサイトの中に、ログインなしで見られる、ゲームの紹介ページがある(`server/points_web/games.html`)。
ポイントのページやアプリとは、リンクでつなげていない(完全に別のページ)。アドレスを直接知っている人が開く
(ゲームやストアの説明からリンクを張る)。

### ゲームを足すとき
`server/points_web/games_data.js` の `window.GAMES` に、1つ足すだけ(ページは自動で伸びる)。

| 項目 | 内容 |
|---|---|
| `id` | ゲームのID(サーバーのアプリ一覧 `APPS` と同じ名前) |
| `name` | ゲームの名前 |
| `summary` | 紹介の文(1〜2文) |
| `points` | ポイントの貯まり方(例: ステージをクリアすると、50ポイントが貯まります。) |
| `icon` | アイコンの画像のファイル名(同じフォルダに置く)。空なら、頭文字の丸 |
| `storeUrl` | Google Play のページのアドレス。空なら、ボタンを出さない(未公開のとき) |

### Webに上げるファイル
`games.html`、`games_data.js`、`games_page.js`、アイコンの画像(あれば)。ポイントのページ(`index.html`)とは、つながっていない。上げたあと、CloudFrontの無効化をする。

---

## 手順11: ゲームのポイントが貯まるケースの表(`GET /rules`)

Webのゲーム紹介ページ(`games.html`)に、「ポイントが貯まるケースを見る」の表を出す。
表の中身は、サーバーのルール(`EVENT_RULES`・`APP_EVENT_RULES`)から作る(数字を2か所に書かない)。

### 作業
1. Lambda(`auto-diary-points-api`)のコードを `server/points_api/lambda_function.py` の内容に置き換えて、Deploy。
2. API Gateway(ポイントのAPI)に、ルート **`GET /rules`** を追加する。
   統合はポイントのLambda、**オーソライザーは付けない**(ログイン不要)。CORSは変更なし。
3. Webのファイル(`games.html`、`games_page.js`、`games_data.js`、`escape_2.png`)を、S3へ上げて、CloudFrontのキャッシュを削除する。

### 確認
- `curl -s https://<API>/rules` で、ゲームごとの一覧(JSON)が返る。
- ゲーム紹介ページの、ゲームのカードに、「ポイントが貯まるケースを見る」が出て、開くと表が出る。
- ポイントを変えて Lambda を Deploy すると、数分後に、表の数字も変わる。

---

## 手順12: プライバシーポリシーのWebページ(ストアの申請に使う)

ストアの申請(Google Play のプライバシーポリシーの欄、データ セーフティの削除の案内)には、
**誰でも開ける、公開されたWebページのアドレス**が要る。アプリの中の画面だけでは、申請できない。

- 文面は、アプリの中で見せているものと同じ `assets/privacy_policy.md`(1か所だけを直す)。
- Webページ `server/points_web/privacy.html` は、その文面から、`python3 tools/make_privacy_html.py` で作る。
  文面を直したら、このスクリプトを動かして、できた `privacy.html` をS3へ上げる。
  (`--check` を付けると、`privacy.html` が最新の文面から作ったものか、確かめられる)
- アプリの設定画面に、「プライバシーポリシー」の入口がある。
  ポイントのページ(`index.html`)と、ゲーム紹介(`games.html`)の下にも、リンクがある。
- 利用規約は、作らないと決めた(2026-11-24。下書きは `docs/terms_of_use_draft.md`)。

### 作業
1. `privacy.html`(と、すでに上げていなければ `icon.png`)を、S3へ上げて、CloudFrontのキャッシュを削除する。
   リンクを足した `index.html`・`games.html` も、一緒に上げる。
2. 次のアドレスで、ページが開くことを確かめる(ログインなしで開けること)。
   - プライバシーポリシー: `https://<CloudFrontのドメイン>/privacy.html`
   - データの削除の案内: `https://<CloudFrontのドメイン>/privacy.html#delete`(「8. 情報の削除について」から、削除できるページへのリンクがある)
3. Google Play Console に、次を入れる。
   - 「アプリのコンテンツ」→「プライバシーポリシー」: 上のプライバシーポリシーのアドレス
   - 「データ セーフティ」→「データの削除」: アカウント削除のアドレス(上の `#delete` のアドレス)

