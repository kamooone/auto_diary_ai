import json
import boto3
import urllib.request
import urllib.error
import base64
import socket
import traceback
import os
import re
import hashlib
import hmac
import time
from datetime import datetime, timedelta, timezone

from botocore.config import Config
from botocore.exceptions import ClientError
from concurrent.futures import ThreadPoolExecutor
from concurrent.futures import TimeoutError as FuturesTimeoutError

# 日記まわりのプロンプト(同じフォルダのファイル。Lambdaには、このファイルと一緒に置くこと)
# 貼り忘れたときに、原因が分かる返事(500)にするため、読み込めないときは None にしておく
try:
    import diary_prompts
except ImportError:
    diary_prompts = None
    print("diary_prompts.py を読み込めません。Lambdaに、このファイルと同じ場所に置いてください")


# お問い合わせ(同じフォルダのファイル)。読み込めないときは、問い合わせの機能だけ500にする
try:
    import inquiry
except ImportError:
    inquiry = None
    print("inquiry.py を読み込めません。Lambdaに、このファイルと同じ場所に置いてください")


secrets_manager = boto3.client("secretsmanager")
ssm = boto3.client("ssm")
# 写真を並列に読む(S3_READ_WORKERS)ので、接続の数も、それ以上にしておく
S3_READ_WORKERS = 16
s3 = boto3.client("s3", config=Config(max_pool_connections=S3_READ_WORKERS * 2))
dynamodb = boto3.client("dynamodb")

OPENAI_SECRET_NAME = "auto-diary-ai/openai-api-key"
GEMINI_SECRET_NAME = "auto-diary/gemini-api-key"
# GeminiのAPIキーは、Parameter Store(SecureString)に置く。費用がかからないため
# (Secrets Managerは、1シークレットにつき月に約0.4ドルかかる)
GEMINI_PARAMETER_NAME = "/auto-diary/gemini-api-key"
BUCKET_NAME = "auto-diary-ai-images"

# APIキーの保存先
#   OPENAI_SECRET_NAME   : Secrets Manager。有料プランで使う(キー名 OPENAI_API_KEY)
#   GEMINI_PARAMETER_NAME: Parameter Store(SecureString)。無料プランで使う
#   GEMINI_SECRET_NAME   : 古い保存先のSecrets Manager。Parameter Storeから読めないときだけ使う
#                          (移行が済んで動作を確認したら、この分岐ごと消してよい)
# シークレットの値は、JSON({"GEMINI_API_KEY": "..."})でも、キーだけの文字列でもよい
# GPTのモデル。環境変数 OPENAI_MODEL で切り替えられる(なければ gpt-6-luna)
# gpt-5-miniは、2026-12-11に提供が終わった(model_not_found の404になる)。
# 後継の gpt-6.1-terra($1/$5)は、gpt-5-miniの約3.2倍の費用になるため、
# 費用が約0.3倍の gpt-6-luna($0.10/$0.50、100万トークンあたり)にした(2026-12-15)
# 使えるモデルは、OpenAI側の設定と、提供状況による(古いモデルは、提供が終わると使えなくなる)
# アプリはモデルの名前を持たない(書き上がった日記には、ここで使ったモデルの名前が出る)ので、アプリの直しは要らない
OPENAI_MODEL = os.environ.get("OPENAI_MODEL", "gpt-6-luna")

# 考える量(reasoning.effort)。環境変数 OPENAI_REASONING_EFFORT で指定する
# なければ none(考えずに、速く、考える分のトークンを使わない)。空文字にすると、指定しない
# モデルによって指定できる値が違い、合わない値は400で断られる
# (gpt-6-luna・gpt-6.1-terraは none・low・medium など。minimalは使えない。gpt-5-miniはminimalだった)
OPENAI_REASONING_EFFORT = os.environ.get(
    "OPENAI_REASONING_EFFORT", "none"
).strip()

# 無料プランのモデル。リストの順に試し、使えないときは後ろのモデルに切り替える
# (モデル名は、提供が終わると使えなくなる。使えるモデルは、AI Studioで確認する)
# いまは、gemini-3.5-flash-lite(Gemini 3.5 Flash Lite)だけを使う。
# 速くて、消費するトークンが少ないため。
# 「gemini-flash-lite-latest」のような別名は、Googleが指す先を予告なく変えるため使わない
# (モデルが変わると、品質も、トークンの見積もりの係数も変わる)。
# 提供が終わったときは、ここと、アプリの AiModel(ai_model.dart)の表示を、一緒に直すこと
# 本番は、Gemini APIを従量課金(有料)にして使う。無料枠は、上限が小さく(1日500回・1分15回)、
# 利用者が増えると足りなくなる
# 予備にしていた2つは、役に立たなかったので外した
#   gemini-flash-latest: 混雑・時間切れが多く、60秒待っても返らないことがあった
#   gemini-3.8-flash   : 無料枠が1日20回で、使い切ると、成功することがなかった
# 件数の多い「日記を1つにする」で、待ち時間(下のGEMINI_TOTAL_BUDGET)をまるごと使うため、
# 予備のモデルは置かない。予備を足すときは、GEMINI_ATTEMPT_TIMEOUTも短くすること
GEMINI_MODELS = [
    "gemini-3.5-flash-lite",
]

# 次のモデルを試す、Geminiのステータス
#   404: そのモデルは使えない / 429: 混んでいる・無料枠の制限
#   500・503・504: Google側の一時的な障害
# (400・401・403は、キーやリクエストの問題で、モデルを変えても直らないため試さない)
GEMINI_RETRY_STATUSES = {404, 429, 500, 503, 504}

# 考える量(minimal・low・medium・high)。medium(2026-11-25にlowから変更)。
# 行動履歴や写真を照らし合わせて、場所や流れを組み立てるため、少なすぎないようにする。
# 考えた分もトークンに数えられる(履歴10件で、lowのとき約450。mediumでは増える見込み)。
# 3系のモデルの指定。合わないモデルが400を返したときは、指定なしでやり直す
GEMINI_THINKING_CONFIG = {"thinkingLevel": "medium"}

# 503・500(Google側の混雑や一時的な障害)のとき、同じモデルを試し直す回数と、間の秒数
# (503は数秒で返ってくる。時間切れは、待つ時間が長いので、試し直さない)
# 予備のモデルを外したので、ここで粘る。待ち時間(GEMINI_TOTAL_BUDGET)に収まる範囲でだけ行う
GEMINI_SAME_MODEL_RETRY_STATUSES = {500, 503}
GEMINI_SAME_MODEL_RETRIES = 3
GEMINI_RETRY_WAIT_SECONDS = 3

