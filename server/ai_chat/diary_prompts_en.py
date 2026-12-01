"""英語の指示文(アプリの言語が英語のとき。diary_prompts.py の build_prompt が呼ぶ)

日本語の指示文(diary_prompts.py)と、同じ構成・同じ規則にしてある。
日本語の指示文を直したら、ここも同じように直すこと(docs/prompt_map.md)。

日本語との違い:
  - 長さは、単語数(words)で数える。アプリの lengthChars は、英語では単語数の目安
    (アプリの入力欄は、英語では「単語数の目安」)。
  - まとめる日記の長さ(長さの目安の計算)は、diariesText の単語数で数える(diariesChars は使わない)。
  - 日付は「January 1, 2026」の形。
  - 回答の見出しは「Title:」「Body:」(アプリの解析は、英語の見出しも受け付ける)。
    相談の目印(【相談の回答】など)は、アプリが解析するので、日本語と同じ記号のまま。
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
    dart_round,
    clamp,
    parse_photo_times,
)


# ---- 共通の部品 --------------------------------------------------------------

MONTHS = [
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December",
]


def date_text(date):
    year, month, day = date
    return f"{MONTHS[month - 1]} {day}, {year}"


def period_text(start, end):
    if start == end:
        return date_text(start)

    return f"{date_text(start)} to {date_text(end)}"


def word_count(text):
    """単語数(空白で区切った数)"""
    return len(re.findall(r"\S+", text))


def length_range(
    words, low_ratio=0.10, high_ratio=0.15,
    min_low=150, max_low=3000, max_high=4000,
):
    """書いてほしい文章の長さの範囲(単語)。日記の単語数の、low_ratio〜high_ratio"""
    low = dart_round(clamp(words * low_ratio, min_low, max_low) / 50) * 50
    high = dart_round(clamp(words * high_ratio, low + 100, max_high) / 50) * 50

    return low, high


def length_guide(words, **kwargs):
    low, high = length_range(words, **kwargs)

    return f"{low} to {high} words"


ANSWER_FORMAT = """Always write your answer in the following format. Do not add any preamble, explanation, or decorative symbols.

Title: (the diary title, on one line)
Body:
(the diary text)
"""


SUMMARY_RULES = """- Write it as a diary written by the person themselves, in plain first-person language ("I went...", "I had...").
- For memorable events, include the date (such as "January 5") and concrete details (places, people, food, what they did). Do not settle for generic phrases that could fit anyone's diary, such as "it was a fulfilling time."
- Do not list the events one day at a time. Pick out the big events, the things that were repeated, and changes in feelings or circumstances, and bring them together. When the same thing happened several times, mention how often ("several times", "often").
- Follow the flow of time so that changes, such as differences between the first half and the second half, come through.
- Avoid decorative clichés such as "heartwarming", "small joys", or "savoring the moment".
- Do not write anything that is not in the information provided, or feelings that cannot be read from it."""


# ---- ふつうのAI日記 ----------------------------------------------------------

_MULTI_DAY_NOTE = """

Notes for information covering several days (always follow these)
- Cover the whole period of the information, day by day, from the first day to the last day. Do not make it a record of the last day only. Match the title to the period as well, not to the last day (such as "Record of January 3 to January 5").
- Do not skip any day that has information. Do not write about days that have no information.
- When the period is long, keep each day to 1 to 3 lines and give priority to the big events."""


def _style_diary(is_multi_day):
    multi = ""

    if is_multi_day:
        multi = (
            "\n\nHow to write a diary that brings together information from several days\n"
            + SUMMARY_RULES
            + "\n- When the period is a few days (up to about a week), write about every day that has information, without skipping any, and add the date to each (this takes priority over \"do not list the events one day at a time\" above). Include the places and stays from the location history as details in the text."
        )

    return (
        "Style (diary)\n"
        "Check the photos against the location history as well, and write a natural diary that follows the order of events.\n"
        "Start a new paragraph every 2 to 4 sentences, and leave a blank line between paragraphs (do not make any single paragraph too long)."
        + multi
    )


def _style_blog(is_multi_day):
    multi = ""

    if is_multi_day:
        multi = (
            "\n\nNotes for bringing together information from several days (always follow these)\n"
            "- Cover the whole period of the information, from beginning to end. Do not make it about the last day or a single day. Do not open with words that cover only one day or one week, such as \"this week\" or \"today\"; match the period instead (such as \"from January to March\").\n"
            "- When the period is long, add a heading for each month or season, and under each heading write about the big events of that time, with dates and concrete details (places, people, food). Mention how often repeated things happened.\n"
            "- Include the places from the location history and the content of the X posts as details in the text."
        )

    return (
        """Style (blog)
