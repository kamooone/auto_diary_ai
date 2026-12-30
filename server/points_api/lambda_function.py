"""ポイントのAPI(手順5: アプリとの紐づけまで)

  ログインが必要なもの(API GatewayのJWTオーソライザーが、先に確認する)
    GET    /me                  ポイントとトークンの残高(初めてなら残高0で作る)
    POST   /exchange            ポイントをトークンに交換する
    POST   /pairing/lookup      紐づけコードから、どの端末かを確認する
    POST   /pairing/confirm     紐づけコードを確定し、端末とアカウントを結ぶ
    GET    /devices             紐づけ済みの端末の一覧
    GET    /history             ポイントの履歴(新しい順。?next=… で続きを取得)
    DELETE /devices/{deviceId}  端末の紐づけを解除する
    DELETE /me                  アカウントを削除する(直近5分以内にログインし直したときだけ)

  ログインなしで呼ぶもの(アプリが呼ぶ。オーソライザーを付けない)
    POST   /pairing/start       紐づけコードを発行する(ゲームは、アプリのキーが必要)
    POST   /pairing/claim       紐づけが済んだら、端末用のトークンを1回だけ渡す
    POST   /events              ゲームの成果を受け取り、ポイントを付ける
                                (アプリのキーと端末用のトークンの両方が必要)
    GET    /rules               ゲームごとの、ポイントが貯まるケースの一覧(誰でも見られる)
    GET    /device/status       端末の紐づけが、まだ有効かを確かめる(端末用のトークンが必要)
    POST   /device/unlink       端末自身が、紐づけを解除する(端末用のトークンが必要)
    GET    /tokens/balance      そのアプリのトークンの残高(端末用のトークンが必要。auto_diary以外のアプリ)
    POST   /tokens/consume      使った分のトークンを減らす(同上。requestIdで二重に減らさない)

誰のリクエストかは、確認済みのトークンの中の `sub`(アカウント固有のID)で分かる。

残高(accountsテーブル)の更新と、履歴(ledgerテーブル)への記録は、
DynamoDBのトランザクションで、同時に行う(片方だけ成功することがない)。
"""
import hashlib
import hmac
import json
import os
import re
import secrets
import time
import uuid
from datetime import datetime, timedelta, timezone

import boto3
from botocore.exceptions import ClientError

TABLE_NAME = os.environ["TABLE_NAME"]
LEDGER_TABLE_NAME = os.environ["LEDGER_TABLE_NAME"]
PAIRING_TABLE_NAME = os.environ["PAIRING_TABLE_NAME"]
DEVICES_TABLE_NAME = os.environ["DEVICES_TABLE_NAME"]

# アカウントを削除するときに使う、Cognitoのユーザープール(IDは、環境変数で渡す)
USER_POOL_ID = os.environ.get("USER_POOL_ID")

# 交換のルール(変えるときは、ここだけ直す)
TOKENS_PER_POINT = 1  # 1ポイントあたりのトークン数
MIN_EXCHANGE_POINTS = 1  # 1回の交換で、最低限使うポイント数(1 = 最低ポイントなし)

# アプリごとの、1ポイントあたりのトークン数(書いていないアプリは、TOKENS_PER_POINT)。
# トークンの重さは、アプリのAIの費用や無料枠で違うので、アプリごとに決められる
TOKENS_PER_POINT_BY_APP = {}

# ポイントのページで、トークンに交換できるアプリ(環境変数 EXCHANGEABLE_APPS、カンマ区切り)。
# 新しいアプリは、公開されるまで入れない(使えないトークンに交換されるのを防ぐ)。
# 公開したら、環境変数に schedule_app を足して、Deployする(コードの直しは要らない)
DEFAULT_APP_ID_FOR_TOKENS = "auto_diary"


def exchangeable_apps():
    raw = os.environ.get("EXCHANGEABLE_APPS") or DEFAULT_APP_ID_FOR_TOKENS
    apps = [a.strip() for a in raw.split(",") if a.strip()]
    return [a for a in apps if a in APPS and not APPS[a]["isGame"]]


def tokens_per_point(app_id):
    return TOKENS_PER_POINT_BY_APP.get(app_id, TOKENS_PER_POINT)


def token_field(app_id):
    """accountsテーブルの、そのアプリのトークン残高の項目名

    auto_diaryは、これまでどおり `tokens`(AIのLambdaが読む)。ほかは `tokens_<アプリID>`
    """
    if app_id == DEFAULT_APP_ID_FOR_TOKENS:
        return "tokens"
    return f"tokens_{app_id}"


# 紐づけのルール(変えるときは、ここだけ直す)
MAX_DEVICES = 3  # 1アカウントに、1つのアプリごとに紐づけられる端末の数
PAIRING_CODE_TTL_SECONDS = 600  # 紐づけコードの有効期間(10分)
MAX_LABEL_LENGTH = 20

# ---------- アプリの登録
#
# ポイントを付けられるのは、ここに登録したアプリだけ。
# ゲームは、アプリごとの秘密のキーを持つ。サーバーには、キーのハッシュだけを
# 環境変数 APP_KEY_HASHES({"アプリID": "キーのsha256"})で渡す(漏れても元のキーは分からない)。
# キーは tools/make_app_key.py で作る。
# 注意: アプリに入れたキーは、解析すれば取り出せる。守りの本命は、下の上限。
DEFAULT_APP_ID = "auto_diary"  # アプリID未指定(これまでのauto_diary)は、これ

APPS = {
    "auto_diary": {"name": "auto_diary", "isGame": False},
    # AIスケジュールアプリ(トークンは、auto_diaryとは別の残高)
    "schedule_app": {"name": "AIスケジュール", "isGame": False},
    "kamoooneshot": {"name": "KamoooneShot", "isGame": True},
    "escape_2": {"name": "脱出させるなゲーム", "isGame": True},
    "escape_3": {"name": "タックルの達人", "isGame": True},
    "escape_4": {"name": "脱出ゲーム4", "isGame": True},
}

# ---------- ポイントを付ける成果のルール(仮の値。変えるときは、ここだけ直す)
#   points      : 1回で付くポイント(ゲームはポイントを送らず、種類だけ送る)
#   maxPerDay   : 1日(日本時間)に付く回数の上限(1アカウントあたり)
#   maxTotal    : 生涯で付く回数の上限
#   label       : Webの履歴に出す名前(ゲームには関係しない)
EVENT_RULES = {
    "stage_clear": {"points": 50, "label": "ステージクリア"},
}

