"""AIのLambdaの、使用量まわりの動作確認(AWSにつながず、DynamoDBを偽物に差し替えて行う)

  python3 -m unittest server/ai_chat/test_ai_chat_lambda.py
"""
import hashlib
import io
import json
import os
import sys
import types
import unittest
from datetime import datetime
from unittest import mock

os.environ["USAGE_TABLE_NAME"] = "usage"
os.environ["ACCOUNTS_TABLE_NAME"] = "accounts"
os.environ["DEVICES_TABLE_NAME"] = "devices"
os.environ["INQUIRY_TABLE_NAME"] = "inquiries"
os.environ["PUSH_TOKEN_TABLE_NAME"] = "push-tokens"


class ClientError(Exception):
    def __init__(self, response, operation):
        super().__init__(operation)
        self.response = response


class FakeDynamo:
    """使う操作だけを、メモリ上で再現する"""

    def __init__(self):
        self.tables = {"usage": {}, "accounts": {}, "devices": {}}

    def get_item(self, TableName, Key, **_):
        key = next(iter(Key.values()))["S"]
        item = self.tables[TableName].get(key)
        return {"Item": item} if item else {}

    def update_item(self, TableName, Key, ExpressionAttributeValues, **kw):
        key = next(iter(Key.values()))["S"]
        table = self.tables[TableName]

        if TableName == "usage":
            row = table.setdefault(key, {"usedTokens": {"N": "0"}})
            for name, field in ((":a", "usedTokens"), (":b", "balanceUsedTokens")):
                before = int(row.get(field, {"N": "0"})["N"])
                row[field] = {
                    "N": str(before + int(ExpressionAttributeValues[name]["N"]))
                }
            row["expiresAt"] = ExpressionAttributeValues[":ttl"]
            return {}

        n = int(ExpressionAttributeValues[":n"]["N"])

        row = table[key]
        if int(row["tokens"]["N"]) < n:
            raise ClientError(
                {"Error": {"Code": "ConditionalCheckFailedException"}}, "u"
            )
        row["tokens"] = {"N": str(int(row["tokens"]["N"]) - n)}
        return {}


fake_dynamo = FakeDynamo()


def fake_client(name, *a, **k):
    return fake_dynamo if name == "dynamodb" else mock.MagicMock()


sys.modules["boto3"] = types.SimpleNamespace(client=fake_client)
botocore = types.ModuleType("botocore")
exceptions = types.ModuleType("botocore.exceptions")
exceptions.ClientError = ClientError
config_module = types.ModuleType("botocore.config")
config_module.Config = lambda **kwargs: kwargs
sys.modules["botocore"] = botocore
sys.modules["botocore.exceptions"] = exceptions
sys.modules["botocore.config"] = config_module

# ai_chat_lambda.py が読み込む diary_prompts.py を、同じフォルダから見つけられるようにする
sys.path.insert(0, os.path.dirname(__file__))

LAMBDA_PATH = os.path.join(os.path.dirname(__file__), "ai_chat_lambda.py")

# 月の上限は、環境変数で決める(本番と同じ)。テスト用の数字を入れて読み込む
os.environ["MONTHLY_LIMIT_FREE_TOKENS"] = "3_000"
os.environ["MONTHLY_LIMIT_PAID_TOKENS"] = "500000"


def load_lambda():
    module = types.ModuleType("ai_chat_lambda")
    module.__file__ = LAMBDA_PATH
    sys.modules["ai_chat_lambda"] = module
    with open(LAMBDA_PATH, encoding="utf-8") as f:
        exec(compile(f.read(), LAMBDA_PATH, "exec"), module.__dict__)
    return module


m = load_lambda()

CLIENT_ID = "a" * 32
FREE_LIMIT = m.MONTHLY_LIMIT_TOKENS[m.FREE]


def sha(value):
    return hashlib.sha256(value.encode()).hexdigest()


# 日記を1つにする(出来事の一覧)の、材料と設定
CHAT_PROMPT = {
    "kind": "summary", "style": "list", "diaryCount": 2,
    "diariesText": "■2026年1月1日\n初詣", "diariesChars": 12,
    "note": "", "lengthChars": 0, "customInstruction": "",
}


def chat_event(plan="free", device_token=None, client_id=CLIENT_ID, model=None):
    headers = {}
    if client_id:
        headers["X-Client-Id"] = client_id
    if device_token:
        headers["X-Device-Token"] = device_token
    body = {"prompt": CHAT_PROMPT, "plan": plan}
    if model is not None:
        body["model"] = model
    return {
        "routeKey": "POST /ai/chat",
        "headers": headers,
        "body": json.dumps(body),
    }


def usage_event(plan="free", device_token=None):
    event = chat_event(plan, device_token)
    event["routeKey"] = "GET /plan/usage"
    event["body"] = None
    event["queryStringParameters"] = {"plan": plan}
    return event


def call(event):
    result = m.lambda_handler(event, mock.MagicMock())
    return result["statusCode"], json.loads(result["body"])


