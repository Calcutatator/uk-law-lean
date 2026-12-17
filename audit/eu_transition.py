"""Reconcile Cellar date roles with the Brexit transition and replay in Lean."""

import argparse
import gzip
import json
import re
import subprocess
import unicodedata
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from hashlib import sha256
from itertools import batched
from pathlib import Path
from urllib.parse import unquote

from .bulk import json_file
from .eu_cellar import CDM, ENDPOINT, WORK, lex_inventory, read_batches
from .financial_repeal_proofs import lean_date
from .primary_scope import DEFAULT_RUN, proper_date, write_rows
from .reul_audit import AS_OF, RESULT

OUTPUT = RESULT / "eu-transition-timing"
TRANSITION_DAY = date(2020, 12, 31)
END_OF_VALIDITY = "resource_legal_date_end-of-validity"
ENTRY_INTO_FORCE = "resource_legal_date_entry-into-force"
NOTIFICATION = "resource_legal_date_notification"
OPEN_END = "9999-12-31"
CODE = re.compile(r"\{([^|{}]+)\|[^{}]+\}")
VALIDITY_PART = {"FIN/VAL/PART", "IF PART", "PART", "PARTIAL"}
TITLE_ANNOTATIONS = re.compile(r"\(text with eea relevance\)|\((?:revoked|repealed|expired).*?\)", re.IGNORECASE)
ROLES = {"EV": "entry", "MA": "application", "APPLICATION": "application", "MA/PART": "partial_application",
         "PE": "taking_effect"}


def title_key(text):
    cleaned = unicodedata.normalize("NFKC", text or "").casefold()
    return "".join(char for char in TITLE_ANNOTATIONS.sub("", cleaned) if char.isalnum())


def identity_match(row, document_days, office_titles, works):
    if not works:
        return "missingCellarWork"
    if len(works) != 1:
        return "ambiguousCellarWork"
    if row["lex_document_day"] and document_days == [row["lex_document_day"]]:
        return "numberAndDocumentDate"
    if row["lex_title"] and any(title_key(row["lex_title"]) == title_key(title) for title in office_titles):
        return "numberAndTitle"
    return "unconfirmedIdentity"


def recorded_role(source):
    kinds = CODE.findall(source["kind"])
    coded = [unquote(kind).upper() for kind in kinds] if kinds else [source["kind"].upper().strip()]
    if source["property"] == NOTIFICATION:
        return "taking_effect"
    if len(coded) != 1:
        return "other"
    role = ROLES.get(coded[0], "other")
    if role == "application" and "MA/PART" in CODE.findall(source["comment"]):
        return "partial_application"
    return role


def known_date(value):
    candidate = proper_date(value)
    return candidate is not None and 1950 <= candidate.year < 2300


def timing_from_records(dates):
    by_role = defaultdict(set)
    other_timing = False
    for event in dates:
        if event["property"] == END_OF_VALIDITY:
            is_part = bool(VALIDITY_PART.intersection(CODE.findall(event["comment"])))
            if is_part:
                # A partial removal before the cutoff needs its own provision scope.
                other_timing |= not known_date(event["day"]) or event["day"] < TRANSITION_DAY.isoformat()
            else:
                by_role["last_validity"].add(event["day"])
        else:
            role = recorded_role(event)
            if role == "other" or not known_date(event["day"]):
                other_timing = True
            else:
                by_role[role].add(event["day"])
    [main_end] = list(by_role["last_validity"]) if len(by_role["last_validity"]) == 1 else [""]
    if main_end == OPEN_END:
        last_validity = {"kind": "noFiniteDate"}
    elif known_date(main_end):
        last_validity = {"kind": "oneLastDay", "day": main_end}
    else:
        last_validity = {"kind": "scopeOrDateUnclear"}
    return {**{field: sorted(by_role[field]) for field in ROLES.values()}, "last_validity": last_validity,
            "other_timing": other_timing}


def classify(linked, timing):
    last = timing["last_validity"]
    cutoff = TRANSITION_DAY.isoformat()
    entry, applications, partial = timing["entry"], timing["application"], timing["partial_application"]
    if not linked:
        return "identityNeedsReview"
    if last["kind"] == "oneLastDay" and last["day"] < cutoff:
        return "recordedLastDayBeforeTransition"
    if timing["other_timing"] or len(entry) > 1:
        return "timingOrScopeNeedsReview"
    if not entry:
        return "recordedTakingEffectOnly" if timing["taking_effect"] else "timingOrScopeNeedsReview"
    if entry[0] > cutoff:
        return "recordedEntryAfterTransition"
    if any(day > cutoff for day in applications):
        if any(day <= cutoff for day in applications):
            return "recordedApplicationPhasesAcrossTransition"
        if any(day <= cutoff for day in partial):
            return "recordedEarlierPartBeforeLaterApplication"
        return "recordedApplicationAfterTransition"
    if any(day > cutoff for day in partial):
        return "recordedApplicationPhasesAcrossTransition"
    return "recordedTimingSpansTransition" if last["kind"] != "scopeOrDateUnclear" else "timingOrScopeNeedsReview"