# API Gatewayの統合タイムアウト(120秒に引き上げ済み)に間に合わせるため、Geminiに使える時間(秒)
# (Geminiを呼ぶ前の処理と、回答を返す処理の分を引いてある)
# API Gatewayと、このLambdaのタイムアウトは、どちらも120秒にしておくこと
GEMINI_TOTAL_BUDGET = 114

# 1つのモデルを待つ最長の時間(秒)
# モデルが1つだけなので、全体の予算をまるごと使う。
# 予備のモデルを足すときは、遅いモデルで時間を使い切らないよう、これを全体より短くする
GEMINI_ATTEMPT_TIMEOUT = GEMINI_TOTAL_BUDGET

# GPTの返事を待つ最長の時間(秒)。API Gatewayの120秒に間に合わせる(Geminiと同じ考え方)
OPENAI_TOTAL_BUDGET = 110

# 次のモデルを試すには、残りの時間がこれ以上必要(秒)
MIN_REMAINING_SECONDS = 12

# Lambdaの残り時間から、回答を受け取ったあとの記録などの分として引く時間(秒)
# (トークンを引く前に、残りがこれ未満なら、引かずに時間切れとして返す)
RESERVED_SECONDS = 3

# AIを待つのを打ち切る時間。Lambdaの残りが、これだけになる前に、必ず打ち切る(秒)
# (打ち切ったあとの、写真の削除・トークンを引く・回答を返す、の分)
CUTOFF_RESERVE_SECONDS = 5

# Geminiが写真を読む細かさ(generationConfig.mediaResolution)。写真が多い日記ほど粗くする。
# 粗くすると、処理が速く、トークンも少なくなるが、細部(看板の小さな文字など)は落ちる。
# 写真1枚あたりのトークン(Gemini 3系): 標準(指定なし)1,120 / MEDIUM 560 / LOW 280
#   100枚以下: 指定なし(標準) / 101〜250枚: MEDIUM / 251枚以上: LOW
GEMINI_MEDIUM_RESOLUTION_FROM_PHOTOS = 101
GEMINI_LOW_RESOLUTION_FROM_PHOTOS = 251

# 受け付けるプラン。これ以外(未指定を含む)は、無料プランとして扱う
PAID = "paid"
FREE = "free"

# 有料プランを受け付けるか(環境変数 PAID_ENABLED が "true" のときだけ)
# アプリ内課金を始めるまでは、アプリが「有料」と申告しても、無料として扱う
PAID_ENABLED = os.environ.get("PAID_ENABLED", "false").lower() == "true"

# アプリで、ユーザーが選んだAIの種類(プランとは別)
MODEL_GPT = "gpt"
MODEL_GEMINI = "gemini"

# GPTを使えるようにするか(環境変数 GPT_ENABLED が "true" のときだけ)
# false のときに、アプリが GPT を選んで送ってきた場合は、Gemini で代わりに処理せず、断る
GPT_ENABLED = os.environ.get("GPT_ENABLED", "false").lower() == "true"

# AIに送る前の、違反の確認(OpenAIのModeration API。無料)
# 利用者が書いた文章を確認し、AIの提供元(OpenAI・Google)の利用ポリシーに違反しそうな内容(違法行為・暴力・
# テロ・サイバー攻撃などのやり方を求める発言など)は、AIに送らずに断る。AIの提供元に違反を送って、
# 開発者のキーが止まると、全員がAIを使えなくなるため。
# 環境変数 MODERATION_ENABLED が "false" のときは、確認しない(再デプロイなしで止められる)。
# 確認に失敗したとき・時間がかかったときは、通す(使えなくしない)。写真は、確認しない
MODERATION_ENABLED = os.environ.get("MODERATION_ENABLED", "true").lower() != "false"
MODERATION_URL = "https://api.openai.com/v1/moderations"
MODERATION_MODEL = "omni-moderation-latest"
# スコア(0〜1)のしきい値。環境変数 MODERATION_SCORE_THRESHOLD に数字を入れると、OpenAIの標準の判定に
# 加えて、断るカテゴリのスコアが、この数字以上のときも断る。ないとき・数字でないときは、標準の判定だけ。
# (ふだんは入れない。動作の確認や、誤って断る・見逃すときの調整に使う。再デプロイなしで変えられる)
def _score_threshold():
    try:
        return float(os.environ["MODERATION_SCORE_THRESHOLD"])
    except (KeyError, ValueError):
        return None


MODERATION_SCORE_THRESHOLD = _score_threshold()
# 1回の呼び出しを待つ秒数と、全部の確認にかける秒数(超えたら、そこまでで通す)
MODERATION_TIMEOUT = 3
MODERATION_TOTAL_SECONDS = 8
# 長い文章は、この文字数ずつに分けて、まとめて送る
MODERATION_CHUNK_CHARS = 4000
MODERATION_BATCH_SIZE = 32
# 断るカテゴリ(重大なものだけ)。暴力一般(violence)や、自傷の気持ち(self-harm)は、日記で自然なので、断らない
MODERATION_BLOCK_CATEGORIES = frozenset({
    "illicit",               # 違法行為のやり方・助言
    "illicit/violent",       # 暴力や武器を伴う違法行為のやり方
    "violence/graphic",      # 生々しい暴力
    "harassment/threatening",  # 脅迫を含む嫌がらせ
    "hate/threatening",      # 脅迫を含む憎悪
    "sexual/minors",         # 児童に関わる性的な内容
})

# 使用量と、アカウントのトークン残高を保存するテーブル
#   USAGE_TABLE_NAME    : 月ごとの使用量(キー usageKey = "<端末のID>#<年-月>")
#   ACCOUNTS_TABLE_NAME : ポイントAPIのアカウント(残高 tokens)
#   DEVICES_TABLE_NAME  : ポイントAPIの、紐づけ済みの端末
USAGE_TABLE_NAME = os.environ.get("USAGE_TABLE_NAME", "auto-diary-ai-usage")
ACCOUNTS_TABLE_NAME = os.environ.get(
    "ACCOUNTS_TABLE_NAME", "auto-diary-points-accounts"
)
DEVICES_TABLE_NAME = os.environ.get(
    "DEVICES_TABLE_NAME", "auto-diary-points-devices"
)

