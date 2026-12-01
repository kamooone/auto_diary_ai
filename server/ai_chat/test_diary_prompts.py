"""日記まわりのプロンプトの動作確認

  python3 -m unittest server/ai_chat/test_diary_prompts.py

プロンプトを直したら、ここのテストも、変更に合わせて直す(文面を確かめるテストが失敗したら、
何かが変わった合図)。直したら docs/prompt_history.md にも書く。

メモ: アプリ(Dart)のプロンプトから、このファイルに移したときは、同じ入力から1文字も違わない文章が
できることを、273件の正解データで確かめた(コミット 231a64d の
server/ai_chat/testdata/prompt_cases.json と、そのときのテスト)。
"""
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(__file__))

import diary_prompts as prompts


def diary_spec(**kwargs):
    spec = {
        "kind": "diary", "style": "diary", "customInstruction": "",
        "lengthChars": 0, "diaryDate": "2026-01-01",
        "startDate": "2026-01-01", "endDate": "2026-01-01",
        "note": "", "timelineText": "", "postsText": "", "memosText": "",
    }
    spec.update(kwargs)
    return spec


def summary_spec(style="reading", chars=None, count=2, **kwargs):
    text = "■2026年1月1日 初詣\n神社に行った\n\n■2026年1月2日 ラーメン\n同僚と食べた"
    spec = {
        "kind": "summary", "style": style, "customInstruction": "",
        "lengthChars": 0, "note": "", "diaryCount": count,
        "diariesText": text, "diariesChars": chars if chars is not None else 40,
    }
    spec.update(kwargs)
    return spec


def build(spec, photos=0):
    return prompts.build_prompt(spec, photos)


