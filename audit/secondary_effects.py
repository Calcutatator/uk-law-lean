"""Reconcile the incoming effects and original dates of a secondary cohort."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from itertools import batched
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

from .bulk_inputs import digest
from .clml_bulk import WHOLE_SCOPES, document_record, view
from .collect_effects import collect_feed
from .instrument_date_audit import counts as date_counts
from .instrument_date_audit import ledger, official_evidence, prove
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import RESULTS, write_rows
from .provision_assessment import raw_effects
from .provision_changes import REMOVALS, canonical_json, classify_record, exact_record_path
from .provision_commencement import day_term, effect_record, stage_term
from .recovered_appointments import require
from .sources import CACHE, META, TNA, OfficialSources

BASE = RESULTS / "published-inventory/secondary-archive"
CATALOGUE = BASE / "2024-2025/registrations.jsonl.gz"
RECOVERED = BASE / "2024-2025-recovered/texts.json"
BULK_TIMING = RESULTS / "instrument-commencement/instruments.jsonl.gz"
REVIEWED_PILOTS = RESULTS / "children-missing-education/sources.json"
OUTPUT = BASE / "2024-2025-effects"
CURRENT_CATALOGUE = BASE.parent / "registrations.jsonl"
CURRENT_RECOVERY = BASE.parent / "recovered-text/sources.json"
CURRENT_ORIGINALS = BULK_TIMING.with_name("made-sources.json")
MODEL = Path("UKLaw/Interpretation/InstrumentEffects.lean")

REMOVAL_OUTCOMES = {
    "datedWholeChange": "wholeRemovalRecordedByDay",
    "futureChange": "futureOrProspectiveRecord",
    "prospectiveChange": "futureOrProspectiveRecord",
}
ENDING_TYPES = REMOVALS | {"expired", "cease to have effect", "ceases to have effect", "ceased to have effect"}
CAPTURE_FIELDS = ("feed", "page", "page_sha256", "page_row", "entry")


def json_gzip(path):
    with gzip.open(path, "rt", encoding="utf-8") as file:
        yield from map(json.loads, file)


def path_for(series, years):
    period = str(years[0]) if len(years) == 1 else f"{years[0]}-{years[-1]}"
    return f"/changes/affected/{series}/{period}/data.feed"


def cohort_registrations(cohort):
    if cohort == "2026":
        with CURRENT_CATALOGUE.open(encoding="utf-8") as file:
            entries = [row for row in map(json.loads, file) if row["group"] == "secondary-2026"]
    else:
        entries = list(json_gzip(CATALOGUE))
    catalogue = {row["act"]: row for row in entries}
    require(catalogue and len(catalogue) == len(entries), "The catalogue is empty or lists duplicate instrument identifiers")
    return catalogue


def load_capture(path, catalogue):
    manifest = json.loads(path.read_bytes())
    years = sorted({row["year"] for row in catalogue.values()})
    expected = {path_for(row["series"], years) for row in catalogue.values()}
    supplied = {row["path"] for row in manifest["feeds"]}
    require(manifest["years"] == years and supplied <= expected and len(supplied) == len(manifest["feeds"]),
            "Changes feeds differ from the catalogue cohort")
    return manifest["feeds"]


def download(path, catalogue):
    years = sorted({row["year"] for row in catalogue.values()})
    feeds = load_capture(path, catalogue) if path.exists() else []
    records = {row["path"]: row for row in feeds}
    sources = OfficialSources(CACHE / "official", timeout=28)
    path.parent.mkdir(parents=True, exist_ok=True)
    for series in sorted({row["series"] for row in catalogue.values()}):
        feed_path = path_for(series, years)
        if records.get(feed_path, {}).get("complete"):
            continue
        result = collect_feed(sources, feed_path, 500, atom_and_effect_identity=True)
        if not result["complete"] and result["error"].startswith(("TimeoutError:", "ConnectionResetError:",
                                                                   "HTTPError: HTTP Error 5")):
            smaller = collect_feed(sources, feed_path, 100, atom_and_effect_identity=True)
            if smaller["complete"] or smaller["unique_entries"] > result["unique_entries"]:
                result = smaller
        records[feed_path] = result
        manifest_write(path, {"years": years, "feeds": list(records.values())})
        print(series, result["unique_entries"], "/", result["total_reported"], result["error"], flush=True)
        if result["access_blocked"]:
            break


def removal_reading(row, node, qualified):
    if qualified:
        return "unresolved", "qualified_effect_type", "targetNeedsReview"
    path, evidence = exact_record_path(row["affected_act"], row["affected_label"], row["affected_refs"],
                                       node.find(META + "AffectedProvisions"))
    if path == row["affected_act"]:
        recorded = classify_record("removal", "exact", row["stages"])
        return "wholeInstrument", evidence, REMOVAL_OUTCOMES.get(recorded, "wholeRecordNeedsReview")
    if path:
        return "individualProvision", evidence, "provisionRemoval"
    return "unresolved", evidence, "targetNeedsReview"


def incoming(sources, feed, catalogue, years):
    page_size = int(parse_qs(urlsplit(feed["pages"][0]["url"]).query)["results-count"][0])
    require(collect_feed(sources, feed["path"], page_size, atom_and_effect_identity=True) == feed,
            f"The pinned pages differ for {feed['path']}")
    changes = []
    series = feed["path"].split("/")[3]
    # The publisher's UKSI filter includes the separately listed Welsh instruments.
    applicable_series = {"uksi", "wsi"} if series == "uksi" else {series}
    pages = {p["url"]: p["sha256"] for p in feed["pages"]}
    for url, offset, entry, effect in raw_effects(sources, feed):
        row = effect_record(effect, AS_OF)
        owner = row["affected_act"]
        parts = owner.split("/")
        require(len(parts) == 3 and parts[0] in applicable_series and parts[1] in years and parts[2].isdigit(),
                f"Foreign target {owner!r} in {url}")
        row.update(registered=owner in catalogue, feed=feed["path"], page=url, page_sha256=pages[url],
                   page_row=offset, entry=entry)
        kind, qualification, _ = row["type"].strip().casefold().partition(" (")
        if kind in ENDING_TYPES or kind == "revoked in part":
            target, evidence, reading = removal_reading(row, effect, bool(qualification) or kind.endswith(" in part"))
            row["removal"] = {"target": target, "identity_evidence": evidence, "reading": reading}
        changes.append(row)
    return changes


def deduplicate_effects(occurrences):
    unique = {}
    variants = defaultdict(set)
    for row in occurrences:
        identity = (urlsplit(row["entry"]).path, urlsplit(row["attributes"]["URI"]).path)
        body = canonical_json({key: value for key, value in row.items() if key not in CAPTURE_FIELDS})
        key = (*identity, body)
        variants[identity].add(body)
        if key in unique:
            unique[key].setdefault("also_captured", []).append({k: row[k] for k in CAPTURE_FIELDS})
        else:
            unique[key] = dict(row)
    conflicts = sum(len(parts) > 1 for parts in variants.values())
    return list(unique.values()), conflicts


def original_dates(sources, catalogue, recovered, reviewed):
    urls = {}
    for row in catalogue.values():
        for original in row["official_text"]:
            uri = original["self_uri"].replace("http://", "https://", 1)
            base, edition, extent = view(uri)
            if edition == "made" and not extent and base == row["act"]:
                urls[uri] = original["sha256"]
    for item in recovered:
        require(item["act"] in catalogue, f"Unexpected recovered item {item['act']}")
        for asset in item["assets"]:
            if asset["kind"] == "official_original_xml":
                uri = asset["url"]
                require(uri == f"{TNA}/{item['act']}/made/data.xml" and
                        urls.get(uri, asset["sha256"]) == asset["sha256"], f"Invalid original receipt {uri}")
                urls[uri] = asset["sha256"]
    for row in reviewed:
        uri, expected = row["url"], row["sha256"]
        base, edition, extent = view(uri)
        capture = sources.document(base, "made")
        require(base in catalogue and edition == "made" and not extent and capture.url == uri
                and capture.digest == expected and urls.get(uri, expected) == expected
                and document_record(capture.root, AS_OF)["scope"] in WHOLE_SCOPES,
                f"The additional reviewed original differs at {uri}")
        urls[uri] = expected
    records, anchors = official_evidence(sources, urls, AS_OF)
    require(set(anchors) <= catalogue.keys(), "Original captures differ from the cohort")
    titles = {act: (catalogue[act]["title"], "made") for act in anchors}
    readings, proofs = ledger(titles, {}, records, anchors, AS_OF)
    return {row["act"]: row for row in readings}, proofs


def reviewed_originals(sources, catalogue, manifest_path):
    manifest = json.loads(manifest_path.read_bytes())["legislation_gov_uk"]
    reviewed = []
    for uri, sha256 in manifest.items():
        item, edition, extent = view(uri)
        if item in catalogue and edition == "made" and not extent:
            capture = sources.document(item, "made")
            require(capture.digest == sha256, f"The original timing capture differs at {uri}")
            if document_record(capture.root, AS_OF)["scope"] in WHOLE_SCOPES:
                reviewed.append({"url": uri, "sha256": sha256})
    return reviewed


def original_inputs(sources, catalogue, cohort, additional_originals=None):
    if cohort == "2026":
        recovered = [item for item in json.loads(CURRENT_RECOVERY.read_bytes())["items"] if item["act"] in catalogue]
        reviewed = reviewed_originals(sources, catalogue, CURRENT_ORIGINALS)
        inputs = {"registrations": CURRENT_CATALOGUE, "recovered_originals": CURRENT_RECOVERY,
                  "reviewed_originals": CURRENT_ORIGINALS}
    else:
        recovered = json.loads(RECOVERED.read_bytes())
        pilots = json.loads(REVIEWED_PILOTS.read_bytes())
        reviewed = [pilots[key]["original"] for key in ("database_pilot", "school_disclosure")]
        inputs = {"registrations": CATALOGUE, "recovered_originals": RECOVERED, "reviewed_welsh_pilots": REVIEWED_PILOTS}
    if additional_originals is not None:
        reviewed.extend(reviewed_originals(sources, catalogue, additional_originals))
        inputs["additional_originals"] = additional_originals
    return recovered, reviewed, inputs


def assemble(catalogue, effects, official, bulk, searched):
    grouped = defaultdict(list)
    for effect in effects:
        grouped[effect["affected_act"]].append(effect)
    rows = []
    for act, item in sorted(catalogue.items()):
        changes = grouped[act]
        original = official.get(act)
        candidate = bulk.get(act)
        first = original["days"][0] if original and original["state"] == "one_calendar_day" else ""
        cessation = (sorted({clause["end_day"] for clause in original["clauses"] if clause["end_day"]})
                     if original else [])
        end = cessation[0] if len(cessation) == 1 else ""
        removals = [e["removal"]["reading"] for e in changes if "removal" in e]
        complete = item["series"] in searched
        rows.append({
            "act": act, "title": item["title"], "series": item["series"], "year": item["year"],
            "catalogue_source": item["source_url"], "complete_published_effects_feed": complete,
            "incoming_count": len(changes),
            "incoming_types": dict(sorted(Counter(e["type"] for e in changes).items())),
            "removals": removals, "original_start_day": first,
            "original_cessation_days": cessation,
            "original_reading": original["state"] if original else "whole_original_xml_not_checked",
            "bulk_candidate": {"state": candidate["state"], "days": candidate["days"],
                               "cessation_days": sorted({c["end_day"] for c in candidate["clauses"] if c["end_day"]})}
                              if candidate else None,
            "readings": {
                "no_incoming_record": bool(complete and not changes),
                "whole_removal_record_needs_review": bool({"wholeRecordNeedsReview", "targetNeedsReview"} & set(removals)),
                "whole_removal_recorded": "wholeRemovalRecordedByDay" in removals,
                "original_start_already_named": bool(first and first <= str(AS_OF)),
                # The date alone leaves the boundary day open.
                "original_cessation_passed": ("established" if end < str(AS_OF) else "ruledOut")
                                             if end and end != str(AS_OF) else "unverified",
            },
        })
    return rows


def lean_bool(value):
    return str(value).lower()


def item_term(row):
    searched = lean_bool(row["complete_published_effects_feed"])
    start = "(some " + day_term(row["original_start_day"]) + ")" if row["original_start_day"] else "none"
    ends = row["original_cessation_days"]
    end = f"(some (.onDay {day_term(ends[0])}))" if len(ends) == 1 else "none"
    removals = "[" + ", ".join("." + name for name in row["removals"]) + "]"
    return f"⟨{searched}, {row['incoming_count']}, {removals}, {start}, {end}⟩"


def reading_term(row):
    value = row["readings"]
    flags = ("no_incoming_record", "whole_removal_record_needs_review", "whole_removal_recorded",
             "original_start_already_named")
    fields = [lean_bool(value[key]) for key in flags] + ["." + value["original_cessation_passed"]]
    return "⟨" + ", ".join(fields) + "⟩"


def removal_term(row):
    stages = ", ".join(map(stage_term, row["stages"]))
    return f"readRemoval auditDay .{row['removal']['target']} [{stages}]"


def compile_proofs(rows, removals, output):
    output.mkdir(parents=True, exist_ok=True)
    header = f"""import UKLaw.Interpretation.InstrumentEffects