# 毎月使えるトークン数(プランごと)
# 上限は、Lambdaの環境変数で決める(コードには数字を書かない)。
#   MONTHLY_LIMIT_FREE_TOKENS : 無料プラン(リリース用の目安: 10_000)
#   MONTHLY_LIMIT_PAID_TOKENS : 有料プラン(今は使わない。仮の値でよいが、必ず入れる)
# どちらも、正の整数。無い・正の整数でないときは、起動のときにエラーで止まる
# (入れ忘れたまま動いてしまうのを防ぐ)。変えるときは、環境変数を直して、保存するだけでよい。
# (無料プランの10_000は、写真つきの日記を月に約6回、または短い月まとめを1回書ける量。
#  運用して、多い・少ないと思ったら、環境変数を直す。アプリの更新は要らない)
# アカウントのトークンは、この枠を使い切ったあとに減る(使える量が増えるだけ)
def read_monthly_limit(name):
    raw = os.environ.get(name)

    if raw is None or raw.strip() == "":
        raise RuntimeError(f"環境変数 {name} が設定されていません(正の整数を入れてください)")

    try:
        value = int(raw.strip().replace("_", ""))
    except ValueError:
        value = 0

    if value <= 0:
        raise RuntimeError(f"環境変数 {name} は、正の整数にしてください")

    return value


MONTHLY_LIMIT_TOKENS = {
    FREE: read_monthly_limit("MONTHLY_LIMIT_FREE_TOKENS"),
    PAID: read_monthly_limit("MONTHLY_LIMIT_PAID_TOKENS"),
}

# 月の区切りは、日本時間
JST = timezone(timedelta(hours=9))

# 端末を識別する匿名のID(アプリのインストールごとに1つ)
CLIENT_ID_PATTERN = re.compile(r"^[A-Za-z0-9_-]{8,64}$")

# 使用量の行は、月が替わって2か月たったら、DynamoDBが自動で削除する
USAGE_ROW_TTL_SECONDS = 62 * 24 * 60 * 60

# AIの提供元が返したエラーを、アプリには429で返さない
# (アプリは、429を「今月の使用量の上限に達した」として扱うため)
UPSTREAM_ERROR_STATUS = 502


class UpstreamError(Exception):
    def __init__(self, provider, status, details):
        super().__init__(f"{provider} API request failed")
        self.provider = provider
        self.status = status
        self.details = details


def openai_error_code(details):
    """OpenAIのエラー応答(JSONの文字列)から、error.code だけを取り出す(安全な形のときだけ)"""
    try:
        code = json.loads(details)["error"]["code"]
    except Exception:
        return None

    if isinstance(code, str) and re.fullmatch(r"[A-Za-z0-9_.-]{1,64}", code):
        return code

    return None


def moderation_failed_log(e):
    """違反の確認が失敗したときのログ。原因を調べられるよう、エラーの種類と(あれば)HTTPの状態を出す

    文章・キー・details(提供元の応答)は、出さない。
    """
    log = {"warning": "moderation_failed", "error": type(e).__name__}

    if isinstance(e, UpstreamError):
        log["status"] = e.status

        # 429(上限超え・残高なし・混雑)のときは、OpenAIの error.code だけを出す
        # (「insufficient_quota」「rate_limit_exceeded」など。メッセージ・キー・文章は出さない)
        code = openai_error_code(e.details) if e.status == 429 else None
        if code:
            log["code"] = code

    return json.dumps(log)


def get_parameter_value(name):
    response = ssm.get_parameter(Name=name, WithDecryption=True)
    return response["Parameter"]["Value"].strip()


def get_gemini_api_key():
    """GeminiのAPIキーを、Parameter Storeから読む。
    パラメータがない・権限がないなどで読めないときは、古い保存先(Secrets Manager)から読む"""
    try:
        value = get_parameter_value(GEMINI_PARAMETER_NAME)
    except ClientError as e:
        code = e.response.get("Error", {}).get("Code", "")
        print(f"Parameter Storeから読めませんでした({code})。Secrets Managerから読みます")
        return get_api_key(GEMINI_SECRET_NAME, "GEMINI_API_KEY")
    return parse_api_key(value, "GEMINI_API_KEY", GEMINI_PARAMETER_NAME)


def get_api_key(secret_name, key_name):
    response = secrets_manager.get_secret_value(SecretId=secret_name)
    return parse_api_key(response["SecretString"].strip(), key_name, secret_name)


def parse_api_key(value, key_name, secret_name):
    try:
        secret = json.loads(value)
    except ValueError:
        # JSONではなく、キーだけを保存している場合
        return value

    if not isinstance(secret, dict):
        return value

    if key_name in secret:
        return secret[key_name]

    # キー名が違っても、値が1つだけなら、それをAPIキーとして使う
    if len(secret) == 1:
        return next(iter(secret.values()))

    # 値(APIキー)は出さずに、キー名だけをエラーに含める
    raise KeyError(f"{key_name} not found in {secret_name} (keys: {list(secret)})")


def gemini_media_resolution(photo_count):
    """写真の枚数に応じた、Geminiの写真を読む細かさ(標準のときは None)"""
    if photo_count >= GEMINI_LOW_RESOLUTION_FROM_PHOTOS:
        return "MEDIA_RESOLUTION_LOW"

    if photo_count >= GEMINI_MEDIUM_RESOLUTION_FROM_PHOTOS:
        return "MEDIA_RESOLUTION_MEDIUM"

    return None


def run_with_deadline(work, seconds):
    """work() を、全体で seconds 秒までに終える。間に合わなければ、socket.timeout にする

    urlopen の timeout は、通信の1回ごと(接続・送信・受信)の待ち時間で、全体の制限ではない。
    写真が多く、送るデータが大きいと、全体で、制限を超えてしまう。そのため、別のスレッドで
    動かして、全体の時間で打ち切る(打ち切ったあとも、通信は裏で続くが、回答は使わない)。
    """
    pool = ThreadPoolExecutor(max_workers=1)
    future = pool.submit(work)

    try:
        return future.result(timeout=max(0.1, seconds))
    except FuturesTimeoutError as e:
        # 文に "timed out" を入れる(アプリは、この文字で、時間切れ[AiTimeoutException]と見分ける。
        # 入っていないと、「混み合っている」と表示されて、利用者が何度も試してしまう)
        raise socket.timeout("the request timed out") from e
    finally:
        pool.shutdown(wait=False)


def post_json(provider, url, headers, body, timeout=None, total_timeout=None):
    """JSONを送って、JSONを受け取る

    timeout: 通信の1回ごとの待ち時間。total_timeout: 送信を含む、全体の制限(秒)
    """
    request = urllib.request.Request(
        url,
        data=json.dumps(body).encode("utf-8"),
        headers={"Content-Type": "application/json", **headers},
        method="POST",
    )

    def send():
        with urllib.request.urlopen(request, timeout=timeout) as response:
            return json.loads(response.read())

    try:
        if total_timeout is None:
            return send()

        return run_with_deadline(send, total_timeout)
    except urllib.error.HTTPError as e:
        raise UpstreamError(
            provider, e.code, e.read().decode("utf-8")
        ) from e


