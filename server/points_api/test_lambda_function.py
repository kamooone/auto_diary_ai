"""Lambdaの動作確認(AWSにつながず、DynamoDBを偽物に差し替えて行う)

  python3 -m unittest server/points_api/test_lambda_function.py
"""
import json
import os
import sys
import types
import unittest
from unittest import mock

os.environ["TABLE_NAME"] = "accounts"
os.environ["LEDGER_TABLE_NAME"] = "ledger"
os.environ["PAIRING_TABLE_NAME"] = "pairing"
os.environ["DEVICES_TABLE_NAME"] = "devices"

# boto3がなくても動かせるよう、偽物を先に登録する
fake_client = mock.MagicMock()
sys.modules["boto3"] = types.SimpleNamespace(client=lambda *a, **k: fake_client)

botocore = types.ModuleType("botocore")
exceptions = types.ModuleType("botocore.exceptions")


class ClientError(Exception):
    def __init__(self, response, operation):
        super().__init__(operation)
        self.response = response


exceptions.ClientError = ClientError
sys.modules["botocore"] = botocore
sys.modules["botocore.exceptions"] = exceptions

sys.path.insert(0, os.path.dirname(__file__))
import lambda_function as m  # noqa: E402


def event(route, body=None, path=None, logged_in=True, headers=None, auth_time=None):
    result = {
        "routeKey": route,
        "body": json.dumps(body) if body is not None else None,
        "pathParameters": path,
        "headers": headers or {},
        "requestContext": {},
    }
    if logged_in:
        claims = {"sub": "user-1"}
        if auth_time is not None:
            claims["auth_time"] = str(auth_time)
        result["requestContext"] = {"authorizer": {"jwt": {"claims": claims}}}
    return result


def call(route, body=None, path=None, logged_in=True, headers=None):
    result = m.lambda_handler(event(route, body, path, logged_in, headers), None)
    return result["statusCode"], json.loads(result["body"])


def conditional_failure(operation):
    return ClientError(
        {"Error": {"Code": "ConditionalCheckFailedException"}}, operation
    )


def pairing_item(
    status="pending", secret="s3cret", expires_in=300, account="user-1",
    app_id=None, device_id=None,
):
    item = {
        "code": {"S": "123456"},
        "status": {"S": status},
        "claimSecretHash": {"S": m.sha256_hex(secret)},
        "label": {"S": "Android"},
        "expiresAt": {"N": str(int(m.time.time()) + expires_in)},
    }
    if app_id:
        item["appId"] = {"S": app_id}
    if status == "linked":
        item["accountId"] = {"S": account}
    if device_id:
        # Webで確定したときに、先に作っておいた端末の行のID
        item["deviceId"] = {"S": device_id}
    return {"Item": item}


def balance_item(points, tokens):
    return {"Item": {"points": {"N": str(points)}, "tokens": {"N": str(tokens)}}}


def linked_device(app_id=None, received=True, pending=None):
    """端末の行。app_id がないのは、これまでの auto_diary の行"""
    item = {"deviceId": {"S": "d1"}}
    if app_id:
        item["appId"] = {"S": app_id}
    if received:
        item["tokenHash"] = {"S": "hash"}
    if pending is not None:
        item["pendingUntil"] = {"N": str(int(m.time.time()) + pending)}
    return item


def set_devices(test, *items):
    """このテストの間だけ、アカウントに紐づいている端末を決める"""
    before = fake_client.query.return_value
    test.addCleanup(setattr, fake_client.query, "return_value", before)
    fake_client.query.return_value = {"Items": list(items)}


class ExchangeTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.get_item.return_value = balance_item(0, 12000)
        set_devices(self, linked_device())

    def call(self, body):
        result = m.lambda_handler(event("POST /exchange", body), None)
        return result["statusCode"], json.loads(result["body"])

    def test_最低ポイントはなく_1ポイントから交換できる(self):
        fake_client.get_item.return_value = balance_item(0, 1)
        status, body = self.call({"points": 1})
        self.assertEqual(status, 200)

        update = fake_client.transact_write_items.call_args.kwargs["TransactItems"][0]["Update"]
        self.assertEqual(update["ExpressionAttributeValues"][":points"], {"N": "1"})
        self.assertEqual(update["ExpressionAttributeValues"][":tokens"], {"N": "1"})

    def test_最低ポイントの設定を上げれば_それ未満は交換できない(self):
        # 設定(MIN_EXCHANGE_POINTS)で、最低ポイントを決められる
        with mock.patch.object(m, "MIN_EXCHANGE_POINTS", 100):
            status, body = self.call({"points": 99})
        self.assertEqual((status, body["error"]), (400, "below_minimum"))
        fake_client.transact_write_items.assert_not_called()

    def test_整数以外は受け付けない(self):
        for bad in ("10000", 10000.5, True, None, -5, 0):
            status, body = self.call({"points": bad})
            self.assertEqual((status, body["error"]), (400, "invalid_points"), bad)
        fake_client.transact_write_items.assert_not_called()

    def test_交換すると残高と履歴を同時に更新する(self):
        status, body = self.call({"points": 12000, "requestId": "abc"})
        self.assertEqual(status, 200)
        self.assertEqual(body["tokens"], 12000)

        args = fake_client.transact_write_items.call_args.kwargs
        update = args["TransactItems"][0]["Update"]
        put = args["TransactItems"][1]["Put"]
        self.assertEqual(update["ConditionExpression"], "points >= :points")
        self.assertEqual(update["ExpressionAttributeValues"][":tokens"], {"N": "12000"})
        self.assertEqual(put["Item"]["pointsDelta"], {"N": "-12000"})
        self.assertEqual(put["Item"]["tokensDelta"], {"N": "12000"})
        self.assertEqual(args["ClientRequestToken"], "abc")

        # DynamoDBは、式で使っていない値が渡されるとエラーにする
        expressions = update["UpdateExpression"] + " " + update["ConditionExpression"]
        for name in update["ExpressionAttributeValues"]:
            self.assertIn(name, expressions)

    def test_ポイントが足りないときは交換されない(self):
        fake_client.transact_write_items.side_effect = ClientError(
            {
                "Error": {"Code": "TransactionCanceledException"},
                "CancellationReasons": [{"Code": "ConditionalCheckFailed"}, {"Code": "None"}],
            },
            "TransactWriteItems",
        )
        status, body = self.call({"points": 10000})
        self.assertEqual((status, body["error"]), (400, "insufficient_points"))

    def test_想定外のエラーは500(self):
        fake_client.transact_write_items.side_effect = ClientError(
            {"Error": {"Code": "ProvisionedThroughputExceededException"}},
            "TransactWriteItems",
        )
        status, body = self.call({"points": 10000})
        self.assertEqual((status, body["error"]), (500, "internal_error"))


class DevGrantRemovedTest(unittest.TestCase):
    def test_動作確認用のポイント追加の口は_もうない(self):
        fake_client.reset_mock(side_effect=True)
        result = m.lambda_handler(event("POST /dev/grant", {"amount": 10}), None)

        self.assertEqual(result["statusCode"], 404)
        fake_client.transact_write_items.assert_not_called()


class MeTest(unittest.TestCase):
    def test_交換のルールも返す(self):
        fake_client.update_item.return_value = {
            "Attributes": {"points": {"N": "5"}, "tokens": {"N": "0"}}
        }
        result = m.lambda_handler(event("GET /me"), None)
        body = json.loads(result["body"])
        self.assertEqual(body["points"], 5)
        self.assertEqual(body["exchange"], {"minPoints": 1, "tokensPerPoint": 1})


class PairingTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)

    def test_開始すると6桁のコードと合言葉を返し_合言葉はハッシュで保存する(self):
        status, body = call("POST /pairing/start", {"label": "Android"}, logged_in=False)
        self.assertEqual(status, 200)
        self.assertRegex(body["code"], r"^\d{6}$")

        item = fake_client.put_item.call_args.kwargs["Item"]
        self.assertEqual(item["claimSecretHash"]["S"], m.sha256_hex(body["claimSecret"]))
        self.assertNotIn(body["claimSecret"], json.dumps(item))

    def test_コードが重なったら作り直す(self):
        fake_client.put_item.side_effect = [conditional_failure("PutItem"), None]
        status, _ = call("POST /pairing/start", {}, logged_in=False)
        self.assertEqual(status, 200)
        self.assertEqual(fake_client.put_item.call_count, 2)

    def test_端末の名前は長さと文字を制限する(self):
        self.assertEqual(m.clean_label("A" * 100), "A" * m.MAX_LABEL_LENGTH)
        self.assertEqual(m.clean_label("a\nb"), "ab")
        self.assertEqual(m.clean_label(123), "アプリ")

    def test_不正な形のコードは調べずに無効(self):
        for bad in ("12345", "abcdef", "1234567", None, 123456):
            status, _ = call("POST /pairing/lookup", {"code": bad})
            self.assertEqual(status, 404, bad)
        fake_client.get_item.assert_not_called()

    def test_期限切れのコードは無効(self):
        fake_client.get_item.return_value = pairing_item(expires_in=-1)
        status, _ = call("POST /pairing/lookup", {"code": "123456"})
        self.assertEqual(status, 404)

    def test_確認すると端末の名前を返す(self):
        fake_client.get_item.return_value = pairing_item()
        status, body = call("POST /pairing/lookup", {"code": "123456"})
        self.assertEqual(status, 200)
        self.assertEqual(body["label"], "Android")
        # アプリIDがない行は、auto_diaryとして扱う
        self.assertEqual(body["appId"], "auto_diary")

    def test_確定するとアカウントに結ばれる(self):
        fake_client.get_item.return_value = pairing_item()
        fake_client.query.return_value = {"Items": []}
        status, _ = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual(status, 200)

        # コードの確定と、端末の行の作成は、1回のトランザクションで行う
        fake_client.update_item.assert_not_called()
        update, put = [
            list(item.values())[0]
            for item in fake_client.transact_write_items.call_args.kwargs["TransactItems"]
        ]
        values = update["ExpressionAttributeValues"]
        self.assertEqual(values[":a"], {"S": "user-1"})
        # 使っていない値や名前を渡すと、DynamoDBがエラーにする
        for name in values:
            self.assertIn(name, update["UpdateExpression"] + update["ConditionExpression"])

        # 端末の行は、トークンなし・受け取り前の期限つきで、先に作る
        device = put["Item"]
        self.assertEqual(put["TableName"], m.DEVICES_TABLE_NAME)
        self.assertEqual(device["deviceId"], values[":d"])
        self.assertEqual(device["accountId"], {"S": "user-1"})
        self.assertNotIn("tokenHash", device)
        # 受け取り前の期限は、紐づけコード自身の期限と同じ
        self.assertEqual(
            device["pendingUntil"],
            fake_client.get_item.return_value["Item"]["expiresAt"],
        )

    def test_端末が上限に達していると確定できない(self):
        fake_client.get_item.return_value = pairing_item()
        # アプリIDがない(これまでのauto_diary)端末も、auto_diaryとして数える
        fake_client.query.return_value = {
            "Items": [{"appId": {"S": "auto_diary"}}] * (m.MAX_DEVICES - 1)
            + [{}]
        }
        status, body = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual((status, body["error"]), (409, "device_limit"))
        fake_client.transact_write_items.assert_not_called()

    def test_期限切れの受け取り前の端末は_上限に数えない(self):
        fake_client.get_item.return_value = pairing_item()
        expired = {"appId": {"S": "auto_diary"}, "pendingUntil": {"N": "1"}}
        fake_client.query.return_value = {
            "Items": [{"appId": {"S": "auto_diary"}}] * (m.MAX_DEVICES - 1) + [expired]
        }
        status, _ = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual(status, 200)

    def test_期限内の受け取り前の端末は_上限に数える(self):
        fake_client.get_item.return_value = pairing_item()
        pending = {
            "appId": {"S": "auto_diary"},
            "pendingUntil": {"N": str(int(m.time.time()) + 300)},
        }
        fake_client.query.return_value = {
            "Items": [{"appId": {"S": "auto_diary"}}] * (m.MAX_DEVICES - 1) + [pending]
        }
        status, body = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual((status, body["error"]), (409, "device_limit"))

    def test_先に確定されたコードは二重に確定できない(self):
        fake_client.get_item.return_value = pairing_item()
        fake_client.query.return_value = {"Items": []}
        fake_client.transact_write_items.side_effect = ClientError(
            {
                "Error": {"Code": "TransactionCanceledException"},
                "CancellationReasons": [{"Code": "ConditionalCheckFailed"}, {"Code": "None"}],
            },
            "TransactWriteItems",
        )
        status, _ = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual(status, 404)

    def test_確定が失敗したときは_コードも端末の行も変えない(self):
        # 1回のトランザクションなので、片方だけが成功することはない
        fake_client.get_item.return_value = pairing_item()
        fake_client.query.return_value = {"Items": []}
        fake_client.transact_write_items.side_effect = ClientError(
            {"Error": {"Code": "InternalServerError"}}, "TransactWriteItems"
        )
        status, _ = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual(status, 500)
        fake_client.put_item.assert_not_called()
        fake_client.update_item.assert_not_called()

    def test_未確定のうちは待つ(self):
        fake_client.get_item.return_value = pairing_item("pending")
        status, body = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "s3cret"},
            logged_in=False,
        )
        self.assertEqual((status, body["status"]), (202, "pending"))
        fake_client.put_item.assert_not_called()

    def test_合言葉が違うとトークンを渡さない(self):
        fake_client.get_item.return_value = pairing_item("linked")
        status, _ = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "wrong"},
            logged_in=False,
        )
        self.assertEqual(status, 404)
        fake_client.put_item.assert_not_called()

    def test_確定済みなら端末を登録してトークンを渡す(self):
        fake_client.get_item.return_value = pairing_item("linked")
        status, body = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "s3cret"},
            logged_in=False,
        )
        self.assertEqual((status, body["status"]), (200, "linked"))

        device_id, secret = body["deviceToken"].split(".")
        fake_client.delete_item.assert_called_once()  # コードは使い切り
        device = fake_client.put_item.call_args.kwargs["Item"]
        self.assertEqual(device["deviceId"], {"S": device_id})
        self.assertEqual(device["accountId"], {"S": "user-1"})
        self.assertEqual(device["tokenHash"], {"S": m.sha256_hex(secret)})
        self.assertNotIn(secret, json.dumps(device))

    def test_確定のときに作った端末の行に_トークンを入れて渡す(self):
        fake_client.get_item.return_value = pairing_item("linked", device_id="d" * 32)
        status, body = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "s3cret"},
            logged_in=False,
        )
        self.assertEqual((status, body["status"]), (200, "linked"))

        device_id, secret = body["deviceToken"].split(".")
        self.assertEqual(device_id, "d" * 32)
        fake_client.delete_item.assert_called_once()  # コードは使い切り
        fake_client.put_item.assert_not_called()  # 端末の行は、作り直さない

        update = fake_client.update_item.call_args.kwargs
        self.assertEqual(update["TableName"], m.DEVICES_TABLE_NAME)
        self.assertEqual(update["Key"], {"deviceId": {"S": device_id}})
        self.assertEqual(update["ExpressionAttributeValues"][":h"], {"S": m.sha256_hex(secret)})
        # 受け取り前の印(期限)を消す。消さないと、期限が来たときに、使用中の端末が消える
        self.assertIn("REMOVE pendingUntil", update["UpdateExpression"])
        self.assertNotIn(secret, json.dumps(update["ExpressionAttributeValues"]))

    def test_受け取る前にWebで解除された端末は_期限切れにする(self):
        fake_client.get_item.return_value = pairing_item("linked", device_id="d" * 32)
        fake_client.update_item.side_effect = conditional_failure("UpdateItem")
        status, body = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "s3cret"},
            logged_in=False,
        )
        self.assertEqual((status, body["status"]), (404, "expired"))

    def test_トークンは1回しか渡さない(self):
        fake_client.get_item.return_value = pairing_item("linked")
        fake_client.delete_item.side_effect = conditional_failure("DeleteItem")
        status, _ = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "s3cret"},
            logged_in=False,
        )
        self.assertEqual(status, 404)
        fake_client.put_item.assert_not_called()

    def test_ログインが必要なルートは_ログインなしでは動かない(self):
        for route in ("GET /me", "POST /pairing/confirm", "GET /devices"):
            status, _ = call(route, {}, logged_in=False)
            self.assertEqual(status, 500, route)
        fake_client.update_item.assert_not_called()


class DevicesTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)

    def test_自分の端末だけを新しい順でなく古い順に一覧する(self):
        fake_client.query.return_value = {
            "Items": [
                {"deviceId": {"S": "b"}, "label": {"S": "iPhone"}, "createdAt": {"N": "20"}},
                {"deviceId": {"S": "a"}, "label": {"S": "Android"}, "createdAt": {"N": "10"}},
            ]
        }
        status, body = call("GET /devices")
        self.assertEqual(status, 200)
        self.assertEqual([d["deviceId"] for d in body["devices"]], ["a", "b"])
        self.assertEqual(body["maxDevices"], m.MAX_DEVICES)
        self.assertNotIn("tokenHash", json.dumps(body))

    def test_受け取り前の端末には印を付け_期限切れの分は出さない(self):
        now = int(m.time.time())
        fake_client.query.return_value = {
            "Items": [
                {"deviceId": {"S": "a"}, "label": {"S": "Android"}, "createdAt": {"N": "10"}},
                {"deviceId": {"S": "b"}, "label": {"S": "Pixel"}, "createdAt": {"N": "20"},
                 "pendingUntil": {"N": str(now + 300)}},
                {"deviceId": {"S": "c"}, "label": {"S": "古い"}, "createdAt": {"N": "5"},
                 "pendingUntil": {"N": str(now - 1)}},
            ]
        }
        status, body = call("GET /devices")
        self.assertEqual(status, 200)
        self.assertEqual(
            [(d["deviceId"], d["pending"]) for d in body["devices"]],
            [("a", False), ("b", True)],
        )

    def test_解除は自分の端末だけ(self):
        device_id = "a" * 32
        status, _ = call("DELETE /devices/{deviceId}", path={"deviceId": device_id})
        self.assertEqual(status, 200)
        kwargs = fake_client.delete_item.call_args.kwargs
        self.assertEqual(kwargs["ConditionExpression"], "accountId = :a")

        fake_client.delete_item.side_effect = conditional_failure("DeleteItem")
        status, _ = call("DELETE /devices/{deviceId}", path={"deviceId": device_id})
        self.assertEqual(status, 404)

    def test_形の違うIDは受け付けない(self):
        status, _ = call("DELETE /devices/{deviceId}", path={"deviceId": "../x"})
        self.assertEqual(status, 404)
        fake_client.delete_item.assert_not_called()


GAME_KEY = "game-key-kamoooneshot"
OTHER_KEY = "game-key-escape-2"

m.APP_KEY_HASHES = {
    "kamoooneshot": m.sha256_hex(GAME_KEY),
    "escape_2": m.sha256_hex(OTHER_KEY),
}

DEVICE_SECRET = "device-secret"


def device_row(app_id="kamoooneshot", account="user-1"):
    item = {
        "deviceId": {"S": "dev1"},
        "accountId": {"S": account},
        "tokenHash": {"S": m.sha256_hex(DEVICE_SECRET)},
    }
    if app_id:
        item["appId"] = {"S": app_id}
    return {"Item": item}


class AppPairingTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)

    def start(self, body, key=None):
        headers = {"X-App-Key": key} if key else None
        return call("POST /pairing/start", body, logged_in=False, headers=headers)

    def test_appIdがなければauto_diaryで_キーは要らない(self):
        status, _ = self.start({"label": "Android"})
        self.assertEqual(status, 200)
        self.assertEqual(
            fake_client.put_item.call_args.kwargs["Item"]["appId"], {"S": "auto_diary"}
        )

    def test_ゲームはキーが合えば紐づけを始められる(self):
        status, _ = self.start({"appId": "kamoooneshot"}, key=GAME_KEY)
        self.assertEqual(status, 200)
        self.assertEqual(
            fake_client.put_item.call_args.kwargs["Item"]["appId"],
            {"S": "kamoooneshot"},
        )

    def test_キーがない_または別のゲームのキーでは始められない(self):
        for key in (None, "wrong", OTHER_KEY):
            status, body = self.start({"appId": "kamoooneshot"}, key=key)
            self.assertEqual((status, body["error"]), (403, "invalid_app"), key)
        fake_client.put_item.assert_not_called()

    def test_登録されていないアプリは始められない(self):
        status, body = self.start({"appId": "unknown_app"}, key=GAME_KEY)
        self.assertEqual((status, body["error"]), (400, "invalid_app"))

    def test_確認画面にアプリ名が出る(self):
        fake_client.get_item.return_value = pairing_item(app_id="escape_2")
        status, body = call("POST /pairing/lookup", {"code": "123456"})
        self.assertEqual((status, body["appName"]), (200, "脱出させるなゲーム"))

    def test_上限はアプリごとに数える(self):
        # auto_diaryが3台でも、ゲームの紐づけは別に数える
        fake_client.get_item.return_value = pairing_item(app_id="kamoooneshot")
        fake_client.query.return_value = {
            "Items": [{"appId": {"S": "auto_diary"}}] * m.MAX_DEVICES
        }
        status, _ = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual(status, 200)

        fake_client.query.return_value = {
            "Items": [{"appId": {"S": "kamoooneshot"}}] * m.MAX_DEVICES
        }
        status, body = call("POST /pairing/confirm", {"code": "123456"})
        self.assertEqual((status, body["error"]), (409, "device_limit"))

    def test_端末にアプリIDを保存する(self):
        fake_client.get_item.return_value = pairing_item("linked", app_id="escape_2")
        status, _ = call(
            "POST /pairing/claim",
            {"code": "123456", "claimSecret": "s3cret"},
            logged_in=False,
        )
        self.assertEqual(status, 200)
        device = fake_client.put_item.call_args.kwargs["Item"]
        self.assertEqual(device["appId"], {"S": "escape_2"})

    def test_一覧にアプリ名が出る(self):
        fake_client.query.return_value = {
            "Items": [
                {"deviceId": {"S": "a"}, "label": {"S": "iPad"},
                 "appId": {"S": "kamoooneshot"}, "createdAt": {"N": "1"}},
                {"deviceId": {"S": "b"}, "label": {"S": "iPhone"},
                 "createdAt": {"N": "2"}},
            ]
        }
        _, body = call("GET /devices")
        self.assertEqual(
            [(d["appId"], d["appName"]) for d in body["devices"]],
            [("kamoooneshot", "KamoooneShot"), ("auto_diary", "auto_diary")],
        )


class UnlinkSelfTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.get_item.return_value = device_row()

    def send(self, token):
        headers = {"X-Device-Token": token} if token else {}
        return call("POST /device/unlink", {}, logged_in=False, headers=headers)

    def test_端末自身が解除すると端末の行が消える(self):
        status, body = self.send(f"dev1.{DEVICE_SECRET}")

        self.assertEqual(status, 200)
        self.assertTrue(body["unlinked"])
        kwargs = fake_client.delete_item.call_args.kwargs
        self.assertEqual(kwargs["TableName"], m.DEVICES_TABLE_NAME)
        self.assertEqual(kwargs["Key"], {"deviceId": {"S": "dev1"}})

    def test_トークンが違うと解除できない(self):
        for token in ["dev1.wrong", "garbage", None]:
            status, body = self.send(token)
            self.assertEqual(status, 401)
            self.assertEqual(body["error"], "invalid_device_token")

        fake_client.delete_item.assert_not_called()


class PendingDeviceTokenTest(unittest.TestCase):
    def test_トークンを受け取る前の端末の行では_何も使えない(self):
        fake_client.reset_mock(side_effect=True)
        row = device_row()
        del row["Item"]["tokenHash"]
        fake_client.get_item.return_value = row

        self.assertIsNone(m.device_of_token("dev1.anything"))


class RulesTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)

    def test_ログインなしで見られる(self):
        status, body = call("GET /rules", None, logged_in=False)

        self.assertEqual(status, 200)
        fake_client.get_item.assert_not_called()  # データベースは、使わない

    def test_ゲームだけを返し_日記アプリは含めない(self):
        _, body = call("GET /rules", None, logged_in=False)

        ids = [game["appId"] for game in body["games"]]
        self.assertIn("escape_2", ids)
        self.assertNotIn("auto_diary", ids)

    def test_ゲーム別のルールがあるゲームは_その一覧だけを返す(self):
        _, body = call("GET /rules", None, logged_in=False)
        game = next(g for g in body["games"] if g["appId"] == "escape_2")

        self.assertEqual(game["name"], "脱出させるなゲーム")
        self.assertEqual(
            {e["type"]: e["points"] for e in game["events"]},
            {name: rule["points"] for name, rule in m.APP_EVENT_RULES["escape_2"].items()},
        )
        self.assertEqual(game["events"][0]["label"], "ステージ1-1 クリア")

    def test_ゲーム別のルールがないゲームは_共通のルールを返す(self):
        _, body = call("GET /rules", None, logged_in=False)
        game = next(g for g in body["games"] if g["appId"] == "kamoooneshot")

        self.assertEqual(
            {e["type"]: e["points"] for e in game["events"]},
            {name: rule["points"] for name, rule in m.EVENT_RULES.items()},
        )

    def test_回数の上限があるときだけ_上限を付ける(self):
        with mock.patch.dict(
            m.APP_EVENT_RULES,
            {"escape_3": {
                "daily": {"points": 10, "maxPerDay": 1, "label": "毎日"},
                "once": {"points": 100, "maxTotal": 1, "label": "初回"},
                "free": {"points": 5, "label": "自由"},
            }},
        ):
            _, body = call("GET /rules", None, logged_in=False)

        events = {
            e["type"]: e
            for e in next(g for g in body["games"] if g["appId"] == "escape_3")["events"]
        }
        self.assertEqual(events["daily"]["maxPerDay"], 1)
        self.assertNotIn("maxTotal", events["daily"])
        self.assertEqual(events["once"]["maxTotal"], 1)
        self.assertNotIn("maxPerDay", events["free"])
        self.assertNotIn("maxTotal", events["free"])

    def test_少しの間は覚えておいてよい(self):
        result = m.lambda_handler(event("GET /rules", None, logged_in=False), None)

        self.assertIn("max-age", result["headers"]["Cache-Control"])


class DeviceStatusTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.get_item.return_value = device_row()

    def send(self, token):
        headers = {"X-Device-Token": token} if token else {}
        return call("GET /device/status", None, logged_in=False, headers=headers)

    def test_紐づけが生きていれば200を返す(self):
        status, body = self.send(f"dev1.{DEVICE_SECRET}")

        self.assertEqual((status, body), (200, {"linked": True}))

    def test_Webで解除されて端末の行がなければ401を返す(self):
        fake_client.get_item.return_value = {}

        status, body = self.send(f"dev1.{DEVICE_SECRET}")

        self.assertEqual(status, 401)
        self.assertEqual(body["error"], "invalid_device_token")

    def test_トークンが違うと401を返す(self):
        for token in ["dev1.wrong", "garbage", None]:
            status, body = self.send(token)
            self.assertEqual(status, 401)
            self.assertEqual(body["error"], "invalid_device_token")

    def test_ポイントも端末の行も変えない(self):
        self.send(f"dev1.{DEVICE_SECRET}")

        fake_client.transact_write_items.assert_not_called()
        fake_client.update_item.assert_not_called()
        fake_client.delete_item.assert_not_called()


def ledger_item(entry_id, kind, points, tokens=0, app_id=None, event_type=None,
                created_at=1792422783):
    item = {
        "accountId": {"S": "user-1"},
        "entryId": {"S": entry_id},
        "type": {"S": kind},
        "pointsDelta": {"N": str(points)},
        "tokensDelta": {"N": str(tokens)},
        "createdAt": {"N": str(created_at)},
    }
    if app_id:
        item["appId"] = {"S": app_id}
        item["eventType"] = {"S": event_type}
    return item


def entry_id(n):
    return f"{1792422783000 + n:013d}#{n:032x}"


class HistoryTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.query.return_value = {"Items": []}

    def test_履歴がなければ空(self):
        status, body = call("GET /history")

        self.assertEqual((status, body), (200, {"entries": []}))

    def test_自分のアカウントの履歴を新しい順に読む(self):
        call("GET /history")

        args = fake_client.query.call_args.kwargs
        self.assertEqual(args["TableName"], "ledger")
        self.assertEqual(
            args["ExpressionAttributeValues"], {":a": {"S": "user-1"}}
        )
        self.assertFalse(args["ScanIndexForward"])
        self.assertEqual(args["Limit"], m.HISTORY_PAGE_SIZE + 1)
        self.assertNotIn("ExclusiveStartKey", args)

    def test_種類ごとの表示名とポイント(self):
        fake_client.query.return_value = {"Items": [
            ledger_item(entry_id(3), "exchange", -12000, 12000),
            ledger_item(entry_id(2), "game_grant", 50, app_id="kamoooneshot",
                        event_type="stage_clear"),
            ledger_item(entry_id(1), "dev_grant", 10000),
        ]}

        status, body = call("GET /history")

        self.assertEqual(status, 200)
        self.assertEqual(
            [(e["label"], e["points"], e["tokens"]) for e in body["entries"]],
            [
                ("トークンに交換", -12000, 12000),
                ("KamoooneShot: ステージクリア", 50, 0),
                ("テスト用のポイント追加", 10000, 0),
            ],
        )
        self.assertEqual(body["entries"][0]["id"], entry_id(3))
        self.assertEqual(body["entries"][0]["createdAt"], 1792422783)
        self.assertNotIn("next", body)

    def test_表示名のない成果は成果の名前をそのまま出す(self):
        fake_client.query.return_value = {"Items": [
            ledger_item(entry_id(1), "game_grant", 100, app_id="escape_2",
                        event_type="new_event"),
        ]}

        _, body = call("GET /history")

        self.assertEqual(body["entries"][0]["label"], "脱出させるなゲーム: new_event")
        # ページが英語の名前にできるよう、ゲームと成果の種類も返す
        self.assertEqual(body["entries"][0]["appId"], "escape_2")
        self.assertEqual(body["entries"][0]["eventType"], "new_event")

    def test_続きがあるときだけnextを返し1ページの件数に切る(self):
        items = [
            ledger_item(entry_id(n), "dev_grant", 1)
            for n in range(m.HISTORY_PAGE_SIZE + 1, 0, -1)
        ]
        fake_client.query.return_value = {"Items": items}

        _, body = call("GET /history")

        self.assertEqual(len(body["entries"]), m.HISTORY_PAGE_SIZE)
        self.assertEqual(body["next"], body["entries"][-1]["id"])

    def test_ちょうど1ページ分ならnextは返さない(self):
        items = [
            ledger_item(entry_id(n), "dev_grant", 1)
            for n in range(m.HISTORY_PAGE_SIZE, 0, -1)
        ]
        fake_client.query.return_value = {"Items": items}

        _, body = call("GET /history")

        self.assertEqual(len(body["entries"]), m.HISTORY_PAGE_SIZE)
        self.assertNotIn("next", body)

    def test_nextを渡すとその続きから読む(self):
        cursor = entry_id(7)
        result = m.lambda_handler(
            {**event("GET /history"), "queryStringParameters": {"next": cursor}},
            None,
        )

        self.assertEqual(result["statusCode"], 200)
        start = fake_client.query.call_args.kwargs["ExclusiveStartKey"]
        # アカウントは、ログイン中のもの(送られた値では決まらない)
        self.assertEqual(
            start,
            {"accountId": {"S": "user-1"}, "entryId": {"S": cursor}},
        )

    def test_正しくないnextは断る(self):
        for bad in ["abc", "", "1#2", entry_id(1) + "x", 5]:
            result = m.lambda_handler(
                {**event("GET /history"), "queryStringParameters": {"next": bad}},
                None,
            )
            self.assertEqual(result["statusCode"], 400, bad)
            self.assertEqual(json.loads(result["body"])["error"], "invalid_cursor")

        fake_client.query.assert_not_called()

    def test_ログインなしでは読めない(self):
        result = m.lambda_handler(event("GET /history", logged_in=False), None)

        self.assertEqual(result["statusCode"], 500)
        fake_client.query.assert_not_called()


class EventRulesDocTest(unittest.TestCase):
    """ゲームに渡す説明(docs/game_points_api.md)の成果の一覧が、サーバーのルールと一致するか

    ゲームは、成果の名前をそれぞれのプロジェクトに書いている。サーバーのルールを変えたのに
    説明を直し忘れる(または逆)ことを防ぐ。
    """

    DOC = os.path.join(
        os.path.dirname(__file__), "..", "..", "docs", "game_points_api.md"
    )

    def documented_events(self):
        with open(self.DOC, encoding="utf-8") as f:
            lines = f.read().splitlines()

        start = next(i for i, line in enumerate(lines) if line.startswith("## ルールと上限"))
        events = {}
        for line in lines[start + 1:]:
            if line.startswith("## "):
                break
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            if line.startswith("|") and len(cells) >= 2 and cells[0].startswith("`"):
                events[cells[0].strip("`")] = int(cells[1])
        return events

    def test_説明の一覧とサーバーのルールの名前とポイントが一致する(self):
        documented = self.documented_events()
        actual = {name: rule["points"] for name, rule in m.EVENT_RULES.items()}

        self.assertEqual(
            documented,
            actual,
            "EVENT_RULES を変えたら、docs/game_points_api.md の表も直す(ゲームの更新も確認する)",
        )

    def documented_app_events(self):
        """「## ゲームごとの成果」の、「### `アプリID`」ごとの表を読む"""
        with open(self.DOC, encoding="utf-8") as f:
            lines = f.read().splitlines()

        start = next(i for i, line in enumerate(lines) if line.startswith("## ゲームごとの成果"))
        apps = {}
        app_id = None
        for line in lines[start + 1:]:
            if line.startswith("## "):
                break
            if line.startswith("### `"):
                app_id = line.split("`")[1]
                apps[app_id] = {}
                continue
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            if app_id and line.startswith("|") and len(cells) >= 2 and cells[0].startswith("`"):
                apps[app_id][cells[0].strip("`")] = int(cells[1])
        return apps

    def test_ゲームごとの説明の一覧とサーバーのルールの名前とポイントが一致する(self):
        documented = self.documented_app_events()
        actual = {
            app_id: {name: rule["points"] for name, rule in rules.items()}
            for app_id, rules in m.APP_EVENT_RULES.items()
        }

        self.assertEqual(
            documented,
            actual,
            "APP_EVENT_RULES を変えたら、docs/game_points_api.md の「ゲームごとの成果」も直す",
        )