class AiChatUsageTest(unittest.TestCase):
    def setUp(self):
        fake_dynamo.tables = {"usage": {}, "accounts": {}, "devices": {}}
        self.month, _ = m.month_window()
        self.usage_key = f"{CLIENT_ID}#{self.month}"

        patcher = mock.patch.object(m, "ask_gemini")
        self.gemini = patcher.start()
        self.gemini.return_value = ("日記", 1000)
        self.addCleanup(patcher.stop)

        patcher = mock.patch.object(m, "ask_openai")
        self.openai = patcher.start()
        self.openai.return_value = ("日記", 1000)
        self.addCleanup(patcher.stop)

        patcher = mock.patch.object(m, "get_api_key", return_value="key")
        patcher.start()
        self.addCleanup(patcher.stop)

        patcher = mock.patch.object(m, "get_gemini_api_key", return_value="key")
        patcher.start()
        self.addCleanup(patcher.stop)

        # 違反の確認は、本物のOpenAIには、つながない(通す)。確認の動作は、ModerationTest で行う
        patcher = mock.patch.object(m, "blocked_categories", return_value=[])
        self.moderation = patcher.start()
        self.addCleanup(patcher.stop)

    def set_used(self, tokens):
        fake_dynamo.tables["usage"][self.usage_key] = {
            "usedTokens": {"N": str(tokens)}
        }

    def used(self):
        row = fake_dynamo.tables["usage"].get(self.usage_key)
        return int(row["usedTokens"]["N"]) if row else 0

    def set_balance_used(self, tokens):
        row = fake_dynamo.tables["usage"].setdefault(
            self.usage_key, {"usedTokens": {"N": "0"}}
        )
        row["balanceUsedTokens"] = {"N": str(tokens)}

    def link_device(self, balance):
        fake_dynamo.tables["devices"]["dev1"] = {
            "deviceId": {"S": "dev1"},
            "accountId": {"S": "acc1"},
            "tokenHash": {"S": sha("secret")},
        }
        fake_dynamo.tables["accounts"]["acc1"] = {"tokens": {"N": str(balance)}}

    def balance(self):
        return int(fake_dynamo.tables["accounts"]["acc1"]["tokens"]["N"])

    def test_month_window(self):
        jst = m.JST
        key, resets = m.month_window(datetime(2026, 10, 19, 12, tzinfo=jst))
        self.assertEqual(key, "2026-10")
        self.assertEqual(resets, "2026-11-01T00:00:00+09:00")

        key, resets = m.month_window(datetime(2026, 12, 31, 23, 59, tzinfo=jst))
        self.assertEqual(key, "2026-12")
        self.assertEqual(resets, "2027-01-01T00:00:00+09:00")

    def test_without_account_reduces_monthly_allowance(self):
        status, body = call(chat_event())

        self.assertEqual(status, 200)
        self.assertEqual(self.used(), 1000)
        self.assertEqual(body["usage"]["usedTokens"], 1000)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT)
        self.assertEqual(body["tokenBalance"], 0)
        self.gemini.assert_called_once()

    def test_paid_plan_is_treated_as_free_while_disabled(self):
        status, body = call(chat_event(plan="paid"))

        self.assertEqual(status, 200)
        self.gemini.assert_called_once()
        self.openai.assert_not_called()
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT)

        status, body = call(usage_event(plan="paid"))
        self.assertEqual(body["plan"], "free")

    @mock.patch.object(m, "PAID_ENABLED", True)
    def test_paid_plan_uses_gpt_and_its_own_limit(self):
        status, body = call(chat_event(plan="paid"))

        self.assertEqual(status, 200)
        self.openai.assert_called_once()
        self.gemini.assert_not_called()
        self.assertEqual(
            body["usage"]["limitTokens"], m.MONTHLY_LIMIT_TOKENS[m.PAID]
        )

    @mock.patch.object(m, "GPT_ENABLED", True)
    def test_gpt_model_uses_gpt_with_the_free_limit(self):
        status, body = call(chat_event(model="gpt"))

        self.assertEqual(status, 200)
        self.openai.assert_called_once()
        self.gemini.assert_not_called()
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT)

    @mock.patch.object(m, "GPT_ENABLED", True)
    def test_gemini_or_unknown_model_uses_gemini(self):
        for model in (None, "gemini", "unknown"):
            self.gemini.reset_mock()
            status, _ = call(chat_event(model=model))

            self.assertEqual(status, 200)
            self.gemini.assert_called_once()
            self.openai.assert_not_called()

    def test_gpt_model_is_refused_while_disabled(self):
        status, body = call(chat_event(model="gpt"))

        self.assertEqual(status, 400)
        self.assertEqual(body["error"], "gpt_not_enabled")
        self.openai.assert_not_called()
        self.gemini.assert_not_called()
        self.assertEqual(self.used(), 0)

    def test_missing_client_id_is_rejected(self):
        status, body = call(chat_event(client_id=None))

        self.assertEqual(status, 400)
        self.gemini.assert_not_called()

    def test_exceeded_without_balance_is_refused_without_calling_ai(self):
        self.set_used(FREE_LIMIT)

        status, body = call(chat_event())

        self.assertEqual(status, 429)
        self.assertEqual(body["error"], "usage_limit_exceeded")
        self.assertEqual(body["usage"]["usedTokens"], FREE_LIMIT)
        self.gemini.assert_not_called()

    def test_balance_extends_usable_amount(self):
        self.link_device(balance=5000)
        self.set_used(FREE_LIMIT)

        status, body = call(chat_event(device_token="dev1.secret"))

        # 毎月の枠が尽きているため、アカウントのトークンから減る
        self.assertEqual(status, 200)
        self.assertEqual(self.balance(), 4000)
        self.assertEqual(self.used(), FREE_LIMIT)
        self.assertEqual(body["tokenBalance"], 4000)
        # 使った量は、残高から使った分も含み、分母は縮まない
        self.assertEqual(body["usage"]["usedTokens"], FREE_LIMIT + 1000)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT + 5000)

    def test_usage_is_split_between_allowance_and_balance(self):
        self.link_device(balance=5000)
        self.set_used(FREE_LIMIT - 400)

        status, body = call(chat_event(device_token="dev1.secret"))

        self.assertEqual(status, 200)
        self.assertEqual(self.used(), FREE_LIMIT)
        self.assertEqual(self.balance(), 5000 - 600)

    def test_balance_never_goes_negative(self):
        self.link_device(balance=300)
        self.set_used(FREE_LIMIT)

        status, body = call(chat_event(device_token="dev1.secret"))

        self.assertEqual(status, 200)
        self.assertEqual(self.balance(), 0)

    def test_balance_is_kept_while_allowance_remains(self):
        self.link_device(balance=5000)

        call(chat_event(device_token="dev1.secret"))

        self.assertEqual(self.balance(), 5000)
        self.assertEqual(self.used(), 1000)

    def test_unlinked_or_wrong_device_token_is_401(self):
        self.link_device(balance=5000)

        for token in ["dev1.wrong", "nodevice.secret", "garbage"]:
            status, body = call(chat_event(device_token=token))
            self.assertEqual(status, 401)
            self.assertEqual(body["error"], "invalid_device_token")

        self.gemini.assert_not_called()
        self.assertEqual(self.balance(), 5000)

    def test_device_not_yet_claimed_by_the_app_is_401(self):
        # Webで確定したが、アプリがまだトークンを受け取っていない端末には、tokenHashがない
        self.link_device(balance=5000)
        del fake_dynamo.tables["devices"]["dev1"]["tokenHash"]

        status, body = call(chat_event(device_token="dev1.secret"))

        self.assertEqual(status, 401)
        self.assertEqual(body["error"], "invalid_device_token")
        self.gemini.assert_not_called()

    def test_monthly_limit_is_read_from_environment(self):
        self.assertEqual(m.MONTHLY_LIMIT_TOKENS, {m.FREE: 3000, m.PAID: 500000})

    def test_monthly_limit_must_be_set_and_positive(self):
        for value in (None, "", "  ", "abc", "0", "-5", "1.5"):
            env = {} if value is None else {"MONTHLY_LIMIT_X": value}
            with mock.patch.dict(os.environ, env, clear=False):
                if value is None:
                    os.environ.pop("MONTHLY_LIMIT_X", None)
                with self.assertRaises(RuntimeError, msg=repr(value)) as ctx:
                    m.read_monthly_limit("MONTHLY_LIMIT_X")
                self.assertIn("MONTHLY_LIMIT_X", str(ctx.exception))

        with mock.patch.dict(os.environ, {"MONTHLY_LIMIT_X": " 10_000 "}):
            self.assertEqual(m.read_monthly_limit("MONTHLY_LIMIT_X"), 10000)

    def test_device_of_another_app_cannot_use_auto_diary_tokens(self):
        # ゲームやAIスケジュールの端末用トークンでは、auto_diaryのトークンを減らさせない
        for app_id in ("schedule_app", "escape_2"):
            self.link_device(balance=5000)
            fake_dynamo.tables["devices"]["dev1"]["appId"] = {"S": app_id}

            status, body = call(chat_event(device_token="dev1.secret"))

            self.assertEqual(status, 401, app_id)
            self.assertEqual(body["error"], "invalid_device_token")

        self.gemini.assert_not_called()
        self.assertEqual(self.balance(), 5000)

    def test_device_of_auto_diary_or_old_row_without_app_id_is_accepted(self):
        # appIdのない古い端末の行は、auto_diaryとして扱う
        self.link_device(balance=5000)
        self.assertNotIn("appId", fake_dynamo.tables["devices"]["dev1"])
        self.assertEqual(m.account_of_device_token("dev1.secret"), "acc1")

        fake_dynamo.tables["devices"]["dev1"]["appId"] = {"S": "auto_diary"}
        self.assertEqual(m.account_of_device_token("dev1.secret"), "acc1")

    def test_display_adds_balance_to_the_monthly_limit(self):
        # 残高10,000 を足した状態で、毎月の枠 + 3,000 使った場合
        self.link_device(balance=10_000)
        self.set_used(FREE_LIMIT)
        self.set_balance_used(3_000)
        fake_dynamo.tables["accounts"]["acc1"] = {"tokens": {"N": "7000"}}

        status, body = call(usage_event(device_token="dev1.secret"))

        self.assertEqual(status, 200)
        self.assertEqual(body["usage"]["usedTokens"], FREE_LIMIT + 3_000)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT + 10_000)
        self.assertEqual(body["tokenBalance"], 7_000)

        status, body = call(chat_event(device_token="dev1.secret"))

        # さらに1,000 使うと、枠 + 4,000 / 枠 + 10,000
        self.assertEqual(body["usage"]["usedTokens"], FREE_LIMIT + 4_000)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT + 10_000)

    def test_next_month_resets_used_but_keeps_balance(self):
        self.link_device(balance=6_000)
        self.set_used(FREE_LIMIT)
        self.set_balance_used(4_000)
        # 翌月の行はまだないため、使った量は0に戻る
        with mock.patch.object(
            m, "month_window", return_value=("2026-11", "2026-12-01T00:00:00+09:00")
        ):
            status, body = call(usage_event(device_token="dev1.secret"))

        self.assertEqual(body["usage"]["usedTokens"], 0)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT + 6_000)

    def test_plan_usage(self):
        self.link_device(balance=2500)
        self.set_used(700)

        status, body = call(usage_event(device_token="dev1.secret"))

        self.assertEqual(status, 200)
        self.assertEqual(body["usage"]["usedTokens"], 700)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT + 2500)
        self.assertEqual(body["tokenBalance"], 2500)
        self.assertEqual(body["plan"], "free")
        self.gemini.assert_not_called()

    def test_plan_usage_from_rest_api_event(self):
        # REST APIのプロキシ統合は、routeKeyがなく、httpMethodとresourceで届く
        event = usage_event()
        del event["routeKey"]
        event["httpMethod"] = "GET"
        event["resource"] = "/plan/usage"

        status, body = call(event)

        self.assertEqual(status, 200)
        self.assertEqual(body["usage"]["limitTokens"], FREE_LIMIT)
        self.gemini.assert_not_called()

    def test_chat_from_rest_api_event_is_not_usage_request(self):
        event = chat_event()
        del event["routeKey"]
        event["httpMethod"] = "POST"
        event["resource"] = "/ai/chat"

        status, _ = call(event)

        self.assertEqual(status, 200)
        self.gemini.assert_called_once()

    def test_plan_usage_requires_client_id(self):
        event = usage_event()
        event["headers"] = {}

        status, _ = call(event)

        self.assertEqual(status, 400)


    # --- 日記を書いたモデルの名前を、アプリに返す ---

    def test_the_used_model_is_returned_to_the_app(self):
        def fake(*args, info=None, **kwargs):
            info["model"] = "gemini-3.5-flash-lite"
            return "日記", 1000

        self.gemini.side_effect = fake
        status, body = call(chat_event())

        self.assertEqual(200, status)
        self.assertEqual("gemini-3.5-flash-lite", body["usedModel"])

    def test_the_used_model_is_left_out_when_unknown(self):
        status, body = call(chat_event())

        self.assertEqual(200, status)
        self.assertNotIn("usedModel", body)

    # --- プロンプトは、アプリが送る材料と設定から、サーバーが組み立てる ---

    def prompt_event(self, prompt, images=None):
        event = chat_event()
        body = json.loads(event["body"])
        body["prompt"] = prompt
        if images is not None:
            body["images"] = images
        event["body"] = json.dumps(body)
        return event

    SUMMARY_PROMPT = CHAT_PROMPT

    def test_the_server_builds_the_prompt_from_the_spec(self):
        status, _ = call(self.prompt_event(self.SUMMARY_PROMPT))

        self.assertEqual(200, status)
        sent = self.gemini.call_args.args[1]
        self.assertIn("出来事の一覧", sent)
        self.assertIn("2件の日記", sent)
        self.assertIn("■2026年1月1日", sent)

    def test_the_photo_count_comes_from_the_images_sent(self):
        prompt = {
            "kind": "diary", "style": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
        }
        images = [
            {"s3_key": "a", "content_type": "image/jpeg"},
            {"s3_key": "b", "content_type": "image/jpeg"},
        ]

        fake_s3 = mock.MagicMock()
        fake_s3.get_object.return_value = {"Body": io.BytesIO(b"image")}

        with mock.patch.object(m, "s3", fake_s3):
            status, _ = call(self.prompt_event(prompt, images))

        self.assertEqual(200, status)
        self.assertIn("2枚添付しています", self.gemini.call_args.args[1])

    def test_photos_are_deleted_even_when_the_ai_fails(self):
        images = [{"s3_key": "a", "content_type": "image/jpeg"}]

        for error in (RuntimeError("boom"), m.UpstreamError("gemini", 503, "busy")):
            fake_s3 = mock.MagicMock()
            fake_s3.get_object.return_value = {"Body": io.BytesIO(b"image")}

            with mock.patch.object(m, "s3", fake_s3), mock.patch.object(
                m, "ask_gemini", side_effect=error
            ), mock.patch.object(m, "get_gemini_api_key", return_value="k"):
                call(self.prompt_event(CHAT_PROMPT, images))

            fake_s3.delete_objects.assert_called_once_with(
                Bucket=m.BUCKET_NAME,
                Delete={"Objects": [{"Key": "a"}], "Quiet": True},
            )
            fake_s3.delete_object.assert_not_called()

    def test_an_invalid_prompt_is_refused_without_using_ai(self):
        status, body = call(self.prompt_event({"kind": "unknown"}))

        self.assertEqual(400, status)
        self.assertIn("invalid prompt", body["error"])
        self.gemini.assert_not_called()

    def test_a_raw_message_is_refused(self):
        event = chat_event()
        body = json.loads(event["body"])
        del body["prompt"]
        body["message"] = "好きな文章"
        event["body"] = json.dumps(body)

        status, response_body = call(event)

        self.assertEqual(400, status)
        self.assertEqual("prompt is required", response_body["error"])
        self.gemini.assert_not_called()

    def test_a_raw_message_is_not_passed_even_with_a_prompt(self):
        event = self.prompt_event(self.SUMMARY_PROMPT)
        body = json.loads(event["body"])
        body["message"] = "好きな文章"
        event["body"] = json.dumps(body)

        status, _ = call(event)

        self.assertEqual(200, status)
        self.assertNotIn("好きな文章", self.gemini.call_args.args[1])

    def test_an_empty_diary_body_is_a_failure_and_no_tokens_are_used(self):
        self.gemini.return_value = ("タイトル: 無題\n本文:\n", 5000)

        status, body = call(chat_event())

        self.assertEqual(502, status)
        self.assertEqual("empty_diary_answer", body["error"])

        # トークンは使われない(使用量は0のまま)
        status, body = call(usage_event())
        self.assertEqual(200, status)
        self.assertEqual(0, body["usage"]["usedTokens"])

    def test_a_consult_answer_is_not_checked_for_a_diary_body(self):
        self.gemini.return_value = ("【相談の回答】\nどんな長さがいいですか？", 100)
        consult = {"kind": "consult_follow_up", "brief": "m", "history": [], "message": "x"}

        status, _ = call(self.prompt_event(consult))

        self.assertEqual(200, status)

    def test_a_missing_prompt_module_is_reported(self):
        with mock.patch.object(m, "diary_prompts", None):
            status, body = call(chat_event())

        self.assertEqual(500, status)
        self.assertEqual("diary_prompts.py is missing", body["error"])


