"""日本語以外の指示文の組み立て(言語ごとの文章は diary_prompts_<コード>.py にある)

日本語の指示文(diary_prompts.py)と、同じ構成・同じ規則にしてある。
言語ごとのファイルは、文章(TEXTS)と、日付の書き方(date_text)だけを持つ。
組み立てはここで共通にして、言語ごとに処理が食い違わないようにする。

日本語の指示文を直したら、言語ごとの文章も、同じように直すこと(docs/prompt_map.md)。

長さの単位(TEXTS["unit"]):
  "words"  単語数(英語・ベトナム語・スペイン語など)。lengthChars は単語数の目安
  "chars"  文字数(中国語・韓国語)。lengthChars は文字数の目安
まとめる日記の長さ(長さの目安の計算)は、diariesText をその単位で数える(diariesChars は使わない)。

回答の見出し(TEXTS["answer_format"])は、アプリが解析する。「Title:」「Body:」のままにする
(アプリの解析は、タイトル・title、本文・body・content を受け付ける)。
相談の目印(【相談の回答】など)は、どの言語も同じ記号のまま書かせる。

書く言語(TEXTS["output_language"])は、回答の形式の直前に置く。材料(メモ・行動履歴・日記・要望)が
別の言語でも、ユーザーが別の言語を求めても、選んだ言語で書かせるため(アプリで選んだ言語で、必ず返す)。
"""
import re

from diary_prompts import (
    ANSWER_MARKER,
    BRIEF_MARKER,
    PROPOSAL_MARKER,
    PromptError,
    _date,
    _int,
    _text,
    clamp,
    dart_round,
    parse_photo_times,
)


# 長さの単位ごとの、長さの目安の計算の決まり
_UNITS = {
    # 丸める単位、下限と上限の最小の差、書き方ごとの範囲
    "words": {
        "step": 50, "gap": 100,
        "reading": dict(low_ratio=0.15, high_ratio=0.25, min_low=250, max_low=3000, max_high=4500),
        "brief": dict(low_ratio=0.03, high_ratio=0.05, min_low=100, max_low=500, max_high=750),
    },
    # 日本語と同じ値(diary_prompts.py の length_guide の呼び出しと合わせる)
    "chars": {
        "step": 100, "gap": 200,
        "reading": dict(low_ratio=0.15, high_ratio=0.25, min_low=500, max_low=8000, max_high=12000),
        "brief": dict(low_ratio=0.03, high_ratio=0.05, min_low=200, max_low=1000, max_high=1500),
    },
}


