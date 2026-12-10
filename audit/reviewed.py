"""Replay selected defects and controls against the official CLML evidence."""

import argparse
import json
import re
from collections.abc import Iterator
from datetime import date
from pathlib import Path
from typing import Any
from xml.etree import ElementTree as ET

from .bulk import json_file
from .bulk_text import DATE, MONTHS
from .certificates import lean_value
from .clml import plain, read_document
from .sources import CACHE, LEG, Capture, OfficialSources

ROOT = Path(__file__).resolve().parents[1]
OMIT = {"Commentaries", "Commentary", "Footnotes", "Footnote", "ExplanatoryNotes",
        "ExplanatoryNote", "SignedSection", "Contents"}
TITLE = "{http://purl.org/dc/elements/1.1/}title"


def substantive(node: ET.Element) -> Iterator[str]:
    name = node.tag.rsplit("}", 1)[-1]
    if name in OMIT:
        return
    if name in {"Text", "td"}:
        yield plain("".join(node.itertext()))
        return
    for child in node:
        yield from substantive(child)


def capture_phrase(capture: Capture, phrase: str, expected: int | None = None) -> str:
    matches = [text for kind in ("Primary", "Secondary")
               if (body := capture.root.find(LEG + kind)) is not None
               for text in substantive(body) if phrase in text]
    count = sum(text.count(phrase) for text in matches)
    if not count or (expected is not None and count != expected):
        raise ValueError(f"{capture.url}: found {count} instances of {phrase!r}, expected {expected or 'at least one'}")
    return matches[0]