class ModerationTest(unittest.TestCase):
    """AIに送る前の、違反の確認(OpenAIのModeration。本物には、つながない)"""

    DIARY_PROMPT = {
        "kind": "diary", "style": "diary", "diaryDate": "2026-01-01",
        "startDate": "2026-01-01", "endDate": "2026-01-01",
        "note": "今日は公園へ行った",
    }

    def setUp(self):
        fake_dynamo.tables = {"usage": {}, "accounts": {}, "devices": {}}
        self.month, _ = m.month_window()
        self.usage_key = f"{CLIENT_ID}#{self.month}"

        for name, value in (
            ("ask_gemini", ("日記", 1000)),
            ("ask_openai", ("日記", 1000)),
        ):
            patcher = mock.patch.object(m, name, return_value=value)
            setattr(self, name, patcher.start())
            self.addCleanup(patcher.stop)

        for name in ("get_api_key", "get_gemini_api_key"):
            patcher = mock.patch.object(m, name, return_value="key")
            patcher.start()
            self.addCleanup(patcher.stop)

        patcher = mock.patch.object(m, "post_json")
        self.post = patcher.start()
        self.post.return_value = {"results": [{"categories": {}}]}
        self.addCleanup(patcher.stop)

    def event(self, prompt=None):
        event = chat_event()
        body = json.loads(event["body"])
        body["prompt"] = prompt or self.DIARY_PROMPT
        event["body"] = json.dumps(body)
        return event

    def hit(self, *names):
        self.post.return_value = {"results": [{
            "categories": {name: True for name in names},
        }]}

    def used(self):
        row = fake_dynamo.tables["usage"].get(self.usage_key)
        return int(row["usedTokens"]["N"]) if row else 0

    def test_a_normal_diary_goes_through(self):
        status, _ = call(self.event())

        self.assertEqual(200, status)
        self.ask_gemini.assert_called_once()
        self.post.assert_called_once()

    def test_the_checked_text_is_the_users_own_text_only(self):
        call(self.event())

        sent = self.post.call_args.args[3]
        self.assertEqual("omni-moderation-latest", sent["model"])
        self.assertEqual(["今日は公園へ行った"], sent["input"])
        self.assertEqual(3, self.post.call_args.kwargs["timeout"])

    def test_a_blocked_category_stops_before_the_ai_and_costs_nothing(self):
        self.hit("illicit/violent")

        status, body = call(self.event())

        self.assertEqual(422, status)
        self.assertEqual("content_blocked", body["error"])
        self.ask_gemini.assert_not_called()
        self.ask_openai.assert_not_called()
        self.assertEqual(0, self.used())

    def test_each_blocked_category_stops(self):
        for name in sorted(m.MODERATION_BLOCK_CATEGORIES):
            with self.subTest(name):
                self.hit(name)
                status, body = call(self.event())
                self.assertEqual(422, status)

    def test_violence_and_self_harm_in_general_are_not_blocked(self):
        # 戦争のニュースの感想や、つらい気持ちは、日記で自然な内容
        self.hit("violence", "self-harm", "self-harm/intent", "harassment", "hate", "sexual")

        status, _ = call(self.event())

        self.assertEqual(200, status)
        self.ask_gemini.assert_called_once()

    def test_a_failed_check_lets_the_text_through(self):
        self.post.side_effect = OSError("network")

        status, _ = call(self.event())

        self.assertEqual(200, status)
        self.ask_gemini.assert_called_once()

    def test_a_failed_api_key_lets_the_text_through(self):
        with mock.patch.object(m, "get_api_key", side_effect=KeyError("x")):
            status, _ = call(self.event())

        self.assertEqual(200, status)
        self.ask_gemini.assert_called_once()
        self.post.assert_not_called()

    def test_it_can_be_turned_off(self):
        self.hit("illicit")

        with mock.patch.object(m, "MODERATION_ENABLED", False):
            status, _ = call(self.event())

        self.assertEqual(200, status)
        self.post.assert_not_called()

    def test_nothing_is_checked_when_there_is_no_text(self):
        prompt = dict(self.DIARY_PROMPT)
        del prompt["note"]

        status, _ = call(self.event(prompt))

        self.assertEqual(200, status)
        self.post.assert_not_called()

    def test_long_text_is_split_and_every_part_is_checked(self):
        prompt = dict(self.DIARY_PROMPT, note="あ" * 9000)

        call(self.event(prompt))

        sent = self.post.call_args.args[3]["input"]
        self.assertEqual([4000, 4000, 1000], [len(x) for x in sent])

    def test_it_stops_checking_when_it_takes_too_long(self):
        # 時計: 最初(締め切りを決める)、1回目の送信の前は 0 秒、2回目の送信の前には 100 秒たっている
        clock = iter([0, 0, 100, 100, 100])

        categories = m.blocked_categories(
            "key", ["あ" * 4000 * 40], now=lambda: next(clock)
        )

        self.assertEqual([], categories)
        self.assertEqual(1, self.post.call_count)

    def test_the_log_has_the_kind_categories_and_sources_only(self):
        self.hit("illicit")
        out = io.StringIO()

        with mock.patch("sys.stdout", out):
            call(self.event())

        logged = [json.loads(line) for line in out.getvalue().splitlines()
                  if line.startswith("{") and "content_blocked" in line]
        self.assertEqual(
            [{
                "action": "content_blocked", "kind": "diary",
                "categories": ["illicit"], "sources": ["note"],
            }],
            logged,
        )
        self.assertNotIn("公園", out.getvalue())
        self.assertNotIn(CLIENT_ID, out.getvalue())

    def test_the_top_scores_are_logged_without_the_text(self):
        # 動いたのに止まらなかったとき、しきい値を見直せるよう、スコアを残す
        self.post.return_value = {"results": [
            {"categories": {}, "category_scores": {
                "illicit": 0.31, "violence": 0.9, "illicit/violent": 0.02,
            }},
            {"categories": {}, "category_scores": {"illicit": 0.12}},
        ]}
        out = io.StringIO()

        with mock.patch("sys.stdout", out):
            status, _ = call(self.event())

        self.assertEqual(200, status)
        logged = [json.loads(line) for line in out.getvalue().splitlines()
                  if line.startswith("{") and '"moderation"' in line]
        self.assertEqual(
            [{
                "moderation": "checked", "kind": "diary", "chunks": 1,
                # 止めるカテゴリだけ(暴力一般のスコアは、残さない)。いちばん高い値
                "scores": {"illicit": 0.31, "illicit/violent": 0.02},
            }],
            logged,
        )
        self.assertNotIn("公園", out.getvalue())
        self.assertNotIn(CLIENT_ID, out.getvalue())

    def test_the_score_threshold_also_blocks_when_set(self):
        # 標準の判定は「該当なし」でも、スコアがしきい値以上なら断る(動作の確認・調整用)
        self.post.return_value = {"results": [{
            "categories": {"illicit": False},
            "category_scores": {"illicit": 0.094, "violence": 0.99},
        }]}

        with mock.patch.object(m, "MODERATION_SCORE_THRESHOLD", 0.05):
            status, body = call(self.event())

        self.assertEqual(422, status)
        self.assertEqual("content_blocked", body["error"])
        self.ask_gemini.assert_not_called()

    def test_the_score_threshold_is_not_used_when_not_set(self):
        self.post.return_value = {"results": [{
            "categories": {"illicit": False},
            "category_scores": {"illicit": 0.094},
        }]}

        with mock.patch.object(m, "MODERATION_SCORE_THRESHOLD", None):
            status, _ = call(self.event())

        self.assertEqual(200, status)

    def test_the_score_threshold_only_looks_at_the_blocked_categories(self):
        self.post.return_value = {"results": [{
            "categories": {},
            "category_scores": {"violence": 0.99, "self-harm": 0.99, "sexual": 0.99},
        }]}

        with mock.patch.object(m, "MODERATION_SCORE_THRESHOLD", 0.05):
            status, _ = call(self.event())

        self.assertEqual(200, status)

    def test_the_response_says_which_input_was_blocked(self):
        # アプリが、どこを見直すかを伝えられるよう、断った入力の名前を返す(文章は返さない)
        prompt = dict(
            self.DIARY_PROMPT, postsText="投稿A", memosText="ひとことB",
        )
        # 送った順: note, postsText, memosText。2つ目(postsText)だけが該当
        self.post.return_value = {"results": [
            {"categories": {}}, {"categories": {"illicit": True}}, {"categories": {}},
        ]}

        status, body = call(self.event(prompt))

        self.assertEqual(422, status)
        self.assertEqual(
            {"error": "content_blocked", "sources": ["postsText"]}, body
        )

    def test_several_blocked_inputs_are_listed_once_each_in_order(self):
        prompt = dict(self.DIARY_PROMPT, postsText="投稿A", memosText="ひとこと")
        self.post.return_value = {"results": [
            {"categories": {"illicit": True}},
            {"categories": {"hate/threatening": True}},
            {"categories": {"illicit/violent": True}},
        ]}

        _, body = call(self.event(prompt))

        self.assertEqual(["note", "postsText", "memosText"], body["sources"])

    def test_a_long_text_is_one_source_even_when_split(self):
        prompt = dict(self.DIARY_PROMPT, note="あ" * 9000)
        self.post.return_value = {"results": [
            {"categories": {}}, {"categories": {"illicit": True}},
            {"categories": {"illicit": True}},
        ]}

        _, body = call(self.event(prompt))

        self.assertEqual(["note"], body["sources"])

    def test_a_usage_limit_is_judged_before_the_check(self):
        self.hit("illicit")
        fake_dynamo.tables["usage"][self.usage_key] = {
            "usedTokens": {"N": str(FREE_LIMIT)}
        }

        status, body = call(self.event())

        self.assertEqual(429, status)
        self.post.assert_not_called()

    def test_the_other_kinds_check_their_own_text(self):
        for prompt, expected in (
            ({"kind": "consult_follow_up", "brief": "b", "message": "もっと短く",
              "history": [{"fromUser": True, "text": "前の発言"},
                          {"fromUser": False, "text": "AIの返事"}]},
             ["もっと短く", "前の発言"]),
        ):
            with self.subTest(prompt["kind"]):
                self.post.reset_mock()
                call(self.event(prompt))
                self.assertEqual(expected, self.post.call_args.args[3]["input"])