# アプリごとに違うルールにしたいときは、ここに書く(例: {"escape_2": {"stage_clear": {...}}})
# ゲームごとの成果の一覧は、docs/game_points_api.md にも書く(直し忘れると、テストが失敗する)
APP_EVENT_RULES = {
    # 脱出させるなゲーム
    "escape_2": {
        # ステージのクリア(何回クリアしても同じ量。ステージが進むごとに100ずつ上がる。1-1が100、3-3が900)
        **{
            f"clear_{key}": {
                "points": 100 * (i + 1),
                "label": f"ステージ{key.replace('_', '-')} クリア",
            }
            for i, key in enumerate(
                ["1_1", "1_2", "1_3", "2_1", "2_2", "2_3", "3_1", "3_2", "3_3"]
            )
        },
        # 捕まえた敵のボーナス(1体50ポイント。最大5体で250ポイント)
        **{
            f"catch_bonus_{n}": {
                "points": 50 * n,
                "label": f"捕まえボーナス(敵{n}体)",
            }
            for n in range(1, 6)
        },
    },
    # タックルの達人(成果の名前は、変えない)
    "escape_3": {
        # 魔物退治のクリア(何回クリアしても同じ量)
        "clear_hunt_1": {"points": 300, "label": "草原の魔物退治 クリア"},
        "clear_hunt_2": {"points": 500, "label": "荒れ地の魔物退治 クリア"},
        "clear_hunt_3": {"points": 1000, "label": "闇の回廊 クリア"},
        # 陣地防衛戦・トライ阻止戦・突破線のラウンド
        "round_first": {"points": 500, "label": "1ラウンド目クリア(陣地防衛戦・トライ阻止戦・突破線)"},
        "round_next": {"points": 250, "label": "2ラウンド目以降クリア(1ラウンドごと)"},
        # 残念賞(途中で諦めた場合は、ゲームが送らない)
        "round_none": {"points": 100, "label": "残念賞(1ラウンドもクリアできなかった時)"},
    },
}

# 1アカウントが、1日(全アプリ合計)に付けられるポイントの上限。
# 普通に遊んでは届かない値にする(キーが盗まれたときに、被害を止める安全装置)
DAILY_POINTS_CEILING = 100_000

EVENT_ID_PATTERN = re.compile(r"^[A-Za-z0-9_-]{8,64}$")

# トークンを減らすとき、同時に別の処理が残高を変えていたら、読み直してやり直す回数
CONSUME_RETRIES = 3

# 成果の記録の保存期間(同じeventIdの二重付与を防げる期間)
EVENT_MARKER_TTL_SECONDS = 30 * 24 * 60 * 60

# 1日ごとの回数の記録の保存期間
DAILY_COUNTER_TTL_SECONDS = 3 * 24 * 60 * 60

JST = timezone(timedelta(hours=9))

GRANTS_TABLE_NAME = os.environ.get(
    "GRANTS_TABLE_NAME", "auto-diary-points-grants"
)


def load_app_key_hashes():
    try:
        data = json.loads(os.environ.get("APP_KEY_HASHES") or "{}")
    except ValueError:
        return {}
    return data if isinstance(data, dict) else {}


APP_KEY_HASHES = load_app_key_hashes()

dynamodb = boto3.client("dynamodb")
cognito = boto3.client("cognito-idp")


def response(status, body):
    return {
        "statusCode": status,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body, ensure_ascii=False),
    }


def account_id_of(event):
    # API Gatewayが確認済みのトークンから取り出した、アカウント固有のID
    claims = event["requestContext"]["authorizer"]["jwt"]["claims"]
    return claims["sub"]


def parse_body(body):
    try:
        data = json.loads(body or "{}")
    except ValueError:
        return {}
    return data if isinstance(data, dict) else {}


def to_int(value):
    # True/Falseや小数は、整数として受け付けない
    if isinstance(value, bool) or not isinstance(value, int):
        return None
    return value


def tokens_of(item, app_id):
    return int(item.get(token_field(app_id), {}).get("N", "0"))


def balance_of(item):
    return {
        "points": int(item["points"]["N"]),
        "tokens": int(item["tokens"]["N"]),
        "exchange": {
            "minPoints": MIN_EXCHANGE_POINTS,
            "tokensPerPoint": TOKENS_PER_POINT,
        },
        # 交換できるアプリごとの、トークンの残高と比率(ページが、選ぶ欄を作る)。
        # 1つだけのときは、ページは選ぶ欄を出さない
        "apps": [
            {
                "appId": app_id,
                "name": APPS[app_id]["name"],
                "tokens": tokens_of(item, app_id),
                "tokensPerPoint": tokens_per_point(app_id),
            }
            for app_id in exchangeable_apps()
        ],
    }


def with_links(balance, linked):
    """交換できるアプリごとに、紐づけ済みか(linked)を足す(ページが、選べるかを決める)"""
    apps = [{**app, "linked": app["appId"] in linked} for app in balance["apps"]]
    return {**balance, "apps": apps}


def get_or_create(account_id):
    """残高を返す。アカウントの行がなければ、残高0で作る(1回の呼び出しで行う)"""
    result = dynamodb.update_item(
        TableName=TABLE_NAME,
        Key={"accountId": {"S": account_id}},
        UpdateExpression=(
            "SET points = if_not_exists(points, :zero), "
            "tokens = if_not_exists(tokens, :zero), "
            "createdAt = if_not_exists(createdAt, :now)"
        ),
        ExpressionAttributeValues={
            ":zero": {"N": "0"},
            ":now": {"N": str(int(time.time()))},
        },
        ReturnValues="ALL_NEW",
    )
    return balance_of(result["Attributes"])


def read_balance(account_id):
    # 更新した直後の値を確実に読むため、強い整合性で読む
    result = dynamodb.get_item(
        TableName=TABLE_NAME,
        Key={"accountId": {"S": account_id}},
        ConsistentRead=True,
    )
    return balance_of(result["Item"])


