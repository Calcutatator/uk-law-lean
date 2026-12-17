"""Inventory and check the self-commencement statements in public instrument texts."""

import argparse
import gzip
import hashlib
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict
from datetime import date
from itertools import batched
from pathlib import Path

import duckdb

from .bulk_inputs import canonical, digest
from .clml import plain, read_document
from .clml_bulk import item_id, view
from .instrument_dates import SEARCH_TERMS, Clause, interpret, parse_opening
from .primary_scope import DEFAULT_MANIFESTS, DEFAULT_RUN, RESULTS, printed_date, proper_date, write_rows
from .provision_commencement import day_term
from .sources import CACHE, LEG, META, TNA, OfficialSources

SERIES = ("nisi", "nisr", "nisro", "ssi", "ukci", "ukmd", "ukmo", "uksi", "uksro", "wsi")
EARLY_DIVISION = r"/(regulation|article|rule|paragraph|section)/[1-8][A-Za-z]?(/|$)"
OUTPUT = RESULTS / "instrument-commencement"
KERNEL = tuple(Path(p) for p in ("UKLaw/Core.lean", "UKLaw/Interpretation/InstrumentDates.lean"))
PYTHON_RULES = tuple(Path(p) for p in ("audit/instrument_dates.py", "audit/instrument_date_audit.py"))
POSITION = {None, "beforeAuditDay", "onAuditDay", "afterAuditDay"}
OCR_SOURCES = {"lex_ocr", "lex_live_ocr"}


def sha256_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def candidate_sources(manifests: list[Path], as_of: date) -> dict:
    urls = {}
    for path in manifests:
        data = json.loads(path.read_bytes())
        entries = ({row["url"]: row["sha256"] for row in data["official_xml"]} if "official_xml" in data
                   else data.get("legislation_gov_uk", data))
        for url, fingerprint in entries.items():
            if not url.startswith(TNA + "/") or not url.endswith("/data.xml"):
                continue
            base, edition, extent = view(url)
            dated = proper_date(edition)
            if (base.split("/", 1)[0] not in SERIES or extent or
                    (edition != "made" and (dated is None or dated > as_of))):
                continue
            if url in urls and urls[url] != fingerprint:
                raise ValueError(f"Different official receipts for {url}")
            urls[url] = fingerprint
    return urls


def official_evidence(sources: OfficialSources, urls: dict, as_of: date) -> tuple[dict, dict]:
    records, anchors = defaultdict(list), defaultdict(list)
    for url, fingerprint in sorted(urls.items()):
        base, edition, _ = view(url)
        capture = sources.read(url)
        act = canonical(capture.root.get("IdURI", ""))
        if capture.digest != fingerprint or not item_id(act) or (base != act and not base.startswith(act + "/")):
            raise ValueError(f"Official XML differs from its receipt or intended instrument at {url}")
        secondary = capture.root.find(LEG + "Secondary")
        if secondary is None:
            continue
        prelims = secondary.find(LEG + "SecondaryPrelims")
        made_metadata = sorted({m.attrib.get("Date", "") for m in capture.root.iter(META + "Made")})
        made_print = [] if prelims is None else sorted({d for p in prelims.findall(LEG + "MadeDate")
                                                      for d in printed_date(plain("".join(p.itertext())))})
        header_dates = [] if prelims is None else sorted({d for p in prelims.findall(LEG + "ComingIntoForce")
                                                         for d in printed_date(plain("".join(p.itertext())))})
        anchors[act].append({"url": url, "sha256": fingerprint, "edition": edition,
                             "metadata_making_days": made_metadata, "printed_making_days": made_print,
                             "printed_commencement_days": header_dates})
        doc = read_document(capture, as_of.isoformat(), include_prospective=True)
        for passage in doc.passages:
            path = passage.source.path
            if not re.match(EARLY_DIVISION, path.removeprefix(act)):
                continue
            clauses = parse_opening(passage.text)
            for clause in clauses:
                records[act].append((clause, {"origin": "official_" + ("made" if edition == "made" else "dated"),
                                             "url": url, "sha256": fingerprint, "path": path,
                                             "text_sha256": sha256_text(passage.text)}))
    return records, anchors


