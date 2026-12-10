"""Screen text units for explicit numbered citations and drafting anomalies."""

import csv
import re
from calendar import monthrange
from collections.abc import Iterator
from datetime import date
from pathlib import Path

import duckdb

from .bulk_inputs import ACT, canonical
from .references import Titles, extract
from .scan import context_for, excerpt

MONTHS = {name.casefold(): index for index, name in enumerate(["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"], 1)}
DATE = re.compile(
    rf"(?<![\d/])\b(?P<day>\d{{1,2}})(?i:st|nd|rd|th)?[ \t]+(?P<month>{'|'.join(name.title() for name in MONTHS)})\b"
    r"(?:[ \t]+(?P<year>\d{4})\b)?",
)
DEADLINE = re.compile(r"\b(?:by|no later than|on or before|not later than)\s+(?:the\s+)?$", re.IGNORECASE)
WORD = re.compile(r"\b(the|and|or|for|of|to|in|a|an|by|on|with|from|under|any|is|are)[ \t]+\1\b", re.IGNORECASE)
PAIR = re.compile(r"\b([A-Za-z]{2,})[ \t]+([A-Za-z]{2,})[ \t]+\1[ \t]+\2\b", re.IGNORECASE)
LINK = re.compile(r"\[([^\[\]\n]+)\]\((https?://(?:www\.)?legislation\.gov\.uk/[^)\s]+)\)", re.IGNORECASE)
PATH = re.compile(rf"{ACT}(?:/[A-Za-z0-9._-]+)*")

_titles: Titles


def load_titles(names: Path) -> None:
    global _titles
    with names.open(newline="", encoding="utf-8") as handle:
        _titles = Titles([(act, title) for act, title in csv.reader(handle)])


def text_anomalies(text: str, enacted: date | None) -> Iterator[tuple[str, str, str, str, int, int]]:
    for match in DATE.finditer(text):
        day = int(match["day"])
        if day > 31 and not match["year"]:
            continue
        month = MONTHS[match["month"].casefold()]
        year = int(match["year"]) if match["year"] else 2000
        if year < 1 or not 1 <= day <= monthrange(year, month)[1]:
            yield "impossible_date", match[0], f"{year:04}-{month:02}-{day:02}", "", *match.span()
        elif enacted and match["year"] and DEADLINE.search(text[max(0, match.start() - 64):match.start()]):
            deadline = date(year, month, day)
            if deadline < enacted:
                yield "deadline_before_recorded_date", match[0], deadline.isoformat(), enacted.isoformat(), *match.span()
    for pattern, kind in ((WORD, "repeated_word"), (PAIR, "repeated_pair")):
        for match in pattern.finditer(text):
            yield kind, match[0], match[1].casefold(), match[2].casefold() if pattern is PAIR else "", *match.span()


def numbered_references(source: str, act: str, text: str, titles: Titles):
    tagged: list[tuple[int, int]] = []
    for tag in LINK.finditer(text):
        target = canonical(tag[2])
        if not PATH.fullmatch(target):
            continue
        tagged.append(tag.span())
        yield target, "markdown_link", tag[1], *tag.span()
    aliases = titles.aliases(text) if "means" in text.casefold() else {}
    for mention in extract(text, source, act, titles, aliases):
        if any(start <= mention.start < end for start, end in tagged):
            continue
        target = mention.target if mention.target and PATH.fullmatch(mention.target) else ""
        yield target, mention.relation, mention.phrase, mention.start, mention.end


def screen_partition(path: Path, output: Path, number: int) -> tuple[int, int, int]:
    reference_file = output / f"references-{number:03}.csv"
    anomaly_file = output / f"anomalies-{number:03}.csv"
    input_rows = reference_rows = anomaly_rows = 0
    with (
        duckdb.connect(config={"threads": 1}) as con,
        reference_file.open("w", newline="", encoding="utf-8") as reference_handle,
        anomaly_file.open("w", newline="", encoding="utf-8") as anomaly_handle,
    ):
        con.execute("set enable_progress_bar=false")
        references = csv.writer(reference_handle)
        anomalies = csv.writer(anomaly_handle)
        cursor = con.execute("select act, path, text, origin, enacted from read_parquet(?)", [str(path / "*.parquet")])
        while rows := cursor.fetchmany(512):
            for act, source, content, origin, enacted in rows:
                input_rows += 1
                # Flattened headings and table columns can create false duplicates across lines.
                for text in content.splitlines():
                    if not text.strip() or text.lstrip().startswith(("#", "[^")):
                        continue
                    context = None
                    for target, relation, phrase, start, end in numbered_references(source, act, text, _titles):
                        if context is None:
                            context = context_for(text)
                        if context == "amending" and relation == "unqualified":
                            target = ""
                        references.writerow((source, act, origin, target, relation, context, phrase[:200],
                                             excerpt(text, start, end) if target else ""))
                        reference_rows += 1
                    for kind, token, detail, other, start, end in text_anomalies(text, enacted):
                        if context is None:
                            context = context_for(text)
                        anomalies.writerow((source, act, origin, kind, context, token, detail, other,
                                            excerpt(text, start, end)))
                        anomaly_rows += 1
    return input_rows, reference_rows, anomaly_rows