def change_balance(
    account_id,
    *,
    update_expression,
    values,
    condition=None,
    kind,
    points_delta,
    tokens_delta,
    request_id=None,
    app_id=None,
):
    """残高の更新と、履歴の記録を、トランザクションで同時に行う

    request_id(同じ操作を示すID)を付けると、通信の失敗などで同じリクエストが
    2回届いても、1回しか実行されない(DynamoDBが、約10分間、重複を見分ける)
    """
    now = int(time.time())

    # DynamoDBは、式の中で使っていない値が渡されると、エラーにする。
    # そのため、式に出てくる値だけを渡す。
    all_values = {
        ":zero": {"N": "0"},
        ":now": {"N": str(now)},
        **values,
    }
    expressions = update_expression + " " + (condition or "")
    used_values = {k: v for k, v in all_values.items() if k in expressions}

    update = {
        "TableName": TABLE_NAME,
        "Key": {"accountId": {"S": account_id}},
        "UpdateExpression": update_expression,
        "ExpressionAttributeValues": used_values,
    }
    if condition:
        update["ConditionExpression"] = condition

    ledger = {
        "TableName": LEDGER_TABLE_NAME,
        "Item": {
            "accountId": {"S": account_id},
            # 時刻の順に並ぶ、重複しない並べ替え用のキー
            "entryId": {"S": f"{int(time.time() * 1000):013d}#{uuid.uuid4().hex}"},
            "type": {"S": kind},
            "pointsDelta": {"N": str(points_delta)},
            "tokensDelta": {"N": str(tokens_delta)},
            "createdAt": {"N": str(now)},
        },
    }
    # トークンをどのアプリに交換したか(auto_diaryは、これまでどおり書かない)
    if app_id and app_id != DEFAULT_APP_ID_FOR_TOKENS:
        ledger["Item"]["appId"] = {"S": app_id}

    args = {"TransactItems": [{"Update": update}, {"Put": ledger}]}
    if request_id:
        args["ClientRequestToken"] = request_id

    dynamodb.transact_write_items(**args)


def valid_request_id(value):
    # DynamoDBの制限: 1〜36文字
    if isinstance(value, str) and 1 <= len(value) <= 36:
        return value
    return None


def exchange(account_id, body):
    data = parse_body(body)
    points = to_int(data.get("points"))

    if points is None or points <= 0:
        return response(400, {"error": "invalid_points"})

    if points < MIN_EXCHANGE_POINTS:
        return response(400, {
            "error": "below_minimum",
            "minPoints": MIN_EXCHANGE_POINTS,
        })

    # 交換先のアプリ(省略したら、auto_diary)。交換できると設定したアプリだけ
    app_id = data.get("appId") or DEFAULT_APP_ID_FOR_TOKENS

    if not isinstance(app_id, str) or app_id not in exchangeable_apps():
        return response(400, {"error": "invalid_app"})

    # 紐づけていないアプリでは、トークンを使えないので、交換させない
    linked = linked_apps(account_id)
    if app_id not in linked:
        return response(400, {"error": "app_not_linked"})

    field = token_field(app_id)
    tokens = points * tokens_per_point(app_id)

    try:
        change_balance(
            account_id,
            # ポイントが足りないときは、条件が満たされず、何も変わらない
            condition="points >= :points",
            update_expression=(
                f"SET points = points - :points, "
                f"{field} = if_not_exists({field}, :zero) + :tokens"
            ),
            values={
                ":points": {"N": str(points)},
                ":tokens": {"N": str(tokens)},
            },
            kind="exchange",
            points_delta=-points,
            tokens_delta=tokens,
            request_id=valid_request_id(data.get("requestId")),
            app_id=app_id,
        )
    except ClientError as e:
        code = e.response["Error"]["Code"]

        if code == "TransactionCanceledException":
            reasons = e.response.get("CancellationReasons", [])
            if any(r.get("Code") == "ConditionalCheckFailed" for r in reasons):
                return response(400, {"error": "insufficient_points"})
        if code == "IdempotentParameterMismatchException":
            return response(409, {"error": "request_id_conflict"})
        raise

    return response(200, with_links(read_balance(account_id), linked))


# ---------- 紐づけ(アプリとアカウントを結ぶ)

CODE_PATTERN = re.compile(r"^\d{6}$")


def sha256_hex(value):
    return hashlib.sha256(value.encode("utf-8")).hexdigest()


def clean_label(value):
    """端末の名前(例: Android)。画面に表示するので、長さと文字を制限する"""
    if not isinstance(value, str):
        return "アプリ"
    label = "".join(c for c in value if c.isprintable()).strip()
    return label[:MAX_LABEL_LENGTH] or "アプリ"


def error_code(e):
    return e.response["Error"]["Code"]


def header_of(event, name):
    headers = event.get("headers") or {}
    for key, value in headers.items():
        if key.lower() == name:
            return value
    return None


def authenticate_app(event):
    """ヘッダー X-App-Key のキーから、ゲームのアプリIDを返す(合わなければ None)"""
    key = header_of(event, "x-app-key")

    if not isinstance(key, str) or not key:
        return None

    digest = sha256_hex(key)

    for app_id, expected in APP_KEY_HASHES.items():
        if (
            app_id in APPS
            and APPS[app_id]["isGame"]
            and isinstance(expected, str)
            and hmac.compare_digest(expected, digest)
        ):
            return app_id

    return None


def app_id_of(item):
    # アプリIDがない行(これまでのauto_diary)は、auto_diaryとして扱う
    return item.get("appId", {}).get("S", DEFAULT_APP_ID)


def read_pairing(code):
    """有効な(期限内の)紐づけコードの行を返す。なければ None"""
    if not isinstance(code, str) or not CODE_PATTERN.match(code):
        return None

    result = dynamodb.get_item(
        TableName=PAIRING_TABLE_NAME,
        Key={"code": {"S": code}},
        ConsistentRead=True,
    )
    item = result.get("Item")

    if not item or int(item["expiresAt"]["N"]) <= int(time.time()):
        return None
    return item