def verified_making_day(anchors: list[dict], as_of: date) -> tuple[date | None, str]:
    credible = set()
    days_in_sources = set()
    for anchor in anchors:
        meta = anchor["metadata_making_days"]
        printed = anchor["printed_making_days"]
        days_in_sources.update(meta)
        days_in_sources.update(printed)
        if len(meta) == 1 and meta == printed:
            credible.add(meta[0])
    if len(days_in_sources) > 1:
        return None, "sources_disagree"
    if len(credible) == 1 and (day := proper_date(next(iter(credible)))) is not None and day <= as_of:
        return day, "metadata_and_printed_preliminaries"
    return None, "no_paired_making_date"


def profile_bulk(run: Path, records: dict) -> tuple[dict, Counter, dict, list[Path]]:
    shards = sorted((run / "shards").glob("shard=*/*.parquet"))
    if not shards:
        raise ValueError(f"No staged public text shards at {run}")
    filter_series = "^(" + "|".join(SERIES) + ")/"
    with duckdb.connect(str(run / "corpus.duckdb"), read_only=True, config={"threads": 6}) as conn:
        catalogue = {act: (title, edition) for act, title, edition in conn.execute(
            "select act, title, edition from catalogue where regexp_matches(act, ?)", [filter_series]).fetchall()}
        summary = Counter()
        by_item = conn.execute("""
            select act, count(*) from read_parquet(?) where regexp_matches(act, ?) group by act
        """, [[str(p) for p in shards], filter_series]).fetchall()
        source_counts = dict(by_item)
        cursor = conn.execute("""
            select act, path, origin, left(text, 16001) from read_parquet(?)
            where regexp_matches(act, ?) and (path = act or regexp_matches(path[length(act) + 1:], ?))
                and regexp_matches(left(text, 16000), ?, 'i')
        """, [[str(p) for p in shards], filter_series, f"^{EARLY_DIVISION}", SEARCH_TERMS])
        while rows := cursor.fetchmany(4096):
            for act, path, origin, text in rows:
                summary["opening_text_with_commencement_language"] += 1
                if clauses := parse_opening(text, catalogue.get(act, (None, None))[0] or ""):
                    summary["opening_text_with_self_commencement_clause"] += 1
                    fingerprint = sha256_text(text)
                    for clause in clauses:
                        records[act].append((clause, {"origin": origin, "path": path,
                                                     "text_prefix_sha256": fingerprint, "prefix_length": len(text)}))
        return catalogue, summary, source_counts, shards


def normal_form(clause: Clause, made: date | None, as_of: date) -> dict:
    return {"formula": {"kind": clause.kind, "day": clause.day, "offset": clause.offset},
            "made": made.isoformat() if made else "", "cessation": clause.end_day,
            "reading": interpret(clause, made, as_of)}


