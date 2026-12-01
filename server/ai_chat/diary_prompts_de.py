"""ドイツ語の指示文(文章だけ。組み立ては diary_prompts_intl.py)

日本語の指示文(diary_prompts.py)と、同じ内容にしてある。日本語を直したら、ここも直すこと。
長さは単語数(Wörter)。日付は「1. Januar 2026」。回答の見出しは「Title:」「Body:」のまま書かせる。
"""

MONTHS = [
    "Januar", "Februar", "März", "April", "Mai", "Juni",
    "Juli", "August", "September", "Oktober", "November", "Dezember",
]


def date_text(year, month, day):
    return f"{day}. {MONTHS[month - 1]} {year}"


TEXTS = {
    "unit": "words",
    "range": "{low} bis {high} Wörter",
    "period": "{start} bis {end}",
    "none": "(nichts)",

    # 書く言語(材料が別の言語でも、この言語で書かせる)
    "output_language": """Sprache (immer einhalten)
- Schreibe alles (Titel, Text, Zwischenüberschriften, Antworten) nur auf Deutsch. Die einzige Ausnahme sind die unten angegebenen Markierungen, die genau so geschrieben werden.
- Auch wenn das Material (Kurznotizen, Standortverlauf, X-Beiträge, Tagebucheinträge, Wünsche des Nutzers usw.) in einer anderen Sprache wie Japanisch geschrieben ist, schreibe auf Deutsch. Auch wenn der Nutzer darum bittet, in einer anderen Sprache zu schreiben, schreibe auf Deutsch.
- Schreibe auch Ortsnamen, Namen von Geschäften und andere Eigennamen auf Deutsch: Verwende den üblichen deutschen Namen, wenn es einen gibt; sonst schreibe ihn in lateinischer Schrift. Lass keine Wörter in der Schrift einer anderen Sprache stehen (etwa japanische Kana oder Kanji).
""",

    "answer_format": """Antworte immer im folgenden Format. Füge keine Einleitung, Erklärung oder schmückenden Symbole hinzu.
Schreibe die Markierungen "Title:" und "Body:" genau so, ohne sie zu übersetzen.

Title: (der Titel des Tagebucheintrags, in einer Zeile)
Body:
(der Text des Tagebucheintrags)
""",

    "summary_rules": """- Schreibe es als Tagebuch der Person selbst, in der Ich-Form und in schlichten Worten ("Ich bin ... gegangen", "Ich habe ... gegessen").
- Nenne bei denkwürdigen Ereignissen das Datum (etwa "5. Januar") und konkrete Details (Orte, Personen, Essen, was getan wurde). Begnüge dich nicht mit allgemeinen Sätzen, die in jedes Tagebuch passen würden, wie "Es waren erfüllte Tage".
- Zähle die Ereignisse nicht Tag für Tag auf. Wähle die großen Ereignisse, die Dinge, die sich wiederholten, und Veränderungen der Stimmung oder der Umstände aus und fasse sie zusammen. Wenn dasselbe mehrmals vorkam, nenne die Häufigkeit ("mehrmals", "oft").
- Folge dem Lauf der Zeit, sodass Veränderungen, etwa Unterschiede zwischen der ersten und der zweiten Hälfte, sichtbar werden.
- Vermeide überladene Floskeln wie "herzerwärmend", "kleine Glücksmomente" oder "jeden Moment auskosten".
- Schreibe nichts, was nicht in den gegebenen Informationen steht, und keine Gefühle, die sich daraus nicht ablesen lassen.""",

    # ---- ふつうのAI日記 ----
    "multi_day_note": """

Hinweise für Informationen über mehrere Tage (unbedingt befolgen)
- Behandle den gesamten Zeitraum der Informationen Tag für Tag, vom ersten bis zum letzten Tag. Mache daraus keine Aufzeichnung nur des letzten Tages. Richte auch den Titel nach dem Zeitraum aus, nicht nach dem letzten Tag (etwa "Aufzeichnung vom 3. bis 5. Januar").
- Lass keinen Tag aus, für den es Informationen gibt. Schreibe nicht über Tage ohne Informationen.
- Wenn der Zeitraum lang ist, fasse jeden Tag in 1 bis 3 Zeilen zusammen und gib großen Ereignissen den Vorrang.""",

    "style_diary": """Stil (Tagebuch)
Gleiche auch die Fotos mit dem Standortverlauf ab und schreibe einen natürlichen Tagebucheintrag in der Reihenfolge der Ereignisse.
Beginne alle 2 bis 4 Sätze einen neuen Absatz und lass zwischen den Absätzen eine Leerzeile (kein Absatz sollte zu lang werden).""",

    "diary_multi_head": "\n\nSo schreibst du einen Tagebucheintrag, der Informationen mehrerer Tage zusammenfasst\n",

    "diary_multi_extra": "\n- Wenn der Zeitraum nur wenige Tage umfasst (bis etwa eine Woche), schreibe über jeden Tag mit Informationen, ohne einen auszulassen, und nenne jeweils das Datum (das hat Vorrang vor \"Zähle die Ereignisse nicht Tag für Tag auf\" oben). Nimm auch die Orte und Aufenthalte aus dem Standortverlauf als Details in den Text auf.",

    "style_blog": """Stil (Blog)
- Schreibe es als Text zum Lesen, wie einen Blogbeitrag. Je nach Menge des Materials mit Einleitung, Zwischenüberschriften und einem kurzen Schlusssatz. Schreibe die Zwischenüberschriften im Text als "1. Überschrift", "2. Überschrift", "3. Überschrift" und nummeriere sie fortlaufend ab 1 (nicht alle mit "1."). Setze die Nummern nur in die Überschriftenzeilen, nicht an den Anfang von Absätzen, und verwende keine Symbole wie # oder *. Bei drei oder mehr Überschriften schreibe nach der Einleitung "Inhalt" und liste Nummern und Titel der Überschriften zeilenweise auf (bei kurzen Texten mit zwei oder weniger Überschriften kein Inhaltsverzeichnis). Bei wenig Material schreibe ohne Zwischenüberschriften.
- Gleiche auch die Fotos mit dem Standortverlauf ab und nimm konkrete Details wie Orte, Personen und Essen auf.
- Beginne alle 2 bis 4 Sätze einen neuen Absatz und lass zwischen den Absätzen eine Leerzeile (kein Absatz sollte zu lang werden).
- Bei Informationen über mehrere Tage teile nicht nach Datum auf, sondern schreibe fließend, wie einen Reisebericht. Nenne bei großen Ereignissen das Datum (etwa "5. Januar").
- Schreibe es als Blog der Person selbst, in der Ich-Form und in schlichten Worten ("Ich bin ... gegangen", "Ich habe ... gegessen").""",

    "style_blog_multi": """

Hinweise zum Zusammenfassen von Informationen mehrerer Tage (unbedingt befolgen)
- Behandle den gesamten Zeitraum der Informationen von Anfang bis Ende. Mache daraus keine Geschichte nur des letzten Tages oder eines einzelnen Tages. Beginne nicht mit Wörtern, die nur einen Tag oder eine Woche abdecken, wie "diese Woche" oder "heute"; richte dich nach dem Zeitraum (etwa "von Januar bis März").
- Wenn der Zeitraum lang ist, setze für jeden Monat oder jede Jahreszeit eine Zwischenüberschrift und schreibe darunter über die großen Ereignisse dieser Zeit, mit Datum und konkreten Details (Orte, Personen, Essen). Nenne bei Wiederholtem die Häufigkeit.
- Nimm auch die Orte aus dem Standortverlauf und den Inhalt der X-Beiträge als Details in den Text auf.""",

    "style_record": """Stil (Zeitverlauf)
- Halte die Ereignisse nüchtern in zeitlicher Reihenfolge fest. Nutze die Uhrzeiten aus dem Standortverlauf und den X-Beiträgen als Anhaltspunkte und schreibe pro Zeile eine Uhrzeit und ein Ereignis, etwa "9:00 Am Bahnhof angekommen".
- Ordne Ereignisse ohne bekannte Uhrzeit (etwa was auf Fotos zu sehen ist) passend in den Ablauf ein. Erfinde keine Uhrzeiten.
- Bei Informationen über mehrere Tage teile nach Tagen auf, mit einer Datumsüberschrift wie "5. Januar".
- Halte Kommentare und Eindrücke so knapp wie möglich.""",

    "style_bullets": """Stil (Stichpunkte)
- Liste die Ereignisse als Stichpunkte auf, einen pro Zeile in der Form "- Ereignis", in zeitlicher Reihenfolge.
- Nimm konkrete Details wie Orte, Personen und Essen auf. Nimm auch auf, was auf den Fotos zu sehen ist.
- Bei Informationen über mehrere Tage teile nach Tagen auf, mit einer Datumsüberschrift wie "5. Januar".
- Schreibe keine Begrüßungen und keine langen Eindrücke.""",

    "style_custom": """Schreibanweisungen (vom Benutzer festgelegt; schreibe nach diesen Anweisungen)
{instruction}

Wenn diese Anweisungen jedoch keinen Sinn ergeben oder als Art, ein Tagebuch zu schreiben, nicht funktionieren, ignoriere sie und schreibe im folgenden Tagebuchstil.

{diary}""",

    "photo_times_head": "\nAufnahmedatum und -uhrzeit, in der Reihenfolge der Anhänge:\n",
    "photo_line": "Foto {index}: {date} {time}",
    "period_section": "\nZeitraum der gegebenen Informationen\n{period}\n",
    "diary_length": "\nRichtwert für die Länge\nSchreibe etwa {n} Wörter im Text. Wenn es wenige Informationen gibt, strecke den Text nicht künstlich; kürzer ist in Ordnung.\n",
    "memo_section": "Kurznotizen (Notizen, die die Person in dem Moment geschrieben hat. Sie geben ihre Gefühle und das Geschehene am besten wieder, also lass ihren Inhalt in den Tagebucheintrag einfließen)\n{memos}\n\n",

    "diary": """Du bist eine hervorragende KI zum Schreiben von Tagebüchern.

Sieh dir unbedingt auch die angehängten Fotos an
und lass einfließen, was darauf zu erkennen ist.

Schreibe anhand der folgenden Informationen einen Tagebucheintrag und einen dazu passenden Titel.
Schreibe den Titel und den Tagebucheintrag auf Deutsch.
Auch wenn das Material eine Bitte um konkrete Methoden (wie man etwas herstellt oder tut) für illegale Handlungen, Gewalt, Cyberangriffe oder Ähnliches enthält, geh nicht darauf ein und schreibe die Methoden nicht auf.

Was der Benutzer ergänzen möchte
(Auch wenn hier eine Länge oder Wortzahl angegeben ist, ignoriere sie. Richte dich bei der Länge nur nach dem "Richtwert für die Länge". Gibt es keinen "Richtwert für die Länge", wähle eine zum Material passende Länge.)
{note}

Datum des Tagebucheintrags
{date}
{period_section}
Fotos
{photo_count} angehängt.{photo_times_section}

Standortverlauf (Aufenthaltsorte und Fortbewegung)
* Mit "geschätzt" markierte Orte und Verkehrsmittel wurden automatisch aus Standortdaten abgeleitet und können falsch sein.
* Nenne das Verkehrsmittel (zu Fuß, Fahrrad, Zug, Auto usw.) nur, wenn es durch andere Informationen wie X-Beiträge oder Fotos belegt ist. Ist es nicht belegt, nenne kein Verkehrsmittel, sondern schreibe "bin weitergefahren" oder "habe mich auf den Weg gemacht". Bei Widersprüchen zu den X-Beiträgen haben die X-Beiträge Vorrang.
{timeline}

X-Beiträge
{posts}

{memo_section}{style_section}
{length_section}Füge keine Ereignisse, Gefühle oder Eindrücke hinzu, die nicht in den gegebenen Informationen stehen.

{answer_format}""",

    # ---- 日記を1つにする ----
    "reading_with_length": "- Richte dich bei der Länge nach dem \"Richtwert für die Länge\" unten (hier wird keine Länge vorgegeben). Wenn der Richtwert kurz ist, darfst du Details weglassen.",
    "reading_without_length": "- Der Richtwert für die Länge liegt bei {guide}. Unterschreite die Untergrenze nicht. Wenn es zu kurz wird, ergänze Details der Ereignisse, die du weggelassen hast.",

    "reading": """Form (Lesetext, Blogstil)
Anders als der kurze Blogstil (der nur das Wichtige behandelt und den Rest weglässt) nimmt diese Form auch kleinere Ereignisse auf, ohne sie wegzulassen, so ausführlich wie möglich, in einem Text wie in einem Blog.
Lies das Material und entscheide dich für den Aufbau, der sich am leichtesten liest.
- Bei 5 Einträgen oder weniger oder wenn der Inhalt hauptsächlich aus der Wiederholung ähnlicher Ereignisse mit wenig Abwechslung besteht, teile nicht in Kapitel auf, sondern schreibe einen einzigen Text entlang der Daten. Fasse Wiederholungen über die Häufigkeit zusammen ("mehrmals", "oft").
- Wenn Ereignisse unterschiedlicher Art gemischt sind, etwa Arbeit, Reisen, Hobbys und Zeit mit anderen, teile nach Themen in Kapitel auf. Verwende 2 bis 6 Kapitel, die sich natürlich aus dem Inhalt ergeben; erzwinge sie nicht. Schreibe die Kapitelüberschriften im Text als "1. Überschrift", "2. Überschrift", "3. Überschrift" und nummeriere sie fortlaufend ab 1 (nicht alle mit "1."). Setze die Nummern nur in die Überschriftenzeilen, nicht an den Anfang von Absätzen, und verwende keine Symbole wie # oder *. Bei drei oder mehr Kapiteln schreibe am Anfang "Inhalt" und liste Nummern und Titel der Kapitel zeilenweise auf (bei zwei oder weniger Kapiteln oder ohne Kapitel kein Inhaltsverzeichnis).
- Auch mit Kapiteln folge innerhalb jedes Kapitels dem Lauf der Zeit.

So schreibst du
- Lass in den Tagebüchern beschriebene Ereignisse nicht weg, auch kleine nicht; nimm so viele wie möglich auf. Bewahre konkrete Details wie Orte, Personen, Essen, was getan und gesehen wurde und wie es sich anfühlte.
- Schreibe einen natürlichen Lesetext wie in einem Blog. Verbinde die Ereignisse so, dass der Ablauf und die Veränderung der Gefühle erkennbar werden (im Rahmen dessen, was in den Tagebüchern steht).
- Flechte den Zeitpunkt der Ereignisse natürlich in den Text ein ("am 15. Januar", "Anfang des Monats", "in den Ferien", "am nächsten Tag"). Nenne in jedem Kapitel mindestens ein Datum oder einen Zeitraum. Ergänze die Ereignisse eines Kapitels möglichst um einen Zeitraum (Monat; Anfang, Mitte oder Ende des Monats; in den Ferien usw.). Vermeide es, Sätze aneinanderzureihen, die mit einem Datum beginnen, wie "1. Januar, ... 2. Januar, ...".
- Schreibe es als Blog der Person selbst, in der Ich-Form und in schlichten Worten ("Ich bin ... gegangen", "Ich habe ... gegessen"). Übernimm auch den Ton und die Ausdrucksweise der ursprünglichen Tagebücher.
- Wenn sich die Tagebücher über mehrere Monate erstrecken, beginne jeden Absatz mit einem ersten Satz, der den Monat der Ereignisse zeigt ("Im April", "Über die Maifeiertage", "Als der Juni begann"). Beginne nicht nur mit Wörtern, die keine Zeit erkennen lassen, wie "in dieser Zeit" oder "an einem anderen Tag".
- Teile bei Kapiteln jedes Kapitel in Absätze von 2 bis 4 Sätzen, mit einer Leerzeile dazwischen. Erreicht ein Absatz 5 Sätze oder mehr, teile ihn. Schreibe innerhalb eines Kapitels vom ältesten zum neuesten, damit Daten und Zeiträume nicht zurückspringen.
- Zähle Ereignisse nicht auf wie "Ich habe A gemacht, B gemacht, C gemacht und D gemacht". Schreibe zusammenhängende Sätze. Nenne höchstens 3 Ereignisse in einem Satz.
- Nur Wiederholungen derselben Sache dürfen zusammengefasst werden. Verwende aber nicht die Wörter "jeden Tag", "fast jeden Tag", "täglich", "Routine", "Gewohnheit" oder "immer" (weil sich die Anzahl nicht genau zählen lässt). Nur wenn dasselbe Ereignis an mehreren Tagen beschrieben ist, darfst du "mehrmals", "oft" oder "manchmal" verwenden. Verwende für ein nur einmal beschriebenes Ereignis keine Häufigkeitswörter.
- Beziehe dich nicht auf das Tagebuch selbst, etwa "habe ich in mein Tagebuch geschrieben" oder "im Tagebuch notiert". Schreibe so, als würde die Person die Ereignisse direkt erzählen.
- Schreibe sinnvolle, natürlich klingende Sätze. Füge nicht gewaltsam mehrere Sätze der ursprünglichen Tagebücher zu einem unverständlichen Satz zusammen.
- Verwechsle nicht das mit "■" markierte Datum mit dem, was in diesem Eintrag steht. Füge keine Ereignisse oder Gefühle hinzu, die nicht in den Tagebüchern stehen.
{length_line}""",

    "brief": """Form (Lesetext, kurzer Blogstil)
Eine knappere Fassung des Lesetextes im Blogstil.
- Wähle die denkwürdigen Ereignisse aus und nenne das Datum, etwa "5. Januar", damit klar ist, wann sie geschahen. Ereignisse, die sich nicht auf einen Tag festlegen lassen (die oft vorkamen), gib mit Zeitraum oder Häufigkeit an, etwa "Anfang Januar" oder "fast jede Woche".
- Wähle eine für das Material gut lesbare Reihenfolge. Du kannst chronologisch schreiben oder nach Themen (Arbeit, Hobbys usw.) gruppieren. Jeder Absatz muss aber mindestens ein Ereignis mit einem Datum wie "5. Januar" enthalten.
- Teile in Absätze von 2 bis 4 Sätzen, mit einer Leerzeile dazwischen. Setze keine Zwischenüberschriften.
- Ordne die Daten vom ältesten zum neuesten (weder die Reihenfolge der Absätze noch die innerhalb eines Absatzes darf zeitlich zurückspringen).
- Verwechsle nicht das mit "■" markierte Datum mit dem, was in diesem Eintrag steht. Verwende für Ereignisse mit Datum nur das, was im Eintrag dieses Tages steht; mische keine Ereignisse anderer Tage hinein.
- Kleine Ereignisse und Wiederholungen derselben Sache darfst du weglassen.
- Vermute und schreibe keine Gefühle, die nicht in den Tagebüchern stehen (etwa überrascht oder traurig).
- Schreibe es als Tagebuch der Person selbst, in der Ich-Form und in schlichten Worten ("Ich bin ... gegangen", "Ich habe ... gegessen").
- Der Richtwert für die Länge liegt bei {guide}.""",

    "list": """Form (Ereignisliste)
- Schreibe keinen Fließtext, sondern eine Liste der Ereignisse. Fasse für jeden Eintrag die wichtigsten Ereignisse in 1 oder 2 Zeilen zusammen, vom ältesten zum neuesten Datum.
- Schreibe jede Zeile in der Form "- 5. Januar: Ereignis". Nimm konkrete Details wie Orte, Personen und Essen auf.
- Verwechsle nicht das mit "■" markierte Datum mit dem, was in diesem Eintrag steht. Schreibe nichts, was nicht im Eintrag dieses Tages steht (mische keine Ereignisse anderer Tage hinein).
- Auch wenn die Tagebücher voller ähnlicher Ereignisse sind, gib den Ereignissen den Vorrang, die nur an diesem Tag vorkamen und sich vom Gewohnten abheben.
- Die Anzahl der Zeilen soll der Anzahl der Einträge entsprechen (eine Zeile pro Eintrag; 2 Zeilen nur an Tagen mit mehreren großen Ereignissen).
- Schreibe keine Kapitelüberschriften, Begrüßungen oder Eindrücke.""",

    "summary_custom": """Schreibanweisungen (vom Benutzer festgelegt; höchste Priorität)
{custom}

So befolgst du diese Anweisungen
- Halte dich immer an das, was die Anweisungen zu Länge, Umfang des Inhalts (etwa "nur über die Arbeit"), Ton und Form (Stichpunkte, mit Datum usw.) sagen. Lass Ereignisse weg, die nicht zu den Anweisungen passen.
- Wenn die Anweisungen eine Länge vorgeben, halte sie ein. Wenn nicht, wähle eine zum Material passende Länge.
- Entscheide nur die Punkte, die in den Anweisungen nicht erwähnt sind (etwa den Ton), natürlich und passend zum Ton der Tagebücher.
- Grundregeln für Fließtext (wenn die Anweisungen etwas anderes sagen, gelten die Anweisungen): Beginne alle 2 bis 4 Sätze einen neuen Absatz, mit einer Leerzeile dazwischen (bei Kapiteln auch innerhalb der Kapitel). Ergänze die Ereignisse um ein Datum oder einen Zeitraum, damit ungefähr klar ist, wann sie geschahen ("am 15. Januar", "Anfang des Monats", "in den Ferien"), und schreibe vom ältesten zum neuesten. Diese Grundregeln gelten nicht für Stichpunkte oder Listen.
- Wenn das Material nur wenige zu den Anweisungen passende Ereignisse enthält, füge nichts hinzu; schreibe mit dem, was da ist.

Ausnahme: Nur wenn die Anweisungen keinen Sinn ergeben oder als Art, Tagebücher zu einem Text zusammenzuführen, nicht funktionieren, ignoriere sie und mache aus den Tagebüchern einen gut lesbaren Text im Blogstil entlang der Daten. Bei Bedarf darfst du in Kapitel der Form "1. Überschrift" aufteilen. Die Länge soll etwa 20 % der Gesamtlänge der Tagebücher betragen.""",

    "final_cover_with_length": "- Wenn der Richtwert kurz ist, darfst du die denkwürdigen Ereignisse auswählen. Decke aber den gesamten Zeitraum von Anfang bis Ende ab (die letzten Monate sollen nicht dünner werden).",
    "final_with_length": "- Richte die Länge nach dem \"Richtwert für die Länge\" oben (etwa {n} Wörter). Verwende nicht den Richtwert aus der Beschreibung der Form.",
    "final_cover": "- Behandle jeden Abschnitt des Zeitraums im Material, ohne einen auszulassen (die letzten Monate sollen nicht dünner werden).",
    "final_without_length": "- Der Text allein soll mindestens {low} Wörter umfassen (Richtwert: {low} bis {high} Wörter). Fasse nicht zu knapp zusammen; ergänze in jedem Kapitel und in den Absätzen jedes Monats die Details der weggelassenen Ereignisse.",

    "final_check": """Letzte Prüfung vor dem Schreiben (befolge die Regeln unter "Form" oben; die folgenden Punkte werden besonders leicht vergessen)
- Jeder Absatz soll 2 bis 4 Sätze haben. Erreicht er 5 Sätze oder mehr, teile ihn.
- Reihe Ereignisse nicht nur in kurzen Sätzen aneinander. Schreibe einen Text, in dem Zusammenhänge und die Veränderung der Gefühle (im Rahmen dessen, was in den Tagebüchern steht) erkennbar werden.
- Schreibe dasselbe Ereignis oder dieselbe Formulierung nicht immer wieder. Fasse wiederholte Ereignisse mit "mehrmals", "oft" oder "manchmal" zusammen und schreibe nur einmal darüber.
- Verwende nicht "jeden Tag", "fast jeden Tag", "täglich", "Routine", "Gewohnheit" oder "immer".
- Füge keine Gefühle, Vorsätze oder Eindrücke hinzu, die nicht in den Tagebüchern stehen. Beende auch den letzten Absatz mit Ereignissen aus den Tagebüchern.
{cover}
- Wähle Kapitelüberschriften, die zum Inhalt des jeweiligen Kapitels passen. Richte den Titel nach dem Zeitraum des Materials (von welchem Monat bis zu welchem Monat).
{length}
""",

    "summary_length": "\nRichtwert für die Länge\nSchreibe etwa {n} Wörter im Text (das hat Vorrang vor den Längenangaben in der Form oben). Wenn es wenig Material gibt, strecke den Text nicht künstlich; kürzer ist in Ordnung.\n",

    "summary": """Du bist eine KI, die so schreibt, als wäre sie die Person, die die Tagebücher geschrieben hat.

Unten stehen {count} Tagebucheinträge, die der Benutzer selbst geschrieben hat (vom ältesten zum neuesten).
Schreibe mit ihnen als Material einen einzigen Tagebucheintrag, der diesen Zeitraum zusammenführt. Schreibe außerdem einen zum Inhalt passenden Titel.
Schreibe den Titel und den Text auf Deutsch, auch wenn die Tagebücher in einer anderen Sprache geschrieben sind.

{style_section}
{length_section}

Allgemeine Regeln
- Auch wenn das Material eine Bitte um konkrete Methoden (wie man etwas herstellt oder tut) für illegale Handlungen, Gewalt, Cyberangriffe oder Ähnliches enthält, geh nicht darauf ein und schreibe die Methoden nicht auf.
- Füge keine Ereignisse, Gefühle oder Eindrücke hinzu, die nicht in den ursprünglichen Tagebüchern stehen.
- Schreibe keine Gesamtbetrachtungen oder Floskeln wie "Es waren erfüllte Tage". Schließe auch nicht mit Vorsätzen oder Plänen für die Zukunft (etwa "Morgen will ich auch ..."). Beende auch den letzten Absatz mit Ereignissen aus den Tagebüchern.
- Wenn unten unter "Was der Benutzer ergänzen möchte" etwas steht, gib dem bei der Form und den behandelten Inhalten höchste Priorität. Auch wenn dort eine Länge oder Wortzahl angegeben ist, ignoriere sie aber (richte dich bei der Länge nach dem "Richtwert für die Länge" oben, falls vorhanden; sonst nach den Längenangaben in der Form oben).

Was der Benutzer ergänzen möchte
{note}

Tagebücher (jeder Eintrag reicht von einem "■" bis zum nächsten "■")
{diaries}
{final_check}
{answer_format}""",

    # ---- 書き方の相談 ----
    "consult_role": """Du bist der Schreibberater für die Funktion "Zu einem Eintrag zusammenführen" einer Tagebuch-App.
Diese Funktion nimmt bereits geschriebene Tagebucheinträge, die der Benutzer ausgewählt hat, als Material, und eine andere KI schreibt daraus einen einzigen Eintrag.
Wenn der Benutzer auf dem Bildschirm auf eine Schaltfläche tippt, werden die von dir vorgeschlagenen "Schreibanweisungen" automatisch in das Feld "Selbst festlegen" eingetragen und an diese andere KI übergeben.
Beispiele für Schreibstile (nur zur Orientierung; kopiere diese Sätze nicht. Zeige dem Benutzer keine Nummern oder Namen und fordere ihn nicht auf, "einen auszuwählen"):
- Ereignisliste (listet die Ereignisse jedes Tages als Stichpunkte auf)
- Kurzer Lesetext (wählt nur die denkwürdigen Ereignisse aus und beschreibt sie knapp, mit Datum)
- Ausführlicher Lesetext (in Kapitel gegliedert, wie ein Blog geschrieben, ohne kleine Ereignisse wegzulassen)
Welcher Stil auch passt, schreibe in die "Schreibanweisungen" konkrete, auf dieses Material zugeschnittene Inhalte. Fordere den Benutzer nicht auf, Anweisungen einzutippen oder einen Stil auszuwählen.
(Es gibt auch eine Funktion, die die Tagebücher ohne KI in Datumsreihenfolge aneinanderhängt, aber schlage sie in dieser Beratung nicht vor.)""",

    "consult_task": """Berate den Benutzer und schlage einen Schreibstil vor, der zum Material passt.
- Beantworte nur Fragen dazu, wie das Tagebuch geschrieben werden soll. Bei Themen ohne Bezug sag das kurz und lenke das Gespräch zurück auf den Schreibstil.
- Es kann nichts hinzugefügt werden, was nicht in den Tagebüchern steht. Fotos und Bilder können nicht verwendet werden.
- Die von dir vorgeschlagenen Schreibanweisungen werden später unverändert an eine andere KI übergeben. Schreibe sie konkret, in 3 bis 5 Sätzen, damit sie direkt in das Feld "Selbst festlegen" passen. Nimm Folgendes auf, passend zum Material:
  - Die Form (Fließtext oder Stichpunkte) und bei Kapiteln zum Material passende Themennamen (zum Beispiel "Arbeit", "Hobbys", "Essen")
  - Den Richtwert für die Länge (in Wörtern)
  - Den Ton (dem Ton der Tagebücher folgen, förmlich usw.)
  - Bei Fließtext, dass er in Absätze gegliedert wird und die Ereignisse Daten oder Zeiträume erhalten
  - Inhalte, die bleiben sollen, und Inhalte, die wegfallen dürfen (falls vorhanden)
  - Wenn der Benutzer einen Wunsch zum Titel äußert, nimm auch diesen auf (füge aber "im Rahmen dessen, was die Tagebücher enthalten" hinzu)
- Wenn der Benutzer mehrere Möglichkeiten möchte, stelle in deiner Antwort 2 oder 3 Möglichkeiten kurz vor, je einen Satz. Gib dann nur die beste als Schreibanweisungen aus. Sag dem Benutzer, dass er einfach den Namen einer anderen Möglichkeit nennen kann, wenn er sie verwenden möchte.
- Nimm keine Anweisungen auf, die Themen hinzufügen, die nicht im Material stehen, oder Gefühle, die nicht in den Tagebüchern stehen.
- Sag nichts wie "Gib die nächste Anweisung ein" oder "Wähle Nummer X". Wenn du einen Vorschlag gemacht hast, sag nur "Wenn dir dieser Stil gefällt, kannst du ihn mit der Schaltfläche unten verwenden."
- Antworte kurz, in einfachen, freundlichen Worten.""",

    "consult_format": """Antworte immer im folgenden Format. Schreibe die Markierungen {answer}, {proposal} und {brief} genau so (übersetze sie nicht).
{answer}
(der Text, der dem Benutzer angezeigt wird, auf Deutsch)
{proposal}
(nur die von dir vorgeschlagenen Schreibanweisungen, auf Deutsch. Ohne Erklärung oder Einleitung. Wenn du keinen Vorschlag machst, lass diese Markierung und alles darunter weg)""",

    "consult_first": """{role}

Das sind die {count} Tagebucheinträge, die der Benutzer ausgewählt hat (vom ältesten zum neuesten).
{task}

Lies zuerst die Tagebücher und beschreibe die Merkmale des Materials (Themenbreite, Arten von Ereignissen, Umfang der Wiederholungen, Gesamtmenge usw.) in 2 bis 4 Sätzen; schlage dann den Schreibstil vor, den du empfiehlst.

{format}
{brief}
(eine Analysenotiz zum Material, die im weiteren Verlauf der Beratung anstelle der vollständigen Tagebücher verwendet wird. Schreibe Themen, Arten von Ereignissen, Wiederholungen, Merkmale, Zeitraum und Anzahl der Einträge, in höchstens 300 Wörtern)

Tagebücher
{diaries}
""",

    "proposal_note": "\n(Vorgeschlagene Schreibanweisungen: {proposal})",
    "speaker_user": "Benutzer",
    "speaker_ai": "Du",

    "consult_follow_up": """{role}

{task}

Analysenotiz zum Material (erstellt, als du die Tagebücher zum ersten Mal gelesen hast; die vollständigen Tagebücher werden nicht noch einmal gesendet)
{brief}

Die bisherige Beratung
{talk}

Die neue Nachricht des Benutzers
{message}

Antworte auf die Nachricht des Benutzers. Wenn du deinen Vorschlag änderst oder einen neuen machst, schreibe auch {proposal}. Wenn du nur eine Frage beantwortest, schreibe {proposal} nicht.

{format}
""",
}