class EventsTest(unittest.TestCase):
    def setUp(self):
        # 1日の回数の上限つきの成果は、いまの本番のルールにないため、テスト用に足す
        patcher = mock.patch.dict(
            m.EVENT_RULES, {"limited_event": {"points": 100, "maxPerDay": 1}}
        )
        patcher.start()
        self.addCleanup(patcher.stop)

        fake_client.reset_mock(side_effect=True)
        fake_client.get_item.side_effect = self.get_item
        self.device = device_row()

    def get_item(self, **kwargs):
        if kwargs["TableName"] == m.DEVICES_TABLE_NAME:
            return self.device
        return balance_item(150, 0)

    def send(self, body, key=GAME_KEY, token=f"dev1.{DEVICE_SECRET}"):
        headers = {}
        if key:
            headers["X-App-Key"] = key
        if token:
            headers["X-Device-Token"] = token
        return call("POST /events", body, logged_in=False, headers=headers)

    def valid(self, **extra):
        return {"eventId": "event-0001", "type": "stage_clear", **extra}

    def transaction(self):
        items = fake_client.transact_write_items.call_args.kwargs["TransactItems"]
        return items

    def test_成果を送るとサーバーが決めたポイントが付く(self):
        # ゲームがポイントの量を送ってきても、無視する
        status, body = self.send(self.valid(points=999999))

        self.assertEqual(status, 200)
        self.assertEqual(body["granted"], 50)

        items = self.transaction()
        balance = next(i["Update"] for i in items if i.get("Update", {}).get("TableName") == m.TABLE_NAME)
        self.assertEqual(balance["ExpressionAttributeValues"][":p"], {"N": "50"})

    def test_履歴に_アプリと成果の種類が残る(self):
        self.send(self.valid())

        ledger = [
            i["Put"] for i in self.transaction()
            if "Put" in i and i["Put"]["TableName"] == m.LEDGER_TABLE_NAME
        ][0]["Item"]
        self.assertEqual(ledger["type"], {"S": "game_grant"})
        self.assertEqual(ledger["appId"], {"S": "kamoooneshot"})
        self.assertEqual(ledger["eventType"], {"S": "stage_clear"})
        self.assertEqual(ledger["pointsDelta"], {"N": "50"})

    def test_式に使わない値は渡さない(self):
        # DynamoDBは、式で使っていない値が渡されるとエラーにする
        self.send({"eventId": "event-0002", "type": "limited_event"})

        for item in self.transaction():
            update = item.get("Update")
            if not update:
                continue
            expressions = update["UpdateExpression"] + " " + update.get(
                "ConditionExpression", ""
            )
            for name in update["ExpressionAttributeValues"]:
                self.assertIn(name, expressions)

    def test_キーが合わなければ付かない(self):
        for key in (None, "wrong"):
            status, body = self.send(self.valid(), key=key)
            self.assertEqual((status, body["error"]), (401, "invalid_app"), key)
        fake_client.transact_write_items.assert_not_called()

    def test_端末用のトークンが正しくなければ付かない(self):
        for token in (None, "garbage", "dev1.wrong"):
            status, body = self.send(self.valid(), token=token)
            self.assertEqual(
                (status, body["error"]), (401, "invalid_device_token"), token
            )
        self.device = {}
        status, _ = self.send(self.valid())
        self.assertEqual(status, 401)
        fake_client.transact_write_items.assert_not_called()

    def test_別のアプリの端末用トークンでは付かない(self):
        self.device = device_row(app_id="escape_2")
        status, body = self.send(self.valid())
        self.assertEqual((status, body["error"]), (403, "app_mismatch"))
        fake_client.transact_write_items.assert_not_called()

    def test_登録されていない成果と不正なeventIdは受け付けない(self):
        status, body = self.send({"eventId": "event-0001", "type": "free_points"})
        self.assertEqual((status, body["error"]), (400, "unknown_event"))

        for bad in (None, "short", "a b c d e f g h", 123):
            status, body = self.send({"eventId": bad, "type": "stage_clear"})
            self.assertEqual((status, body["error"]), (400, "invalid_event_id"), bad)
        fake_client.transact_write_items.assert_not_called()

    def cancelled(self, *failed):
        items = self.transaction_names()
        reasons = [
            {"Code": "ConditionalCheckFailed" if name in failed else "None"}
            for name in items
        ]
        return ClientError(
            {"Error": {"Code": "TransactionCanceledException"},
             "CancellationReasons": reasons},
            "TransactWriteItems",
        )

    def transaction_names(self):
        # 項目の並び: event, (per_day), (total), ceiling, balance, ledger
        names = ["event"]
        if "maxPerDay" in m.EVENT_RULES[self.event_type]:
            names.append("per_day")
        names += ["ceiling", "balance", "ledger"]
        return names

    def test_同じeventIdは二重に付けない(self):
        self.event_type = "limited_event"
        fake_client.transact_write_items.side_effect = self.cancelled("event")

        status, body = self.send({"eventId": "event-0001", "type": "limited_event"})

        self.assertEqual(status, 200)
        self.assertEqual((body["granted"], body["reason"]), (0, "duplicate"))

    def test_1日の回数の上限に達したら付かない(self):
        self.event_type = "limited_event"
        fake_client.transact_write_items.side_effect = self.cancelled("per_day")

        status, body = self.send({"eventId": "event-0002", "type": "limited_event"})

        self.assertEqual(status, 200)
        self.assertEqual((body["granted"], body["reason"]), (0, "event_limit"))

    def test_1日の合計の上限に達したら付かない(self):
        self.event_type = "stage_clear"
        fake_client.transact_write_items.side_effect = self.cancelled("ceiling")

        status, body = self.send(self.valid())

        self.assertEqual(status, 200)
        self.assertEqual((body["granted"], body["reason"]), (0, "daily_ceiling"))

    def test_上限の条件は_アカウントごとの1日の合計で判断する(self):
        self.send(self.valid())

        ceiling = [
            i["Update"] for i in self.transaction()
            if "Update" in i and i["Update"]["Key"].get("counterKey", {}).get("S", "").startswith("sum#user-1#")
        ][0]
        values = ceiling["ExpressionAttributeValues"]
        self.assertEqual(values[":room"], {"N": str(m.DAILY_POINTS_CEILING - 50)})
        self.assertIn("pts <= :room", ceiling["ConditionExpression"])

    def test_回数の記録はアカウントとアプリと成果ごとに分かれる(self):
        self.send({"eventId": "event-0003", "type": "limited_event"})

        keys = [
            i["Update"]["Key"]["counterKey"]["S"]
            for i in self.transaction()
            if "Update" in i and "counterKey" in i["Update"]["Key"]
        ]
        self.assertTrue(any(
            k.startswith("day#user-1#") and k.endswith("#kamoooneshot#limited_event")
            for k in keys
        ))

    def test_想定外のエラーは500(self):
        fake_client.transact_write_items.side_effect = ClientError(
            {"Error": {"Code": "ProvisionedThroughputExceededException"}},
            "TransactWriteItems",
        )
        status, body = self.send(self.valid())
        self.assertEqual((status, body["error"]), (500, "internal_error"))