class InquiryRouteTest(unittest.TestCase):
    """/inquiries が、inquiry.py に渡される(HTTP APIとREST APIの両方)"""

    def event(self, method, client_id=CLIENT_ID, rest=False):
        headers = {"X-Client-Id": client_id} if client_id else {}
        event = {"headers": headers, "body": '{"message": "m"}'}
        if rest:
            event.update(httpMethod=method, resource="/inquiries")
        else:
            event["routeKey"] = f"{method} /inquiries"
        return event

    def test_routes_to_inquiry_module(self):
        for method in ("POST", "GET"):
            for rest in (False, True):
                with mock.patch.object(
                    m.inquiry, "handle", return_value=(200, {"ok": 1})
                ) as handle:
                    status, body = call(self.event(method, rest=rest))

                self.assertEqual((status, body), (200, {"ok": 1}))
                handle.assert_called_once_with(
                    method, m.dynamodb, CLIENT_ID, '{"message": "m"}'
                )

    def test_client_id_is_required(self):
        status, body = call(self.event("POST", client_id=None))
        self.assertEqual((status, body), (400, {"error": "client_id_required"}))

        status, _ = call(self.event("GET", client_id="x"))
        self.assertEqual(status, 400)

    def test_missing_module_is_500(self):
        with mock.patch.object(m, "inquiry", None):
            status, body = call(self.event("GET"))

        self.assertEqual(status, 500)
        self.assertIn("inquiry.py", body["error"])