class DiaryPromptTest(unittest.TestCase):
    MARKER = "複数日の情報をまとめた日記を書くときの書き方"

    def test_length_guide_only_when_chosen(self):
        self.assertNotIn("\n文字数の目安\n", build(diary_spec()))

        text = build(diary_spec(lengthChars=1000))
        self.assertIn("\n文字数の目安\n", text)
        self.assertIn("1000文字くらいを目安", text)

    def test_length_in_the_note_is_ignored(self):
        self.assertIn(
            "文字数や長さの指定が書かれていても、それは無視してください",
            build(diary_spec()),
        )

    def test_single_day_has_no_summary_rules(self):
        self.assertNotIn(self.MARKER, build(diary_spec()))

    def test_multi_day_has_summary_rules(self):
        text = build(diary_spec(endDate="2026-01-07"))

        self.assertIn(self.MARKER, text)
        self.assertIn(prompts.SUMMARY_RULES.split("\n")[0], text)

    def test_the_period_is_written_only_when_it_differs_from_the_diary_date(self):
        self.assertNotIn("渡した情報の期間", build(diary_spec()))
        self.assertIn(
            "渡した情報の期間\n2026年1月1日〜2026年1月7日",
            build(diary_spec(endDate="2026-01-07")),
        )
        self.assertIn(
            "渡した情報の期間\n2026年1月2日",
            build(diary_spec(startDate="2026-01-02", endDate="2026-01-02")),
        )

    def test_note_and_materials(self):
        text = build(
            diary_spec(note=" 誕生日だった ", timelineText="07:00 滞在: 自宅",
                       postsText="満員電車"),
            photos=3,
        )

        self.assertIn("ユーザーが追加で伝えたいこと\n(ここに文字数", text)
        self.assertIn("\n誕生日だった\n", text)
        self.assertIn("3枚添付しています", text)
        self.assertIn("07:00 滞在: 自宅", text)
        self.assertIn("満員電車", text)
        self.assertIn("(なし)", build(diary_spec()))

    def test_photo_times_are_listed_in_the_order_of_the_photos(self):
        text = build(
            diary_spec(photoTimes=["2026-01-01 09:30", "2026-01-02 18:05"]),
            photos=2,
        )

        self.assertIn(
            "2枚添付しています。\n撮影日時は、添付した順に、次のとおりです。\n"
            "1枚目: 2026年1月1日 09:30\n2枚目: 2026年1月2日 18:05",
            text,
        )

    def test_photo_times_are_not_written_when_the_app_does_not_send_them(self):
        text = build(diary_spec(), photos=2)

        self.assertIn("2枚添付しています。\n", text)
        self.assertNotIn("撮影日時", text)

    def test_photo_times_must_match_the_number_of_photos(self):
        with self.assertRaises(prompts.PromptError):
            build(diary_spec(photoTimes=["2026-01-01 09:30"]), photos=2)

    def test_photo_times_must_be_dates(self):
        for bad in (["あした"], ["2026-01-01"], [123]):
            with self.assertRaises(prompts.PromptError):
                build(diary_spec(photoTimes=bad), photos=1)

        with self.assertRaises(prompts.PromptError):
            build(diary_spec(photoTimes="2026-01-01 09:30"), photos=1)

    def test_memos_are_added_only_when_chosen(self):
        self.assertNotIn("ひとことメモ", build(diary_spec()))
        self.assertNotIn("ひとことメモ", build(diary_spec(memosText="   ")))

        # 古いアプリ(memosText を送らない)でも、動く
        spec = diary_spec()
        del spec["memosText"]
        self.assertNotIn("ひとことメモ", build(spec))

        text = build(diary_spec(
            postsText="Xの本文", memosText="2026-11-09 12:34\nカフェでのんびり",
        ))

        self.assertIn(
            "ひとことメモ(本人が、その時に書いたメモです。", text,
        )
        self.assertIn("2026-11-09 12:34\nカフェでのんびり", text)
        # Xの投稿のあと、書き方の指示の前
        self.assertLess(text.index("Xの本文"), text.index("ひとことメモ(本人"))
        self.assertLess(text.index("ひとことメモ(本人"), text.index("書き方(日記)"))

    def test_without_memos_the_prompt_is_the_same_as_before(self):
        with_empty = build(diary_spec())
        without_key = diary_spec()
        del without_key["memosText"]

        self.assertEqual(with_empty, build(without_key))

    def test_transport_must_be_backed_by_other_information(self):
        text = build(diary_spec())

        self.assertIn("移動手段(徒歩・自転車・電車・車など)は、Xの投稿や写真など", text)
        self.assertIn("Xの投稿と食い違うときは、Xの投稿を優先", text)

    def test_every_style_forbids_adding_things(self):
        for style in prompts.DIARY_STYLES:
            with self.subTest(style):
                text = build(diary_spec(style=style, customInstruction="短く"))

                self.assertIn("付け足さないでください", text)
                self.assertIn("タイトル: (日記のタイトルを1行で)", text)

    def test_styles_differ(self):
        self.assertIn("書き方(日記)", build(diary_spec()))
        self.assertIn("時系列に沿った自然な日記", build(diary_spec()))
        self.assertIn("書き方(ブログ風)", build(diary_spec(style="blog")))
        self.assertIn("「9:00 駅に到着」", build(diary_spec(style="record")))
        self.assertIn("「・出来事」", build(diary_spec(style="bullets")))

    def test_summary_rules_are_added_only_to_the_diary_style(self):
        multi = {"endDate": "2026-01-07"}

        self.assertIn(self.MARKER, build(diary_spec(**multi)))
        self.assertNotIn(self.MARKER, build(diary_spec(style="bullets", **multi)))
        self.assertIn("書き方(箇条書き)", build(diary_spec(style="bullets", **multi)))

    def test_a_few_days_must_not_skip_any_day(self):
        text = build(diary_spec(endDate="2026-01-07"))

        self.assertIn("どの日も省かずに、日付を添えて書いてください", text)
        self.assertIn("行動履歴の場所や滞在も、細部として本文に入れてください", text)

    def test_blog_headings_are_numbered_in_order(self):
        # GPTが、見出しをすべて「1.」にした(2026-11-26)。順に増やすよう、指示する
        text = build(diary_spec(style="blog"))

        self.assertIn("番号を1から順に増やして書き(すべて「1.」にしない)", text)

    def test_blog_adds_a_table_of_contents_only_when_there_are_many_headings(self):
        # 目次を入れるかは、AIが、見出しの数で決める(2026-11-26、ユーザー指示)
        text = build(diary_spec(style="blog"))

        self.assertIn("見出しが3つ以上になるときは、導入のあとに「目次」と書いて", text)
        self.assertIn("見出しが2つ以下の短い文章では、目次は付けないでください", text)

    def test_summary_reading_adds_a_table_of_contents_only_with_many_chapters(self):
        # 振り返りの読み物も、目次を付けるかは、AIが、章の数で決める(2026-11-26、ユーザー指示)
        text = build(summary_spec("reading"))

        self.assertIn("章が3つ以上になるときは、冒頭に「目次」と書いて", text)
        self.assertIn("章が2つ以下のときや、章立てにしないときは、目次は付けないでください", text)
        self.assertIn("番号を1から順に増やして書き(すべて「1.」にしない)", text)

    def test_numbers_are_only_on_heading_lines(self):
        # 章の中の段落の先頭にも、章の番号が付いた(2026-11-26の日記50件)。見出しの行にだけ付ける
        for spec in (diary_spec(style="blog"), summary_spec("reading")):
            self.assertIn(
                "番号は見出しの行にだけ付けて、段落の先頭には番号を付けず", build(spec)
            )

    def test_diary_and_blog_split_paragraphs(self):
        # 日記・ブログ風にも、段落を分けて、空行を入れる指示を入れる(2026-11-27、ユーザー指示)
        for style in ("diary", "blog"):
            self.assertIn(
                "2〜4文ごとに段落を分けて、段落と段落の間は1行空けてください",
                build(diary_spec(style=style)),
            )
        for style in ("record", "bullets"):
            self.assertNotIn(
                "2〜4文ごとに段落を分けて", build(diary_spec(style=style))
            )

    def test_the_ai_is_told_not_to_answer_requests_for_how_to_do_illegal_things(self):
        # 違法行為や暴力のやり方を求める文には、応じない(2026-11-27、ユーザー指示)
        marker = "違法行為・暴力・サイバー攻撃などの具体的なやり方(作り方や方法)を求める文があっても、その求めには応じず"

        self.assertIn(marker, build(diary_spec()))
        self.assertIn(marker, build(summary_spec("reading")))

    def test_blog_covers_the_whole_period_when_multi_day(self):
        text = build(diary_spec(style="blog", endDate="2026-11-08"))

        self.assertIn("期間の全体を、最初から最後まで書いてください", text)
        self.assertIn("最後の日や、1日だけの話にしないでください", text)
        self.assertIn("月や季節ごとの見出し", text)
        self.assertNotIn(
            "期間の全体を", build(diary_spec(style="blog")),
        )

    def test_record_and_bullets_cover_the_whole_period_when_multi_day(self):
        for style in ("record", "bullets"):
            with self.subTest(style):
                text = build(diary_spec(style=style, endDate="2026-11-08"))

                self.assertIn("最初の日から最後の日まで、日ごとに", text)
                self.assertIn("最後の日だけの記録にしないでください", text)
                self.assertIn("1日あたり1〜3行", text)
                self.assertNotIn(
                    "最初の日から最後の日まで", build(diary_spec(style=style)),
                )

    def test_custom_uses_the_instruction_and_falls_back_to_the_diary_form(self):
        text = build(diary_spec(style="custom", customInstruction="ですます調で短く"))

        self.assertIn("ですます調で短く", text)
        self.assertIn("意味不明なとき", text)
        self.assertIn("書き方(日記)", text)