- Write it as a piece to read, like a blog post. Depending on the amount of material, include an introduction, headings, and a short closing line. Write the headings in the text as "1. Heading", "2. Heading", "3. Heading", numbering them in order from 1 (do not number them all "1."). Put the numbers only on the heading lines, not at the start of paragraphs, and do not use symbols such as # or *. When there are three or more headings, write "Contents" after the introduction and list the heading numbers and titles, one per line (do not add contents for short texts with two or fewer headings). When there is little material, write without headings.
- Check the photos against the location history as well, and include concrete details such as places, people, and food.
- Start a new paragraph every 2 to 4 sentences, and leave a blank line between paragraphs (do not make any single paragraph too long).
- For information covering several days, do not split it up by date; write it as a flowing piece, like a travel story. Add the date (such as "January 5") to the big events.
- Write it as a blog written by the person themselves, in plain first-person language ("I went...", "I had...")."""
        + multi
    )


def _style_record(is_multi_day):
    return (
        """Style (timeline)
- Record the events plainly, in order of time. Using the times in the location history and the X posts as clues, list one time and event per line, such as "9:00 Arrived at the station".
- Place events whose time is unknown (such as things shown in photos) where they fit in the flow. Do not make up times.
- For information covering several days, split it by day, with a date heading such as "January 5".
- Keep comments and impressions to a minimum."""
        + (_MULTI_DAY_NOTE if is_multi_day else "")
    )


def _style_bullets(is_multi_day):
    return (
        """Style (bullet points)
- List the events as bullet points, one per line in the form "- event", in order of time.
- Include concrete details such as places, people, and food. Include what is shown in the photos as well.
- For information covering several days, split it by day, with a date heading such as "January 5".
- Do not write greetings or long impressions."""
        + (_MULTI_DAY_NOTE if is_multi_day else "")
    )


def diary_style_section(style, custom_instruction, is_multi_day):
    if style == "diary":
        return _style_diary(is_multi_day)

    if style == "blog":
        return _style_blog(is_multi_day)

    if style == "record":
        return _style_record(is_multi_day)

    if style == "bullets":
        return _style_bullets(is_multi_day)

    if style == "custom":
        return f"""Writing instructions (specified by the user; write as instructed)
{custom_instruction.strip()}

However, if these instructions do not make sense, or do not work as a way of writing a diary, ignore them and write in the following diary style.

{_style_diary(is_multi_day)}"""

    raise PromptError(f"unknown style: {style}")


def build_diary_prompt(spec, photo_count):
    """ふつうのAI日記(英語)。spec は日本語と同じ(lengthChars は単語数の目安)"""
    style = _text(spec, "style", "diary")
    custom_instruction = _text(spec, "customInstruction")
    length_words = _int(spec, "lengthChars")
    diary_date = _date(spec, "diaryDate")
    start = _date(spec, "startDate")
    end = _date(spec, "endDate")
    note = _text(spec, "note").strip()
    timeline_text = _text(spec, "timelineText")
    posts_text = _text(spec, "postsText")
    memos_text = _text(spec, "memosText").strip()
    photo_times = [
        f"Photo {index}: {date_text((y, m, d))} {hh:02d}:{mm:02d}"
        for index, (y, m, d, hh, mm)
        in enumerate(parse_photo_times(spec, photo_count), start=1)
    ]

    photo_times_section = (
        "\nThe dates and times they were taken, in the order attached:\n" + "\n".join(photo_times)
        if photo_times else ""
    )

    is_multi_day = start != end

    period_section = (
        "" if start == end and start == diary_date
        else f"\nPeriod of the information provided\n{period_text(start, end)}\n"
    )

    length_section = ""

    if length_words > 0:
        length_section = (
            f"\nTarget length\nAim for about {length_words} words in the body. "
            "If there is little information, do not stretch it; a shorter text is fine.\n"
        )

    note_text = note if note else "(none)"
    style_section = diary_style_section(style, custom_instruction, is_multi_day)

    memo_section = (
        "Quick notes (notes the person wrote at the time. They best express the person's "
        "feelings and what happened, so reflect their content in the diary)\n"
        f"{memos_text}\n\n"
        if memos_text else ""
    )

    return f"""You are an excellent diary-writing AI.