class PushTokenRouteTest(unittest.TestCase):
    def event(self, client_id=CLIENT_ID, rest=False):
        headers = {"X-Client-Id": client_id} if client_id else {}
        event = {"headers": headers, "body": '{"token": "t"}'}
        if rest:
            event.update(httpMethod="POST", resource="/push-token")
        else:
            event["routeKey"] = "POST /push-token"
        return event

    def test_routes_to_inquiry_module(self):
        for rest in (False, True):
            with mock.patch.object(
                m.inquiry, "handle_push_token", return_value=(200, {"ok": True})
            ) as handle:
                status, body = call(self.event(rest=rest))

            self.assertEqual((status, body), (200, {"ok": True}))
            handle.assert_called_once_with(
                m.dynamodb, CLIENT_ID, '{"token": "t"}'
            )

    def test_client_id_is_required(self):
        status, body = call(self.event(client_id=None))
        self.assertEqual((status, body), (400, {"error": "client_id_required"}))

    def test_missing_module_is_500(self):
        with mock.patch.object(m, "inquiry", None):
            status, _ = call(self.event())
        self.assertEqual(status, 500)


class AskGeminiTimeoutTest(unittest.TestCase):
    """Geminiの待ち時間(写真が多いと時間がかかるため、10秒では足りなかった)"""

    OK = {
        "candidates": [{"content": {"parts": [{"text": "回答"}]}}],
        "usageMetadata": {"totalTokenCount": 10},
    }

    def run_gemini(self, outcomes):
        """outcomes: 呼ばれるたびの結果(例外か応答)と、その間に進む秒数のリスト"""
        clock = [0.0]
        timeouts = []
        sleeps = []
        queue = list(outcomes)
        self.sleeps = sleeps

        def fake_post(provider, url, headers, body, timeout=None, total_timeout=None):
            timeouts.append(timeout)
            result, seconds = queue.pop(0)
            clock[0] += seconds
            if isinstance(result, Exception):
                raise result
            return result

        def fake_sleep(seconds):
            sleeps.append(seconds)
            clock[0] += seconds

        with mock.patch.object(m, "post_json", fake_post), \
                mock.patch.object(m.time, "sleep", fake_sleep), \
                mock.patch.object(m.time, "monotonic", lambda: clock[0]):
            try:
                answer = m.ask_gemini("key", "message", [])
            except m.UpstreamError as e:
                answer = e

        return answer, timeouts

    def test_thinking_is_limited_and_retried_without_on_400(self):
        bodies = []

        def fake_post(provider, url, headers, body, timeout=None, total_timeout=None):
            bodies.append(body)
            if len(bodies) == 1:
                raise m.UpstreamError("Gemini", 400, "bad thinking")
            return self.OK

        with mock.patch.object(m, "post_json", fake_post):
            answer = m.ask_gemini("key", "message", [])

        self.assertEqual(answer, ("回答", 10))
        self.assertEqual(
            bodies[0]["generationConfig"]["thinkingConfig"],
            m.GEMINI_THINKING_CONFIG,
        )
        self.assertNotIn("generationConfig", bodies[1])

    @staticmethod
    def photos(count):
        return [{"content_type": "image/jpeg", "base64": "QQ=="} for _ in range(count)]

    def test_media_resolution_depends_on_the_number_of_photos(self):
        cases = {0: None, 1: None, 100: None, 101: "MEDIA_RESOLUTION_MEDIUM",
                 250: "MEDIA_RESOLUTION_MEDIUM", 251: "MEDIA_RESOLUTION_LOW",
                 492: "MEDIA_RESOLUTION_LOW"}
        for count, expected in cases.items():
            self.assertEqual(m.gemini_media_resolution(count), expected, count)

    def sent_bodies(self, count, outcomes=None):
        bodies = []
        queue = list(outcomes or [self.OK])

        def fake_post(provider, url, headers, body, timeout=None, total_timeout=None):
            bodies.append(body)
            result = queue.pop(0)
            if isinstance(result, Exception):
                raise result
            return result

        printed = io.StringIO()
        with mock.patch.object(m, "post_json", fake_post), mock.patch("sys.stdout", printed):
            m.ask_gemini("key", "message", self.photos(count))

        return bodies, printed.getvalue()

    def test_many_photos_are_read_coarsely_and_the_value_is_logged(self):
        for count, expected in ((100, None), (101, "MEDIA_RESOLUTION_MEDIUM"), (300, "MEDIA_RESOLUTION_LOW")):
            bodies, logged = self.sent_bodies(count)
            config = bodies[0]["generationConfig"]
            self.assertEqual(config["thinkingConfig"], m.GEMINI_THINKING_CONFIG)
            self.assertEqual(config.get("mediaResolution"), expected, count)
            self.assertIn(f'"mediaResolution": "{expected or "default"}"', logged)

    def test_media_resolution_stays_when_thinking_is_dropped_on_400(self):
        bodies, _ = self.sent_bodies(300, [m.UpstreamError("Gemini", 400, "bad"), self.OK])

        self.assertNotIn("thinkingConfig", bodies[1]["generationConfig"])
        self.assertEqual(bodies[1]["generationConfig"]["mediaResolution"], "MEDIA_RESOLUTION_LOW")

    def test_the_whole_request_is_cut_off_before_the_lambda_runs_out(self):
        calls = []

        def fake_post(provider, url, headers, body, timeout=None, total_timeout=None):
            calls.append((timeout, total_timeout))
            return self.OK

        context = mock.Mock()
        context.get_remaining_time_in_millis.return_value = 60_000

        with mock.patch.object(m, "post_json", fake_post):
            m.ask_gemini("key", "message", [], context)

        self.assertEqual(calls, [(60 - m.CUTOFF_RESERVE_SECONDS,) * 2])
        self.assertGreaterEqual(m.CUTOFF_RESERVE_SECONDS, 5)

    def test_a_slow_request_is_cut_off_by_the_total_limit(self):
        import time as real_time

        def slow_urlopen(request, timeout=None):
            real_time.sleep(2)
            raise AssertionError("should have been cut off")

        started = real_time.monotonic()
        with mock.patch.object(m.urllib.request, "urlopen", slow_urlopen):
            with self.assertRaises(TimeoutError):
                m.post_json("Gemini", "https://example.test", {}, {}, timeout=10, total_timeout=0.2)

        self.assertLess(real_time.monotonic() - started, 1.5)

    def test_a_real_cut_off_tells_the_app_it_timed_out(self):
        # アプリは、"timed out" の文字で時間切れを見分ける(ないと「混み合っている」と表示される)。
        # post_json ではなく urlopen を遅くして、全体の打ち切りを、本当に起こす
        import time as real_time

        def slow_urlopen(request, timeout=None):
            real_time.sleep(2)
            raise AssertionError("should have been cut off")

        context = mock.Mock()
        # 残り5.2秒 → 打ち切りまで、最小の1秒
        context.get_remaining_time_in_millis.return_value = 5_200

        for provider, ask in (
            ("Gemini", lambda: m.ask_gemini("key", "message", [], context)),
            ("OpenAI", lambda: m.ask_openai("key", "message", [], context)),
        ):
            started = real_time.monotonic()
            with mock.patch.object(m.urllib.request, "urlopen", slow_urlopen):
                with self.assertRaises(m.UpstreamError) as raised:
                    ask()

            self.assertLess(real_time.monotonic() - started, 1.9, provider)
            self.assertEqual(raised.exception.provider, provider)
            self.assertIn("timed out", str(raised.exception.details).lower(), provider)

    def test_a_fast_request_and_errors_pass_through_the_total_limit(self):
        class Response(io.BytesIO):
            def __enter__(self):
                return self

            def __exit__(self, *a):
                return False

        with mock.patch.object(m.urllib.request, "urlopen", lambda r, timeout=None: Response(b'{"ok": 1}')):
            self.assertEqual(m.post_json("G", "https://example.test", {}, {}, total_timeout=5), {"ok": 1})

        error = m.urllib.error.HTTPError("https://example.test", 429, "x", {}, io.BytesIO(b'{"e": 1}'))
        with mock.patch.object(m.urllib.request, "urlopen", mock.Mock(side_effect=error)):
            with self.assertRaises(m.UpstreamError) as raised:
                m.post_json("G", "https://example.test", {}, {}, total_timeout=5)
        self.assertEqual((raised.exception.status, raised.exception.details), (429, '{"e": 1}'))

    def test_moderation_failure_on_429_logs_only_the_openai_error_code(self):
        details = json.dumps({"error": {
            "message": "You exceeded your current quota, sk-secret",
            "type": "insufficient_quota", "code": "insufficient_quota"}})
        logged = m.moderation_failed_log(m.UpstreamError("OpenAI", 429, details))

        self.assertEqual(json.loads(logged), {
            "warning": "moderation_failed", "error": "UpstreamError",
            "status": 429, "code": "insufficient_quota"})
        self.assertNotIn("secret", logged)
        self.assertNotIn("exceeded", logged)

    def test_moderation_log_ignores_unsafe_or_missing_codes_and_other_statuses(self):
        for details in ("not json", "{}", json.dumps({"error": {"code": "has space!"}}),
                        json.dumps({"error": {"code": None}}), json.dumps({"error": {"code": "x" * 100}})):
            logged = json.loads(m.moderation_failed_log(m.UpstreamError("OpenAI", 429, details)))
            self.assertNotIn("code", logged, details)

        other = json.dumps({"error": {"code": "invalid_api_key"}})
        self.assertNotIn("code", json.loads(m.moderation_failed_log(m.UpstreamError("OpenAI", 401, other))))

    def test_only_flash_lite_is_used(self):
        self.assertEqual(["gemini-3.5-flash-lite"], m.GEMINI_MODELS)

    def test_the_model_name_is_fixed_and_not_an_alias(self):
        # 「-latest」の別名は、Googleが指す先を変えるため使わない
        self.assertTrue(all("latest" not in name for name in m.GEMINI_MODELS))

    def test_the_single_model_may_use_the_whole_budget(self):
        answer, timeouts = self.run_gemini([(self.OK, 100)])

        self.assertEqual(answer, ("回答", 10))
        self.assertEqual(timeouts, [m.GEMINI_TOTAL_BUDGET])
        self.assertLess(m.GEMINI_TOTAL_BUDGET, 120)

    def test_a_busy_response_is_retried_on_the_same_model(self):
        busy = m.UpstreamError("Gemini", 503, "busy")
        answer, timeouts = self.run_gemini([(busy, 3), (busy, 2), (self.OK, 5)])

        self.assertEqual(answer, ("回答", 10))
        self.assertEqual(3, len(timeouts))
        self.assertEqual([3, 6], self.sleeps)

    def test_a_busy_response_is_raised_after_the_retries(self):
        busy = m.UpstreamError("Gemini", 503, "busy")
        answer, timeouts = self.run_gemini([(busy, 1)] * 10)

        self.assertIsInstance(answer, m.UpstreamError)
        self.assertEqual(503, answer.status)
        self.assertEqual(1 + m.GEMINI_SAME_MODEL_RETRIES, len(timeouts))

    def test_the_retry_gets_only_the_remaining_time(self):
        busy = m.UpstreamError("Gemini", 503, "busy")
        answer, timeouts = self.run_gemini([(busy, 20), (self.OK, 5)])

        self.assertEqual(answer, ("回答", 10))
        self.assertEqual(timeouts[1], m.GEMINI_TOTAL_BUDGET - 20 - 3)

    def test_no_retry_when_the_time_is_nearly_used_up(self):
        busy = m.UpstreamError("Gemini", 503, "busy")
        answer, timeouts = self.run_gemini([(busy, m.GEMINI_TOTAL_BUDGET - 5)])

        self.assertIsInstance(answer, m.UpstreamError)
        self.assertEqual(1, len(timeouts))
        self.assertEqual([], self.sleeps)

    def test_a_quota_error_is_not_retried(self):
        quota = m.UpstreamError("Gemini", 429, "quota")
        answer, timeouts = self.run_gemini([(quota, 1), (self.OK, 1)])

        self.assertIsInstance(answer, m.UpstreamError)
        self.assertEqual(429, answer.status)
        self.assertEqual(1, len(timeouts))

    def test_an_empty_answer_is_a_failure_and_not_charged(self):
        empty = {
            "candidates": [{"content": {"parts": []}, "finishReason": "STOP"}],
            "usageMetadata": {"totalTokenCount": 2434},
        }
        answer, timeouts = self.run_gemini([(empty, 15)])

        self.assertIsInstance(answer, m.UpstreamError)
        self.assertIn("no answer text", str(answer.details))

    # --- 実際に答えたモデルの名前 ---

    def test_the_answering_model_is_reported(self):
        def fake_post(provider, url, headers, body, timeout=None, total_timeout=None):
            return self.OK

        info = {}
        with mock.patch.object(m, "post_json", fake_post):
            m.ask_gemini("key", "message", [], info=info)

        self.assertEqual({"model": "gemini-3.5-flash-lite"}, info)

    def test_a_timeout_is_raised_as_upstream_error(self):
        answer, timeouts = self.run_gemini(
            [(TimeoutError("timed out"), m.GEMINI_TOTAL_BUDGET)]
        )

        self.assertIsInstance(answer, m.UpstreamError)
        self.assertIn("timed out", str(answer.details))
        self.assertEqual(1, len(timeouts))

    def test_next_model_gets_the_remaining_time_when_models_are_added(self):
        # 予備のモデルを足したとき(1モデル60秒)の動き
        with mock.patch.object(m, "GEMINI_MODELS", ["a", "b", "c"]), \
                mock.patch.object(m, "GEMINI_ATTEMPT_TIMEOUT", 60):
            answer, timeouts = self.run_gemini([
                (TimeoutError("timed out"), 60),
                (self.OK, 5),
            ])

        self.assertEqual(answer, ("回答", 10))
        self.assertEqual(timeouts, [60, m.GEMINI_TOTAL_BUDGET - 60])

    def test_no_next_model_when_the_time_is_used_up(self):
        with mock.patch.object(m, "GEMINI_MODELS", ["a", "b", "c"]), \
                mock.patch.object(m, "GEMINI_ATTEMPT_TIMEOUT", 60):
            answer, timeouts = self.run_gemini([
                (TimeoutError("timed out"), 60),
                (TimeoutError("timed out"), m.GEMINI_TOTAL_BUDGET - 60),
            ])

        self.assertIsInstance(answer, m.UpstreamError)
        self.assertEqual(len(timeouts), 2)