def moderation_chunks(texts, sources=None):
    """文章を、確認に出す大きさ(MODERATION_CHUNK_CHARS文字まで)に分ける

    sourcesを渡すと、文章ごとの入力の名前を、(名前, 文章)にして返す。渡さないときは、文章だけ
    """
    chunks = []

    for index, text in enumerate(texts):
        for i in range(0, len(text), MODERATION_CHUNK_CHARS):
            piece = text[i:i + MODERATION_CHUNK_CHARS]
            chunks.append(piece if sources is None else (sources[index], piece))

    return chunks


def blocked_categories(
    api_key, texts, now=time.monotonic, top_scores=None,
    sources=None, hit_sources=None,
):
    """利用者が書いた文章に、断るカテゴリに当たるものがあれば、そのカテゴリ名の一覧を返す

    確認に失敗したとき・時間がかかりすぎたときは、通す(空の一覧)。
    top_scoresに辞書を渡すと、断るカテゴリごとの、いちばん高いスコア(0〜1)を入れる
    (ログに残して、しきい値を見直すため。文章は入れない)。
    sources(文章ごとの入力の名前)とhit_sources(リスト)を渡すと、断った文章の、入力の名前を、
    順に(重複なしで)入れる
    """
    chunks = moderation_chunks(texts, sources)
    found = set()
    deadline = now() + MODERATION_TOTAL_SECONDS

    try:
        for i in range(0, len(chunks), MODERATION_BATCH_SIZE):
            if now() >= deadline:
                print(json.dumps({"warning": "moderation_time_over"}))
                break

            batch = chunks[i:i + MODERATION_BATCH_SIZE]

            result = post_json(
                "OpenAI",
                MODERATION_URL,
                {"Authorization": f"Bearer {api_key}"},
                {
                    "model": MODERATION_MODEL,
                    "input": [c[1] if sources is not None else c for c in batch],
                },
                timeout=MODERATION_TIMEOUT,
            )

            # 返事は、送った順に並ぶ(batch[n] の結果が results[n])
            for n, item in enumerate(result.get("results", [])):
                item_hits = set()

                for name, hit in (item.get("categories") or {}).items():
                    if hit is True and name in MODERATION_BLOCK_CATEGORIES:
                        item_hits.add(name)

                for name, score in (item.get("category_scores") or {}).items():
                    if (
                        name not in MODERATION_BLOCK_CATEGORIES
                        or not isinstance(score, (int, float))
                    ):
                        continue

                    if (
                        MODERATION_SCORE_THRESHOLD is not None
                        and score >= MODERATION_SCORE_THRESHOLD
                    ):
                        item_hits.add(name)

                    if top_scores is not None:
                        top_scores[name] = max(
                            top_scores.get(name, 0), round(score, 3)
                        )

                found |= item_hits

                if (
                    item_hits
                    and hit_sources is not None
                    and sources is not None
                    and n < len(batch)
                ):
                    source = batch[n][0]
                    if source not in hit_sources:
                        hit_sources.append(source)
    except Exception as e:
        # 確認できなかったときは、通す。原因は、CloudWatch Logsに残す(文章は残さない)
        print(moderation_failed_log(e))
        return []

    return sorted(found)


def image_size(data):
    """画像(JPEGまたはPNG)の、縦横のピクセル数 (幅, 高さ) を返す。読めないときは None

    画像を開かずに、ヘッダーだけ読む(AIが数える画像のトークンと見比べるためのログ用)
    """
    # PNG: 先頭8バイトの印のあと、IHDR(幅4バイト・高さ4バイト)
    if data[:8] == b"\x89PNG\r\n\x1a\n" and len(data) >= 24:
        return (
            int.from_bytes(data[16:20], "big"),
            int.from_bytes(data[20:24], "big"),
        )

    # JPEG: 先頭は FF D8。SOF(C0〜CF。C4・C8・CC を除く)に、高さと幅が入っている
    if data[:2] != b"\xff\xd8":
        return None

    i = 2
    n = len(data)
    while i + 3 < n:
        if data[i] != 0xFF:
            return None
        while i < n and data[i] == 0xFF:
            i += 1
        if i >= n:
            return None

        marker = data[i]
        i += 1

        # 長さのないマーカー(TEM・RSTn・SOI)
        if marker == 0x01 or 0xD0 <= marker <= 0xD8:
            continue
        if marker == 0xD9 or i + 1 >= n:
            return None

        length = (data[i] << 8) | data[i + 1]
        if length < 2:
            return None

        if 0xC0 <= marker <= 0xCF and marker not in (0xC4, 0xC8, 0xCC):
            if i + 6 >= n:
                return None
            height = (data[i + 3] << 8) | data[i + 4]
            width = (data[i + 5] << 8) | data[i + 6]
            return (width, height) if width and height else None

        i += length

    return None


def ask_openai(api_key, message, images, context=None, info=None):
    """有料プラン: GPT。(回答, 消費したトークン数)を返す

    返事を待つ時間は、OPENAI_TOTAL_BUDGETまで(Lambdaの残り時間が短ければ、それまで)
    """
    content = [{"type": "input_text", "text": message}]

    for image in images:
        content.append({
            "type": "input_image",
            "image_url": (
                f"data:{image['content_type']};base64,{image['base64']}"
            ),
        })

    payload = {
        "model": OPENAI_MODEL,
        "input": [{"role": "user", "content": content}],
    }

    if OPENAI_REASONING_EFFORT:
        payload["reasoning"] = {"effort": OPENAI_REASONING_EFFORT}

    wait = OPENAI_TOTAL_BUDGET

    if context is not None:
        lambda_left = context.get_remaining_time_in_millis() / 1000
        wait = min(wait, lambda_left - CUTOFF_RESERVE_SECONDS)

    try:
        data = post_json(
            "OpenAI",
            "https://api.openai.com/v1/responses",
            {"Authorization": f"Bearer {api_key}"},
            payload,
            timeout=max(1, wait),
            total_timeout=max(1, wait),
        )
    except (socket.timeout, TimeoutError, urllib.error.URLError) as e:
        # 返事が間に合わないときは、アプリが時間切れと分かるよう、AI側の失敗(502)にする
        raise UpstreamError("OpenAI", 0, str(e)) from e

    answer = read_openai_answer(data)
    usage = data.get("usage", {})
    tokens = usage.get("total_tokens", 0)

    # 入力・出力・思考の内訳(見積もりの係数を決めるために残す)
    print(json.dumps({
        "provider": "OpenAI", "model": OPENAI_MODEL,
        "reasoningEffort": OPENAI_REASONING_EFFORT or None,
        "input": usage.get("input_tokens", 0),
        "cachedInput": (usage.get("input_tokens_details") or {}).get(
            "cached_tokens", 0
        ),
        "output": usage.get("output_tokens", 0),
        "reasoning": (usage.get("output_tokens_details") or {}).get(
            "reasoning_tokens", 0
        ),
        "total": tokens,
    }))

    # 実際に答えたモデルの名前(アプリが、日記を書いたモデルとして見せる)
    if info is not None:
        info["model"] = OPENAI_MODEL

    return answer, tokens