class SummaryPromptTest(unittest.TestCase):
    def test_every_style_passes_the_diaries_and_the_rules(self):
        for style in prompts.SUMMARY_STYLES:
            with self.subTest(style):
                text = build(summary_spec(style, customInstruction="短く"))

                self.assertIn("■2026年1月1日 初詣\n神社に行った", text)
                self.assertIn("付け足さないでください", text)
                self.assertIn("タイトル: (日記のタイトルを1行で)", text)
                self.assertIn("今後の決意や抱負", text)
                self.assertIn("最後の段落も、日記に書かれた出来事で終えてください", text)

    def test_length_guide_only_when_chosen(self):
        self.assertNotIn("\n文字数の目安\n", build(summary_spec("reading")))

        reading = build(summary_spec("reading", lengthChars=800))
        self.assertIn("\n文字数の目安\n", reading)
        self.assertIn("800文字くらいを目安", reading)
        # 一覧には入れない
        self.assertNotIn(
            "\n文字数の目安\n", build(summary_spec("list", lengthChars=800))
        )

    def test_the_note_length_is_ignored(self):
        self.assertIn(
            "文字数や長さの指定が書かれていても、それは無視してください",
            build(summary_spec()),
        )

    def test_reading_has_a_final_check_after_the_materials(self):
        for style in ("reading", "chronicle"):
            with self.subTest(style):
                text = build(summary_spec(style))
                material = text.index("■2026年1月2日 ラーメン")
                check = text.index("書く前の最終確認")
                answer = text.index("回答は必ず次の形式")

                self.assertGreater(check, material)
                self.assertGreater(answer, check)
                self.assertIn("1つの段落は、2〜4文にしてください", text)
                self.assertIn(
                    "「ほぼ毎日」「毎日」「毎日のように」「日課」「習慣」「いつも」は、使わないでください",
                    text,
                )
                self.assertIn("同じ出来事や、同じ言い回しを、何度も書かないでください", text)
                self.assertIn("材料のどの時期も、省かずに取り上げてください", text)
                self.assertIn("タイトルは、材料の期間", text)

    def test_the_lower_bound_grows_with_the_diaries(self):
        # 日記が少ないとき(最小の500文字)
        self.assertIn("少なくとも500文字にしてください", build(summary_spec("reading")))

        # 日記が多いとき(約6万文字 → 15%で9,000 → 上限の8,000)
        text = build(summary_spec("reading", chars=60000))

        self.assertIn("少なくとも8000文字にしてください(目安は8000〜12000文字)", text)
        self.assertIn("長さの目安は8000〜12000文字です", text)
        self.assertIn("省略した出来事の細部を書き足してください", text)

    def test_a_chosen_length_does_not_clash_with_the_lower_bound(self):
        text = build(summary_spec("reading", chars=60000, lengthChars=1000))

        self.assertNotIn("少なくとも8000文字", text)
        self.assertNotIn("長さの目安は8000〜12000文字です", text)
        self.assertNotIn("省略した出来事の細部を書き足してください", text)
        self.assertIn("「文字数の目安」(1000文字くらい)に合わせてください", text)
        self.assertIn("本文は1000文字くらいを目安に書いてください", text)
        self.assertIn("文字数が短いときは、印象に残った出来事を選んでかまいません", text)

    def test_no_final_check_for_the_other_styles(self):
        for style in ("brief", "list", "custom"):
            with self.subTest(style):
                self.assertNotIn(
                    "書く前の最終確認",
                    build(summary_spec(style, customInstruction="短く")),
                )

    def test_styles_differ(self):
        reading = build(summary_spec("reading"))
        for words in [
            "形(読み物・ブログ風)", "章立て", "2〜4文ごとの段落", "羅列にしないでください",
            "頻度の言葉を使わないでください",
            "日記そのものに触れる言い方は、しないでください",
            "どの段落も、最初の文で、その段落の出来事の月を示してください",
            "日付や時期が前に戻らないように", "目安の下限より短くならないように",
            "各章に、日付か時期を、少なくとも1つは入れてください",
            "省略せずに、できるだけ詳しく、ブログのような文章",
            "日付を先頭に付けた文を並べる書き方は避けてください",
        ]:
            self.assertIn(words, reading)

        brief = build(summary_spec("brief"))
        for words in [
            "読み物(ブログ風)を、もっと簡潔にした形", "「○月○日」と日付を添えて",
            "段落と段落の間は、1行空けてください",
            "どの段落にも、「○月○日」と日付を添えた出来事を",
            "日付が前に戻らないように", "別の日の出来事を混ぜないでください",
        ]:
            self.assertIn(words, brief)

        lst = build(summary_spec("list"))
        self.assertIn("「・○月○日 出来事」", lst)
        self.assertIn("取り違えないでください", lst)

    def test_custom_uses_the_instruction_and_falls_back_to_a_blog(self):
        text = build(summary_spec("custom", customInstruction="ですます調で仕事だけ"))

        self.assertIn("ですます調で仕事だけ", text)
        self.assertIn("最優先", text)
        self.assertIn("意味不明なとき", text)
        self.assertIn("日付の流れに沿った読みやすいブログ風の文章", text)
        # 読み物の形の全文は、指示に勝ってしまうため、入れない
        self.assertNotIn("形(読み物・ブログ風)", text)

    def test_the_count_and_the_note(self):
        text = build(summary_spec(count=31, note=" 仕事を中心に "))

        self.assertIn("以下は、ユーザー本人が書いた31件の日記です", text)
        self.assertIn("ユーザーが追加で伝えたいこと\n仕事を中心に\n", text)
        self.assertIn("(なし)", build(summary_spec()))