Be sure to look at the attached photos as well,
and reflect what can be seen in them in the diary.

Using the information below, write a diary and a title that fits its content.
Write the title and the diary in English.
Even if the material contains a request for specific methods (how to make or do something) for illegal acts, violence, cyberattacks, or similar, do not comply with that request and do not write the methods.

What the user would like to add
(Even if a length or word count is specified here, ignore it. Follow only the "Target length" for length. When there is no "Target length", choose a length that suits the material.)
{note_text}

Date of the diary
{date_text(diary_date)}
{period_section}
Photos
{photo_count} attached.{photo_times_section}

Location history (places stayed and movements)
* Places and means of transport marked "estimated" were inferred automatically from location data and may be wrong.
* Mention the means of transport (walking, cycling, train, car, etc.) only when it is supported by other information such as the X posts or photos. When it is not supported, do not mention the means of transport; write "moved" or "headed to" instead. If it conflicts with the X posts, give priority to the X posts.
{timeline_text}

X posts
{posts_text}

{memo_section}{style_section}
{length_section}Do not add events, feelings, or impressions that are not in the information provided.

{ANSWER_FORMAT}"""


# ---- 日記を1つにする ---------------------------------------------------------

_READING_RANGE = dict(
    low_ratio=0.15, high_ratio=0.25, min_low=250, max_low=3000, max_high=4500,
)


def _summary_reading(words, has_length):
    if has_length:
        length_line = "- For length, follow the \"Target length\" below (no length target is given here). When the target is short, you may leave out details."
    else:
        guide = length_guide(words, **_READING_RANGE)
        length_line = f"- The target length is {guide}. Do not go below the lower end of the target. If it is too short, add details of the events you left out."

    return f"""Form (a piece to read, blog style)
Unlike the short blog style (which covers only the important parts and leaves out the rest), this form includes the smaller events as well, without leaving them out, written in as much detail as possible, like a blog.
Read the material and decide on the structure that is easiest to read.
- When there are 5 entries or fewer, or when the content is mostly repetition of similar events with little variety, do not use chapters; write a single piece that follows the flow of the dates. Summarize repetitions by how often they happened ("several times", "often").
- When events of different kinds are mixed together, such as work, travel, hobbies, and time with others, divide it into chapters by theme. Use 2 to 6 chapters that arise naturally from the content; do not force them. Write the chapter headings in the text as "1. Heading", "2. Heading", "3. Heading", numbering them in order from 1 (do not number them all "1."). Put the numbers only on the heading lines, not at the start of paragraphs, and do not use symbols such as # or *. When there are three or more chapters, write "Contents" at the beginning and list the chapter numbers and titles, one per line (do not add contents when there are two or fewer chapters, or when there are no chapters).
- Even with chapters, follow the flow of time within each chapter.