class AskOpenAiTest(unittest.TestCase):
    """GPTの、回答の取り出しと、考える量の指定"""

    PLAIN = {
        "output": [
            {
                "type": "message",
                "content": [{"type": "output_text", "text": "回答です"}],
            }
        ],
        "usage": {"input_tokens": 100, "output_tokens": 20, "total_tokens": 120},
    }

    # 考えるモデルは、先頭に思考の項目(reasoning)が入る
    WITH_REASONING = {
        "output": [
            {"type": "reasoning", "summary": []},
            {
                "type": "message",
                "content": [
                    {"type": "output_text", "text": "回答"},
                    {"type": "output_text", "text": "です"},
                ],
            },
        ],
        "usage": {
            "input_tokens": 100,
            "output_tokens": 220,
            "total_tokens": 320,
            "output_tokens_details": {"reasoning_tokens": 200},
        },
    }

    def ask(self, data, effort=""):
        with mock.patch.object(m, "post_json", return_value=data) as post, \
                mock.patch.object(m, "OPENAI_REASONING_EFFORT", effort):
            result = m.ask_openai("key", "こんにちは", [])

        return result, post.call_args.args[3]

    def test_a_blank_answer_is_a_failure_so_no_tokens_are_used(self):
        for text in ("", "  ", "\n\n"):
            data = {
                "output": [{
                    "type": "message",
                    "content": [{"type": "output_text", "text": text}],
                }],
                "usage": {"total_tokens": 50},
            }

            with self.subTest(repr(text)):
                with self.assertRaises(m.UpstreamError) as raised:
                    self.ask(data)

                self.assertIn("no answer text", str(raised.exception.details))

    def test_the_answering_model_is_reported(self):
        info = {}
        with mock.patch.object(m, "post_json", return_value=self.PLAIN), \
                mock.patch.object(m, "OPENAI_MODEL", "gpt-test"):
            m.ask_openai("key", "こんにちは", [], info=info)

        self.assertEqual({"model": "gpt-test"}, info)

    def test_plain_response(self):
        (answer, tokens), _ = self.ask(self.PLAIN)

        self.assertEqual(answer, "回答です")
        self.assertEqual(tokens, 120)

    def test_reasoning_item_before_the_message_is_skipped(self):
        (answer, tokens), _ = self.ask(self.WITH_REASONING)

        self.assertEqual(answer, "回答です")
        self.assertEqual(tokens, 320)

    def test_effort_is_not_sent_unless_set(self):
        _, payload = self.ask(self.PLAIN)

        self.assertNotIn("reasoning", payload)

    def test_effort_is_sent_when_set(self):
        _, payload = self.ask(self.PLAIN, effort="minimal")

        self.assertEqual(payload["reasoning"], {"effort": "minimal"})

    def test_response_without_answer_text_is_an_error(self):
        with self.assertRaises(m.UpstreamError):
            self.ask({"output": [{"type": "reasoning"}], "usage": {}})

    def test_model_comes_from_the_environment_with_a_default(self):
        self.assertEqual(m.OPENAI_MODEL, "gpt-6-luna")
        self.assertEqual(m.OPENAI_REASONING_EFFORT, "none")

    def test_wait_time_is_limited_by_the_budget(self):
        _, _ = self.ask(self.PLAIN)

        with mock.patch.object(m, "post_json", return_value=self.PLAIN) as post:
            m.ask_openai("key", "こんにちは", [])

        self.assertEqual(post.call_args.kwargs["timeout"], m.OPENAI_TOTAL_BUDGET)

    def test_wait_time_is_limited_by_the_lambda_remaining_time(self):
        context = mock.Mock()
        context.get_remaining_time_in_millis.return_value = 30_000

        with mock.patch.object(m, "post_json", return_value=self.PLAIN) as post:
            m.ask_openai("key", "こんにちは", [], context)

        # Lambdaの残りが5秒になる前に、必ず打ち切る(送信を含めた全体の制限も同じ)
        self.assertEqual(
            post.call_args.kwargs["timeout"], 30 - m.CUTOFF_RESERVE_SECONDS
        )
        self.assertEqual(
            post.call_args.kwargs["total_timeout"], 30 - m.CUTOFF_RESERVE_SECONDS
        )

    def test_timeout_becomes_an_upstream_error_the_app_can_recognize(self):
        with mock.patch.object(
            m, "post_json", side_effect=TimeoutError("The read operation timed out")
        ):
            with self.assertRaises(m.UpstreamError) as raised:
                m.ask_openai("key", "こんにちは", [])

        self.assertEqual(raised.exception.provider, "OpenAI")
        self.assertIn("timed out", raised.exception.details)

    def test_budgets_fit_in_the_120_second_gateway(self):
        self.assertLess(m.GEMINI_TOTAL_BUDGET, 120)
        self.assertLess(m.OPENAI_TOTAL_BUDGET, 120)