def pairing_start(event):
    """アプリが呼ぶ。紐づけコードと、アプリだけが持つ合言葉(claimSecret)を返す

    claimSecretは、あとで端末用のトークンを受け取るときに必要。
    コードを画面で見ただけの人が、横取りできないようにする。

    ゲームは、appId とアプリのキー(ヘッダー X-App-Key)を送る。
    appId がない場合は、auto_diaryとして扱う(キーは要らない)。
    """
    data = parse_body(event.get("body"))
    label = clean_label(data.get("label"))

    app_id = data.get("appId") or DEFAULT_APP_ID

    if not isinstance(app_id, str) or app_id not in APPS:
        return response(400, {"error": "invalid_app"})

    # ゲームは、そのゲームのキーを持っていなければならない
    if APPS[app_id]["isGame"] and authenticate_app(event) != app_id:
        return response(403, {"error": "invalid_app"})

    claim_secret = secrets.token_urlsafe(32)
    now = int(time.time())
    expires_at = now + PAIRING_CODE_TTL_SECONDS

    for _ in range(5):
        code = f"{secrets.randbelow(10**6):06d}"

        try:
            dynamodb.put_item(
                TableName=PAIRING_TABLE_NAME,
                Item={
                    "code": {"S": code},
                    "status": {"S": "pending"},
                    "claimSecretHash": {"S": sha256_hex(claim_secret)},
                    "label": {"S": label},
                    "appId": {"S": app_id},
                    "expiresAt": {"N": str(expires_at)},
                },
                # 他の人が使用中のコードとは、重ならないようにする
                ConditionExpression="attribute_not_exists(code) OR expiresAt <= :now",
                ExpressionAttributeValues={":now": {"N": str(now)}},
            )
        except ClientError as e:
            if error_code(e) == "ConditionalCheckFailedException":
                continue
            raise

        return response(200, {
            "code": code,
            "claimSecret": claim_secret,
            "expiresAt": expires_at,
        })

    return response(503, {"error": "try_again"})


def pairing_lookup(body):
    """Webが呼ぶ。入力されたコードが、どの端末のものかを確認する(確定はしない)"""
    item = read_pairing(parse_body(body).get("code"))

    if not item or item["status"]["S"] != "pending":
        return response(404, {"error": "invalid_code"})

    return response(200, {
        "label": item["label"]["S"],
        "appId": app_id_of(item),
        "appName": APPS.get(app_id_of(item), {}).get("name", "アプリ"),
    })


def is_pending(item):
    """Webで確定したが、アプリがまだトークンを受け取っていない端末か"""
    return "pendingUntil" in item


def is_expired_pending(item):
    """受け取り前のまま、期限(pendingUntil)が過ぎた端末(一覧にも、数にも入れない)"""
    until = item.get("pendingUntil")
    return until is not None and int(until["N"]) <= int(time.time())


def linked_apps(account_id):
    """そのアカウントに、紐づけが済んでいる(トークンを受け取った)アプリのID"""
    result = dynamodb.query(
        TableName=DEVICES_TABLE_NAME,
        IndexName="accountId-index",
        KeyConditionExpression="accountId = :a",
        ExpressionAttributeValues={":a": {"S": account_id}},
    )
    return {
        app_id_of(item)
        for item in result["Items"]
        if "tokenHash" in item and not is_pending(item)
    }


def count_devices(account_id, app_id):
    """そのアカウントで、そのアプリに紐づいている端末の数(受け取り前の端末も含む)"""
    result = dynamodb.query(
        TableName=DEVICES_TABLE_NAME,
        IndexName="accountId-index",
        KeyConditionExpression="accountId = :a",
        ExpressionAttributeValues={":a": {"S": account_id}},
    )
    return sum(
        1
        for item in result["Items"]
        if app_id_of(item) == app_id and not is_expired_pending(item)
    )


def pairing_confirm(account_id, body):
    """Webが呼ぶ。ログイン中のアカウントと、コードの端末を結ぶ"""
    code = parse_body(body).get("code")
    pairing = read_pairing(code)

    if pairing is None:
        return response(404, {"error": "invalid_code"})

    if count_devices(account_id, app_id_of(pairing)) >= MAX_DEVICES:
        return response(409, {"error": "device_limit", "maxDevices": MAX_DEVICES})

    # 次の2つを、1回のトランザクションで行う(間に、アプリの受け取りが割り込まないように)
    #   1. コードを確定済みにして、アカウントと、これから作る端末のIDを結ぶ
    #   2. 端末の行を先に作る(トークンは、アプリが受け取るときに入れる)
    # 端末の行を、確定のときに作っておくと、アプリが背面で止まっていても、
    # Webの端末一覧に、すぐ出る。受け取り前の端末には、期限(pendingUntil)を付ける。
    device_id = uuid.uuid4().hex
    now = int(time.time())

    try:
        dynamodb.transact_write_items(TransactItems=[
            {
                "Update": {
                    "TableName": PAIRING_TABLE_NAME,
                    "Key": {"code": {"S": code}},
                    # 期限内で、まだ誰にも確定されていないコードだけが、対象
                    "ConditionExpression": "#s = :pending AND expiresAt > :now",
                    "UpdateExpression": "SET #s = :linked, accountId = :a, deviceId = :d",
                    "ExpressionAttributeNames": {"#s": "status"},
                    "ExpressionAttributeValues": {
                        ":pending": {"S": "pending"},
                        ":linked": {"S": "linked"},
                        ":a": {"S": account_id},
                        ":d": {"S": device_id},
                        ":now": {"N": str(now)},
                    },
                }
            },
            {
                "Put": {
                    "TableName": DEVICES_TABLE_NAME,
                    "Item": {
                        "deviceId": {"S": device_id},
                        "accountId": {"S": account_id},
                        "label": pairing["label"],
                        "appId": {"S": app_id_of(pairing)},
                        "createdAt": {"N": str(now)},
                        # 受け取り前の期限は、コード自身の期限にそろえる
                        # (コードの期限が切れて受け取れなくなったら、すぐ一覧から消える)
                        "pendingUntil": {"N": str(int(pairing["expiresAt"]["N"]))},
                    },
                }
            },
        ])
    except ClientError as e:
        if error_code(e) == "TransactionCanceledException":
            reasons = e.response.get("CancellationReasons", [])
            if any(r.get("Code") == "ConditionalCheckFailed" for r in reasons):
                return response(404, {"error": "invalid_code"})
        raise

    return response(200, {"linked": True})


