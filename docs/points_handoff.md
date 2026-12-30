# ポイント関連の引き継ぎ(auto_diary → AIスケジュールのClaude Code)

2026-12-31。今後、ポイント関連(ポイントAPI・ポイントのページ・関連docs)は、AIスケジュールを担当するClaude Codeが編集し、AWSにも反映する。
コードは、これまでどおり、このリポジトリ(auto_diary)の中に置く。

## 分担

| 対象 | コードを編集する人 | AWSへ反映する人 |
|---|---|---|
| `server/points_api/`、`server/points_web/`、`docs/game_points_api.md`・`docs/token_api.md`・`docs/web_points_roadmap.md` | AIスケジュールのClaude | AIスケジュールのClaude |
| `server/ai_chat/`(日記のAI) | auto_diaryのClaude | AIスケジュールのClaude(残高の扱いを変えるときは、先にauto_diaryのClaudeへ知らせる) |
| `lib/`(auto_diaryのアプリ。ポイントの画面 `lib/features/points/` を含む) | auto_diaryのClaude | (ストアへの提出は、ユーザー) |

ユーザーが決める・変えるもの: 交換比率、公開の時期、環境変数(`EXCHANGEABLE_APPS` など)、IAM、残高のデータ(DynamoDBの中身は直接触らない。表を増やすときは相談)。

**1つのファイルを直すのは、1人だけ。** ポイント関連のファイルは、auto_diaryのClaudeは、もう触らない。

## 1. いまAWSで動いているコード

- ポイントAPI(`server/points_api/lambda_function.py`)、AIのLambda(`server/ai_chat/ai_chat_lambda.py`)、ポイントのページの `index.html`・`app.js` は、
  **コミット `6a59cde` の内容**と同じ(2026-12-30〜31に反映)。
  - AIのLambdaの月の上限は、**環境変数**(`MONTHLY_LIMIT_FREE_TOKENS`、`MONTHLY_LIMIT_PAID_TOKENS`)で決める(コードに数字は書かない)。
    **環境変数が先に設定されていないと、新しいコードは、起動のときにエラーで止まる。** 順番は、
    ①ユーザーが `ai-chat` に環境変数を足す(値は、今動いているコードの `MONTHLY_LIMIT_TOKENS` の2つの数字)→ ②コードをDeploy。
    ※この変更は、コミットのあと、まだAWSには反映していない(いまAWSで動いているのは、数字を直接書いた版)。
- ポイントのページの `privacy.html`・`privacy_en.html` は、**まだ反映していない**(コミット `1301534` で、年齢の記述を直した)。
  アプリの新しい版が、ストアに出るのに合わせて、ユーザーが反映する。
- 未コミットの変更: なし(この文書のコミットのあと)。

## 2. テストと、反映の手順

テスト(AWSにつながない):
```
python3 -m unittest server/points_api/test_lambda_function.py
python3 -m unittest server/ai_chat/test_ai_chat_lambda.py
python3 -m unittest server/ai_chat/test_diary_prompts.py server/ai_chat/test_inquiry.py
```

反映する前に、必ず、**いまのコードを、バックアップ**する(リポジトリのコミットが、そのまま戻し先になる。AIのLambdaは、本番の数字を控える)。

| 反映先 | 上げるファイル | 備考 |
|---|---|---|
| ポイントAPIのLambda `auto-diary-points-api` | `server/points_api/lambda_function.py`(1ファイル) | ハンドラ `lambda_function.lambda_handler` |
| AIのLambda `ai-chat` | `server/ai_chat/` の中の **`ai_chat_lambda.py`、`inquiry.py`、`diary_prompts*.py`(全部)** | **AWSでは、`ai_chat_lambda.py` の中身が、`lambda_function.py` という名前で入っている**(ハンドラ `lambda_function.lambda_handler`)。上げるときは、名前を `lambda_function.py` にする。`inquiry.py` と `diary_prompts*.py` は、同じ場所に、そのままの名前で置く(ないと、問い合わせや日記の書き方が動かない) |
| ポイントのページ(S3 + CloudFront) | `server/points_web/` の `index.html`、`app.js`、`i18n.js`、`config.js`、`games*.js`、`games.html`、`privacy*.html` など。変更したファイルだけ | 反映後、CloudFrontの無効化(`/*`) |

- プライバシーポリシーのHTMLは、`assets/privacy_policy.md`(日本語)と `docs/privacy_policy_en.md` から、`python3 tools/make_privacy_html.py` で作る(`--check` で、最新かを確認できる)。直接編集しない。
- 反映の確認:
  - ポイントAPI: ポイントのページにログインして、残高が出る。`GET /tokens/balance` が、トークンなしで 401 `invalid_device_token`。
  - AIのLambda: 紐づけ済みの端末で、auto_diaryのAIを1回使う。

## 3. 環境変数の名前と役割(値は書かない)