class DeleteAccountTest(unittest.TestCase):
    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.query.return_value = {"Items": []}
        fake_client.scan.return_value = {"Items": []}
        fake_client.batch_write_item.return_value = {"UnprocessedItems": {}}
        patcher = mock.patch.object(m, "USER_POOL_ID", "pool-1")
        patcher.start()
        self.addCleanup(patcher.stop)

    def delete(self, auth_time="now"):
        if auth_time == "now":
            auth_time = int(m.time.time())
        result = m.lambda_handler(
            event("DELETE /me", auth_time=auth_time), None
        )
        return result["statusCode"], json.loads(result["body"])

    def test_直近にログインし直していれば_データとアカウントを消す(self):
        fake_client.query.side_effect = [
            {"Items": [{"deviceId": {"S": "d1"}}]},
            {"Items": [
                {"accountId": {"S": "user-1"}, "entryId": {"S": "e1"}},
                {"accountId": {"S": "user-1"}, "entryId": {"S": "e2"}},
            ]},
        ]
        fake_client.scan.return_value = {"Items": [{"code": {"S": "123456"}}]}

        status, body = self.delete()
        self.assertEqual((status, body), (200, {"deleted": True}))

        deleted = {}
        for call_args in fake_client.batch_write_item.call_args_list:
            for table, requests in call_args.kwargs["RequestItems"].items():
                deleted.setdefault(table, []).extend(
                    r["DeleteRequest"]["Key"] for r in requests
                )
        self.assertEqual(deleted["devices"], [{"deviceId": {"S": "d1"}}])
        self.assertEqual(deleted["pairing"], [{"code": {"S": "123456"}}])
        self.assertEqual(len(deleted["ledger"]), 2)
        self.assertEqual(deleted["accounts"], [{"accountId": {"S": "user-1"}}])

        # Cognitoのアカウントは、最後に消す
        fake_client.admin_delete_user.assert_called_once_with(
            UserPoolId="pool-1", Username="user-1"
        )

    def test_自分のアカウントの行だけを探す(self):
        self.delete()
        for call_args in fake_client.query.call_args_list:
            values = call_args.kwargs["ExpressionAttributeValues"]
            self.assertEqual(values, {":a": {"S": "user-1"}})

    def test_ログインし直してから5分を過ぎていると消せない(self):
        old = int(m.time.time()) - m.DELETE_RECENT_LOGIN_SECONDS - 10
        status, body = self.delete(auth_time=old)
        self.assertEqual((status, body["error"]), (403, "recent_login_required"))
        fake_client.batch_write_item.assert_not_called()
        fake_client.admin_delete_user.assert_not_called()

    def test_ログインした時刻がないトークンでは消せない(self):
        for bad in (None, "", "abc"):
            status, body = self.delete(auth_time=bad)
            self.assertEqual(
                (status, body["error"]), (403, "recent_login_required"), bad
            )
        fake_client.admin_delete_user.assert_not_called()

    def test_未来の時刻のトークンでは消せない(self):
        future = int(m.time.time()) + 3600
        status, _ = self.delete(auth_time=future)
        self.assertEqual(status, 403)
        fake_client.admin_delete_user.assert_not_called()

    def test_ログインなしでは消せない(self):
        result = m.lambda_handler(
            event("DELETE /me", logged_in=False), None
        )
        self.assertEqual(result["statusCode"], 500)
        fake_client.batch_write_item.assert_not_called()
        fake_client.admin_delete_user.assert_not_called()

    def test_ユーザープールの設定がなければ_何も消さない(self):
        with mock.patch.object(m, "USER_POOL_ID", None):
            status, body = self.delete()
        self.assertEqual((status, body["error"]), (500, "internal_error"))
        fake_client.batch_write_item.assert_not_called()
        fake_client.admin_delete_user.assert_not_called()

    def test_Cognitoにすでにアカウントがなくても_成功として扱う(self):
        fake_client.admin_delete_user.side_effect = ClientError(
            {"Error": {"Code": "UserNotFoundException"}}, "AdminDeleteUser"
        )
        status, body = self.delete()
        self.assertEqual((status, body), (200, {"deleted": True}))

    def test_Cognitoの削除に失敗したら_エラーを返す(self):
        fake_client.admin_delete_user.side_effect = ClientError(
            {"Error": {"Code": "AccessDeniedException"}}, "AdminDeleteUser"
        )
        status, body = self.delete()
        self.assertEqual((status, body["error"]), (500, "internal_error"))

    def test_履歴が多いときは_25件ずつ消し_続きも読む(self):
        entries = [
            {"accountId": {"S": "user-1"}, "entryId": {"S": f"e{i}"}}
            for i in range(30)
        ]
        fake_client.query.side_effect = [
            {"Items": []},  # 端末
            {"Items": entries[:20], "LastEvaluatedKey": {"k": {"S": "x"}}},
            {"Items": entries[20:]},
        ]
        status, _ = self.delete()
        self.assertEqual(status, 200)

        ledger_batches = [
            c.kwargs["RequestItems"]["ledger"]
            for c in fake_client.batch_write_item.call_args_list
            if "ledger" in c.kwargs["RequestItems"]
        ]
        self.assertEqual([len(b) for b in ledger_batches], [25, 5])
        self.assertIn(
            "ExclusiveStartKey", fake_client.query.call_args_list[2].kwargs
        )

    def test_処理しきれなかった分は_やり直す(self):
        fake_client.query.side_effect = [
            {"Items": [{"deviceId": {"S": "d1"}}]},
            {"Items": []},
        ]
        leftover = {"devices": [{"DeleteRequest": {"Key": {"deviceId": {"S": "d1"}}}}]}
        fake_client.batch_write_item.side_effect = [
            {"UnprocessedItems": leftover},
            {"UnprocessedItems": {}},
            {"UnprocessedItems": {}},
            {"UnprocessedItems": {}},
        ]
        status, _ = self.delete()
        self.assertEqual(status, 200)
        # 端末の削除が2回(1回目で残った分を、もう一度送る)
        device_calls = [
            c for c in fake_client.batch_write_item.call_args_list
            if "devices" in c.kwargs["RequestItems"]
        ]
        self.assertEqual(len(device_calls), 2)


class AppTokensExchangeTest(unittest.TestCase):
    """アプリごとのトークン(auto_diaryとAIスケジュールは、別の残高)"""

    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.get_item.return_value = balance_item(0, 0)
        patcher = mock.patch.dict(os.environ, {"EXCHANGEABLE_APPS": "auto_diary,schedule_app"})
        patcher.start()
        self.addCleanup(patcher.stop)
        set_devices(self, linked_device(), linked_device("schedule_app"))

    def exchange(self, body):
        return call("POST /exchange", body)

    def update(self):
        return fake_client.transact_write_items.call_args.kwargs["TransactItems"][0]["Update"]

    def test_appIdがなければauto_diaryのトークンに交換する(self):
        status, _ = self.exchange({"points": 100})
        self.assertEqual(status, 200)
        self.assertIn("tokens = if_not_exists(tokens,", self.update()["UpdateExpression"])
        ledger = fake_client.transact_write_items.call_args.kwargs["TransactItems"][1]["Put"]
        self.assertNotIn("appId", ledger["Item"])

    def test_schedule_appに交換すると_別の項目に足し_履歴にアプリを残す(self):
        status, _ = self.exchange({"points": 100, "appId": "schedule_app"})
        self.assertEqual(status, 200)
        self.assertIn("tokens_schedule_app = if_not_exists(tokens_schedule_app,", self.update()["UpdateExpression"])
        ledger = fake_client.transact_write_items.call_args.kwargs["TransactItems"][1]["Put"]
        self.assertEqual(ledger["Item"]["appId"], {"S": "schedule_app"})

    def test_アプリごとの比率で交換する(self):
        with mock.patch.dict(m.TOKENS_PER_POINT_BY_APP, {"schedule_app": 20}):
            self.exchange({"points": 100, "appId": "schedule_app"})
        self.assertEqual(self.update()["ExpressionAttributeValues"][":tokens"], {"N": "2000"})

    def test_設定にないアプリや_ゲームには交換できない(self):
        for app in ("escape_2", "unknown", 5):
            status, body = self.exchange({"points": 100, "appId": app})
            self.assertEqual((status, body["error"]), (400, "invalid_app"), app)
        fake_client.transact_write_items.assert_not_called()

    def test_公開前は_設定に入れないかぎり交換できない(self):
        with mock.patch.dict(os.environ, {"EXCHANGEABLE_APPS": ""}):
            status, body = self.exchange({"points": 100, "appId": "schedule_app"})
            self.assertEqual((status, body["error"]), (400, "invalid_app"))
            # 何も設定しなければ、auto_diaryだけ
            self.assertEqual(m.exchangeable_apps(), ["auto_diary"])

    def test_残高にアプリごとのトークンと比率が出る(self):
        fake_client.get_item.return_value = {"Item": {
            "points": {"N": "5"}, "tokens": {"N": "7"}, "tokens_schedule_app": {"N": "300"},
        }}
        _, body = self.exchange({"points": 1, "appId": "schedule_app"})
        apps = {a["appId"]: a for a in body["apps"]}
        self.assertEqual(apps["auto_diary"]["tokens"], 7)
        self.assertEqual(apps["schedule_app"]["tokens"], 300)

    def test_公開前は_残高に出るアプリはauto_diaryだけ(self):
        with mock.patch.dict(os.environ, {"EXCHANGEABLE_APPS": ""}):
            fake_client.update_item.return_value = {
                "Attributes": {"points": {"N": "5"}, "tokens": {"N": "7"}}
            }
            _, body = call("GET /me")
        self.assertEqual([a["appId"] for a in body["apps"]], ["auto_diary"])

    def test_履歴の表示名に_交換先のアプリが付く(self):
        item = {
            "entryId": {"S": "x"}, "type": {"S": "exchange"}, "appId": {"S": "schedule_app"},
        }
        self.assertEqual(m.history_label(item), "トークンに交換(AIスケジュール)")
        del item["appId"]
        self.assertEqual(m.history_label(item), "トークンに交換")