def pairing_claim(body):
    """アプリが呼ぶ。紐づけが済んでいれば、端末用のトークンを1回だけ渡す

    トークンは `<端末ID>.<秘密の文字列>` の形。サーバーには、秘密の文字列の
    ハッシュだけを保存する(漏れても、元のトークンは分からない)。
    """
    data = parse_body(body)
    claim_secret = data.get("claimSecret")
    item = read_pairing(data.get("code"))

    if (
        item is None
        or not isinstance(claim_secret, str)
        or not hmac.compare_digest(
            item["claimSecretHash"]["S"], sha256_hex(claim_secret)
        )
    ):
        return response(404, {"status": "expired"})

    if item["status"]["S"] == "pending":
        return response(202, {"status": "pending"})

    # 確定済み。コードを使い切りにして(削除して)、端末を登録する
    try:
        dynamodb.delete_item(
            TableName=PAIRING_TABLE_NAME,
            Key={"code": item["code"]},
            ConditionExpression="claimSecretHash = :h AND #s = :linked",
            ExpressionAttributeNames={"#s": "status"},
            ExpressionAttributeValues={
                ":h": {"S": sha256_hex(claim_secret)},
                ":linked": {"S": "linked"},
            },
        )
    except ClientError as e:
        if error_code(e) == "ConditionalCheckFailedException":
            return response(404, {"status": "expired"})
        raise

    device_secret = secrets.token_urlsafe(32)
    device_id = item.get("deviceId", {}).get("S")

    if device_id:
        # 確定のときに作っておいた端末の行に、トークンを入れる(受け取り前の印を消す)
        try:
            dynamodb.update_item(
                TableName=DEVICES_TABLE_NAME,
                Key={"deviceId": {"S": device_id}},
                ConditionExpression="attribute_exists(deviceId)",
                UpdateExpression="SET tokenHash = :h REMOVE pendingUntil",
                ExpressionAttributeValues={":h": {"S": sha256_hex(device_secret)}},
            )
        except ClientError as e:
            if error_code(e) == "ConditionalCheckFailedException":
                # 受け取る前に、Webの端末一覧から解除された
                return response(404, {"status": "expired"})
            raise
    else:
        # 端末の行を確定のときに作っていない、昔の流れ(互換)。受け取りのときに作る
        device_id = uuid.uuid4().hex
        dynamodb.put_item(
            TableName=DEVICES_TABLE_NAME,
            Item={
                "deviceId": {"S": device_id},
                "accountId": item["accountId"],
                "tokenHash": {"S": sha256_hex(device_secret)},
                "label": item["label"],
                "appId": {"S": app_id_of(item)},
                "createdAt": {"N": str(int(time.time()))},
            },
        )

    return response(200, {
        "status": "linked",
        "deviceToken": f"{device_id}.{device_secret}",
    })


def list_devices(account_id):
    result = dynamodb.query(
        TableName=DEVICES_TABLE_NAME,
        IndexName="accountId-index",
        KeyConditionExpression="accountId = :a",
        ExpressionAttributeValues={":a": {"S": account_id}},
    )
    devices = sorted(
        (
            {
                "deviceId": item["deviceId"]["S"],
                "label": item["label"]["S"],
                "appId": app_id_of(item),
                "appName": APPS.get(app_id_of(item), {}).get("name", "アプリ"),
                "createdAt": int(item["createdAt"]["N"]),
                # Webで確定したが、アプリがまだトークンを受け取っていない
                "pending": is_pending(item),
            }
            for item in result["Items"]
            if not is_expired_pending(item)
        ),
        key=lambda d: d["createdAt"],
    )
    return response(200, {"devices": devices, "maxDevices": MAX_DEVICES})


def delete_device(account_id, device_id):
    if not isinstance(device_id, str) or not re.match(r"^[0-9a-f]{32}$", device_id):
        return response(404, {"error": "not_found"})

    try:
        dynamodb.delete_item(
            TableName=DEVICES_TABLE_NAME,
            Key={"deviceId": {"S": device_id}},
            # 自分の端末だけを、解除できる
            ConditionExpression="accountId = :a",
            ExpressionAttributeValues={":a": {"S": account_id}},
        )
    except ClientError as e:
        if error_code(e) == "ConditionalCheckFailedException":
            return response(404, {"error": "not_found"})
        raise

    return response(200, {"deleted": True})


# ---------- アカウントの削除

# 削除するには、この秒数以内に、パスワードを入れてログインし直している必要がある
# (ログインしたままの端末を、他の人に操作されても、消されないようにする)
DELETE_RECENT_LOGIN_SECONDS = 300


def logged_in_recently(event):
    """直近にパスワードでログインし直したか(トークンの auth_time = ログインした時刻)"""
    claims = event["requestContext"]["authorizer"]["jwt"]["claims"]
    try:
        auth_time = int(float(claims.get("auth_time")))
    except (TypeError, ValueError):
        return False
    return 0 <= int(time.time()) - auth_time <= DELETE_RECENT_LOGIN_SECONDS


def batch_delete(table_name, keys):
    """25件ずつ、まとめて削除する(処理しきれなかった分は、やり直す)"""
    for start in range(0, len(keys), 25):
        pending = {
            table_name: [{"DeleteRequest": {"Key": key}} for key in keys[start:start + 25]]
        }
        for _ in range(10):
            result = dynamodb.batch_write_item(RequestItems=pending)
            pending = result.get("UnprocessedItems") or {}
            if not pending:
                break
        else:
            raise RuntimeError("batch_delete: 削除しきれませんでした")


def query_keys(account_id, table_name, key_names, index_name=None):
    """アカウントの行のキーを、すべて取り出す(1回で読み切れないときは、続きを読む)"""
    query = {
        "TableName": table_name,
        "KeyConditionExpression": "accountId = :a",
        "ExpressionAttributeValues": {":a": {"S": account_id}},
        "ProjectionExpression": ", ".join(f"#{n}" for n in key_names),
        "ExpressionAttributeNames": {f"#{n}": n for n in key_names},
    }
    if index_name:
        query["IndexName"] = index_name

    keys = []
    while True:
        result = dynamodb.query(**query)
        keys.extend({n: item[n] for n in key_names} for item in result["Items"])
        last = result.get("LastEvaluatedKey")
        if not last:
            return keys
        query["ExclusiveStartKey"] = last


def pairing_codes_of(account_id):
    """そのアカウントに結ばれた、紐づけコード(10分で消える一時的なもの)"""
    codes = []
    scan = {
        "TableName": PAIRING_TABLE_NAME,
        "FilterExpression": "accountId = :a",
        "ExpressionAttributeValues": {":a": {"S": account_id}},
        "ProjectionExpression": "#c",
        "ExpressionAttributeNames": {"#c": "code"},
    }
    while True:
        result = dynamodb.scan(**scan)
        codes.extend({"code": item["code"]} for item in result["Items"])
        last = result.get("LastEvaluatedKey")
        if not last:
            return codes
        scan["ExclusiveStartKey"] = last