def read_openai_answer(data):
    """OpenAIの返事から、回答の文章を取り出す

    考えるモデルは、先頭に思考の項目(type: reasoning)が入るため、
    先頭の項目ではなく、回答の項目(type: message)の本文をつなげる
    """
    answer = "".join(
        part.get("text", "")
        for item in data.get("output", [])
        if item.get("type") == "message"
        for part in item.get("content", [])
        if part.get("type") == "output_text"
    )

    # 空白や改行だけのときも、空として扱う(空の日記で、トークンを使わせない)
    if not answer.strip():
        raise UpstreamError("OpenAI", 200, "no answer text in response")

    return answer


def ask_gemini(api_key, message, images, context=None, info=None):
    """無料プラン: Gemini。(回答, 消費したトークン数)を返す

    モデルが使えないとき(混んでいる、提供が終わったなど)は、
    GEMINI_MODELSの順に別のモデルへ切り替える(今は1つだけなので、切り替えない)。

    infoに辞書を渡すと、実際に答えたモデルの名前を info["model"] に入れる
    """
    parts = [{"text": message}]

    for image in images:
        parts.append({
            "inline_data": {
                "mime_type": image["content_type"],
                "data": image["base64"],
            }
        })

    last_error = None
    started = time.monotonic()

    def seconds_left():
        left = GEMINI_TOTAL_BUDGET - (time.monotonic() - started)

        if context is not None:
            lambda_left = context.get_remaining_time_in_millis() / 1000
            left = min(left, lambda_left - CUTOFF_RESERVE_SECONDS)

        return left

    # 写真が多いときは、写真を粗く読ませて、速く・少ないトークンで済ませる
    media_resolution = gemini_media_resolution(len(images))
    print(json.dumps({
        "provider": "Gemini", "photos": len(images),
        "mediaResolution": media_resolution or "default",
    }))

    models = list(GEMINI_MODELS)

    for index, model in enumerate(models):
        is_last = index == len(models) - 1

        # 時間が足りなければ、次のモデルは試さない
        if last_error is not None and seconds_left() < MIN_REMAINING_SECONDS:
            break

        attempt_started = time.monotonic()

        def request(with_thinking):
            body = {"contents": [{"role": "user", "parts": parts}]}

            # 考える量と、写真の細かさ。考える量を外してやり直すときも、写真の細かさは残す
            config = {}

            if with_thinking:
                config["thinkingConfig"] = GEMINI_THINKING_CONFIG

            if media_resolution:
                config["mediaResolution"] = media_resolution

            if config:
                body["generationConfig"] = config

            wait = max(1, min(GEMINI_ATTEMPT_TIMEOUT, seconds_left()))

            return post_json(
                "Gemini",
                (
                    "https://generativelanguage.googleapis.com/v1beta/models/"
                    f"{model}:generateContent"
                ),
                # URLにキーを付けると、ログに残るため、ヘッダーで渡す
                {"x-goog-api-key": api_key},
                body,
                timeout=wait,
                # 送信も含めて、Lambdaの残りが少なくなる前に、必ず打ち切る
                total_timeout=wait,
            )

        def fetch():
            try:
                return request(True)
            except UpstreamError as e:
                if e.status != 400:
                    raise

                # このモデルは思考の指定に対応していないため、指定なしでやり直す
                print(json.dumps({
                    "provider": "Gemini", "model": model, "status": 400,
                    "details": str(e.details)[:300],
                    "action": "retry_without_thinking",
                }, ensure_ascii=False))
                return request(False)

        try:
            retries = 0

            while True:
                try:
                    data = fetch()
                    break
                except UpstreamError as e:
                    wait = GEMINI_RETRY_WAIT_SECONDS * (retries + 1)

                    # 混雑のときは、少し待って、同じモデルをもう一度試す
                    # (次のモデルに移れるときは、試し直さずに、次のモデルに移る)
                    can_retry = (
                        is_last
                        and e.status in GEMINI_SAME_MODEL_RETRY_STATUSES
                        and retries < GEMINI_SAME_MODEL_RETRIES
                        and seconds_left() - wait >= MIN_REMAINING_SECONDS
                    )

                    if not can_retry:
                        raise

                    retries += 1
                    print(json.dumps({
                        "provider": "Gemini", "model": model,
                        "status": e.status, "retry": retries,
                        "waitSeconds": wait, "action": "retry_same_model",
                    }, ensure_ascii=False))
                    time.sleep(wait)
        except UpstreamError as e:
            if e.status not in GEMINI_RETRY_STATUSES:
                raise

            print(json.dumps({
                "provider": "Gemini", "model": model, "status": e.status,
                # Googleが返した理由(長いものは切る)。キーは含まれない
                "details": str(e.details)[:300],
                "seconds": round(time.monotonic() - attempt_started, 1),
                "action": "switch_model",
            }, ensure_ascii=False))
            last_error = e
            continue
        except (socket.timeout, TimeoutError, urllib.error.URLError) as e:
            # 応答が遅い、または接続できないときも、次のモデルを試す
            print(json.dumps({
                "provider": "Gemini", "model": model, "error": str(e),
                "seconds": round(time.monotonic() - attempt_started, 1),
                "action": "switch_model",
            }, ensure_ascii=False))
            last_error = UpstreamError("Gemini", 0, str(e))
            continue

        candidates = data.get("candidates") or []

        if not candidates:
            # 安全性の判定などで、回答が返らなかった場合
            raise UpstreamError(
                "Gemini", 200, json.dumps(data, ensure_ascii=False)
            )

        answer = "".join(
            part.get("text", "")
            for part in candidates[0].get("content", {}).get("parts", [])
        )
        usage = data.get("usageMetadata", {})
        tokens = usage.get("totalTokenCount", 0)

        # 文章が空のときは、失敗として扱う(空の日記で、トークンを使わせない)
        if not answer.strip():
            print(json.dumps({
                "provider": "Gemini", "model": model,
                "prompt": usage.get("promptTokenCount", 0),
                "output": usage.get("candidatesTokenCount", 0),
                "finishReason": candidates[0].get("finishReason"),
                "action": "empty_answer",
            }, ensure_ascii=False))
            raise UpstreamError("Gemini", 200, "no answer text in response")

        # 入力・出力・思考の内訳(見積もりの係数を決めるために残す)
        print(json.dumps({
            "provider": "Gemini", "model": model,
            "prompt": usage.get("promptTokenCount", 0),
            "output": usage.get("candidatesTokenCount", 0),
            "thoughts": usage.get("thoughtsTokenCount", 0),
            "total": tokens,
            "mediaResolution": media_resolution or "default",
            "seconds": round(time.monotonic() - attempt_started, 1),
        }))

        if info is not None:
            info["model"] = model

        return answer, tokens

    # すべてのモデルが使えなかった
    raise last_error