def ledger(catalogue: dict, text_counts: dict, records: dict, anchors: dict, as_of: date) -> tuple[list[dict], list[dict]]:
    all_checks = {}
    items = []
    for act in sorted(set(catalogue) | set(text_counts) | set(records) | set(anchors)):
        title, edition = catalogue.get(act, (None, None))
        source_dates = anchors.get(act, [])
        made, making_basis = verified_making_day(source_dates, as_of)
        cited_in = defaultdict(list)
        for clause, capture in records.get(act, []):
            cited_in[clause].append(capture)
        days, original, issues, origins = set(), set(), set(), set()
        phrases = []
        for clause in sorted(cited_in, key=lambda row: (row.kind, row.day, row.offset, row.wording)):
            captures = sorted(cited_in[clause], key=lambda source: (source["origin"], source["path"],
                              source.get("url", ""), source.get("text_prefix_sha256", source.get("text_sha256", ""))))
            check = normal_form(clause, made, as_of)
            identity = json.dumps(check, sort_keys=True)
            if identity not in all_checks:
                all_checks[identity] = {"index": len(all_checks), **check, "uses": 0}
            hit = all_checks[identity]
            hit["uses"] += 1
            result = check["reading"]
            current_origins = {c["origin"] for c in captures}
            if date_value := result["day"]:
                days.add(date_value)
                origins.update(current_origins)
                if "official_made" in current_origins:
                    original.add(date_value)
            else:
                issues.add(result["kind"])
            if clause.written_end_day and not clause.end_day:
                issues.add("invalid_cessation_day")
            if clause.attribution_issue:
                issues.add(clause.attribution_issue)
            if result["precedes_making_day"]:
                issues.add("stated_day_before_making_day")
            if result["cessation_precedes_start_day"]:
                issues.add("cessation_day_before_start_day")
            phrases.append({**asdict(clause), "lean_check": hit["index"], "sources": captures})
        if len(days) > 1:
            state = "different_calendar_days"
        elif days and issues:
            state = "calendar_day_with_other_evidence_to_review"
        elif days:
            state = "one_calendar_day"
        elif phrases:
            state = "wording_without_resolved_calendar_day"
        elif text_counts.get(act) or source_dates:
            state = "no_supported_self_commencement_statement"
        else:
            state = "no_acquired_text"
        made_days = {d for a in source_dates if a["edition"] == "made" for d in a["printed_commencement_days"]}
        items.append({"act": act, "title": title, "catalogue_present": act in catalogue, "bulk_editions": edition,
                      "bulk_text_records": text_counts.get(act, 0), "state": state, "days": sorted(days),
                      "days_from_official_made_wording": sorted(original), "official_sources": source_dates,
                      "origins_with_days": sorted(origins), "printed_start_days_in_made_captures": sorted(made_days),
                      "making_day": made.isoformat() if made else "", "making_date_basis": making_basis,
                      "issues": sorted(issues), "clauses": phrases})
    return items, list(all_checks.values())


def optional_term(value: str) -> str:
    if not value:
        return "none"
    if not proper_date(value):
        raise ValueError(f"Noncanonical date {value!r} in a proof input")
    return f"some {day_term(value)}"


def expression_term(formula: dict) -> str:
    kind, day, count = formula["kind"], formula["day"], formula["offset"]
    if kind in {"namedDay", "laterOf"} and not proper_date(day):
        raise ValueError(f"Noncanonical expression date {day!r}")
    if type(count) is not int or count < 0 or count > 999:
        raise ValueError("Invalid count of days")
    if kind in {"makingDay", "invalidDay", "unresolved"} and not day and not count:
        return f".{kind}"
    if kind in {"daysAfterMaking", "endOfDaysBeginningWithMaking"} and count > 0 and not day:
        return f".{kind} {count}"
    if kind == "namedDay" and not count:
        return f".namedDay {day_term(day)}"
    if kind == "laterOf" and count > 0:
        return f".laterOf {day_term(day)} {count}"
    raise ValueError(f"Unrecognized date expression {formula}")


def row_term(item: dict) -> str:
    reading = item["reading"]
    result, day, position = reading["kind"], reading["day"], reading["position"]
    fields = ("precedes_making_day", "cessation_day_on_or_before_audit_day", "cessation_precedes_start_day")
    if position not in POSITION or any(type(reading[k]) is not bool for k in fields):
        raise ValueError("Unrecognized date reading")
    if result == "calendarDay" and proper_date(day) and position is not None:
        result = f".calendarDay {day_term(day)}"
    elif result in {"unresolvedWording", "requiresMakingDay", "invalidCalendarDay"} and not day and position is None:
        result = f".{result}"
    else:
        raise ValueError("Unrecognized date result")
    fields_term = ", ".join(str(reading[k]).lower() for k in fields)
    position_term = "none" if position is None else f"some .{position}"
    return (f"  ({expression_term(item['formula'])}, {optional_term(item['made'])}, {optional_term(item['cessation'])}, "
            f"⟨{result}, {position_term}, {fields_term}⟩)")