def delete_account(event, account_id):
    """アカウントと、そのポイントのデータをすべて消す(元に戻せない)

    消すもの: 残高・ポイントの履歴・紐づけた端末・紐づけコード・Cognitoのアカウント。
    成果の二重付与を防ぐ記録(grantsテーブル)は、アカウントのIDだけが入っていて、
    保存期間(最長30日)が過ぎると自動で消える。
    Cognitoのアカウントは、最後に消す(途中で失敗しても、もう一度、削除をやり直せる)。
    """
    if not USER_POOL_ID:
        # 設定がないまま、データだけ消してしまわないよう、最初に確認する
        print("error: USER_POOL_ID が設定されていません")
        return response(500, {"error": "internal_error"})

    if not logged_in_recently(event):
        return response(403, {"error": "recent_login_required"})

    batch_delete(DEVICES_TABLE_NAME, query_keys(
        account_id, DEVICES_TABLE_NAME, ["deviceId"], index_name="accountId-index",
    ))
    batch_delete(PAIRING_TABLE_NAME, pairing_codes_of(account_id))
    batch_delete(LEDGER_TABLE_NAME, query_keys(
        account_id, LEDGER_TABLE_NAME, ["accountId", "entryId"],
    ))
    batch_delete(TABLE_NAME, [{"accountId": {"S": account_id}}])

    try:
        cognito.admin_delete_user(UserPoolId=USER_POOL_ID, Username=account_id)
    except ClientError as e:
        # すでに消えているときは、成功として扱う
        if error_code(e) != "UserNotFoundException":
            raise

    return response(200, {"deleted": True})


# ---------- ポイントの履歴

# 1回に返す件数
HISTORY_PAGE_SIZE = 50

# 履歴の行のキー(時刻のミリ秒13桁 # 乱数32桁)。続きの取得に使う
ENTRY_ID_PATTERN = re.compile(r"^\d{13}#[0-9a-f]{32}$")

HISTORY_TYPE_LABELS = {
    "exchange": "トークンに交換",
    # 動作確認用のポイント追加は、なくなった。以前に残った履歴の表示のために、名前だけ残す
    "dev_grant": "テスト用のポイント追加",
}


def event_label(app_id, event_type):
    rule = rule_for(app_id, event_type) or {}
    return rule.get("label", event_type)


def history_label(item):
    """履歴の1行に出す名前"""
    kind = item["type"]["S"]

    if kind == "game_grant":
        app_id = item["appId"]["S"]
        app_name = APPS.get(app_id, {}).get("name", "ゲーム")
        return f"{app_name}: {event_label(app_id, item['eventType']['S'])}"

    label = HISTORY_TYPE_LABELS.get(kind, kind)

    # auto_diary以外のアプリに交換したときは、アプリの名前を付ける
    if kind == "exchange" and "appId" in item:
        app_name = APPS.get(item["appId"]["S"], {}).get("name")
        if app_name:
            return f"{label}({app_name})"

    return label


def history_game(item):
    """ゲームで付いた行は、ゲームと成果の種類も返す(ページが、その言語の名前にする)"""
    if item["type"]["S"] != "game_grant":
        return {}
    return {"appId": item["appId"]["S"], "eventType": item["eventType"]["S"]}


def history(account_id, params):
    """ポイントの履歴を、新しい順に返す

    1回に HISTORY_PAGE_SIZE 件。続きがあるときだけ next を返す
    (次の呼び出しで ?next=<next> を付けると、その続きから返す)。
    """
    start_key = None
    cursor = (params or {}).get("next")

    if cursor is not None:
        if not isinstance(cursor, str) or not ENTRY_ID_PATTERN.match(cursor):
            return response(400, {"error": "invalid_cursor"})

        start_key = {"accountId": {"S": account_id}, "entryId": {"S": cursor}}

    query = {
        "TableName": LEDGER_TABLE_NAME,
        "KeyConditionExpression": "accountId = :a",
        "ExpressionAttributeValues": {":a": {"S": account_id}},
        "ScanIndexForward": False,
        # 続きがあるかを知るため、1件多く読む
        "Limit": HISTORY_PAGE_SIZE + 1,
    }
    if start_key:
        query["ExclusiveStartKey"] = start_key

    items = dynamodb.query(**query)["Items"]
    has_more = len(items) > HISTORY_PAGE_SIZE
    items = items[:HISTORY_PAGE_SIZE]

    body = {
        "entries": [
            {
                "id": item["entryId"]["S"],
                "type": item["type"]["S"],
                "label": history_label(item),
                **history_game(item),
                "points": int(item["pointsDelta"]["N"]),
                "tokens": int(item["tokensDelta"]["N"]),
                "createdAt": int(item["createdAt"]["N"]),
            }
            for item in items
        ]
    }
    if has_more:
        body["next"] = items[-1]["entryId"]["S"]

    return response(200, body)


# ---------- ゲームの成果(ポイントを付ける)

def today_jst():
    return datetime.now(JST).strftime("%Y-%m-%d")


def rule_for(app_id, event_type):
    rules = APP_EVENT_RULES.get(app_id, {})
    return rules.get(event_type) or EVENT_RULES.get(event_type)


def device_of_token(token):
    """端末用のトークンから、端末の行を返す(正しくなければ None)"""
    if not isinstance(token, str):
        return None

    device_id, dot, secret = token.partition(".")

    if not dot or not device_id or not secret:
        return None

    item = dynamodb.get_item(
        TableName=DEVICES_TABLE_NAME,
        Key={"deviceId": {"S": device_id}},
    ).get("Item")

    # アプリがまだトークンを受け取っていない端末(tokenHashがない)は、使えない
    if item is None or "tokenHash" not in item or not hmac.compare_digest(
        item["tokenHash"]["S"], sha256_hex(secret)
    ):
        return None

    return item


def unlink_self(event):
    """アプリが呼ぶ。端末用のトークンを持つ端末自身が、紐づけを解除する

    Webの端末一覧からも消える。トークンを持っていることが、本人の証明になる。
    """
    device = device_of_token(header_of(event, "x-device-token"))

    if device is None:
        return response(401, {"error": "invalid_device_token"})

    dynamodb.delete_item(
        TableName=DEVICES_TABLE_NAME,
        Key={"deviceId": device["deviceId"]},
    )

    return response(200, {"unlinked": True})


def rules_for_app(app_id):
    """そのゲームで、ポイントが貯まるケース(成果の名前 → ルール)

    ゲーム別のルールがあれば、それだけ。なければ、共通のルール。
    """
    return APP_EVENT_RULES.get(app_id) or EVENT_RULES