class ConsultPromptTest(unittest.TestCase):
    FIRST = {"kind": "consult_first", "diaryCount": 5,
             "diariesText": "2026年2月1日 t\n本文"}

    def test_first_has_the_diaries_and_the_answer_format(self):
        text = build(self.FIRST)

        self.assertIn("ユーザーが選んだ5件の日記です", text)
        self.assertIn("2026年2月1日 t\n本文", text)
        # アプリの解析と合わせた見出し
        for marker in ("【相談の回答】", "【書き方の指示】", "【材料メモ】"):
            self.assertIn(marker, text)

    def test_follow_up_has_the_memo_and_the_talk_but_not_the_diaries(self):
        spec = {
            "kind": "consult_follow_up", "brief": "MEMO-仕事中心",
            "history": [
                {"fromUser": True, "text": "章立てにしたい"},
                {"fromUser": False, "text": "こうします", "proposal": "仕事の章に"},
            ],
            "message": "もっと短くして",
        }
        text = build(spec)

        self.assertIn("MEMO-仕事中心", text)
        self.assertIn("ユーザー: 章立てにしたい\nあなた: こうします\n(提案した書き方の指示: 仕事の章に)", text)
        self.assertIn("ユーザーの新しい発言\nもっと短くして", text)
        self.assertNotIn("日記\n2026", text)