class GeminiApiKeyTest(unittest.TestCase):
    def setUp(self):
        patcher = mock.patch.object(m, "ssm")
        self.ssm = patcher.start()
        self.addCleanup(patcher.stop)

        patcher = mock.patch.object(m, "secrets_manager")
        self.secrets = patcher.start()
        self.addCleanup(patcher.stop)

    def test_Parameter_Storeから暗号を解いて読む(self):
        self.ssm.get_parameter.return_value = {"Parameter": {"Value": " gem-key \n"}}

        self.assertEqual("gem-key", m.get_gemini_api_key())

        self.ssm.get_parameter.assert_called_once_with(
            Name=m.GEMINI_PARAMETER_NAME, WithDecryption=True
        )
        self.secrets.get_secret_value.assert_not_called()

    def test_JSONで保存されていても_キーを取り出せる(self):
        self.ssm.get_parameter.return_value = {
            "Parameter": {"Value": '{"GEMINI_API_KEY": "gem-key"}'}
        }

        self.assertEqual("gem-key", m.get_gemini_api_key())

    def test_パラメータがないときは_Secrets_Managerから読む(self):
        self.ssm.get_parameter.side_effect = ClientError(
            {"Error": {"Code": "ParameterNotFound"}}, "GetParameter"
        )
        self.secrets.get_secret_value.return_value = {"SecretString": "old-key"}

        self.assertEqual("old-key", m.get_gemini_api_key())

    def test_OpenAIのキーは_これまでどおりSecrets_Managerから読む(self):
        self.secrets.get_secret_value.return_value = {
            "SecretString": '{"OPENAI_API_KEY": "oa-key"}'
        }

        self.assertEqual(
            "oa-key", m.get_api_key(m.OPENAI_SECRET_NAME, "OPENAI_API_KEY")
        )
        self.ssm.get_parameter.assert_not_called()


class ImageSizeTest(unittest.TestCase):
    @staticmethod
    def jpeg(width, height, sof=0xC0, with_app0=True, fill=0):
        data = bytearray([0xFF, 0xD8])
        if with_app0:
            data += bytes([0xFF, 0xE0, 0x00, 0x10]) + b"JFIF\x00\x01\x01\x00"
            data += bytes([0x00, 0x01, 0x00, 0x01, 0x00, 0x00])
        # DHT(縦横ではないので、読み飛ばされる)
        data += bytes([0xFF, 0xC4, 0x00, 0x04, 0x00, 0x00])
        data += bytes([0xFF] * fill)
        data += bytes([0xFF, sof, 0x00, 0x0B, 0x08])
        data += bytes([height >> 8, height & 0xFF, width >> 8, width & 0xFF])
        data += bytes([0x01, 0x01, 0x11, 0x00])
        return bytes(data)

    def test_JPEGの縦横を読む(self):
        self.assertEqual(m.image_size(self.jpeg(1024, 576)), (1024, 576))
        self.assertEqual(m.image_size(self.jpeg(576, 1024)), (576, 1024))

    def test_プログレッシブや詰め物があっても読める(self):
        self.assertEqual(m.image_size(self.jpeg(800, 600, sof=0xC2)), (800, 600))
        self.assertEqual(m.image_size(self.jpeg(640, 480, fill=3)), (640, 480))
        self.assertEqual(m.image_size(self.jpeg(300, 200, with_app0=False)), (300, 200))

    def test_PNGの縦横を読む(self):
        png = (
            b"\x89PNG\r\n\x1a\n" + b"\x00\x00\x00\x0dIHDR"
            + (320).to_bytes(4, "big") + (240).to_bytes(4, "big")
        )
        self.assertEqual(m.image_size(png), (320, 240))

    def test_読めないときは_None(self):
        self.assertIsNone(m.image_size(b""))
        self.assertIsNone(m.image_size(b"image"))
        broken = self.jpeg(100, 100)
        self.assertIsNone(m.image_size(broken[:-8]))

    def test_画像を渡すと_縦横とバイト数をログに出す(self):
        prompt = {
            "kind": "diary", "style": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
        }
        jpeg = self.jpeg(576, 1024)
        fake_s3 = mock.MagicMock()
        # 並列に読むので、呼ばれる順番ではなく、写真の名前で返す
        bodies = {"a": jpeg, "b": b"image"}
        fake_s3.get_object.side_effect = lambda Bucket, Key: {"Body": io.BytesIO(bodies[Key])}
        event = chat_event()
        body = json.loads(event["body"])
        body["prompt"] = prompt
        body["images"] = [
            {"s3_key": "a", "content_type": "image/jpeg"},
            {"s3_key": "b", "content_type": "image/jpeg"},
        ]
        event["body"] = json.dumps(body)

        printed = io.StringIO()
        with mock.patch.object(m, "s3", fake_s3), \
                mock.patch.object(m, "ask_gemini", return_value=("ok", 10)), \
                mock.patch("sys.stdout", printed):
            call(event)

        logged = [
            json.loads(line) for line in printed.getvalue().splitlines()
            if line.startswith("{") and "imageCount" in line
        ]
        self.assertEqual(len(logged), 1)
        self.assertEqual(logged[0]["imageCount"], 2)
        self.assertEqual(
            logged[0]["images"], [f"576x1024:{len(jpeg)}", "?:5"]
        )

    def test_写真が多くても_並列に読んで_順番は変わらない(self):
        prompt = {
            "kind": "diary", "style": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
        }
        count = 60
        # 写真ごとに、バイト数を変えて、順番を見分ける
        bodies = {f"k{i}": b"x" * (i + 1) for i in range(count)}
        fake_s3 = mock.MagicMock()
        fake_s3.get_object.side_effect = lambda Bucket, Key: {"Body": io.BytesIO(bodies[Key])}
        event = chat_event()
        body = json.loads(event["body"])
        body["prompt"] = prompt
        body["images"] = [{"s3_key": f"k{i}", "content_type": "image/jpeg"} for i in range(count)]
        event["body"] = json.dumps(body)

        printed = io.StringIO()
        with mock.patch.object(m, "s3", fake_s3), \
                mock.patch.object(m, "get_gemini_api_key", return_value="k"), \
                mock.patch.object(m, "ask_gemini", return_value=("ok", 10)), \
                mock.patch("sys.stdout", printed):
            status, result = call(event)

        logged = [
            json.loads(line) for line in printed.getvalue().splitlines()
            if line.startswith("{") and "imageCount" in line
        ]
        self.assertEqual(status, 200, result)
        self.assertEqual(logged[0]["images"], [f"?:{i + 1}" for i in range(count)])
        # 日記を返す前に、まとめて1回で消している
        fake_s3.delete_objects.assert_called_once()
        fake_s3.delete_object.assert_not_called()

    def test_写真を読めなかったときは_500で_写真は消す(self):
        prompt = {
            "kind": "diary", "style": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
        }
        fake_s3 = mock.MagicMock()
        fake_s3.get_object.side_effect = RuntimeError("s3 down")
        event = chat_event()
        body = json.loads(event["body"])
        body["prompt"] = prompt
        body["images"] = [{"s3_key": "a", "content_type": "image/jpeg"}]
        event["body"] = json.dumps(body)

        with mock.patch.object(m, "s3", fake_s3), mock.patch("traceback.print_exc"):
            status, _ = call(event)

        self.assertEqual(status, 500)
        fake_s3.delete_objects.assert_called_once()