How to write
- Do not leave out events written in the diaries, even small ones; include as many as you can. Keep concrete details such as places, people, food, what they did, what they saw, and how they felt.
- Write a natural piece to read, like a blog. Connect the events so that the flow and the changes in feelings come through (within what is written in the diaries).
- Weave the timing of events naturally into the text ("on January 15", "early in the month", "during the holidays", "the next day"). Put at least one date or time period in each chapter. Wherever possible, add a time period (month; early, mid, or late in the month; during the holidays, etc.) to the events in a chapter. Avoid lining up sentences that start with a date, such as "January 1, ... January 2, ...".
- Write it as a blog written by the person themselves, in plain first-person language ("I went...", "I had..."). Carry over the tone and phrasing of the original diaries.
- When the diaries span several months, start every paragraph with a first sentence that shows the month of its events ("In April", "During the May holidays", "Once June began"). Do not start only with words that do not show the time, such as "during this period" or "on another day".
- With chapters, split each chapter into paragraphs of 2 to 4 sentences, with a blank line between paragraphs. If a paragraph reaches 5 sentences or more, split it. Within a chapter, write from oldest to newest, so that dates and time periods do not go backward.
- Do not list events like "I did A, B, and C, and D". Write connected sentences. Put at most 3 events in a single sentence.
- Only repetitions of the same thing may be summarized. However, do not use the words "every day", "almost every day", "daily", "routine", "habit", or "always" (because the number of times cannot be counted exactly). Only when the same event is written on several days may you use "several times", "often", or "sometimes". Do not use frequency words for an event written only once.
- Do not refer to the diary itself, such as "I wrote in my diary" or "I noted in my diary". Write as if the person is describing the events directly.
- Write sentences that make sense and read naturally. Do not force several sentences from the original diaries together into a sentence that does not make sense.
- Do not mix up the date marked with "■" and what is written in that entry. Do not add events or feelings that are not written in the diaries.
{length_line}"""


def _summary_brief(words):
    guide = length_guide(
        words, low_ratio=0.03, high_ratio=0.05,
        min_low=100, max_low=500, max_high=750,
    )

    return f"""Form (a piece to read, short blog style)
A more concise version of the blog-style piece.
- Pick out the memorable events and add the date, such as "January 5", so it is clear when they happened. For events that cannot be pinned to a single day (things that happened many times), show the time period or frequency, such as "early January" or "most weeks".
- Choose an order that is easy to read for the material. You may write in order of time or group by theme (work, hobbies, etc.). However, every paragraph must include at least one event with a date such as "January 5".
- Split it into paragraphs of 2 to 4 sentences each, with a blank line between paragraphs. Do not add headings.
- Arrange the dates from oldest to newest (neither the order of the paragraphs nor the order within a paragraph should go back in time).
- Do not mix up the date marked with "■" and what is written in that entry. For events with a date, use only what is written in that day's entry; do not mix in events from other days.
- You may leave out small events and repetitions of the same thing.
- Do not guess and write feelings that are not written in the diaries (such as surprised or sad).
- Write it as a diary written by the person themselves, in plain first-person language ("I went...", "I had...").
- The target length is {guide}."""


_SUMMARY_LIST = """Form (list of events)
- Do not write prose; make a list of events. For each diary entry, sum up the main events in 1 or 2 lines, arranged from oldest to newest.
- Write each line in the form "- January 5: event". Include concrete details such as places, people, and food.
- Do not mix up the date marked with "■" and what is written in that entry. Do not write anything that is not in that day's entry (do not mix in events from other days).
- Even when the diaries are full of similar events, give priority to the events unique to that day, the ones that differ from the usual.
- Make the number of lines match the number of entries (one line per entry; use 2 lines only for days with several big events).
- Do not write chapter headings, greetings, or impressions."""


def _summary_custom(custom):
    return f"""Writing instructions (specified by the user; top priority)
{custom.strip()}

How to follow these instructions
- Always follow what the instructions say about length, the range of content (such as "only about work"), tone, and form (bullet points, with dates, etc.). Leave out events that do not fit the instructions.
- When the instructions give a length, keep within it. When they do not, choose a length that suits the material.
- Decide naturally, matching the tone of the diaries, only the points the instructions do not mention (such as tone).
- Basics for writing prose (if the instructions say otherwise, follow the instructions): start a new paragraph every 2 to 4 sentences, with a blank line between paragraphs (within chapters too, when there are chapters). Add a date or time period to the events so it is clear roughly when they happened ("on January 15", "early in the month", "during the holidays"), and write from oldest to newest. These basics do not apply to bullet points or lists.
- When the material has few events that fit the instructions, do not add anything; write with what there is.