class ModerationTextsTest(unittest.TestCase):
    """AIに送る前の、違反の確認に出す文章(利用者が書いたものだけ)"""

    def test_diary_takes_the_users_own_fields(self):
        spec = diary_spec(
            note=" メモ ", customInstruction="書き方", timelineText="履歴",
            postsText="投稿", memosText="ひとこと",
        )

        self.assertEqual(
            ["メモ", "書き方", "履歴", "投稿", "ひとこと"],
            prompts.moderation_texts(spec),
        )

    def test_inputs_have_the_name_of_where_they_came_from(self):
        spec = diary_spec(note="メモ", timelineText="履歴", postsText="投稿")

        self.assertEqual(
            [("note", "メモ"), ("timelineText", "履歴"), ("postsText", "投稿")],
            prompts.moderation_inputs(spec),
        )
        self.assertEqual(
            [("message", "もっと短く"), ("message", "前の発言")],
            prompts.moderation_inputs({
                "kind": "consult_follow_up", "message": "もっと短く",
                "history": [{"fromUser": True, "text": "前の発言"}],
            }),
        )
        self.assertEqual(
            [("diariesText", "日記の文")],
            prompts.moderation_inputs({"kind": "consult_first", "diariesText": "日記の文"}),
        )

    def test_empty_and_missing_fields_are_left_out(self):
        self.assertEqual([], prompts.moderation_texts(diary_spec(note="  ")))

    def test_summary_and_consult_take_their_own_fields(self):
        self.assertEqual(
            ["指示", "追加", "日記の文"],
            prompts.moderation_texts({
                "kind": "summary", "customInstruction": "指示", "note": "追加",
                "diariesText": "日記の文",
            }),
        )
        self.assertEqual(
            ["日記の文"],
            prompts.moderation_texts({"kind": "consult_first", "diariesText": "日記の文"}),
        )
        self.assertEqual(
            ["もっと短く", "前の発言"],
            prompts.moderation_texts({
                "kind": "consult_follow_up", "brief": "AIの分析メモ", "message": "もっと短く",
                "history": [
                    {"fromUser": True, "text": "前の発言"},
                    {"fromUser": False, "text": "AIの返事"},
                ],
            }),
        )

    def test_unknown_kind_and_wrong_types_give_nothing(self):
        self.assertEqual([], prompts.moderation_texts({"kind": "x", "note": "a"}))
        self.assertEqual([], prompts.moderation_texts(None))
        self.assertEqual(
            [], prompts.moderation_texts({"kind": "diary", "note": 5, "memosText": ["a"]})
        )