def list_rules():
    """Webのゲーム紹介が、「ポイントが貯まるケース」の表を作るための一覧

    ログインは要らない(誰でも見られる)。ポイントの量や回数の上限は、ここにある
    ルールが、そのまま使われる。数字を変えたら、このAPIの応答も、自動で変わる。
    """
    games = []

    for app_id, app in APPS.items():
        if not app["isGame"]:
            continue

        events = []
        for event_type, rule in rules_for_app(app_id).items():
            item = {
                "type": event_type,
                "label": rule.get("label", event_type),
                "points": rule["points"],
            }
            # 回数の上限があるときだけ、付ける
            for key in ("maxPerDay", "maxTotal"):
                if key in rule:
                    item[key] = rule[key]
            events.append(item)

        games.append({"appId": app_id, "name": app["name"], "events": events})

    result = response(200, {"games": games})
    # ブラウザや CloudFront に、少しの間、覚えておいてもらう(数字を変えたら、数分で反映される)
    result["headers"]["Cache-Control"] = "public, max-age=300"
    return result


def device_status(event):
    """アプリが呼ぶ。端末用のトークンが、まだ紐づけられているかを確かめる

    Webで解除されたかどうかを、アプリが成果を送る前に知るために使う(ポイントは付かない)。
    紐づけが生きていれば200、解除されている・トークンが正しくなければ401。
    """
    device = device_of_token(header_of(event, "x-device-token"))

    if device is None:
        return response(401, {"error": "invalid_device_token"})

    return response(200, {"linked": True})


def token_device(event):
    """トークンの窓口を呼んだ端末と、そのアプリのIDを返す(errorがあれば、返す応答)

    どのアプリの残高かは、リクエストの本文ではなく、端末用トークンの appId で決まる。
    ゲームには、トークンの残高はない。
    """
    device = device_of_token(header_of(event, "x-device-token"))

    if device is None:
        return None, None, response(401, {"error": "invalid_device_token"})

    app_id = app_id_of(device)

    if app_id not in APPS or APPS[app_id]["isGame"]:
        return None, None, response(403, {"error": "app_not_supported"})

    return device, app_id, None


def token_balance(event):
    """アプリが呼ぶ。そのアプリのトークンの残高を返す"""
    device, app_id, error = token_device(event)

    if error:
        return error

    result = dynamodb.get_item(
        TableName=TABLE_NAME,
        Key={"accountId": device["accountId"]},
        ConsistentRead=True,
    )

    return response(200, {
        "appId": app_id,
        "tokenBalance": tokens_of(result.get("Item") or {}, app_id),
    })


def consume_tokens(event):
    """アプリが呼ぶ。使った分のトークンを減らす

    AIの使用量は、返事ができたあとに分かる。残高が足りないときは、エラーにせず、
    0まで減らして、実際に減らした量(consumed)を返す(マイナスにはならない)。
    同じ requestId は、1回しか減らさない(送り直しても、二重に減らない)。
    """
    device, app_id, error = token_device(event)

    if error:
        return error

    data = parse_body(event.get("body"))
    tokens = to_int(data.get("tokens"))
    request_id = data.get("requestId")

    if tokens is None or tokens < 1:
        return response(400, {"error": "invalid_tokens"})

    if not isinstance(request_id, str) or not EVENT_ID_PATTERN.match(request_id):
        return response(400, {"error": "invalid_request_id"})

    account_id = device["accountId"]["S"]
    field = token_field(app_id)
    marker_key = f"use#{account_id}#{app_id}#{request_id}"

    # 同時に別の処理が残高を変えたときは、読み直してやり直す
    for _ in range(CONSUME_RETRIES):
        item = dynamodb.get_item(
            TableName=TABLE_NAME,
            Key={"accountId": {"S": account_id}},
            ConsistentRead=True,
        ).get("Item") or {}
        balance = tokens_of(item, app_id)
        consumed = min(tokens, balance)
        now = int(time.time())

        items = [
            {
                "Put": {
                    "TableName": GRANTS_TABLE_NAME,
                    "Item": {
                        "counterKey": {"S": marker_key},
                        "consumed": {"N": str(consumed)},
                        "expiresAt": {"N": str(now + EVENT_MARKER_TTL_SECONDS)},
                    },
                    "ConditionExpression": "attribute_not_exists(counterKey)",
                }
            }
        ]
        if consumed > 0:
            items.insert(0, {
                "Update": {
                    "TableName": TABLE_NAME,
                    "Key": {"accountId": {"S": account_id}},
                    "UpdateExpression": f"SET {field} = {field} - :c",
                    "ConditionExpression": f"{field} >= :c",
                    "ExpressionAttributeValues": {":c": {"N": str(consumed)}},
                }
            })

        try:
            dynamodb.transact_write_items(TransactItems=items)
        except ClientError as e:
            if error_code(e) != "TransactionCanceledException":
                raise

            reasons = e.response.get("CancellationReasons", [])
            marker_reason = reasons[-1] if reasons else {}

            # 同じ requestId は、すでに減らした。そのときの量を返す(二重には減らさない)
            if marker_reason.get("Code") == "ConditionalCheckFailed":
                marker = dynamodb.get_item(
                    TableName=GRANTS_TABLE_NAME,
                    Key={"counterKey": {"S": marker_key}},
                    ConsistentRead=True,
                ).get("Item") or {}
                current = dynamodb.get_item(
                    TableName=TABLE_NAME,
                    Key={"accountId": {"S": account_id}},
                    ConsistentRead=True,
                ).get("Item") or {}
                return response(200, {
                    "consumed": int(marker.get("consumed", {}).get("N", "0")),
                    "tokenBalance": tokens_of(current, app_id),
                })

            continue  # 残高が変わった。読み直す

        return response(200, {
            "consumed": consumed,
            "tokenBalance": balance - consumed,
        })

    return response(409, {"error": "try_again"})