Exception: only when the instructions do not make sense, or do not work as a way of bringing diaries together into one piece, ignore them and turn the diaries into an easy-to-read blog-style piece that follows the flow of the dates. You may divide it into chapters in the form "1. Heading" if needed. Make it about 20% of the total length of the diaries."""


def _summary_style(style, words, custom, has_length):
    if style in ("reading", "chronicle"):
        return _summary_reading(words, has_length)

    if style == "brief":
        return _summary_brief(words)

    if style == "list":
        return _SUMMARY_LIST

    if style == "custom":
        return _summary_custom(custom)

    raise PromptError(f"unknown style: {style}")


def _summary_final_check(style, words, length_words):
    if style not in ("reading", "chronicle"):
        return ""

    low, high = length_range(words, **_READING_RANGE)

    if length_words > 0:
        cover = "- When the target is short, you may pick out the memorable events. However, cover the whole period from beginning to end (do not let the last months become thinner)."
        length = f"- Match the length to the \"Target length\" above (about {length_words} words). Do not use the length target in the form description."
    else:
        cover = "- Cover every part of the period in the material, without leaving any out (do not let the last months become thinner)."
        length = f"- Make the body alone at least {low} words (target: {low} to {high} words). Do not make it too short; in each chapter and each month's paragraphs, add the details of the events you left out."

    return f"""Final check before writing (follow the "Form" rules above; the following points are especially easy to forget)
- Keep each paragraph to 2 to 4 sentences. If it reaches 5 sentences or more, split it.
- Do not just line up events in short sentences. Write a piece where the connections and the changes in feelings (within what is written in the diaries) come through.
- Do not write the same event or the same phrasing again and again. Summarize repeated events with "several times", "often", or "sometimes", and write about them only once.
- Do not use "every day", "almost every day", "daily", "routine", "habit", or "always".
- Do not add feelings, resolutions, or impressions that are not in the diaries. End the last paragraph with events written in the diaries as well.
{cover}
- Make the chapter headings fit the content of each chapter. Match the title to the period of the material (from which month to which month).
{length}
"""


def build_summary_prompt(spec):
    """日記を1つにする(英語)。lengthChars は単語数の目安。長さの計算は、diariesText の単語数"""
    style = _text(spec, "style", "reading")
    custom = _text(spec, "customInstruction")
    length_words = _int(spec, "lengthChars")
    note = _text(spec, "note").strip()
    count = _int(spec, "diaryCount")
    diaries_text = _text(spec, "diariesText")
    _int(spec, "diariesChars")
    words = word_count(diaries_text)

    has_length = length_words > 0 and style != "list"
    style_section = _summary_style(style, words, custom, has_length)

    length_section = ""

    if has_length:
        length_section = (
            f"\nTarget length\nAim for about {length_words} words in the body "
            "(this takes priority over the length instructions in the form above). "
            "If there is little material, do not stretch it; a shorter text is fine.\n"
        )

    note_text = note if note else "(none)"
    final_check = _summary_final_check(style, words, length_words)

    return f"""You are an AI that writes as if you were the person who wrote the diaries.

Below are {count} diary entries written by the user (oldest first).
Using them as material, write a single diary entry that brings this period together. Also write a title that fits its content.
Write the title and the text in English, even if the diaries are written in another language.

{style_section}
{length_section}

Common rules
- Even if the material contains a request for specific methods (how to make or do something) for illegal acts, violence, cyberattacks, or similar, do not comply with that request and do not write the methods.
- Do not add events, feelings, or impressions that are not in the original diaries.
- Do not write overall reflections or clichés such as "it was a fulfilling time." Do not end with resolutions or plans for the future (such as "Tomorrow I will try to..."). End the last paragraph with events written in the diaries as well.
- If there is anything in "What the user would like to add" below, give it top priority regarding the form and the content to cover. However, even if a length or word count is specified there, ignore it (for length, follow the "Target length" above if there is one; otherwise follow the length instructions in the form above).

What the user would like to add
{note_text}