class ExchangeNeedsLinkTest(unittest.TestCase):
    """紐づけが済んでいるアプリのトークンにだけ、交換できる"""

    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        fake_client.get_item.return_value = balance_item(0, 0)
        patcher = mock.patch.dict(os.environ, {"EXCHANGEABLE_APPS": "auto_diary,schedule_app"})
        patcher.start()
        self.addCleanup(patcher.stop)

    def assert_refused(self, app_id):
        status, body = call("POST /exchange", {"points": 1, "appId": app_id})
        self.assertEqual((status, body["error"]), (400, "app_not_linked"))
        fake_client.transact_write_items.assert_not_called()

    def test_端末がないか_ゲームだけなら_交換できない(self):
        for devices in ([], [linked_device("escape_2")]):
            set_devices(self, *devices)
            self.assert_refused("auto_diary")
            self.assert_refused("schedule_app")

    def test_別のアプリの紐づけでは_交換できない(self):
        set_devices(self, linked_device("schedule_app"))
        self.assert_refused("auto_diary")
        set_devices(self, linked_device())
        self.assert_refused("schedule_app")

    def test_アプリがトークンを受け取る前は_交換できない(self):
        for pending in (60, -60):
            set_devices(self, linked_device("schedule_app", received=False, pending=pending))
            self.assert_refused("schedule_app")

    def test_appIdのない古い端末は_auto_diaryとして交換できる(self):
        set_devices(self, linked_device())
        status, _ = call("POST /exchange", {"points": 1})
        self.assertEqual(status, 200)

    def test_応答のappsに_紐づけ済みかが付く(self):
        set_devices(self, linked_device("schedule_app"))
        fake_client.update_item.return_value = {
            "Attributes": {"points": {"N": "5"}, "tokens": {"N": "0"}}
        }
        for route, body in (
            ("GET /me", None),
            ("POST /exchange", {"points": 1, "appId": "schedule_app"}),
        ):
            status, result = call(route, body)
            self.assertEqual(status, 200)
            self.assertEqual(
                {a["appId"]: a["linked"] for a in result["apps"]},
                {"auto_diary": False, "schedule_app": True},
            )


class TokensApiTest(unittest.TestCase):
    """アプリが呼ぶ、トークンの残高と消費の窓口"""

    def setUp(self):
        fake_client.reset_mock(side_effect=True)
        self.device = device_row(app_id="schedule_app")
        self.tokens = 1000
        fake_client.get_item.side_effect = self.get_item

    def get_item(self, **kwargs):
        if kwargs["TableName"] == m.DEVICES_TABLE_NAME:
            return self.device
        if kwargs["TableName"] == m.TABLE_NAME:
            return {"Item": {"points": {"N": "0"}, "tokens": {"N": "99"},
                             "tokens_schedule_app": {"N": str(self.tokens)}}}
        return {"Item": {"counterKey": kwargs["Key"]["counterKey"], "consumed": {"N": "300"}}}

    def send(self, route, body=None, token=f"dev1.{DEVICE_SECRET}"):
        headers = {"X-Device-Token": token} if token else {}
        return call(route, body, logged_in=False, headers=headers)

    def test_残高は端末のアプリのトークンだけを返す(self):
        status, body = self.send("GET /tokens/balance")
        self.assertEqual(status, 200)
        self.assertEqual(body, {"appId": "schedule_app", "tokenBalance": 1000})

    def test_端末用トークンが正しくなければ401(self):
        for route, body in (("GET /tokens/balance", None), ("POST /tokens/consume", {"tokens": 1, "requestId": "req-00001"})):
            for token in ("dev1.wrong", "garbage", None):
                status, result = self.send(route, body, token)
                self.assertEqual((status, result["error"]), (401, "invalid_device_token"))
        fake_client.transact_write_items.assert_not_called()

    def test_ゲームの端末は使えない(self):
        self.device = device_row(app_id="escape_2")
        status, body = self.send("GET /tokens/balance")
        self.assertEqual((status, body["error"]), (403, "app_not_supported"))

    def test_使った分を減らす(self):
        status, body = self.send("POST /tokens/consume", {"tokens": 300, "requestId": "req-00001"})
        self.assertEqual(status, 200)
        self.assertEqual(body, {"consumed": 300, "tokenBalance": 700})

        items = fake_client.transact_write_items.call_args.kwargs["TransactItems"]
        update = items[0]["Update"]
        self.assertEqual(update["UpdateExpression"], "SET tokens_schedule_app = tokens_schedule_app - :c")
        self.assertEqual(update["ConditionExpression"], "tokens_schedule_app >= :c")
        self.assertEqual(update["ExpressionAttributeValues"], {":c": {"N": "300"}})
        # auto_diaryの残高(tokens)は触らない
        self.assertNotIn(" tokens ", " " + update["UpdateExpression"] + " ")
        marker = items[1]["Put"]
        self.assertEqual(marker["Item"]["counterKey"], {"S": "use#user-1#schedule_app#req-00001"})
        self.assertEqual(marker["ConditionExpression"], "attribute_not_exists(counterKey)")

    def test_残高が足りないときは_0まで減らして_実際の量を返す(self):
        self.tokens = 120
        status, body = self.send("POST /tokens/consume", {"tokens": 1850, "requestId": "req-00001"})
        self.assertEqual(status, 200)
        self.assertEqual(body, {"consumed": 120, "tokenBalance": 0})
        update = fake_client.transact_write_items.call_args.kwargs["TransactItems"][0]["Update"]
        self.assertEqual(update["ExpressionAttributeValues"], {":c": {"N": "120"}})

    def test_残高が0なら_残高は変えず_記録だけ残す(self):
        self.tokens = 0
        status, body = self.send("POST /tokens/consume", {"tokens": 50, "requestId": "req-00001"})
        self.assertEqual((status, body), (200, {"consumed": 0, "tokenBalance": 0}))
        items = fake_client.transact_write_items.call_args.kwargs["TransactItems"]
        self.assertEqual(len(items), 1)
        self.assertIn("Put", items[0])

    def cancelled(self, *codes):
        return ClientError({
            "Error": {"Code": "TransactionCanceledException"},
            "CancellationReasons": [{"Code": c} for c in codes],
        }, "TransactWriteItems")

    def test_同じrequestIdは二重に減らさず_最初の量を返す(self):
        fake_client.transact_write_items.side_effect = self.cancelled("None", "ConditionalCheckFailed")
        status, body = self.send("POST /tokens/consume", {"tokens": 300, "requestId": "req-00001"})
        self.assertEqual((status, body), (200, {"consumed": 300, "tokenBalance": 1000}))
        self.assertEqual(fake_client.transact_write_items.call_count, 1)

    def test_同時に残高が変わったときは_読み直してやり直す(self):
        fake_client.transact_write_items.side_effect = [
            self.cancelled("ConditionalCheckFailed", "None"),
            None,
        ]
        status, body = self.send("POST /tokens/consume", {"tokens": 300, "requestId": "req-00001"})
        self.assertEqual((status, body["consumed"]), (200, 300))
        self.assertEqual(fake_client.transact_write_items.call_count, 2)

    def test_何度やり直しても失敗するなら409(self):
        fake_client.transact_write_items.side_effect = self.cancelled("ConditionalCheckFailed", "None")
        status, body = self.send("POST /tokens/consume", {"tokens": 300, "requestId": "req-00001"})
        self.assertEqual((status, body["error"]), (409, "try_again"))

    def test_不正な値は断る(self):
        for tokens in (0, -1, 1.5, "10", True, None):
            status, body = self.send("POST /tokens/consume", {"tokens": tokens, "requestId": "req-00001"})
            self.assertEqual((status, body["error"]), (400, "invalid_tokens"), tokens)
        for request_id in (None, "", "short", "a b c d e f g h", 5):
            status, body = self.send("POST /tokens/consume", {"tokens": 1, "requestId": request_id})
            self.assertEqual((status, body["error"]), (400, "invalid_request_id"), request_id)
        fake_client.transact_write_items.assert_not_called()


if __name__ == "__main__":
    unittest.main()