def prove(checks: list[dict], as_of: date, work: Path, jobs: int) -> list[dict]:
    if not checks:
        raise ValueError("No date readings to check")
    work.mkdir(parents=True, exist_ok=True)
    files = []
    for index, batch in enumerate(batched(checks, 256)):
        path = work / f"Dates{index:04}.lean"
        values = ",\n".join(row_term(x) for x in batch)
        path.write_text(f"""import UKLaw.Interpretation.InstrumentDates

open Std.Time UKLaw.Interpretation.InstrumentDates

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def asOf : PlainDate := {day_term(as_of.isoformat())}
private def checks : List (Expression × Option PlainDate × Option PlainDate × Reading) := [
{values}
]

theorem calendarReadingsAgree :
    checks.all (fun (expr, made, ended, expected) => decide (readDates expr made ended asOf = expected)) = true := by
  decide +kernel
""", encoding="utf-8")
        files.append((path, batch))

    def run_proof(task: tuple) -> dict:
        path, batch = task
        result = subprocess.run(["lake", "env", "lean", str(path)], text=True, capture_output=True)
        if result.returncode:
            raise RuntimeError(f"{path.name} failed:\n{result.stdout}\n{result.stderr}")
        return {"file": path.name, "sha256": digest(path), "checks": len(batch),
                "first_index": batch[0]["index"], "last_index": batch[-1]["index"],
                "clause_readings": sum(x["uses"] for x in batch)}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(run_proof, files))


def counts(items: list[dict]) -> dict:
    clauses = [c for row in items for c in row["clauses"]]
    return {"candidate_instruments": len(items), "bulk_text_records": sum(r["bulk_text_records"] for r in items),
            "instruments_with_any_day": sum(bool(r["days"]) for r in items),
            "instruments_with_official_made_day": sum(bool(r["days_from_official_made_wording"]) for r in items),
            "instruments_with_only_ocr_day_evidence": sum(bool(r["days"]) and
                                                        set(r["origins_with_days"]) <= OCR_SOURCES for r in items),
            "instruments_with_verified_making_day": sum(bool(r["making_day"]) for r in items),
            "clauses": len(clauses), "clauses_with_clock_time": sum(bool(c["time"]) for c in clauses),
            "clauses_with_cessation_day": sum(bool(c["end_day"]) for c in clauses),
            "states": dict(sorted(Counter(r["state"] for r in items).items())),
            "expression_types": dict(sorted(Counter(c["kind"] for c in clauses).items())),
            "issues": dict(sorted(Counter(issue for r in items for issue in r["issues"]).items()))}


def report(args: argparse.Namespace) -> dict:
    urls = candidate_sources(args.manifest, args.as_of)
    records, anchors = official_evidence(OfficialSources(args.official_cache, offline=True), urls, args.as_of)
    catalogue, profile, text_counts, shards = profile_bulk(args.run, records)
    items, checks = ledger(catalogue, text_counts, records, anchors, args.as_of)
    print(f"Read {sum(text_counts.values()):,} instrument text records and retained "
          f"{len(checks):,} distinct proof inputs.", flush=True)
    args.output.mkdir(parents=True, exist_ok=True)
    proofs = prove(checks, args.as_of, args.work / "lean", args.jobs)
    overall = counts(items)
    if sum(p["clause_readings"] for p in proofs) != overall["clauses"]:
        raise ValueError("Proof coverage differs from the clause inventory")
    outputs = {"instruments.jsonl.gz": items, "date-checks.jsonl.gz": checks}
    for name, rows in outputs.items():
        write_rows(args.output / name, rows)
    return {"as_of": args.as_of.isoformat(), "series_included": list(SERIES), "opening_text_profile": dict(profile),
            "all": overall, "by_series": {s: counts([r for r in items if r["act"].startswith(s + "/")])
                                          for s in SERIES},
            "official_captures_read": len(urls),
            "official_captures_recorded": sum(len(v) for v in anchors.values()),
            "lean_checks": len(checks), "kernel_proofs": proofs,
            "lean_toolchain": Path("lean-toolchain").read_text().strip(),
            "rule_sources_sha256": {str(p): digest(p) for p in KERNEL + PYTHON_RULES},
            "input_sha256": {str(p): digest(p) for p in (args.run / "corpus.duckdb", args.run / "stage-sources.json",
                                                         *args.manifest, *shards)},
            "results_sha256": {name: digest(args.output / name) for name in outputs},
            "current_force_established": False, "universal_corpus_coverage_established": False}