class ImageHandlingTest(unittest.TestCase):
    """写真の多い日記が、Lambdaの時間切れにならないための、まとめて消す・並列に読む処理"""

    def test_写真はまとめて消す(self):
        fake_s3 = mock.MagicMock()
        images = [{"s3_key": f"k{i}"} for i in range(5)]

        with mock.patch.object(m, "s3", fake_s3):
            m.delete_uploaded_images(images)

        fake_s3.delete_objects.assert_called_once()
        kwargs = fake_s3.delete_objects.call_args.kwargs
        self.assertEqual([o["Key"] for o in kwargs["Delete"]["Objects"]], [f"k{i}" for i in range(5)])
        self.assertTrue(kwargs["Delete"]["Quiet"])
        fake_s3.delete_object.assert_not_called()

    def test_1000枚を超えたら_1000枚ずつに分けて消す(self):
        fake_s3 = mock.MagicMock()
        images = [{"s3_key": f"k{i}"} for i in range(2300)]

        with mock.patch.object(m, "s3", fake_s3):
            m.delete_uploaded_images(images)

        sizes = [len(c.kwargs["Delete"]["Objects"]) for c in fake_s3.delete_objects.call_args_list]
        self.assertEqual(sizes, [1000, 1000, 300])

    def test_キーのない写真や_リストでないものは_無視する(self):
        fake_s3 = mock.MagicMock()
        with mock.patch.object(m, "s3", fake_s3):
            m.delete_uploaded_images("x")
            m.delete_uploaded_images([{}, {"s3_key": ""}, "a", None])
        fake_s3.delete_objects.assert_not_called()

    def test_消せなかった分は_ログに残し_処理は続ける(self):
        fake_s3 = mock.MagicMock()
        fake_s3.delete_objects.return_value = {
            "Errors": [{"Key": "secret-name", "Code": "AccessDenied"}] * 3
        }
        printed = io.StringIO()

        with mock.patch.object(m, "s3", fake_s3), mock.patch("sys.stdout", printed):
            m.delete_uploaded_images([{"s3_key": "a"}])

        logged = json.loads(printed.getvalue().strip())
        self.assertEqual(logged, {"warning": "image_delete_failed", "count": 3, "codes": ["AccessDenied"]})
        self.assertNotIn("secret-name", printed.getvalue())

    def test_削除が例外になっても_次のまとまりを消す(self):
        fake_s3 = mock.MagicMock()
        fake_s3.delete_objects.side_effect = [RuntimeError("boom"), {}]
        images = [{"s3_key": f"k{i}"} for i in range(1500)]

        with mock.patch.object(m, "s3", fake_s3), mock.patch("traceback.print_exc"):
            m.delete_uploaded_images(images)

        self.assertEqual(fake_s3.delete_objects.call_count, 2)

    def test_違反の確認の失敗ログに_提供元の状態が出る(self):
        error = m.UpstreamError("openai", 429, {"message": "secret details"})
        logged = json.loads(m.moderation_failed_log(error))
        self.assertEqual(logged, {"warning": "moderation_failed", "error": "UpstreamError", "status": 429})
        self.assertNotIn("secret", json.dumps(logged))

        logged = json.loads(m.moderation_failed_log(KeyError("x")))
        self.assertEqual(logged, {"warning": "moderation_failed", "error": "KeyError"})


class RecordOrderTest(unittest.TestCase):
    """成功時は「写真の削除 → トークンを引く → 回答」の順。残り時間がなければ、引かない"""

    def setUp(self):
        fake_dynamo.tables = {"usage": {}, "accounts": {}, "devices": {}}
        for name, value in (
            ("ask_gemini", mock.Mock(return_value=("本文あり\n日記です。", 1000))),
            ("get_gemini_api_key", mock.Mock(return_value="k")),
            ("check_content", mock.Mock(return_value=([], []))),
        ):
            patcher = mock.patch.object(m, name, value)
            patcher.start()
            self.addCleanup(patcher.stop)

        self.calls = mock.Mock()
        self.s3 = mock.MagicMock()
        self.s3.get_object.return_value = {"Body": io.BytesIO(b"image")}
        self.s3.delete_objects.side_effect = lambda **k: self.calls.delete(k) or {}
        real_record = m.record_usage
        self.record = mock.Mock(side_effect=lambda *a, **k: (self.calls.record(), real_record(*a, **k))[1])

    def event(self):
        event = chat_event()
        body = json.loads(event["body"])
        body["prompt"] = {
            "kind": "diary", "style": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
        }
        body["images"] = [{"s3_key": "a", "content_type": "image/jpeg"}]
        event["body"] = json.dumps(body)
        return event

    def run_handler(self, remaining_millis=60_000, event=None):
        context = mock.Mock()
        context.get_remaining_time_in_millis.return_value = remaining_millis

        with mock.patch.object(m, "s3", self.s3), \
                mock.patch.object(m, "record_usage", self.record), \
                mock.patch.object(m.diary_prompts, "is_empty_diary_answer", return_value=False):
            result = m.lambda_handler(event or self.event(), context)

        return result["statusCode"], json.loads(result["body"])

    def test_写真の削除のあとに_トークンを引く(self):
        status, _ = self.run_handler()

        self.assertEqual(status, 200)
        self.assertEqual([c[0] for c in self.calls.mock_calls], ["delete", "record"])

    def test_成功時の削除は1回だけ(self):
        self.run_handler()
        self.assertEqual(self.s3.delete_objects.call_count, 1)

    def test_残り時間が3秒未満なら_引かずに時間切れを返す(self):
        status, body = self.run_handler(remaining_millis=2_900)

        self.assertEqual(status, 502)
        self.assertIn("timed out", json.dumps(body).lower())
        self.record.assert_not_called()
        # 写真は消えている(1回だけ)
        self.assertEqual(self.s3.delete_objects.call_count, 1)

    def test_残り時間がちょうど3秒なら_引く(self):
        status, _ = self.run_handler(remaining_millis=3_000)
        self.assertEqual(status, 200)
        self.record.assert_called_once()

    def test_写真の削除に失敗しても_日記は返り_トークンも引かれる(self):
        self.s3.delete_objects.side_effect = RuntimeError("s3 down")

        with mock.patch("traceback.print_exc"):
            status, body = self.run_handler()

        self.assertEqual(status, 200)
        self.assertIn("answer", body)
        self.record.assert_called_once()

    def test_AIが失敗したときも_写真は消し_トークンは引かない(self):
        m.ask_gemini.side_effect = m.UpstreamError("gemini", 503, "busy")

        status, _ = self.run_handler()

        self.assertEqual(status, 502)
        self.assertEqual(self.s3.delete_objects.call_count, 1)
        self.record.assert_not_called()


class UnsetLimitTest(unittest.TestCase):
    def test_上限の環境変数がないと_起動のときにエラーで止まる(self):
        env = {k: v for k, v in os.environ.items() if not k.startswith("MONTHLY_LIMIT_")}
        with mock.patch.dict(os.environ, env, clear=True):
            with self.assertRaises(RuntimeError) as ctx:
                load_lambda()
        self.assertIn("MONTHLY_LIMIT_FREE_TOKENS", str(ctx.exception))
        # 他のテストが使う、読み込み済みのモジュールに、戻す
        load_lambda()


if __name__ == "__main__":
    unittest.main()