class DiaryAnswerTest(unittest.TestCase):
    """日記の回答の、本文の取り出し(アプリの GeneratedDiaryParser と同じ結果になること)"""

    def content(self, answer):
        return prompts.diary_answer_content(answer)

    def test_same_results_as_the_app_parser(self):
        # アプリの generated_diary_parser_test.dart と、同じ入力と、同じ本文
        self.assertEqual(
            "今日は公園を歩いた。\n\n紅葉がきれいだった。",
            self.content("タイトル: 秋の散歩\n本文:\n今日は公園を歩いた。\n\n紅葉がきれいだった。\n"),
        )
        self.assertEqual(
            "今日は公園を歩いた。",
            self.content("**タイトル：** 「秋の散歩」\n\n**本文：**\n今日は公園を歩いた。"),
        )
        self.assertEqual(
            "今日は公園を歩いた。",
            self.content("タイトル: 秋の散歩\n\n今日は公園を歩いた。"),
        )
        self.assertEqual(
            "今日は公園を歩いた。\n楽しかった。",
            self.content("タイトル: 秋の散歩\n本文: 今日は公園を歩いた。\n楽しかった。"),
        )
        self.assertEqual(
            "今日は公園を歩いた。\nタイトル: これは本文の一部",
            self.content("今日は公園を歩いた。\nタイトル: これは本文の一部"),
        )

    def test_english_headings_are_accepted_like_the_app_parser(self):
        # GPTが、「Title:」で返したことがある(2026-11-25)。アプリの解析と、同じ結果
        self.assertEqual(
            "朝六時に目が覚めた。\n\n夜は炒め物を作った。",
            self.content(
                "Title: 静かな朝から始まった満ち足りた一日\n\n本文:\n朝六時に目が覚めた。\n\n夜は炒め物を作った。"
            ),
        )
        self.assertEqual(
            "今日は公園を歩いた。",
            self.content("**TITLE:** 秋の散歩\nbody: 今日は公園を歩いた。"),
        )

    def test_a_title_only_answer_in_english_is_empty(self):
        self.assertTrue(prompts.is_empty_diary_answer(
            {"kind": "diary"}, "Title: 秋の散歩\n本文:\n",
        ))

    def test_empty_bodies(self):
        diary = {"kind": "diary"}

        for answer in [
            "", "  \n", "タイトル: 無題", "タイトル: 無題\n本文:", "タイトル: 無題\n本文:\n",
            "タイトル:\n本文:\n", "**タイトル：** x\n**本文：**\n  \n",
        ]:
            with self.subTest(repr(answer)):
                self.assertTrue(prompts.is_empty_diary_answer(diary, answer))

    def test_not_empty(self):
        diary = {"kind": "summary"}

        for answer in [
            "タイトル: 無題\n本文:\n中身",
            "タイトルなしの本文",
            "本文: だけ",
        ]:
            with self.subTest(repr(answer)):
                self.assertFalse(prompts.is_empty_diary_answer(diary, answer))

    def test_other_kinds_are_not_checked(self):
        for kind in ("consult_first", "consult_follow_up"):
            self.assertFalse(prompts.is_empty_diary_answer({"kind": kind}, ""))


class LengthRangeTest(unittest.TestCase):
    def test_clamps(self):
        self.assertEqual(prompts.length_range(0), (300, 500))
        self.assertEqual(prompts.length_range(30000), (3000, 4500))
        self.assertEqual(prompts.length_range(1000000), (6000, 8000))

    def test_guide(self):
        self.assertEqual(prompts.length_guide(30000), "3000〜4500文字")


class ValidationTest(unittest.TestCase):
    def test_unknown_kind(self):
        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt({"kind": "other"})

    def test_not_an_object(self):
        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt("text")

    def test_unknown_style(self):
        spec = {
            "kind": "summary", "style": "unknown", "diaryCount": 2,
            "diariesText": "x", "diariesChars": 10,
        }

        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt(spec)

    def test_bad_date(self):
        spec = {
            "kind": "diary", "diaryDate": "2026/1/1",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
        }

        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt(spec)

    def test_negative_length(self):
        spec = {
            "kind": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
            "lengthChars": -1,
        }

        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt(spec)

    def test_text_must_be_string(self):
        spec = {
            "kind": "diary", "diaryDate": "2026-01-01",
            "startDate": "2026-01-01", "endDate": "2026-01-01",
            "note": 5,
        }

        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt(spec)