open Std.Time UKLaw.Interpretation.InstrumentEffects
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def auditDay : PlainDate := {day_term(str(AS_OF))}

"""
    files = []
    for index, batch in enumerate(batched(rows, 96), 1):
        terms = ",\n  ".join(map(item_term, batch))
        readings = ",\n  ".join(map(reading_term, batch))
        path = output / f"Items{index:04}.lean"
        count = sum(row["incoming_count"] for row in batch)
        path.write_text(header + f"""private def items : List ItemEvidence := [
  {terms}
]

example : items.map (readItem auditDay) = [
  {readings}
] := by decide +kernel

example : (items.map ItemEvidence.incomingCount).sum = {count} := by decide +kernel
""", encoding="utf-8")
        files.append(path)
    for index, batch in enumerate(batched(removals, 128), 1):
        inputs = ",\n  ".join(map(removal_term, batch))
        expected = ", ".join("." + row["removal"]["reading"] for row in batch)
        path = output / f"Removals{index:04}.lean"
        path.write_text(header + f"""example : ([
  {inputs}
] : List RecordedRemoval) = [{expected}] := by decide +kernel
""", encoding="utf-8")
        files.append(path)
    subprocess.run(["lake", "build", "UKLaw.Interpretation.InstrumentEffects",
                    "UKLaw.Interpretation.InstrumentDates"], check=True)

    def check(file):
        subprocess.run(["lake", "env", "lean", str(file)], check=True)
        return file.name, digest(file)

    with ThreadPoolExecutor(max_workers=3) as pool:
        return dict(pool.map(check, files))


def verify(capture, output, catalogue, allow_incomplete, cohort="2024-2025", additional_originals=None):
    feeds = load_capture(capture, catalogue)
    complete = [feed for feed in feeds if feed["complete"]]
    searched = {feed["path"].split("/")[3] for feed in complete}
    all_series = {row["series"] for row in catalogue.values()}
    require(searched and (allow_incomplete or searched == all_series), "An incoming effects feed is incomplete")
    sources = OfficialSources(CACHE / "official", offline=True)
    years = {str(row["year"]) for row in catalogue.values()}
    occurrences = [effect for feed in sorted(complete, key=lambda row: row["path"])
                   for effect in incoming(sources, feed, catalogue, years)]
    effects, conflicts = deduplicate_effects(occurrences)
    bulk = {row["act"]: row for row in json_gzip(BULK_TIMING) if row["act"] in catalogue}
    recovered, reviewed, inputs = original_inputs(sources, catalogue, cohort, additional_originals)
    official, date_proofs = original_dates(sources, catalogue, recovered, reviewed)
    rows = assemble(catalogue, effects, official, bulk, searched)
    removals = [row for row in effects if "removal" in row]
    unlisted = sorted({row["affected_act"] for row in effects if not row["registered"]})
    require(sum(row["incoming_count"] for row in rows) + sum(not row["registered"] for row in effects) == len(effects),
            "Effects were lost in the instrument join")
    receipt = {
        "audit_day": str(AS_OF), "registrations": len(rows),
        "effect_rows": len(effects), "effect_pages": sum(len(feed["pages"]) for feed in complete),
        "effect_occurrences_in_feeds": len(occurrences),
        "overlapping_effect_occurrences": len(occurrences) - len(effects),
        "effect_identities_with_different_captures": conflicts,
        "completed_series": sorted(searched), "series_without_completed_feed": sorted(all_series - searched),
        "registrations_with_completed_search": sum(row["complete_published_effects_feed"] for row in rows),
        "registrations_with_no_incoming_record": sum(row["readings"]["no_incoming_record"] for row in rows),
        "unlisted_effect_targets": unlisted,
        "with_effects": sum(bool(row["incoming_count"]) for row in rows),
        "incoming_types": dict(sorted(Counter(row["type"] for row in effects).items())),
        "removal_readings": dict(Counter(row["removal"]["reading"] for row in removals)),
        "items_with_whole_removal_recorded": sum(row["readings"]["whole_removal_recorded"] for row in rows),
        "original_dates": date_counts(list(official.values())),
        "original_xml_instruments": len(official),
        "whole_original_cessation_days": sum(bool(row["original_cessation_days"]) for row in rows),
        "bulk_start_evidence": dict(Counter(row["state"] for row in bulk.values())),
        "source_sha256": {name: digest(path) for name, path in
                          {"official_effects_capture": capture, "bulk_date_readings": BULK_TIMING, **inputs}.items()},
        "model_sha256": digest(MODEL),
    }
    output.mkdir(parents=True, exist_ok=True)
    receipt["proofs"] = compile_proofs(rows, removals, output / "proofs")
    receipt["original_date_proofs"] = prove(date_proofs, AS_OF, output / "date-proofs", jobs=3)
    write_rows(output / "incoming-effects.jsonl.gz", effects)
    write_rows(output / "instruments.jsonl.gz", rows)
    write_rows(output / "original-date-readings.jsonl.gz", list(official.values()))
    write_rows(output / "original-date-proof-inputs.jsonl.gz", date_proofs)
    receipt["ledger_sha256"] = {path.name: digest(path) for path in sorted(output.glob("*.jsonl.gz"))}
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cohort", choices=("2024-2025", "2026"), default="2024-2025")
    parser.add_argument("--capture", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--additional-originals", type=Path, help="check other pinned original XML captures")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true", help="capture the official cohort changes feeds")
    parser.add_argument("--allow-incomplete", action="store_true", help="check completed series in a live capture")
    args = parser.parse_args()
    default_output = BASE / f"{args.cohort}-effects"
    capture = args.capture or default_output / "incoming.json"
    output = args.output or default_output
    catalogue = cohort_registrations(args.cohort)
    if args.download:
        download(capture, catalogue)
    receipt = verify(capture, output, catalogue, args.allow_incomplete, args.cohort, args.additional_originals)
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The evidence replay differs")
    manifest_write(output / "coverage.json", receipt)
    print(f"Checked {receipt['effect_rows']:,} official effects and {receipt['registrations']:,} instrument rows.", flush=True)


if __name__ == "__main__":
    main()