ポイントAPI:
- `TABLE_NAME`(accounts)、`LEDGER_TABLE_NAME`、`PAIRING_TABLE_NAME`、`DEVICES_TABLE_NAME`、`GRANTS_TABLE_NAME`(省略時 `auto-diary-points-grants`)
- `USER_POOL_ID`: アカウント削除で、Cognitoのユーザーを消すのに使う
- `APP_KEY_HASHES`: ゲームごとのアプリのキーの**ハッシュ**(JSON)。キーそのものは、どこにも書かない
- `EXCHANGEABLE_APPS`: トークンに交換できるアプリ(カンマ区切り)。未設定なら `auto_diary` だけ

AIのLambda:
- `MONTHLY_LIMIT_FREE_TOKENS`、`MONTHLY_LIMIT_PAID_TOKENS`: 月の無料枠のトークン数(正の整数。無い・不正なら、起動でエラー)
- `USAGE_TABLE_NAME`(月の使用量)、`ACCOUNTS_TABLE_NAME`、`DEVICES_TABLE_NAME`、`INQUIRY_TABLE_NAME`、`INQUIRY_MAX_PER_DAY`
- `OPENAI_MODEL`(モデル名。環境変数が、コードの既定より優先)、`GPT_ENABLED`、`PAID_ENABLED`
- `MODERATION_ENABLED`、`MODERATION_SCORE_THRESHOLD`
- APIキーは、環境変数ではなく、Secrets Manager(OpenAI)と Parameter Store(Gemini)にある。**値は読まない**。

## 4. ゲーム4本と、変えてはいけないAPIの決まり

`appId`: `kamoooneshot`、`escape_2`(脱出させるなゲーム)、`escape_3`(タックルの達人)、`escape_4`(脱出ゲーム4。準備中)。
ゲームではないもの: `auto_diary`、`schedule_app`。

変えてはいけない(公開済みのゲームが、動かなくなる):
- `docs/game_points_api.md` の、ゲームが呼ぶAPI(`/pairing/start`・`/pairing/claim`・`/device/status`・`/device/unlink`・`/events`)の、パス・本文・応答・エラーの形。
- 成果の名前(`APP_EVENT_RULES` のキー)。**変えない。新しい名前を足す。** 足すときは、サーバーが先。
- 端末用トークンの形(`<端末ID>.<秘密>`)と、ヘッダー名(`X-App-Key`、`X-Device-Token`)。
- `APPS` の `appId`。
- 古い端末の行(`appId` なし)は、`auto_diary` として扱う。

ゲームを足す手順: `docs/game_points_api.md` と、`docs/web_points_roadmap.md` の「手順7」を参照。
`APPS` に足す → `tools/make_app_key.py` でキーを作る(**キーは、チャットに出さない・コミットしない**。ハッシュだけを、ユーザーが `APP_KEY_HASHES` に入れる)→ 成果のルール(`APP_EVENT_RULES`)を足す → `docs/game_points_api.md` の表を直す(食い違うと、テストが失敗する)→ `server/points_web/games_data.js`(ゲームの紹介)を足す。

## 5. `POST /dev/grant`

動作確認用に、ポイントを足す窓口だった。**コードからは、もう消してある**(呼ぶと、Lambdaが 404 `not_found` を返す。`DevGrantRemovedTest` で確認)。
API Gatewayに、ルートが残っていれば、**削除してよい**(誰も使っていない)。残っているかは、API Gatewayの画面で確認する。

## 6. `/tokens/balance`・`/tokens/consume` の回数制限

auto_diaryのClaudeからは、AWSを見られないため、**設定したかは、わからない**。ユーザーに、「ルートごとのスロットリングを設定したか」を確認する。
(ユーザーには、「公開直後は少し高めに。バースト20、レート10くらい」と案内してある。設定していなければ、ステージ全体の既定値が効いている。)

## 7. やりかけの作業と、わかっている問題

- AIスケジュールの公開後に、`EXCHANGEABLE_APPS` を `auto_diary,schedule_app` にする(ユーザー)。交換比率は、公開前に決める(`TOKENS_PER_POINT_BY_APP`)。
- ポイントAPIの `consume_tokens` の、**使った量の記録**(grants の `use#…`)は、アカウントを削除しても、最大30日残る(成果の二重付与の記録と同じ扱い)。
- 窓口の回数制限は、ルート全体の合計にかかる(呼び出し元ごとではない)。
- API Gatewayの、`/pairing/*` などの回数制限は、確認していない。
- 見直したい点(急がない): 再インストールで、AIの月の無料枠が戻る(端末のIDが変わるため)。CloudWatchの警報、AWS Budgets は、設定したか不明。
- テスト `test/features/memo/memo_test.dart` が、以前から1件失敗している(auto_diaryのアプリ側。ポイントとは無関係)。

## 8. 守ること(これまでどおり)

- 画面の文言に「Web」を出さない(「ポイントのページ」と言う)。
- ポイントは、ゲームでだけ貯まる。アプリの中では貯めない。**トークンは、アプリごとに別の残高**(共有しない)。
- 鍵・パスワード・アプリのキー・APIキーの値は、読まない・書かない・チャットに出さない。
- AWSへの書き込みは、**ユーザーに差分を見せて、OKをもらってから**行う。