class InvalidDeviceToken(Exception):
    """紐づけが解除された(または偽の)端末用トークン"""


def header_of(event, name):
    headers = event.get("headers") or {}
    for key, value in headers.items():
        if key.lower() == name:
            return value
    return None


def month_window(now=None):
    """今月のキー("2026-10")と、リセットされる日時(来月1日0時、日本時間)"""
    now = (now or datetime.now(JST)).astimezone(JST)
    first = now.replace(day=1, hour=0, minute=0, second=0, microsecond=0)
    next_first = (first + timedelta(days=32)).replace(day=1)
    return first.strftime("%Y-%m"), next_first.isoformat()


def sha256_hex(value):
    return hashlib.sha256(value.encode("utf-8")).hexdigest()


def account_of_device_token(token):
    """端末用のトークンから、アカウントのIDを返す

    トークンがない場合はNone(アカウントなしで使う)。
    あるのに正しくない場合(紐づけを解除したなど)は、InvalidDeviceTokenにする。
    """
    if not token:
        return None

    device_id, dot, secret = token.partition(".")

    if not dot or not device_id or not secret:
        raise InvalidDeviceToken()

    result = dynamodb.get_item(
        TableName=DEVICES_TABLE_NAME,
        Key={"deviceId": {"S": device_id}},
    )
    item = result.get("Item")

    # アプリがまだトークンを受け取っていない端末(tokenHashがない)は、使えない
    if item is None or "tokenHash" not in item or not hmac.compare_digest(
        item["tokenHash"]["S"], sha256_hex(secret)
    ):
        raise InvalidDeviceToken()

    # このAIは、auto_diaryのトークンを使う。ほかのアプリ(ゲーム、AIスケジュールなど)の
    # 端末用トークンでは、auto_diaryのトークンを減らさせない。
    # appIdのない古い端末の行は、auto_diaryとして扱う(今の利用者が、使えなくならないように)
    if item.get("appId", {}).get("S", "auto_diary") != "auto_diary":
        raise InvalidDeviceToken()

    return item["accountId"]["S"]


def read_used_tokens(usage_key):
    """今月に使った量を返す: (毎月の枠から使った量, アカウントのトークンから使った量)"""
    result = dynamodb.get_item(
        TableName=USAGE_TABLE_NAME,
        Key={"usageKey": {"S": usage_key}},
        ConsistentRead=True,
    )
    item = result.get("Item")

    if not item:
        return 0, 0

    return (
        int(item["usedTokens"]["N"]),
        int(item.get("balanceUsedTokens", {"N": "0"})["N"]),
    )


def read_token_balance(account_id):
    if account_id is None:
        return 0

    result = dynamodb.get_item(
        TableName=ACCOUNTS_TABLE_NAME,
        Key={"accountId": {"S": account_id}},
        ConsistentRead=True,
    )
    item = result.get("Item")
    return int(item["tokens"]["N"]) if item else 0


def usage_payload(plan, used, balance_used, balance, resets_at):
    """アプリに返す使用量

    今月の使用量 = 毎月の枠の中で使った量 + アカウントのトークンから使った量
    使える量の合計 = 毎月の枠 + 今月の初めのトークン残高
                  (= 毎月の枠 + 今のトークン残高 + 今月にトークンから使った量)
    月の途中で分母が縮まないため、「54,000 / 60,000」のように見える。
    """
    limit = MONTHLY_LIMIT_TOKENS[plan]

    return {
        "plan": plan,
        "usage": {
            "usedTokens": min(used, limit) + balance_used,
            "limitTokens": limit + balance + balance_used,
            "resetsAt": resets_at,
        },
        "tokenBalance": balance,
    }


def requested_plan(value):
    """アプリが申告したプランを、受け付けるプランにする"""
    return PAID if PAID_ENABLED and value == PAID else FREE


def is_exceeded(plan, used, balance):
    return MONTHLY_LIMIT_TOKENS[plan] - used + balance <= 0


def record_usage(usage_key, plan, account_id, tokens, used, balance):
    """使ったトークンを、毎月の枠 → アカウントのトークンの順に減らす

    戻り値: (毎月の枠で使った量, アカウントのトークンから減らした量)
    """
    if tokens <= 0:
        return 0, 0

    from_allowance = min(tokens, max(0, MONTHLY_LIMIT_TOKENS[plan] - used))
    from_balance = min(tokens - from_allowance, balance)

    if from_balance > 0 and account_id is not None:
        try:
            dynamodb.update_item(
                TableName=ACCOUNTS_TABLE_NAME,
                Key={"accountId": {"S": account_id}},
                UpdateExpression="SET tokens = tokens - :n",
                # 同時に使われても、残高がマイナスにならない
                ConditionExpression="tokens >= :n",
                ExpressionAttributeValues={":n": {"N": str(from_balance)}},
            )
        except ClientError as e:
            if e.response["Error"]["Code"] != "ConditionalCheckFailedException":
                raise
            # 同時に使われて、残高が足りなくなった。AIはすでに使ったため、
            # 減らせなかった分は、ログに残す
            print(json.dumps({
                "warning": "balance_changed", "fromBalance": from_balance,
            }))
            from_balance = 0

    if from_allowance > 0 or from_balance > 0:
        dynamodb.update_item(
            TableName=USAGE_TABLE_NAME,
            Key={"usageKey": {"S": usage_key}},
            UpdateExpression=(
                "ADD usedTokens :a, balanceUsedTokens :b SET expiresAt = :ttl"
            ),
            ExpressionAttributeValues={
                ":a": {"N": str(from_allowance)},
                ":b": {"N": str(from_balance)},
                ":ttl": {"N": str(int(time.time()) + USAGE_ROW_TTL_SECONDS)},
            },
        )

    return from_allowance, from_balance


def response(status, body):
    return {
        "statusCode": status,
        "body": json.dumps(body, ensure_ascii=False),
    }


def read_state(event, plan):
    """端末のID・アカウント・今月の使用量・トークン残高をまとめて取得する

    戻り値: dict。端末のIDがないとき・トークンが正しくないときは、
    (エラーのレスポンス, None)で返す
    """
    client_id = header_of(event, "x-client-id")

    if not client_id or not CLIENT_ID_PATTERN.match(client_id):
        return response(400, {"error": "client_id_required"}), None

    try:
        account_id = account_of_device_token(
            header_of(event, "x-device-token")
        )
    except InvalidDeviceToken:
        return response(401, {"error": "invalid_device_token"}), None

    month, resets_at = month_window()
    usage_key = f"{client_id}#{month}"
    used, balance_used = read_used_tokens(usage_key)

    return None, {
        "usage_key": usage_key,
        "account_id": account_id,
        "resets_at": resets_at,
        "used": used,
        "balance_used": balance_used,
        "balance": read_token_balance(account_id),
    }


