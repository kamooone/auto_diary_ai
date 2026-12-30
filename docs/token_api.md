# アプリごとのトークンの窓口(auto_diary 以外のアプリ向け)

ポイントは、全アプリ共通。**トークンは、アプリごとの別の残高**(共有しない。2026-12-29の決定)。
auto_diary のAI(`ai_chat_lambda.py`)は、これまでどおり accounts の `tokens` を読み書きする。
AIスケジュール(`schedule_app`)など、ほかのアプリは、このページの窓口を **HTTP** で呼ぶ
(accounts の表を、直接読み書きしない。表を触るのは、ポイントのAPIだけ)。

## 仕組み

- accounts の行: `tokens`(auto_diary) / `tokens_schedule_app`(AIスケジュール) … アプリごとの項目。
- どのアプリの残高かは、**リクエストの本文ではなく、端末用トークン(`X-Device-Token`)の `appId`** で決まる。
  別のアプリの端末用トークンでは、そのアプリの残高は見えない・減らせない。
- ゲーム(`isGame: True`)の端末は、使えない(403 `app_not_supported`)。
- アプリのキー(`X-App-Key`)は、要らない(auto_diary と同じ。端末用トークンだけで認証する)。

## 1. 残高を見る

`GET /tokens/balance`(ヘッダー `X-Device-Token`)

- 200 `{"appId": "schedule_app", "tokenBalance": 12000}`
- 401 `invalid_device_token`: 紐づけが解除された、または、トークンが正しくない(保存したトークンを捨てて、未紐づけに戻す)
- 403 `app_not_supported`

## 2. 使った分を減らす

`POST /tokens/consume`(ヘッダー `X-Device-Token`)

- 本文: `{"tokens": 1850, "requestId": "..."}`
  - `tokens`: 1以上の整数。
  - `requestId`: 8〜64文字の英数字と `-` `_`(UUIDでよい)。**通信に失敗したときは、同じ `requestId` で送り直す**(二重に減らない)。
- 200 `{"consumed": 1850, "tokenBalance": 10150}`
  - **残高が足りないときは、エラーにせず、0まで減らして、実際に減らした量を `consumed` で返す**(マイナスにはならない)。
    AIの使用量は、返事ができたあとに分かるため。
  - 同じ `requestId` を送り直したときは、最初に減らした量(`consumed`)と、いまの残高を返す。
- 400 `invalid_tokens` / `invalid_request_id`
- 401 `invalid_device_token` / 403 `app_not_supported`
- 409 `try_again`: 同時に別の処理が残高を変え続けた。少し待って、同じ `requestId` で送り直す。

減らした記録(二重に減らさないための印)は、grants の表に30日残る(`use#<アカウント>#<アプリ>#<requestId>`)。
ポイントの履歴(ledger)には、残さない(AIを使うたびに履歴が埋まるため)。

## ポイント → トークンの交換(ポイントのページ)

`POST /exchange` の本文に、`appId`(省略したら `auto_diary`)を足した。

- 交換できるアプリは、環境変数 **`EXCHANGEABLE_APPS`**(カンマ区切り)で決める。
  **何も設定しなければ `auto_diary` だけ**。設定にないアプリは、400 `invalid_app`。
- **AIスケジュールを公開したら**、`EXCHANGEABLE_APPS` を `auto_diary,schedule_app` にして Deploy する(コードの直しは要らない)。
  公開前は入れない(使えないトークンに交換されるのを防ぐ)。
  交換できるアプリが2つ以上になると、ポイントのページに「どのアプリのトークンにするか」の欄が出る。
- **紐づけが済んでいるアプリのトークンにだけ、交換できる**(auto_diary も同じ)。済んでいなければ、400 `app_not_linked`(ポイントは減らない)。
  数えるのは、アプリがトークンを受け取った端末(`tokenHash` があり、`pendingUntil` がない)。`appId` のない古い行は、auto_diary とする。
  紐づけを解除すると、交換できなくなるが、交換済みのトークンは残る。
- 比率は、コードの `TOKENS_PER_POINT_BY_APP`(例: `{"schedule_app": 1}`)で、アプリごとに決める。書いていないアプリは、`TOKENS_PER_POINT`(1)。
  **AIスケジュールの比率は、まだ決まっていない**(今は 1 ポイント = 1 トークン)。
- `GET /me` と `POST /exchange` の応答に、`apps`(交換できるアプリごとの `appId`・`name`・`tokens`・`tokensPerPoint`・`linked`)が付く。
  ページは、`linked` が `false` のアプリを選べなくする(`linked` がなければ、紐づけ済みとして扱う)。
- 履歴(ledger)の交換の行には、auto_diary 以外のとき `appId` が付き、表示名は「トークンに交換(AIスケジュール)」になる。

## auto_diary のAIの確認(`ai_chat_lambda.py`)

端末用トークンの `appId` が `auto_diary` 以外(ゲーム、AIスケジュールなど)のときは、401 `invalid_device_token` にする
(別のアプリの端末用トークンで、auto_diary のトークンを減らさせない)。
**`appId` のない古い端末の行は、auto_diary として扱う**(いまの利用者が、使えなくならない)。

## AWSでやること(ユーザー)

1. **Lambda `auto-diary-points-api`**: コード(`server/points_api/lambda_function.py`)を置き換えて Deploy。
   - 環境変数は、**今は変えない**(`EXCHANGEABLE_APPS` なし = auto_diary だけ)。
   - IAM: **grants の表に `dynamodb:GetItem` を足す**(今は `PutItem`・`UpdateItem` だけ。同じ `requestId` の送り直しで、最初に減らした量を読むのに使う)。
     accounts の `UpdateItem`・`GetItem`、devices の `GetItem` は、すでにある。
   - 減らした記録(`use#<アカウントID>#…`)は、grants の表に最大30日残る(アカウントを削除しても、期限で消える。成果の二重付与の記録と同じ扱い)。
2. **API Gateway(HTTP API)**: ルートを2つ足す。統合は同じLambda。**オーソライザーは付けない**(`GET /device/status` と同じ)。
   - `GET /tokens/balance`
   - `POST /tokens/consume`
   - CORS: アプリから呼ぶので、ブラウザ用の設定は要らない。
   - **呼び出し回数の制限(スロットリング)**: ステージ(`$default`)の既定値、または、この2つのルートに、低めの値を設定する(例: 1秒に数回)。
3. **Lambda `ai_chat`**: コード(`server/ai_chat/ai_chat_lambda.py`)を置き換えて Deploy(`appId` の確認)。
   - 先に、devices の表を見て、**紐づけ済みの行に `appId` が入っていない古い行があってもよい**ことを確認(入っていなければ auto_diary として動く。直す必要はない)。
4. ポイントのページ(`server/points_web/index.html`、`app.js`)を S3 に上げて、CloudFront の無効化。
   - `EXCHANGEABLE_APPS` を設定するまで、ページの見た目は変わらない。

## テスト

```
python3 -m unittest server/points_api/test_lambda_function.py
python3 -m unittest server/ai_chat/test_ai_chat_lambda.py
```