def render_case(sources: OfficialSources, row: dict[str, Any]) -> tuple[str, dict[str, Any]]:
    case = row["id"]
    if re.fullmatch(r"[a-zA-Z][a-zA-Z0-9_]*", case) is None:
        raise ValueError(f"Invalid theorem name {case}")
    item, edition, phrase = row["item"], row["edition"], row["phrase"]
    capture = sources.document(item, edition)
    sentence = capture_phrase(capture, phrase, row.get("count"))
    kind = row["kind"]
    definitions = f"def published : String := {lean_value(phrase)}\n"
    statement = f"published = {lean_value(phrase)}"
    if kind in {"impossible_date", "valid_date"}:
        match = DATE.search(phrase)
        if match is None:
            raise ValueError(f"Missing date in {case}")
        day = int(match["day"])
        month = MONTHS[match["month"].casefold()]
        year = f"(some {int(match['year'])})" if match["year"] else "none"
        statement += f" ∧ validCalendarDay {day} {month} {year} = {'true' if kind == 'valid_date' else 'false'}"
    elif kind == "repeated_word":
        words = re.findall(r"[A-Za-z]+", phrase.casefold())[:2]
        definitions += f"def words : List String := {lean_value(words)}\n"
        statement += " ∧ repeatedAtStart words = true"
    elif kind in {"missing_target", "omitted_target", "edition_gap"}:
        target_doc = sources.document(row.get("target_item", row["target_act"]), row["target_edition"])
        effective = row.get("review_date", "2026-12-06")
        target = read_document(target_doc, effective, include_prospective=True)
        path = row["target"]
        keys = (
            sorted(p for p, variants in target.targets.items() if all(v.status == "omitted" for v in variants))
            if kind == "omitted_target" else sorted(target.targets)
        )
        # Restrict the displayed inventory to the named division or nearest enclosing provision.
        parent = row.get("inventory_prefix", path.rsplit("/", 1)[0])
        if not path.startswith(parent + "/"):
            raise ValueError(f"Invalid inventory prefix for {case}")
        keys = [key for key in keys if key == parent or key.startswith(parent + "/")]
        if not keys:
            raise ValueError(f"Empty target inventory for {case}")
        definitions += f"def inventory : List String := {lean_value(keys)}\n"
        statement += f" ∧ inventory.contains {lean_value(path)} = {'true' if kind == 'omitted_target' else 'false'}"
        if kind == "edition_gap":
            original = sources.document(row["original_item"], row["original_edition"])
            prior = read_document(original, row["review_date"], include_prospective=True)
            original_keys = sorted(key for key in prior.targets if key == parent or key.startswith(parent + "/"))
            definitions += f"def original : List String := {lean_value(original_keys)}\n"
            statement += f" ∧ original.contains {lean_value(path)} = true"
    elif kind == "scheduled_revocation":
        review_date = date.fromisoformat(row["review_date"])
        capture_phrase(capture, row["commencement_wording"])
        match = DATE.search(row["commencement_wording"])
        if match is None or not match["year"]:
            raise ValueError(f"Missing explicit commencement date for {case}")
        official_date = date(int(match["year"]), MONTHS[match["month"].casefold()], int(match["day"]))
        if official_date != date.fromisoformat(row["event_date"]):
            raise ValueError(f"Recorded commencement differs from the official wording for {case}")
        statement += f" ∧ removedBefore {official_date:%Y%m%d} {review_date:%Y%m%d} = false"
    elif kind == "corrected_reference":
        fixed = sources.document(row["corrected_item"], row["corrected_edition"])
        replacement = row["corrected_phrase"]
        original_inventory = read_document(capture, row["review_date"]).targets
        missing = [key for key in row["both_existing_targets"] if key not in original_inventory]
        if missing:
            raise ValueError(f"{case}: original structural control is missing {missing}")
        capture_phrase(fixed, replacement)
        definitions += f"def replacement : String := {lean_value(replacement)}\n"
        statement += " ∧ published ≠ replacement"
    elif kind == "misdirected_tag":
        source_doc = read_document(capture, row["edition"])
        bad_path = row["tag_target"]
        links = {source_doc.link_target(link.target)
                 for passage in source_doc.passages if passage.source.path == row["citation_path"]
                 for match in re.finditer(re.escape(phrase), passage.text)
                 for link in passage.links if link.start < match.end() and match.start() < link.end}
        if bad_path not in links:
            raise ValueError(f"{case}: the official tag target differs from the witness")
        wanted = row["target"]
        correct = read_document(sources.document(row["target_act"], row["edition"]), row["edition"])
        if wanted not in correct.targets:
            raise ValueError(f"{case}: the target printed in the words is missing from the control inventory")
        definitions += f"def taggedTarget : String := {lean_value(bad_path)}\n"
        definitions += f"def printedTarget : String := {lean_value(wanted)}\n"
        statement += " ∧ taggedTarget ≠ printedTarget"
    else:
        raise ValueError(f"Unrecognised witness kind {kind!r}")
    start = sentence.index(phrase)
    window = sentence[max(0, start - 60):start + len(phrase) + 60]
    return (
        f"namespace {case}\n{definitions}theorem checked : {statement} := by decide +kernel\nend {case}\n\n",
        {**row, "legislation_title": capture.root.findtext(f".//{TITLE}") or "",
         "evidence_url": capture.url, "sha256": capture.digest, "witness_passage": window},
    )


def run(input_file: Path, cache: Path, output: Path, offline: bool) -> None:
    findings = json.loads(input_file.read_text(encoding="utf-8"))
    identifiers = [case["id"] for case in findings]
    if len(set(identifiers)) != len(identifiers):
        raise ValueError("Duplicate evidence identifiers")
    sources = OfficialSources(cache / "official", offline)
    checked = [render_case(sources, row) for row in findings]
    lean = (ROOT / "audit/ReviewedRules.lean").read_text(encoding="utf-8")
    output.mkdir(parents=True, exist_ok=True)
    (output / "Reviewed.lean").write_text(
        (lean + "\nopen UKAudit\n\n" + "".join(proof for proof, _ in checked)).rstrip() + "\n",
        encoding="utf-8",
    )
    json_file(output / "reviewed-evidence.json", [record for _, record in checked])
    json_file(output / "official-sources.json", sources.used)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cases", type=Path, default=ROOT / "results/2026-12-10/review-cases.json")
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--output", type=Path, default=ROOT / "results/2026-12-10")
    parser.add_argument("--offline", action="store_true")
    args = parser.parse_args()
    run(args.cases, args.cache, args.output, args.offline)


if __name__ == "__main__":
    main()