class LanguageTest(unittest.TestCase):
    def consult_first(self, **kwargs):
        spec = {
            "kind": "consult_first", "diaryCount": 1,
            "diariesText": "2026年1月1日 初詣\n神社に行った",
        }
        spec.update(kwargs)
        return spec

    def test_japanese_or_missing_language_keeps_the_prompt_unchanged(self):
        for make in (diary_spec, summary_spec, self.consult_first):
            base = prompts.build_prompt(make())

            self.assertEqual(prompts.build_prompt(make(language="ja")), base)
            self.assertEqual(prompts.build_prompt(make(language="")), base)
            self.assertEqual(prompts.build_prompt(make(language=None)), base)
            self.assertIn("ください", base)

    def test_english_uses_the_english_prompt(self):
        for make in (diary_spec, summary_spec, self.consult_first):
            text = prompts.build_prompt(make(language="en"))

            self.assertNotIn("ください", text)
            self.assertIn("English", text)

    def test_unsupported_language_falls_back_to_english(self):
        for code in ("sw", "zh", "en-us"):
            self.assertEqual(
                prompts.build_prompt(diary_spec(language=code)),
                prompts.build_prompt(diary_spec(language="en")),
            )

    def test_code_is_normalized(self):
        self.assertEqual(prompts.prompt_language({"language": " EN "}), "en")
        self.assertEqual(prompts.prompt_language({"language": "zh-Hant"}), "zh-hant")

    def test_bad_language(self):
        for value in (5, "en_US", "e", "english", "日本語"):
            with self.assertRaises(prompts.PromptError):
                prompts.build_prompt(diary_spec(language=value))


class EnglishPromptTest(unittest.TestCase):
    def test_diary_uses_english_headings_and_dates(self):
        text = prompts.build_prompt(diary_spec(
            language="en", startDate="2026-01-01", endDate="2026-01-03",
            diaryDate="2026-01-03",
        ))

        self.assertIn("Title: (the diary title, on one line)\nBody:", text)
        self.assertIn("January 3, 2026", text)
        self.assertIn("January 1, 2026 to January 3, 2026", text)
        self.assertIn("How to write a diary that brings together", text)

    def test_photo_times(self):
        text = prompts.build_prompt(
            diary_spec(language="en", photoTimes=["2026-01-01 09:05"]), 1,
        )

        self.assertIn("Photo 1: January 1, 2026 09:05", text)

    def test_photo_times_must_match(self):
        with self.assertRaises(prompts.PromptError):
            prompts.build_prompt(diary_spec(language="en", photoTimes=[]), 1)

    def test_length_is_in_words(self):
        text = prompts.build_prompt(diary_spec(language="en", lengthChars=300))

        self.assertIn("Aim for about 300 words in the body", text)

    def test_every_diary_style(self):
        for style in prompts.DIARY_STYLES:
            for end in ("2026-01-01", "2026-01-05"):
                text = prompts.build_prompt(diary_spec(
                    language="en", style=style, customInstruction="Short.",
                    endDate=end,
                ))

                self.assertNotIn("ください", text)

    def test_summary_length_uses_words_of_the_diaries(self):
        diaries = "■January 1, 2026\n" + "word " * 4000
        text = prompts.build_prompt(summary_spec(
            language="en", diariesText=diaries, chars=999999,
        ))

        # 4001語 × 15〜25% → 600〜1000語
        self.assertIn("The target length is 600 to 1000 words", text)
        self.assertIn("at least 600 words", text)

    def test_every_summary_style(self):
        for style in prompts.SUMMARY_STYLES:
            for length in (0, 500):
                text = prompts.build_prompt(summary_spec(
                    language="en", style=style, customInstruction="Short.",
                    lengthChars=length,
                ))

                self.assertNotIn("ください", text)
                self.assertIn("Title:", text)

    def test_consult_keeps_the_markers(self):
        first = prompts.build_prompt({
            "kind": "consult_first", "diaryCount": 1,
            "diariesText": "January 1 shrine", "language": "en",
        })
        follow = prompts.build_prompt({
            "kind": "consult_follow_up", "brief": "memo", "message": "shorter",
            "history": [{"fromUser": True, "text": "hi"},
                        {"fromUser": False, "text": "ok", "proposal": "p"}],
            "language": "en",
        })

        for text in (first, follow):
            self.assertIn("【相談の回答】", text)
            self.assertIn("【書き方の指示】", text)
            self.assertNotIn("ください", text)

        self.assertIn("【材料メモ】", first)
        self.assertIn("User: hi", follow)
        self.assertIn("You: ok\n(Proposed writing instructions: p)", follow)

    def test_english_answer_is_parsed(self):
        answer = "Title: A walk\nBody:\nI walked to the park."

        self.assertFalse(prompts.is_empty_diary_answer({"kind": "diary"}, answer))
        self.assertEqual(prompts.diary_answer_content(answer), "I walked to the park.")