def replay(args: argparse.Namespace) -> dict:
    receipt = json.loads((args.output / "coverage.json").read_bytes())
    if Path("lean-toolchain").read_text().strip() != receipt["lean_toolchain"]:
        raise ValueError("Unexpected Lean toolchain")
    for path in KERNEL:
        if digest(path) != receipt["rule_sources_sha256"][str(path)]:
            raise ValueError(f"Unexpected Lean source {path}")
    for name, fingerprint in receipt["results_sha256"].items():
        if digest(args.output / name) != fingerprint:
            raise ValueError(f"Unexpected ledger {name}")
    with gzip.open(args.output / "date-checks.jsonl.gz", "rt", encoding="utf-8") as source:
        checks = [json.loads(line) for line in source]
    audit_day = date.fromisoformat(receipt["as_of"])
    uses = Counter()
    with gzip.open(args.output / "instruments.jsonl.gz", "rt", encoding="utf-8") as source:
        for line in source:
            item = json.loads(line)
            made = proper_date(item["making_day"])
            for entry in item["clauses"]:
                index = entry["lean_check"]
                if type(index) is not int or not 0 <= index < len(checks):
                    raise ValueError(f"Invalid proof link for {item['act']}")
                row = checks[index]
                clause = Clause(**{k: v for k, v in entry.items() if k not in {"lean_check", "sources"}})
                expected = normal_form(clause, made, audit_day)
                if row["index"] != index or any(row[k] != value for k, value in expected.items()):
                    raise ValueError(f"Proof input does not match the recorded clause for {item['act']}")
                uses[index] += 1
    if len(uses) != len(checks) or sum(uses.values()) != receipt["all"]["clauses"] or any(
        row["uses"] != uses[row["index"]] for row in checks
    ):
        raise ValueError("Proof usage does not match the instrument ledger")
    proofs = prove(checks, audit_day, args.work / "lean", args.jobs)
    if proofs != receipt["kernel_proofs"] or len(checks) != receipt["lean_checks"]:
        raise ValueError("Proof replay does not match the recorded audit")
    return receipt


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", type=Path, default=DEFAULT_RUN)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--work", type=Path, default=DEFAULT_RUN / "instrument-commencement")
    parser.add_argument("--official-cache", type=Path, default=CACHE / "official")
    parser.add_argument("--manifest", type=Path, action="append")
    parser.add_argument("--as-of", type=date.fromisoformat, default=date(2026, 12, 11))
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--replay", action="store_true", help="Rebuild the proof modules from the shipped ledger")
    args = parser.parse_args()
    args.manifest = args.manifest or [*DEFAULT_MANIFESTS, args.output / "made-sources.json"]
    if args.replay:
        receipt = replay(args)
    else:
        receipt = report(args)
        (args.output / "coverage.json").write_text(json.dumps(receipt, indent=2) + "\n")
    print(f"Verified {receipt['all']['clauses']:,} clause readings with {receipt['lean_checks']:,} "
          f"distinct inputs in {len(receipt['kernel_proofs'])} Lean batches.")


if __name__ == "__main__":
    main()