class Language:
    """1つの言語の指示文。lang は diary_prompts_<コード>.py のモジュール(TEXTS、date_text)"""

    def __init__(self, lang):
        self.t = lang.TEXTS
        self.date_text = lang.date_text
        self.unit = _UNITS[self.t["unit"]]

    # ---- 共通の部品 ----------------------------------------------------------

    def answer_format(self):
        """回答の形式。直前に「書く言語」の決まりを置く(材料が別の言語でも、この言語で書かせる)"""
        return self.t["output_language"] + "\n" + self.t["answer_format"]

    def size(self, text):
        """長さ(単語数、または文字数)"""
        if self.t["unit"] == "words":
            return len(re.findall(r"\S+", text))

        return len(text)

    def length_range(self, size, kind):
        r = self.unit[kind]
        step = self.unit["step"]
        low = dart_round(clamp(size * r["low_ratio"], r["min_low"], r["max_low"]) / step) * step
        high = dart_round(
            clamp(size * r["high_ratio"], low + self.unit["gap"], r["max_high"]) / step
        ) * step

        return low, high

    def length_guide(self, size, kind):
        low, high = self.length_range(size, kind)

        return self.t["range"].format(low=low, high=high)

    def period_text(self, start, end):
        if start == end:
            return self.date_text(*start)

        return self.t["period"].format(start=self.date_text(*start), end=self.date_text(*end))

    # ---- ふつうのAI日記 ------------------------------------------------------

    def style_diary(self, is_multi_day):
        t = self.t
        multi = ""

        if is_multi_day:
            multi = t["diary_multi_head"] + t["summary_rules"] + t["diary_multi_extra"]

        return t["style_diary"] + multi

    def diary_style_section(self, style, custom_instruction, is_multi_day):
        t = self.t
        multi_note = t["multi_day_note"] if is_multi_day else ""

        if style == "diary":
            return self.style_diary(is_multi_day)

        if style == "blog":
            return t["style_blog"] + (t["style_blog_multi"] if is_multi_day else "")

        if style == "record":
            return t["style_record"] + multi_note

        if style == "bullets":
            return t["style_bullets"] + multi_note

        if style == "custom":
            return t["style_custom"].format(
                instruction=custom_instruction.strip(),
                diary=self.style_diary(is_multi_day),
            )

        raise PromptError(f"unknown style: {style}")

    def build_diary_prompt(self, spec, photo_count):
        """ふつうのAI日記。spec は日本語と同じ(lengthChars は、その言語の単位の目安)"""
        t = self.t
        style = _text(spec, "style", "diary")
        custom_instruction = _text(spec, "customInstruction")
        length = _int(spec, "lengthChars")
        diary_date = _date(spec, "diaryDate")
        start = _date(spec, "startDate")
        end = _date(spec, "endDate")
        note = _text(spec, "note").strip()
        timeline_text = _text(spec, "timelineText")
        posts_text = _text(spec, "postsText")
        memos_text = _text(spec, "memosText").strip()
        photo_times = [
            t["photo_line"].format(
                index=index, date=self.date_text(y, m, d), time=f"{hh:02d}:{mm:02d}",
            )
            for index, (y, m, d, hh, mm)
            in enumerate(parse_photo_times(spec, photo_count), start=1)
        ]

        photo_times_section = (
            t["photo_times_head"] + "\n".join(photo_times) if photo_times else ""
        )

        period_section = (
            "" if start == end and start == diary_date
            else t["period_section"].format(period=self.period_text(start, end))
        )

        length_section = t["diary_length"].format(n=length) if length > 0 else ""

        memo_section = t["memo_section"].format(memos=memos_text) if memos_text else ""

        return t["diary"].format(
            note=note if note else t["none"],
            date=self.date_text(*diary_date),
            period_section=period_section,
            photo_count=photo_count,
            photo_times_section=photo_times_section,
            timeline=timeline_text,
            posts=posts_text,
            memo_section=memo_section,
            style_section=self.diary_style_section(style, custom_instruction, start != end),
            length_section=length_section,
            answer_format=self.answer_format(),
        )

    # ---- 日記を1つにする -----------------------------------------------------

    def summary_style(self, style, size, custom, has_length):
        t = self.t

        if style in ("reading", "chronicle"):
            length_line = (
                t["reading_with_length"] if has_length
                else t["reading_without_length"].format(guide=self.length_guide(size, "reading"))
            )
            return t["reading"].format(length_line=length_line)

        if style == "brief":
            return t["brief"].format(guide=self.length_guide(size, "brief"))

        if style == "list":
            return t["list"]

        if style == "custom":
            return t["summary_custom"].format(custom=custom.strip())

        raise PromptError(f"unknown style: {style}")

    def summary_final_check(self, style, size, length):
        t = self.t

        if style not in ("reading", "chronicle"):
            return ""

        low, high = self.length_range(size, "reading")

        if length > 0:
            cover = t["final_cover_with_length"]
            length_line = t["final_with_length"].format(n=length)
        else:
            cover = t["final_cover"]
            length_line = t["final_without_length"].format(low=low, high=high)

        return t["final_check"].format(cover=cover, length=length_line)

    def build_summary_prompt(self, spec):
        """日記を1つにする。長さの計算は、diariesText をその言語の単位で数える"""
        t = self.t
        style = _text(spec, "style", "reading")
        custom = _text(spec, "customInstruction")
        length = _int(spec, "lengthChars")
        note = _text(spec, "note").strip()
        count = _int(spec, "diaryCount")
        diaries_text = _text(spec, "diariesText")
        _int(spec, "diariesChars")
        size = self.size(diaries_text)

        has_length = length > 0 and style != "list"

        return t["summary"].format(
            count=count,
            style_section=self.summary_style(style, size, custom, has_length),
            length_section=t["summary_length"].format(n=length) if has_length else "",
            note=note if note else t["none"],
            diaries=diaries_text,
            final_check=self.summary_final_check(style, size, length),
            answer_format=self.answer_format(),
        )

    # ---- 書き方の相談 --------------------------------------------------------

    def consult_format(self):
        return self.t["output_language"] + "\n" + self.t["consult_format"].format(
            answer=ANSWER_MARKER, proposal=PROPOSAL_MARKER, brief=BRIEF_MARKER,
        )

    def build_consult_first_prompt(self, spec):
        t = self.t
        count = _int(spec, "diaryCount")
        diaries_text = _text(spec, "diariesText")

        return t["consult_first"].format(
            role=t["consult_role"],
            count=count,
            task=t["consult_task"],
            format=self.consult_format(),
            brief=BRIEF_MARKER,
            diaries=diaries_text,
        )

    def build_consult_follow_up_prompt(self, spec):
        t = self.t
        brief = _text(spec, "brief")
        message = _text(spec, "message")
        history = spec.get("history", [])

        if not isinstance(history, list):
            raise PromptError("history must be a list")

        lines = []

        for item in history:
            if not isinstance(item, dict):
                raise PromptError("history item must be an object")

            proposal = item.get("proposal")
            proposal_text = (
                t["proposal_note"].format(proposal=proposal) if proposal is not None else ""
            )
            speaker = t["speaker_user"] if item.get("fromUser") is True else t["speaker_ai"]
            lines.append(f"{speaker}: {_text(item, 'text')}{proposal_text}")

        return t["consult_follow_up"].format(
            role=t["consult_role"],
            task=t["consult_task"],
            brief=brief,
            talk="\n".join(lines),
            message=message,
            proposal=PROPOSAL_MARKER,
            format=self.consult_format(),
        )