def grant_event(event):
    """ゲームが呼ぶ。成果の種類を受け取り、サーバーが決めた量のポイントを付ける

    ゲームがポイントの量を送ることはない。次の4つを、1回のトランザクションで行う。
      1. 同じ eventId の二重付与を防ぐ記録
      2. 成果ごとの回数の上限(1日・生涯)の確認と記録
      3. 1日の合計の上限(DAILY_POINTS_CEILING)の確認と記録
      4. ポイントの加算と、履歴の記録
    上限に達した場合などは、エラーにせず、granted: 0 と理由を返す。
    """
    app_id = authenticate_app(event)

    if app_id is None:
        return response(401, {"error": "invalid_app"})

    device = device_of_token(header_of(event, "x-device-token"))

    if device is None:
        return response(401, {"error": "invalid_device_token"})

    # 別のアプリの端末用トークンでは、ポイントを付けられない
    if app_id_of(device) != app_id:
        return response(403, {"error": "app_mismatch"})

    data = parse_body(event.get("body"))
    event_id = data.get("eventId")
    event_type = data.get("type")

    if not isinstance(event_id, str) or not EVENT_ID_PATTERN.match(event_id):
        return response(400, {"error": "invalid_event_id"})

    rule = rule_for(app_id, event_type) if isinstance(event_type, str) else None

    if rule is None:
        return response(400, {"error": "unknown_event"})

    account_id = device["accountId"]["S"]
    points = rule["points"]
    now = int(time.time())
    day = today_jst()
    zero = {":zero": {"N": "0"}}

    def counter(key, update, condition, values, ttl):
        item = {
            "Update": {
                "TableName": GRANTS_TABLE_NAME,
                "Key": {"counterKey": {"S": key}},
                "UpdateExpression": update + (" SET expiresAt = :ttl" if ttl else ""),
                "ExpressionAttributeValues": {
                    **values,
                    **({":ttl": {"N": str(now + ttl)}} if ttl else {}),
                },
            }
        }
        if condition:
            item["Update"]["ConditionExpression"] = condition
        return item

    if points > DAILY_POINTS_CEILING:
        return response(200, {"granted": 0, "reason": "daily_ceiling"})

    # 名前 → トランザクションの項目(失敗した項目から、理由を判断する)
    items = [
        ("event", {
            "Put": {
                "TableName": GRANTS_TABLE_NAME,
                "Item": {
                    "counterKey": {"S": f"evt#{account_id}#{app_id}#{event_id}"},
                    "expiresAt": {"N": str(now + EVENT_MARKER_TTL_SECONDS)},
                },
                "ConditionExpression": "attribute_not_exists(counterKey)",
            }
        }),
    ]

    if "maxPerDay" in rule:
        items.append(("per_day", counter(
            f"day#{account_id}#{day}#{app_id}#{event_type}",
            "ADD cnt :one",
            "attribute_not_exists(cnt) OR cnt < :max",
            {":one": {"N": "1"}, ":max": {"N": str(rule["maxPerDay"])}},
            DAILY_COUNTER_TTL_SECONDS,
        )))

    if "maxTotal" in rule:
        items.append(("total", counter(
            f"life#{account_id}#{app_id}#{event_type}",
            "ADD cnt :one",
            "attribute_not_exists(cnt) OR cnt < :max",
            {":one": {"N": "1"}, ":max": {"N": str(rule["maxTotal"])}},
            None,
        )))

    items.append(("ceiling", counter(
        f"sum#{account_id}#{day}",
        "ADD pts :p",
        "attribute_not_exists(pts) OR pts <= :room",
        {
            ":p": {"N": str(points)},
            ":room": {"N": str(DAILY_POINTS_CEILING - points)},
        },
        DAILY_COUNTER_TTL_SECONDS,
    )))

    items.append(("balance", {
        "Update": {
            "TableName": TABLE_NAME,
            "Key": {"accountId": {"S": account_id}},
            "UpdateExpression": (
                "ADD points :p "
                "SET tokens = if_not_exists(tokens, :zero), "
                "createdAt = if_not_exists(createdAt, :now)"
            ),
            "ExpressionAttributeValues": {
                ":p": {"N": str(points)},
                ":zero": zero[":zero"],
                ":now": {"N": str(now)},
            },
        }
    }))

    items.append(("ledger", {
        "Put": {
            "TableName": LEDGER_TABLE_NAME,
            "Item": {
                "accountId": {"S": account_id},
                "entryId": {"S": f"{int(time.time() * 1000):013d}#{uuid.uuid4().hex}"},
                "type": {"S": "game_grant"},
                "appId": {"S": app_id},
                "eventType": {"S": event_type},
                "pointsDelta": {"N": str(points)},
                "tokensDelta": {"N": "0"},
                "createdAt": {"N": str(now)},
            },
        }
    }))

    try:
        dynamodb.transact_write_items(TransactItems=[item for _, item in items])
    except ClientError as e:
        if error_code(e) != "TransactionCanceledException":
            raise

        reasons = e.response.get("CancellationReasons", [])
        failed = [
            name
            for (name, _), reason in zip(items, reasons)
            if reason.get("Code") == "ConditionalCheckFailed"
        ]

        # 同じeventIdは、すでに付けた。成功したときと同じ扱い(送り直しを許す)
        if "event" in failed:
            return response(200, {"granted": 0, "reason": "duplicate"})

        if "per_day" in failed or "total" in failed:
            return response(200, {"granted": 0, "reason": "event_limit"})

        if "ceiling" in failed:
            return response(200, {"granted": 0, "reason": "daily_ceiling"})

        raise

    return response(200, {
        "granted": points,
        "points": read_balance(account_id)["points"],
    })


def lambda_handler(event, context):
    try:
        route = event["routeKey"]

        # ログインなしで呼ばれるもの(アプリから)
        if route == "POST /pairing/start":
            return pairing_start(event)
        if route == "POST /pairing/claim":
            return pairing_claim(event.get("body"))
        if route == "POST /events":
            return grant_event(event)
        if route == "POST /device/unlink":
            return unlink_self(event)
        if route == "GET /device/status":
            return device_status(event)
        if route == "GET /rules":
            return list_rules()
        if route == "GET /tokens/balance":
            return token_balance(event)
        if route == "POST /tokens/consume":
            return consume_tokens(event)

        # ここから先は、ログインが必要。オーソライザーが付いていないと、
        # account_id_of が失敗して、エラーになる(何も実行されない)
        account_id = account_id_of(event)

        if route == "GET /me":
            balance = get_or_create(account_id)
            return response(200, with_links(balance, linked_apps(account_id)))

        if route == "DELETE /me":
            return delete_account(event, account_id)

        if route == "GET /history":
            return history(account_id, event.get("queryStringParameters"))

        if route == "POST /exchange":
            return exchange(account_id, event.get("body"))

        if route == "POST /pairing/lookup":
            return pairing_lookup(event.get("body"))

        if route == "POST /pairing/confirm":
            return pairing_confirm(account_id, event.get("body"))

        if route == "GET /devices":
            return list_devices(account_id)

        if route == "DELETE /devices/{deviceId}":
            device_id = (event.get("pathParameters") or {}).get("deviceId")
            return delete_device(account_id, device_id)

        return response(404, {"error": "not_found"})

    except Exception as e:
        print(f"error: {e!r}")
        return response(500, {"error": "internal_error"})