# delete_objects の1回で消せる最大の数(S3の制限)
S3_DELETE_BATCH = 1000


def delete_uploaded_images(images):
    """アプリがアップロードした画像をS3から消す(消せなくても、処理は続ける)

    1枚ずつ消すと、500枚近い日記では十数秒かかり、Lambdaの時間切れで日記が届かなくなる。
    そのため、まとめて(1回1000枚まで)消す。
    """
    if not isinstance(images, list):
        return

    keys = [
        image.get("s3_key")
        for image in images
        if isinstance(image, dict) and image.get("s3_key")
    ]

    for start in range(0, len(keys), S3_DELETE_BATCH):
        batch = keys[start:start + S3_DELETE_BATCH]

        try:
            result = s3.delete_objects(
                Bucket=BUCKET_NAME,
                Delete={"Objects": [{"Key": key} for key in batch], "Quiet": True},
            )
        except Exception:
            traceback.print_exc()
            continue

        # 消せなかった分は、ログに残す(写真の名前は出さず、数と理由だけ)
        errors = result.get("Errors") or [] if isinstance(result, dict) else []
        if errors:
            print(json.dumps({
                "warning": "image_delete_failed",
                "count": len(errors),
                "codes": sorted({str(e.get("Code")) for e in errors}),
            }))


def is_plan_usage_request(event):
    """GET /plan/usage か(HTTP APIとREST APIの、どちらの形式でも判定する)"""
    if event.get("routeKey") == "GET /plan/usage":
        return True

    # REST API(プロキシ統合): httpMethod と resource で分かる
    return (
        event.get("httpMethod") == "GET"
        and event.get("resource") == "/plan/usage"
    )


def plan_usage(event):
    """GET /plan/usage: 今月の使用量。プランは、クエリ(?plan=paid)で受け取る"""
    params = event.get("queryStringParameters") or {}
    plan = requested_plan(params.get("plan"))

    error, state = read_state(event, plan)

    if error is not None:
        return error

    return response(200, usage_payload(
        plan, state["used"], state["balance_used"], state["balance"],
        state["resets_at"],
    ))


def inquiry_method(event):
    """/inquiries へのリクエストなら、"POST" か "GET"。違えばNone
    (HTTP APIとREST APIの、どちらの形式でも判定する)"""
    route_key = event.get("routeKey")

    if route_key in ("POST /inquiries", "GET /inquiries"):
        return route_key.split(" ")[0]

    if event.get("resource") == "/inquiries" and event.get("httpMethod") in (
        "POST", "GET",
    ):
        return event["httpMethod"]

    return None


def is_push_token_request(event):
    """POST /push-token か(HTTP APIとREST APIの、どちらの形式でも判定する)"""
    if event.get("routeKey") == "POST /push-token":
        return True

    return (
        event.get("httpMethod") == "POST"
        and event.get("resource") == "/push-token"
    )


def push_token(event):
    """POST /push-token: 返信の通知の宛先を登録する"""
    if inquiry is None:
        return response(500, {"error": "inquiry.py is missing"})

    client_id = header_of(event, "x-client-id")

    if not client_id or not CLIENT_ID_PATTERN.match(client_id):
        return response(400, {"error": "client_id_required"})

    status, body = inquiry.handle_push_token(
        dynamodb, client_id, event.get("body")
    )
    return response(status, body)


def inquiries(event, method):
    """POST /inquiries: 問い合わせを送る / GET /inquiries: 送った内容と返信を見る"""
    if inquiry is None:
        return response(500, {"error": "inquiry.py is missing"})

    client_id = header_of(event, "x-client-id")

    if not client_id or not CLIENT_ID_PATTERN.match(client_id):
        return response(400, {"error": "client_id_required"})

    status, body = inquiry.handle(
        method, dynamodb, client_id, event.get("body")
    )
    return response(status, body)


def check_content(prompt):
    """AIに送る前の確認。断るカテゴリに当たったら、(カテゴリ名の一覧, 断った入力の名前の一覧)を返す

    何も問題がないとき・確認が無効のとき・確認する文章がないとき・確認に失敗したときは、
    ([], [])を返す(通す)。
    ログには、種類・カテゴリ名・入力の名前だけを残す(文章・端末のIDは残さない)
    """
    if not MODERATION_ENABLED or diary_prompts is None:
        return [], []

    inputs = diary_prompts.moderation_inputs(prompt)

    if not inputs:
        return [], []

    try:
        api_key = get_api_key(OPENAI_SECRET_NAME, "OPENAI_API_KEY")
    except Exception as e:
        print(moderation_failed_log(e))
        return [], []

    names = [name for name, _ in inputs]
    texts = [text for _, text in inputs]
    scores = {}
    hit_sources = []
    categories = blocked_categories(
        api_key, texts, top_scores=scores, sources=names, hit_sources=hit_sources,
    )

    # 確認が動いたことと、断るカテゴリごとの、いちばん高いスコアを残す(文章は残さない)
    if scores:
        print(json.dumps({
            "moderation": "checked",
            "kind": prompt.get("kind"),
            "chunks": len(moderation_chunks(texts)),
            "scores": scores,
        }))

    if categories:
        print(json.dumps({
            "action": "content_blocked",
            "kind": prompt.get("kind"),
            "categories": categories,
            "sources": hit_sources,
        }))

    return categories, hit_sources