def cellared(row, source_rows, source):
    properties = defaultdict(set)
    date_notes = []
    for r in source_rows:
        prop = r["p"].removeprefix(CDM)
        properties[prop].add(r["o"])
        if prop in {ENTRY_INTO_FORCE, END_OF_VALIDITY, NOTIFICATION}:
            date_notes.append({"property": prop, "day": r["o"], "kind": r["kind"], "comment": r["comment"]})
    documents = sorted(properties["work_date_document"])
    titles = sorted(properties["expression_title"])
    works = sorted({r["work"] for r in source_rows})
    identity = identity_match(row, documents, titles, works)
    linked = identity in {"numberAndDocumentDate", "numberAndTitle"}
    timing = timing_from_records(date_notes)
    return {**row, "identity": identity, "linked_identity": linked, "works": works, "office_document_days": documents,
            "office_english_titles": titles, "office_resource_types": sorted(properties["work_has_resource-type"]),
            "office_eli": sorted(properties["resource_legal_eli"]), "recorded_current_eu_status": sorted(properties["resource_legal_in-force"]),
            "date_notes": date_notes, "timing_input": timing, "reading": classify(linked, timing),
            "query_sha256": source["query_sha256"]}


def reconcile(inventory, work):
    by_celex = {row["celex"]: row for row in inventory}
    if len(by_celex) != len(inventory):
        raise ValueError("Multiple Lex identifiers resolve to the same CELEX candidate")
    captured, results = [], []
    for source, rows in read_batches(work / "batches.json", work):
        by_id = defaultdict(list)
        for line in rows:
            by_id[line["id"]].append(line)
        for identifier in source["identifiers"]:
            if identifier not in by_celex:
                raise ValueError(f"{identifier} is outside the Lex inventory")
            results.append(cellared(by_celex.pop(identifier), by_id[identifier], source))
        captured.append({"query_sha256": source["query_sha256"], "sha256": source["sha256"],
                         "captured_at": source["captured_at"], "ids": len(source["identifiers"]), "rows": len(rows),
                         "first": source["identifiers"][0], "last": source["identifiers"][-1]})
    if by_celex:
        raise ValueError(f"{len(by_celex)} Lex identifiers were absent from the capture manifest")
    return results, captured


def date_list(dates):
    return "[" + ", ".join(lean_date(day) for day in dates) + "]"


def proposition(row):
    data = row["timing_input"]
    end = data["last_validity"]
    switches = [str(flag).lower() for flag in (row["linked_identity"], data["other_timing"])]
    last = f".{end['kind']}" + (f" {lean_date(end['day'])}" if end.get("day") else "")
    timings = ", ".join(date_list(data[key]) for key in ("entry", "application", "partial_application", "taking_effect"))
    return f"classifyOfficeRecord {switches[0]} ⟨{timings}, {last}, {switches[1]}⟩ = .{row['reading']}"


def prove(rows, work, jobs):
    work.mkdir(parents=True, exist_ok=True)
    propositions = Counter(map(proposition, rows))
    tasks = []
    for i, batch in enumerate(batched(propositions, 128), 1):
        path = work / f"EUOfficeTiming{i:03d}.lean"
        path.write_text("import UKLaw.Legislation.EUTransitionTiming\n"
                        "open UKLaw.EUTransitionTiming\n\n"
                        + "\n".join(f"example : {prop} := by decide +kernel" for prop in batch) + "\n",
                        encoding="utf-8")
        tasks.append((path, len(batch), sum(propositions[prop] for prop in batch)))

    def replay(task):
        path, count, uses = task
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "checks": count, "readings": uses, "sha256": sha256(path.read_bytes()).hexdigest()}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(replay, tasks))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--db", type=Path, default=DEFAULT_RUN / "corpus.duckdb")
    parser.add_argument("--out", type=Path, default=OUTPUT)
    parser.add_argument("--cellar", type=Path, default=WORK)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--replay", action="store_true")
    args = parser.parse_args()
    ledger = args.out / "office-timing.jsonl.gz"
    if args.replay:
        coverage = json.loads((args.out / "coverage.json").read_text())
        if coverage["ledger_sha256"] != sha256(ledger.read_bytes()).hexdigest():
            raise ValueError("Office timing ledger hash differs")
        with gzip.open(ledger, "rt", encoding="utf-8") as source:
            rows = list(map(json.loads, source))
        proofs = prove(rows, args.cellar / "proofs", args.jobs)
        if proofs != coverage["proofs"]:
            raise ValueError("Replayed timing proof hashes differ")
        print(f"Replayed {sum(p['checks'] for p in proofs):,} distinct timing checks for {len(rows):,} records")
        return
    rows, captured = reconcile(lex_inventory(args.db), args.cellar)
    proofs = prove(rows, args.cellar / "proofs", args.jobs)
    args.out.mkdir(parents=True, exist_ok=True)
    write_rows(ledger, rows)
    json_file(args.out / "requests.json", {"endpoint": ENDPOINT, "requests": captured})
    by_series = defaultdict(Counter)
    for row in rows:
        by_series[row["item"].split("/")[0]][row["reading"]] += 1
    coverage = {
        "audit_day": AS_OF.isoformat(), "transition_day": TRANSITION_DAY.isoformat(),
        "lex_records": len(rows), "office_works_located": sum(bool(r["works"]) for r in rows),
        "confirmed_number_and_identity": sum(r["linked_identity"] for r in rows),
        "number_and_title_with_document_date_disagreement": sum(
            r["identity"] == "numberAndTitle" and r["lex_document_day"] and bool(r["office_document_days"])
            for r in rows if r["lex_document_day"]),
        "identity": dict(Counter(r["identity"] for r in rows)),
        "readings": dict(Counter(r["reading"] for r in rows)), "by_series": {k: dict(v) for k, v in by_series.items()},
        "office_rows": sum(r["rows"] for r in captured),
        "ledger_sha256": sha256(ledger.read_bytes()).hexdigest(), "proofs": proofs,
    }
    json_file(args.out / "coverage.json", coverage)
    print(f"{len(rows):,} timing readings, {sum(p['checks'] for p in proofs):,} distinct Lean proofs")
    print(coverage["readings"])


if __name__ == "__main__":
    main()