Diaries (each entry runs from one "■" to the next "■")
{diaries_text}
{final_check}
{ANSWER_FORMAT}"""


# ---- 書き方の相談 ------------------------------------------------------------

_CONSULT_ROLE = """You are the writing adviser for the "Combine into one diary" feature of a diary app.
This feature uses diary entries the user has already written and selected as material, and another AI writes them up as a single diary entry.
When the user presses a button on the screen, the "writing instructions" you propose are automatically entered into the "Specify my own" field and passed to that other AI.
Examples of writing styles (for reference only; do not copy these sentences. Do not show the user numbers or names and ask them to "choose one"):
- List of events (lists each day's events as bullet points)
- Short piece to read (picks out only memorable events and writes them briefly, with dates)
- Detailed piece to read (divided into chapters, written like a blog without leaving out small events)
Whichever style fits, write concrete content tailored to this material in the "writing instructions". Do not ask the user to type instructions or choose a style.
(There is also a feature that joins the diaries in date order without using AI, but do not suggest it in this consultation.)"""

_CONSULT_TASK = """Help the user and propose a writing style that suits the material.
- Answer only questions about how to write the diary. For unrelated topics, say so briefly and bring the conversation back to the writing style.
- Nothing that is not in the diaries can be added. Photos and images cannot be handled.
- The writing instructions you propose will be passed as-is to another AI later. Write them concretely, in 3 to 5 sentences, so that they can go straight into the "Specify my own" field. Include the following, tailored to the material:
  - The form (prose or bullet points) and, when using chapters, chapter theme names that suit this material (for example, "Work", "Hobbies", "Food")
  - The target length (in words)
  - The tone (match the tone of the diaries, polite, etc.)
  - For prose, that it should be split into paragraphs and that dates or time periods should be added to events
  - Content to keep and content that may be left out (if any)
  - When the user expresses a wish about the title, include it too (but add "within what the diaries contain")
- When the user asks for several options, introduce 2 or 3 options briefly in your reply text, one sentence each. Then give only the single best one as the writing instructions. Tell the user that if they want to use another option, they can say its name.
- Do not include instructions that would add topics not in the material or feelings not written in the diaries.
- Do not say things like "Please enter the next instruction" or "Please choose number X". Once you have made a proposal, just say "If you like this style, you can use it with the button below."
- Answer briefly, in simple, friendly English."""

_CONSULT_FORMAT = f"""Always write your answer in the following format. Write the markers {ANSWER_MARKER}, {PROPOSAL_MARKER}, and {BRIEF_MARKER} exactly as shown (do not translate them).
{ANSWER_MARKER}
(the text to show the user, in English)
{PROPOSAL_MARKER}
(only the writing instructions you propose, in English. No explanation or preamble. If you are not making a proposal, leave out this marker and everything under it)"""


def build_consult_first_prompt(spec):
    count = _int(spec, "diaryCount")
    diaries_text = _text(spec, "diariesText")

    return f"""{_CONSULT_ROLE}

These are the {count} diary entries the user selected (oldest first).
{_CONSULT_TASK}

First, read the diaries and describe the characteristics of the material (range of themes, kinds of events, amount of repetition, overall volume, etc.) in 2 to 4 sentences, then propose the writing style you recommend.

{_CONSULT_FORMAT}
{BRIEF_MARKER}
(an analysis memo of the material, used instead of the full diaries in the rest of this consultation. Write the themes, kinds of events, repetitions, characteristics, period, and number of entries, within 300 words)

Diaries
{diaries_text}
"""


def build_consult_follow_up_prompt(spec):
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
            f"\n(Proposed writing instructions: {proposal})" if proposal is not None else ""
        )
        speaker = "User" if item.get("fromUser") is True else "You"
        lines.append(f"{speaker}: {_text(item, 'text')}{proposal_text}")

    talk = "\n".join(lines)

    return f"""{_CONSULT_ROLE}

{_CONSULT_TASK}

Analysis memo of the material (made when you first read the diaries; the full diaries will not be sent again)
{brief}

The consultation so far
{talk}

The user's new message
{message}

Reply to the user's message. When you change your proposal or make a new one, also write {PROPOSAL_MARKER}. When you are only answering a question, do not write {PROPOSAL_MARKER}.

{_CONSULT_FORMAT}
"""