def lambda_handler(event, context):

    image_keys = []

    # アプリがアップロードした画像(どう終わっても、S3から消す)
    uploaded_images = None

    def delete_images_once():
        """写真を消す(2回目以降は、何もしない)。成功時は、回答を返す前に呼ぶ"""
        nonlocal uploaded_images
        images, uploaded_images = uploaded_images, None
        delete_uploaded_images(images)

    try:
        if is_plan_usage_request(event):
            return plan_usage(event)

        if is_push_token_request(event):
            return push_token(event)

        inquiry_request = inquiry_method(event)

        if inquiry_request is not None:
            return inquiries(event, inquiry_request)

        body = json.loads(event.get("body", "{}"))
        uploaded_images = body.get("images")

        # プロンプトは、アプリが材料と設定(prompt)を送り、サーバーが組み立てる
        # (アプリから好きな文章をAIに送られて、トークンを使われないよう、全文は受け付けない)
        prompt = body.get("prompt")

        if prompt is None:
            return response(400, {"error": "prompt is required"})

        sent_images = body.get("images")

        if diary_prompts is None:
            return response(500, {"error": "diary_prompts.py is missing"})

        try:
            message = diary_prompts.build_prompt(
                prompt,
                len(sent_images) if isinstance(sent_images, list) else 0,
            )
        except diary_prompts.PromptError as e:
            return response(400, {"error": f"invalid prompt: {e}"})

        # アプリでユーザーが選んだAIの種類(未指定・不明な値は Gemini)
        model = MODEL_GPT if body.get("model") == MODEL_GPT else MODEL_GEMINI

        if model == MODEL_GPT and not GPT_ENABLED:
            return response(400, {"error": "gpt_not_enabled"})

        # アプリから受け取ったプラン
        # (注意: アプリが申告した値のため、課金の確認をするまでは信用できない。
        #  課金を実装したら、購入の確認結果から決める)
        plan = requested_plan(body.get("plan"))

        error, state = read_state(event, plan)

        if error is not None:
            return error

        # 上限に達している場合は、AIを呼ばずに断る
        if is_exceeded(plan, state["used"], state["balance"]):
            return response(429, {
                "error": "usage_limit_exceeded",
                **usage_payload(
                    plan, state["used"], state["balance_used"],
                    state["balance"], state["resets_at"],
                ),
            })

        # AIに送る前に、利用者が書いた文章に、違反しそうな内容がないか確認する
        # (見つけたら、AIを呼ばず、トークンも使わずに断る)
        blocked, blocked_sources = check_content(prompt)

        if blocked:
            # どの入力が断られたかを返す(アプリが、どこを見直すかを伝えるため。文章は返さない)
            return response(422, {
                "error": "content_blocked", "sources": blocked_sources,
            })

        images = body.get("images", [])

        if not isinstance(images, list):
            return response(400, {"error": "images must be a list"})

        for image in images:

            s3_key = image.get("s3_key")
            content_type = image.get("content_type")

            if not s3_key:
                return response(400, {"error": "s3_key is required"})

            if content_type not in ["image/jpeg", "image/png"]:
                return response(
                    400, {"error": f"Unsupported image type: {content_type}"}
                )

            image_keys.append({
                "s3_key": s3_key,
                "content_type": content_type,
            })

        # S3から画像を取得(どちらのAIにも、Base64で渡す)
        # 500枚近い日記では、1枚ずつだと十数秒かかるため、並列に読む(順番は変えない)。
        # メモリを減らすため、1枚ごとに、読んだ元のデータは捨て、Base64だけを残す
        def read_image(image):
            s3_object = s3.get_object(
                Bucket=BUCKET_NAME,
                Key=image["s3_key"],
            )
            image_bytes = s3_object["Body"].read()

            size = image_size(image_bytes)
            size_text = (
                f"{size[0]}x{size[1]}:{len(image_bytes)}" if size
                else f"?:{len(image_bytes)}"
            )

            return size_text, base64.b64encode(image_bytes).decode("utf-8")

        image_sizes = []

        if image_keys:
            workers = min(S3_READ_WORKERS, len(image_keys))
            with ThreadPoolExecutor(max_workers=workers) as pool:
                results = list(pool.map(read_image, image_keys))

            for image, (size_text, encoded) in zip(image_keys, results):
                image_sizes.append(size_text)
                image["base64"] = encoded

        # AIに渡す画像の、縦横(ピクセル)とバイト数(画像のトークンと見比べるため)
        if image_sizes:
            print(json.dumps({"imageCount": len(image_sizes), "images": image_sizes}))

        # 有料プラン、またはユーザーが GPT を選んだときは GPT。それ以外は Gemini
        # (GPT を選んだときの、トークンの消費の倍率は、まだ設定していない)
        # 実際に答えたモデルの名前(AIの関数が入れる)
        answer_info = {}

        if plan == PAID or model == MODEL_GPT:
            answer, tokens = ask_openai(
                get_api_key(OPENAI_SECRET_NAME, "OPENAI_API_KEY"),
                message,
                image_keys,
                context,
                info=answer_info,
            )
        else:
            answer, tokens = ask_gemini(
                get_gemini_api_key(),
                message,
                image_keys,
                context,
                info=answer_info,
            )

        # 日記の本文が空のときは、失敗として扱う(空の日記で、トークンを使わせない)
        # (「タイトル:」だけで本文がない、など。回答の文字はあるので、AIの関数では、はじけない)
        if diary_prompts.is_empty_diary_answer(prompt, answer):
            print(json.dumps({
                "model": model, "tokens": tokens, "action": "empty_diary_answer",
            }, ensure_ascii=False))

            return response(UPSTREAM_ERROR_STATUS, {
                "error": "empty_diary_answer",
                "details": "no diary body in the answer",
            })

        # 写真を消してから、トークンを引く(引いたあとに時間切れで、日記が届かない、を避けるため)
        delete_images_once()

        # 引く前に、残り時間を確かめる。足りなければ、引かずに時間切れとして返す
        # (日記は届かないので、トークンは使わせない)
        remaining = context.get_remaining_time_in_millis() if context is not None else None

        if isinstance(remaining, (int, float)) and remaining / 1000 < RESERVED_SECONDS:
            print(json.dumps({
                "model": model, "tokens": tokens, "action": "no_time_to_record",
                "remainingMillis": remaining,
            }))

            return response(UPSTREAM_ERROR_STATUS, {
                "error": "request timed out",
                "details": "no time left to record the usage",
            })

        # 使ったトークンを、毎月の枠 → アカウントのトークンの順に減らす
        from_allowance, from_balance = record_usage(
            state["usage_key"], plan, state["account_id"], tokens,
            state["used"], state["balance"],
        )

        print(json.dumps({
            "plan": plan, "model": model, "tokens": tokens,
            "fromAllowance": from_allowance, "fromBalance": from_balance,
            "linked": state["account_id"] is not None,
        }))

        return response(200, {
            "answer": answer,
            # 日記を書いたモデルの名前(分からないときは入れない)
            **({"usedModel": answer_info["model"]} if "model" in answer_info else {}),
            **usage_payload(
                plan,
                state["used"] + from_allowance,
                state["balance_used"] + from_balance,
                state["balance"] - from_balance,
                state["resets_at"],
            ),
        })

    except UpstreamError as e:

        print(json.dumps({
            "provider": e.provider,
            "status": e.status,
            "details": e.details,
        }, ensure_ascii=False))

        return response(UPSTREAM_ERROR_STATUS, {
            "error": f"{e.provider} API request failed",
            "details": e.details,
        })

    except Exception as e:

        # 原因を調べられるよう、CloudWatch Logsに残す
        traceback.print_exc()

        return response(500, {"error": str(e)})

    finally:

        # 成功しても、失敗しても、写真は残さない(成功時は、すでに消してある)
        delete_images_once()
