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
from .sources import CACHE, LEG, Capture, OfficialSources, identifier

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


def direct_labels(capture: Capture, parent_uri: str, parent_level: int) -> list[str]:
    parents = [node for node in capture.root.iter(LEG + f"P{parent_level}")
               if identifier(node.get("IdURI", "")) == parent_uri]
    if len(parents) != 1:
        raise ValueError(f"Expected a single numbering parent {parent_uri}: {len(parents)} found")
    # Structural wrappers can surround the siblings. Other provision levels and quoted text end the search.
    child_level = parent_level + 1
    labels = []

    def visit(node):
        if node.tag in {LEG + "BlockAmendment", LEG + "BlockExtract", LEG + "Repeal"}:
            return
        if node.tag == LEG + f"P{child_level}":
            label = node.find(LEG + "Pnumber")
            if label is not None:
                labels.append(plain("".join(label.itertext())).strip("(). "))
            return
        for child in node:
            visit(child)

    for child in parents[0]:
        visit(child)
    return labels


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
    evidence = []
    if citation_path := row.get("source_path"):
        source = read_document(capture, row.get("review_date", edition), include_prospective=True)
        candidates = [p for p in source.passages if p.source.path == citation_path and phrase in plain(p.text)]
        if len(candidates) != 1:
            raise ValueError(f"{case}: expected one matching passage at {citation_path}, found {len(candidates)}")
        sentence = plain(candidates[0].text)
    if kind in {"impossible_date", "valid_date"}:
        match = DATE.search(phrase)
        if match is None:
            raise ValueError(f"Missing date in {case}")
        day = int(match["day"])
        month = MONTHS[match["month"].casefold()]
        year = f"(some {int(match['year'])})" if match["year"] else "none"
        statement += f" ∧ validCalendarDay {day} {month} {year} = {'true' if kind == 'valid_date' else 'false'}"
    elif kind in {"repeated_word", "repeated_pair"}:
        width = 2 if kind == "repeated_word" else 4
        words = re.findall(r"[A-Za-z]+", phrase.casefold())[:width]
        definitions += f"def words : List String := {lean_value(words)}\n"
        rule = "repeatedAtStart" if kind == "repeated_word" else "repeatedPairAtStart"
        statement += f" ∧ {rule} words = true"
        if origin_edition := row.get("origin_edition"):
            original = sources.document(item, origin_edition)
            passage = capture_phrase(original, phrase)
            start = passage.index(phrase)
            definitions += f"def original : String := {lean_value(passage[start:start + len(phrase)])}\n"
            statement += " ∧ original = published"
            evidence.append({"url": original.url, "sha256": original.digest})
        if unchanged_feed := row.get("unchanged_feed"):
            feed = sources.read(unchanged_feed)
            totals = [node.text for node in feed.root if node.tag.endswith("}totalResults")]
            if totals != ["0"] or any(node.tag.endswith("}entry") for node in feed.root):
                raise ValueError(f"{case}: expected zero recorded effects for the as-made text")
            definitions += f"def recordedEffects : Nat := {int(totals[0])}\n"
            statement += " ∧ recordedEffects = 0"
            evidence.append({"url": feed.url, "sha256": feed.digest})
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
            evidence.append({"url": original.url, "sha256": original.digest})
        evidence.append({"url": target_doc.url, "sha256": target_doc.digest})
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
    elif kind == "scheduled_omission_control":
        read_date = date.fromisoformat(row["review_date"])
        target = row["target"]
        target_doc = read_document(capture, str(read_date))
        if not any(provision.status == "present" for provision in target_doc.targets.get(target, [])):
            raise ValueError(f"{case}: the dated source does not mark the target as present")
        if (match := re.search(r"\bsubsection \(([0-9]+[A-Za-z]*)\)", phrase)) is None:
            raise ValueError(f"{case}: expected an explicit subsection reference in {phrase!r}")
        if row["source_path"].rsplit("/", 1)[0] + "/" + match[1] != target:
            raise ValueError(f"{case}: the explicit subsection reference does not identify {target}")
        quoted = sources.document(row["quoted_item"], row["quoted_edition"])
        capture_phrase(quoted, phrase)
        amendment = sources.document(row["authority_item"], row["authority_edition"])
        capture_phrase(amendment, row["amendment_wording"])
        commencement = sources.document(row["commencement_item"], row["commencement_edition"])
        evidence.extend({"url": doc.url, "sha256": doc.digest} for doc in (quoted, amendment, commencement))
        dates = []
        for wording in row["commencement_wording"]:
            capture_phrase(commencement, wording, 1)
            match = DATE.search(wording)
            if match is None or not match["year"]:
                raise ValueError(f"Missing commencement date in {wording!r}")
            dates.append(date(int(match["year"]), MONTHS[match["month"].casefold()], int(match["day"])))
        if not dates or dates != sorted(set(dates)):
            raise ValueError(f"{case}: commencement dates are missing or out of order")
        definitions += f"def citedTarget : String := {lean_value(target)}\n"
        definitions += f"def scheduledTarget : String := {lean_value(row['unrelated_target'])}\n"
        definitions += f"def commencementDates : List Nat := [{', '.join(f'{d:%Y%m%d}' for d in dates)}]\n"
        statement += " ∧ citedTarget ≠ scheduledTarget"
        statement += f" ∧ (commencementDates.all fun day => !removedBefore day {read_date:%Y%m%d}) = true"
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
        evidence.append({"url": fixed.url, "sha256": fixed.digest})
    elif kind == "edition_disagreement":
        authority = sources.document(row["authority_item"], row["authority_edition"])
        prescribed = row["prescribed_phrase"]
        capture_phrase(authority, prescribed, row.get("prescribed_count"))
        definitions += f"def prescribed : String := {lean_value(prescribed)}\n"
        statement += " ∧ published ≠ prescribed"
        evidence.append({"url": authority.url, "sha256": authority.digest})
    elif kind == "duplicate_designation":
        labels = direct_labels(capture, row["parent_path"], row["parent_level"])
        label = lean_value(row["duplicate_label"])
        definitions += f"def printedDesignations : List String := {lean_value(labels)}\n"
        statement += f" ∧ designationCount printedDesignations {label} = {row['duplicate_count']}"
        if row.get("missing_label"):
            missing = lean_value(row["missing_label"])
            statement += f" ∧ designationCount printedDesignations {missing} = 0"
    elif kind == "misdirected_tag":
        citation_tag = row.get("citation_tag")
        source_doc = read_document(capture, row["edition"], include_act_citations=citation_tag == "Citation")
        bad_path = row["tag_target"]
        links = {source_doc.link_target(link.target)
                 for passage in source_doc.passages if passage.source.path == row["citation_path"]
                 for match in re.finditer(re.escape(phrase), passage.text)
                 for link in passage.links if link.start < match.end() and match.start() < link.end
                 and (citation_tag is None or link.tag == citation_tag)}
        if bad_path not in links:
            raise ValueError(f"{case}: the official tag target differs from the witness")
        wanted = row["target"]
        authority = sources.document(row.get("target_item", row["target_act"]), row.get("target_edition", row["edition"]))
        correct = read_document(authority, row["edition"])
        if wanted != correct.act and wanted not in correct.targets:
            raise ValueError(f"{case}: the target printed in the words is missing from the control inventory")
        if row.get("target_title") is not None and row["target_title"] != authority.root.findtext(f".//{TITLE}"):
            raise ValueError(f"{case}: the intended source title differs from the witness")
        if bad_target_edition := row.get("tag_target_edition"):
            wrong = sources.document(bad_path, bad_target_edition)
            if row["tag_target_title"] != wrong.root.findtext(f".//{TITLE}"):
                raise ValueError(f"{case}: the actual target title differs from the witness")
            evidence.append({"url": wrong.url, "sha256": wrong.digest})
        definitions += f"def taggedTarget : String := {lean_value(bad_path)}\n"
        definitions += f"def printedTarget : String := {lean_value(wanted)}\n"
        statement += " ∧ taggedTarget ≠ printedTarget"
        evidence.append({"url": authority.url, "sha256": authority.digest})
    else:
        raise ValueError(f"Unrecognised witness kind {kind!r}")
    start = sentence.index(phrase)
    window = sentence[max(0, start - 60):start + len(phrase) + 60]
    return (
        f"namespace {case}\n{definitions}theorem checked : {statement} := by decide +kernel\nend {case}\n\n",
        {**row, "legislation_title": capture.root.findtext(f".//{TITLE}") or "",
         "evidence_url": capture.url, "sha256": capture.digest, "witness_passage": window,
         **({"comparison_sources": evidence} if evidence else {})},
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