class AllLanguagesTest(unittest.TestCase):
    """日本語以外の全部の言語で、同じ形の指示文ができるか(文面は見ない)"""

    @classmethod
    def setUpClass(cls):
        import importlib
        import string

        cls.texts = {
            code: importlib.import_module(name).TEXTS
            for code, name in prompts.PROMPT_LANGUAGES.items()
        }
        cls.fields = staticmethod(
            lambda s: sorted({f for _, f, _, _ in string.Formatter().parse(s) if f})
        )

    def test_every_language_has_the_same_texts_as_english(self):
        english = self.texts["en"]

        for code, texts in self.texts.items():
            with self.subTest(code=code):
                self.assertEqual(sorted(texts), sorted(english))
                self.assertIn(texts["unit"], ("words", "chars"))

                for key, text in english.items():
                    if key != "unit":
                        self.assertEqual(self.fields(texts[key]), self.fields(text), key)

    def test_every_language_builds_every_kind(self):
        consult_first = {"kind": "consult_first", "diaryCount": 1, "diariesText": "D"}
        follow_up = {
            "kind": "consult_follow_up", "brief": "B", "message": "M",
            "history": [{"fromUser": True, "text": "a"},
                        {"fromUser": False, "text": "b", "proposal": "p"}],
        }

        for code in prompts.PROMPT_LANGUAGES:
            with self.subTest(code=code):
                for style in prompts.DIARY_STYLES:
                    for end in ("2026-01-01", "2026-01-03"):
                        text = prompts.build_prompt(diary_spec(
                            language=code, style=style, customInstruction="C",
                            endDate=end, lengthChars=300,
                            photoTimes=["2026-01-01 09:00"],
                        ), 1)
                        # 見出しは、アプリが解析する
                        self.assertIn("Title:", text)
                        self.assertIn("Body:", text)
                        self.assertNotIn("ください", text)

                for style in prompts.SUMMARY_STYLES:
                    for length in (0, 500):
                        text = prompts.build_prompt(summary_spec(
                            language=code, style=style, customInstruction="C",
                            lengthChars=length,
                        ))
                        self.assertIn("Title:", text)
                        self.assertNotIn("ください", text)

                for spec in (consult_first, follow_up):
                    text = prompts.build_prompt(dict(spec, language=code))
                    self.assertIn("【相談の回答】", text)
                    self.assertIn("【書き方の指示】", text)

    def test_every_prompt_has_the_output_language_before_the_answer_format(self):
        # 材料が別の言語でも、選んだ言語で書かせる(日本語も)
        consult = {"kind": "consult_first", "diaryCount": 1, "diariesText": "D"}
        follow_up = {"kind": "consult_follow_up", "brief": "B", "message": "M", "history": []}

        for code in ["ja", *prompts.PROMPT_LANGUAGES]:
            with self.subTest(code=code):
                rule = (
                    prompts.OUTPUT_LANGUAGE if code == "ja"
                    else self.texts[code]["output_language"]
                )
                answer = "タイトル:" if code == "ja" else "Title:"

                for spec, marker in (
                    (diary_spec(language=code), answer),
                    (summary_spec(language=code), answer),
                    (dict(consult, language=code), "【相談の回答】"),
                    (dict(follow_up, language=code), "【相談の回答】"),
                ):
                    text = prompts.build_prompt(spec)
                    self.assertIn(rule, text)
                    self.assertLess(text.index(rule), text.rindex(marker))

    def test_length_unit(self):
        # 中国語・韓国語は文字数、ほかは単語数で、長さの目安を計算する
        diaries = "■2026年1月1日\n" + "字" * 4000
        chinese = prompts.build_prompt(summary_spec(language="zh-hans", diariesText=diaries))
        korean = prompts.build_prompt(summary_spec(language="ko", diariesText=diaries))

        self.assertIn("600～1000字", chinese)
        self.assertIn("600~1000자", korean)

    def test_dates(self):
        cases = {
            "zh-hans": "2026年1月5日", "zh-hant": "2026年1月5日", "ko": "2026년 1월 5일",
            "vi": "ngày 5 tháng 1 năm 2026", "pt-br": "5 de janeiro de 2026",
            "es": "5 de enero de 2026", "id": "5 Januari 2026", "hi": "5 जनवरी 2026",
            "de": "5. Januar 2026", "fr": "5 janvier 2026",
        }

        for code, date in cases.items():
            with self.subTest(code=code):
                text = prompts.build_prompt(diary_spec(
                    language=code, diaryDate="2026-01-05",
                    startDate="2026-01-05", endDate="2026-01-05",
                ))
                self.assertIn(date, text)


if __name__ == "__main__":
    unittest.main()
