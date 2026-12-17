"""Check commencement dates in the text recovered for gaps in the audit."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from urllib.parse import urlsplit

from .bulk import json_file
from .bulk_inputs import digest
from .gap_recovery import OUT, WORK, mirror_capture, recover
from .instrument_date_audit import ledger, official_evidence, prove
from .instrument_dates import Clause, EXPLANATION, parse_opening
from .published_inventory import AS_OF
from .semantic_sources import DATE_WORDS, MONTHS
from .sources import CACHE, OfficialSources

PRINTED_NUMBER = re.compile(r"^[ \t]*(?P<number>[1-9][0-9]{0,2})\.(?=[ \t—–-])", re.MULTILINE)
MARKDOWN_HEADING = re.compile(r"^##\s+(?P<number>[1-9][0-9]{0,2})\b[^\n]*\n", re.MULTILINE)
MADE_LINE = re.compile(r"^\s*Made\b(?P<value>[^\r\n]*)", re.IGNORECASE | re.MULTILINE)


def printed_opening(text: str, title: str) -> list[tuple[str, Clause]]:
    text = re.split(r"\n[ \t]*(?:EXPLANATORY NOTE|EXPLANATORY MEMORANDUM|SCHEDULE(?: [0-9]+)?)\b",
                    text, maxsplit=1, flags=re.IGNORECASE)[0]
    starts = list(PRINTED_NUMBER.finditer(text))
    return [(f"printed/{match['number']}", clause)
            for index, match in enumerate(starts) if int(match["number"]) <= 8
            for clause in parse_opening(text[match.start():starts[index + 1].start() if index + 1 < len(starts) else len(text)], title)]


def markdown_opening(text: str, title: str) -> list[tuple[str, Clause]]:
    text = EXPLANATION.split(text, maxsplit=1)[0]
    starts = list(MARKDOWN_HEADING.finditer(text))
    return [(f"markdown/{match['number']}", clause)
            for index, match in enumerate(starts) if int(match["number"]) <= 8
            for clause in parse_opening(text[match.end():starts[index + 1].start() if index + 1 < len(starts) else len(text)], title)]


def making_days(text: str) -> list[str]:
    return sorted({f"{int(year):04d}-{MONTHS.index(month) + 1:02d}-{int(day):02d}"
                   for line in MADE_LINE.finditer(text)
                   for day, month, year in DATE_WORDS.findall(line["value"])})


def saved_asset(act: str, asset: dict) -> Path:
    url = asset["url"]
    if asset["kind"].startswith("mirror_"):
        path = mirror_capture(url, WORK)
    elif asset["kind"] == "official_pdf_text":
        path = WORK / "official-prints" / (act.replace("/", "-") + "--" + Path(urlsplit(url).path).name)
    else:
        raise ValueError(f"Not a recovered instrument text: {asset['kind']}")
    if digest(path) != asset["sha256"]:
        raise ValueError(f"Recovered text differs from its capture: {url}")
    return path


def recover_readings(sources: dict) -> tuple[list[dict], list[dict], dict]:
    inputs = [row for row in sources["items"] if not row["act"].startswith("ukla/")]
    official = {asset["url"]: asset["sha256"] for row in inputs for asset in row["assets"]
                if asset["kind"] == "official_original_xml"}
    raw_records, raw_anchors = official_evidence(OfficialSources(CACHE / "official", offline=True), official, AS_OF)
    catalogue = {row["act"]: (row["title"], ["captured_original_or_mirror"]) for row in inputs}
    available = Counter()
    records, anchors = defaultdict(list, raw_records), defaultdict(list, raw_anchors)
    captures = {}
    for row in inputs:
        act, listed_title = row["act"], row["title"]
        title = listed_title.split(" / ", 1)[0]
        captures[act] = []
        if act in raw_anchors:
            available[act] = 1
            captures[act] = [{"url": a["url"], "kind": "official_original_xml"} for a in raw_anchors[act]]
            continue
        for asset in row["assets"]:
            kind = asset["kind"]
            if kind not in {"mirror_markdown", "mirror_pdf_text", "official_pdf_text"}:
                continue
            if kind.endswith("_pdf_text") and asset["first_page_identity"] != "title_and_number_match":
                continue
            path = saved_asset(act, asset)
            if kind == "mirror_markdown":
                text = path.read_text(encoding="utf-8")
                clauses = markdown_opening(text, title)
                source_title = row["sources"]["mirror"]
                making = source_title["date"] if not source_title["revised"] else None
            else:
                text = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True)
                clauses = printed_opening(text, title)
                # The making date in a print is not counted twice as a
                # corroborated date. A relative clause stays unresolved.
                making = None
            days = making_days(text.partition("\f")[0][:8500])
            available[act] += 1
            anchors[act].append({"url": asset["url"], "sha256": asset["sha256"], "edition": kind,
                                 "metadata_making_days": [making] if making else [],
                                 "printed_making_days": days, "printed_commencement_days": []})
            captures[act].append({"url": asset["url"], "kind": kind})
            for locator, clause in clauses:
                records[act].append((clause, {"origin": kind, "path": f"{act}/{locator}", "url": asset["url"],
                                              "sha256": asset["sha256"], "source_url": asset.get("source_url", "")}))
    items, checks = ledger(catalogue, available, records, anchors, AS_OF)
    for row in items:
        row["recovered_captures"] = captures[row["act"]]
    summary = {"target_instruments": len(inputs), "instruments_screened": len(available),
               "with_calendar_day": sum(bool(row["days"]) for row in items),
               "days_by_evidence": dict(sorted(Counter(origin for row in items for origin in row["origins_with_days"]).items())),
               "states": dict(sorted(Counter(row["state"] for row in items).items())),
               "clause_readings": sum(len(row["clauses"]) for row in items), "distinct_checks": len(checks)}
    return items, checks, summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources", type=Path, default=OUT / "sources.json")
    parser.add_argument("--output", type=Path, default=OUT)
    args = parser.parse_args()
    captured = json.loads(args.sources.read_bytes())
    if captured != recover():
        raise ValueError("Checked source recovery receipt differs from the available inputs")
    items, checks, summary = recover_readings(captured)
    proof = prove(checks, AS_OF, args.output, jobs=1)
    ledger_path = args.output / "commencement.jsonl"
    with ledger_path.open("w", encoding="utf-8") as handle:
        for item in items:
            handle.write(json.dumps(item, ensure_ascii=False) + "\n")
    json_file(args.output / "commencement-receipt.json", {"as_of": str(AS_OF), **summary,
              "source_receipt_sha256": digest(args.sources), "readings_sha256": digest(ledger_path), "proof": proof})
    print(summary, flush=True)


if __name__ == "__main__":
    main()
