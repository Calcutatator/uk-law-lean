"""Reconcile recorded removals, substitutions and publication editions."""

import argparse
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from hashlib import sha256
from itertools import batched
from pathlib import Path
from urllib.parse import urlsplit

import duckdb

from .bulk_inputs import digest
from .clml import plain, read_document
from .clml_bulk import document_record, item_id, view
from .collect_effects import effects_in_entry, next_page
from .primary_scope import DEFAULT_RUN, RESULTS, write_rows
from .provision_commencement import atomic_label_path, day_term, edge_key, effect_record, path_grade, record_key, stage_term
from .sources import ATOM, CACHE, META, OPEN_SEARCH, TNA, OfficialSources

RESULT = RESULTS / "provision-changes"
RUN = CACHE / "provision-changes-2026-12-11"
REMOVALS = {"omitted", "repealed", "revoked"}
WHOLE_OPERATIONS = REMOVALS | {"substituted"}
WORDING_OPERATIONS = {
    "word omitted", "words omitted", "word repealed", "words repealed", "word revoked", "words revoked",
    "word substituted", "words substituted", "substituted for words",
}
WHOLE_LABELS = {"act", "order", "regulations", "rules", "scheme", "measure", "instrument"}
SCOPED_STAGES = {"recordedPartByDay", "recordedRemainderByDay", "datedQualifiedStage", "datedUnspecifiedScope"}
CHANGE_RESULTS = {
    "wordingChange", "unresolvedTarget", "conflictingDates", "datedWholeChange", "datedQualifiedChange",
    "futureChange", "prospectiveChange", "noDatedChange",
}
TEXT_STATES = {"visible", "omitted", "prospective", "inactive", "ambiguous", "absentInWholeItem", "notCaptured"}
COMPARISONS = {"sameText", "textChanged", "omissionShown", "absentFromLaterItem", "incomparable"}
FINANCE_ITEM = "ukpga/2023/30/part/3"
FINANCE_ACT = "ukpga/2025/8"
FEED_MANIFESTS = [
    RESULTS / "provision-commencement/effects-sources.json",
    RESULTS / "electoral-commencement/source-receipts.json",
    RESULT / "effects-sources.json",
]


def canonical_json(value) -> str:
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def change_kind(label: str) -> str | None:
    label = plain(label).casefold()
    if label in REMOVALS:
        return "removal"
    if label == "substituted":
        return "replacement"
    if label in WORDING_OPERATIONS:
        return "wording"
    return None


def classify_record(kind: str, target: str, stages: list[dict]) -> str:
    if kind == "wording":
        return "wordingChange"
    if target == "unresolved":
        return "unresolvedTarget"
    readings = {stage["result"] for stage in stages}
    whole_days = {stage["day"] for stage in stages
                  if (stage["day"] and stage["qualification"] == "whole" and not stage["additional_scope"]
                      and not stage["prospective"] and not stage["invalid_date"])}
    if len(whole_days) > 1 or "conflictingDate" in readings:
        return "conflictingDates"
    if "recordedWholeByDay" in readings:
        return "datedWholeChange"
    if SCOPED_STAGES & readings:
        return "datedQualifiedChange"
    if "futureDatedStage" in readings:
        return "futureChange"
    if "undatedProspective" in readings:
        return "prospectiveChange"
    return "noDatedChange"


def is_whole_label(owner: str, label: str, path: str) -> bool:
    return item_id(owner) and path == owner and plain(label).casefold() in WHOLE_LABELS


def exact_record_path(owner: str, label: str, refs: list[dict], scope_node) -> tuple[str | None, str]:
    if not item_id(owner):
        return None, "unresolved"
    if refs and all(ref["path"] and not ref["up_to"] and not ref["tag"].endswith("Range") for ref in refs):
        locations = {ref["path"] for ref in refs}
        wanted = atomic_label_path(owner, label)
        if wanted in locations and all(path == wanted or
                (path.startswith(owner + "/") and wanted.startswith(path + "/")) for path in locations):
            return wanted, "linkedProvision" if len(locations) == 1 else "linkedProvisionWithAncestors"
        if locations == {owner} and is_whole_label(owner, label, owner):
            return owner, "linkedWholeItem"
    elif (not refs and scope_node is not None and len(scope_node) == 0
          and is_whole_label(owner, label, owner)
          and plain(scope_node.text or "").casefold() == plain(label).casefold()):
        return owner, "explicitWholeItem"
    return None, "unresolved"


def change_row(element, as_of: date) -> dict | None:
    kind = change_kind(element.get("Type", ""))
    if kind is None:
        return None
    result = effect_record(element, as_of)
    for role in ("affected", "affecting"):
        owner, label, refs = (result[f"{role}_{key}"] for key in ("act", "label", "refs"))
        path, evidence = exact_record_path(owner, label, refs, element.find(META + role.title() + "Provisions"))
        result[f"{role}_path"] = path
        result[f"{role}_path_evidence"] = evidence
    target = "exact" if result["affected_path"] else "unresolved"
    return {**result, "kind": kind, "target": target, "result": classify_record(kind, target, result["stages"])}


def load_changes(manifests: list[Path], sources: OfficialSources, as_of: date) -> tuple[list[dict], dict]:
    records, parsed_pages = {}, {}
    types = Counter()
    coverage = []
    for path in manifests:
        manifest = json.loads(path.read_bytes())
        for feed in manifest["feeds"]:
            seen = set()
            wanted = None
            for page in feed["pages"]:
                url = page["url"]
                if (urlsplit(url).path != feed["path"] or not url.startswith(TNA + "/changes/")
                        or (wanted is not None and wanted != url)):
                    raise ValueError(f"Unconnected page in feed {feed['path']}: {url}")
                new_page = url not in parsed_pages
                if new_page:
                    capture = sources.read(url)
                    if capture.root.tag != ATOM + "feed":
                        raise ValueError(f"Expected Atom at {url}")
                    entries = capture.root.findall(ATOM + "entry")
                    keys = [entry.findtext(ATOM + "id", "") for entry in entries]
                    elements = [(entry.findtext(ATOM + "id", ""), el) for entry in entries
                                for el in effects_in_entry(entry)]
                    following = capture.root.find(f"{ATOM}link[@rel='next']")
                    data = parsed_pages[url] = {
                        "fingerprint": capture.digest, "keys": keys, "count": len(elements),
                        "total": int(capture.root.findtext(OPEN_SEARCH + "totalResults", "-1")),
                        "start": int(capture.root.findtext(OPEN_SEARCH + "startIndex", "-1")),
                        "next": next_page(url, following.attrib["href"], feed["path"]) if following is not None else "",
                    }
                    for entry_id, element in elements:
                        types[element.get("Type", "")] += 1
                        row = change_row(element, as_of)
                        if row is not None:
                            key = canonical_json(row)
                            stashed = records.setdefault(key, {**row, "captures": []})
                            stashed["captures"].append({"url": url, "sha256": capture.digest, "entry_id": entry_id})
                else:
                    data = parsed_pages[url]
                keys = data["keys"]
                if (data["fingerprint"] != page["sha256"] or page["entries"] != len(keys)
                        or page["effect_entries"] != data["count"] or data["start"] != page["start"]
                        or data["total"] != feed["total_reported"] or "" in keys
                        or len(keys) != len(set(keys)) or seen.intersection(keys)
                        or data["start"] not in ({1, 0} if not seen and not keys else {len(seen) + 1})):
                    raise ValueError(f"Feed row count, hash or page position mismatch at {url}")
                wanted = data["next"]
                seen.update(keys)
            if len(seen) != feed["unique_entries"] or (feed["complete"] and
                    (wanted != "" or len(seen) != feed["total_reported"])):
                raise ValueError(f"Feed completeness differs from receipt for {feed['path']}")
            coverage.append({k: feed[k] for k in ("path", "total_reported", "unique_entries", "complete", "error")})
    rows = [records[key] for key in sorted(records)]
    variants = Counter(row["id"] for row in rows if row["id"])
    for row in rows:
        row["captures"].sort(key=lambda entry: (entry["url"], entry["entry_id"]))
        row["variants_of_reported_id"] = variants[row["id"]] if row["id"] else None
    return rows, {
        "feeds": coverage, "pages": len(parsed_pages), "effect_occurrences": sum(types.values()),
        "effect_type_counts": dict(sorted(types.items())), "unique_record_variants": len(rows),
        "distinct_reported_ids": len(variants), "ids_with_multiple_variants": sum(n > 1 for n in variants.values()),
        "records_without_id": sum(not row["id"] for row in rows),
    }


def bulk_candidates(database: Path, official: list[dict]) -> dict:
    official_keys = {record_key(row) for row in official if row["kind"] != "wording"}
    matched, targets = set(), set()
    counts, grades = Counter(), Counter()
    matched_rows = 0
    supported = sorted(WHOLE_OPERATIONS)
    with duckdb.connect(str(database), read_only=True) as db:
        cursor = db.execute("""
            select coalesce(canonical(changed_url), ''), coalesce(canonical(affecting_url), ''),
                   coalesce(changed_provision, ''), coalesce(affecting_provision, ''),
                   lower(trim(type_of_effect)), coalesce(canonical(changed_provision_url), '')
            from amendment where lower(trim(type_of_effect)) = any(?)
            """, [supported])
        while pool := cursor.fetchmany(8192):
            for affected, affecting, label, authority_label, kind, target in pool:
                counts[kind] += 1
                grade = path_grade(affected, label, target)
                if is_whole_label(affected, label, target):
                    grade = "exact_whole_item"
                if grade in {"exact_label_path", "exact_whole_item"}:
                    targets.add(target)
                grades[grade] += 1
                key = edge_key(affected, affecting, label, authority_label, kind)
                if key in official_keys:
                    matched.add(key)
                    matched_rows += 1
        db.execute("create temp table provision_change_targets as select unnest(?::varchar[]) as path",
                   [sorted(targets)])
        cross = db.execute("""
            select count(*), count(distinct r.target) from references_model r
            inner join provision_change_targets t on r.target=t.path
            """).fetchone()
    return {
        "raw_rows_by_type": dict(sorted(counts.items())), "target_grades": dict(sorted(grades.items())),
        "distinct_exact_target_addresses": len(targets),
        "reference_rows_to_exact_addresses": cross[0], "exact_addresses_named_in_reference_rows": cross[1],
        "raw_rows_matching_official_labels": matched_rows, "unique_edges_matching_official_labels": len(matched),
    }


def observation(document, scope: dict, path: str) -> dict:
    matches = document.targets.get(path, [])
    variants = [row for row in matches if row.path == path]
    extents = sorted({row.extent for row in variants})
    statuses = {row.status for row in variants}
    if len(variants) != len(matches):
        status = "ambiguous"
    elif not variants:
        status = ("absentInWholeItem" if scope["scope"] in {"whole", "whole_from_structure"}
                  and not scope["extent_selector"] and path.startswith(document.act + "/") else "notCaptured")
    elif len(statuses) != 1:
        status = "ambiguous"
    else:
        status = {"present": "visible", "omitted": "omitted", "prospective": "prospective",
                  "inactive": "inactive"}[next(iter(statuses))]
    text = [plain(p.text) for p in document.passages
            if p.source.path == path or p.source.path.startswith(path + "/")]
    fingerprint = digest_bytes(canonical_json(text)) if status == "visible" and text else None
    return {"status": status, "fingerprint": fingerprint, "extents": extents}


def digest_bytes(text: str) -> str:
    return sha256(text.encode()).hexdigest()


def compare_editions(before: dict, after: dict) -> str:
    if before["status"] != "visible":
        return "incomparable"
    if after["status"] == "absentInWholeItem":
        return "absentFromLaterItem"
    if before["extents"] != after["extents"] or not before["extents"]:
        return "incomparable"
    if after["status"] == "omitted":
        return "omissionShown"
    if after["status"] == "visible" and before.get("fingerprint") and after.get("fingerprint"):
        return "sameText" if before["fingerprint"] == after["fingerprint"] else "textChanged"
    return "incomparable"


def load_document(receipt: dict, sources: OfficialSources, as_of: date):
    capture = sources.document(receipt["item"], receipt["edition"])
    if (capture.url, capture.digest) != (receipt["url"], receipt["sha256"]):
        raise ValueError(f"Edition capture differs from receipt at {capture.url}")
    scope = document_record(capture.root, as_of)
    if (scope["scope"] not in {"whole", "whole_from_structure", "fragment"}
            or view(scope["self_uri"])[:2] != (receipt["item"], receipt["edition"])):
        raise ValueError(f"Invalid edition scope or selector at {capture.url}: {scope['scope']}")
    return read_document(capture, receipt["edition"] if receipt["edition"] != "enacted" else str(as_of)), scope


def finance_editions(receipt: Path, sources: OfficialSources, rows: list[dict], as_of: date) -> list[dict]:
    requested = ("2025-03-19", "2025-03-20", str(as_of))
    sources_by_day = {item["edition"]: item for item in json.loads(receipt.read_bytes())
                      if item["item"] == FINANCE_ITEM}
    editions = {day: load_document(sources_by_day[day], sources, as_of) for day in requested}
    paths = defaultdict(set)
    for row in rows:
        if (row["kind"] != "wording" and row["affected_act"] == "ukpga/2023/30"
                and row["affecting_act"] == FINANCE_ACT and row["affected_path"]):
            paths[row["affected_path"]].add(row["id"])
    comparisons = []
    for path, ids in sorted(paths.items()):
        readings = [observation(*editions[day], path) for day in requested]
        for i in (1, 2):
            comparisons.append({
                "target": path, "before_source": sources_by_day[requested[0]],
                "after_source": sources_by_day[requested[i]], "reported_effect_ids": sorted(ids),
                "before": readings[0], "after": readings[i], "result": compare_editions(readings[0], readings[i]),
            })
    return comparisons


def lean_string(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def observation_term(row: dict) -> str:
    if row["status"] not in TEXT_STATES:
        raise ValueError("Invalid text observation")
    fingerprint = f"(some {lean_string(row['fingerprint'])})" if row.get("fingerprint") else "none"
    extents = ", ".join(lean_string(value) for value in row["extents"])
    return f"⟨.{row['status']}, {fingerprint}, [{extents}]⟩"


def proof_modules(records: list[dict], comparisons: list[dict], as_of: date, work: Path, jobs: int) -> list[dict]:
    if not records or not comparisons:
        raise ValueError("No provision change or edition evidence was loaded")
    work.mkdir(parents=True, exist_ok=True)
    preamble = ("import UKLaw.Interpretation.ProvisionChanges\n\n"
                "open Std.Time UKLaw.Interpretation.ProvisionChanges\n"
                "open UKLaw.Interpretation.ProvisionCommencement (Stage)\n\n"
                "set_option maxHeartbeats 0\nset_option maxRecDepth 8192\n\n")
    batches = []
    for prefix, rows in (("Effects", records), ("Editions", comparisons)):
        for i, batch in enumerate(batched(rows, 96)):
            lines = []
            if prefix == "Effects":
                for row in batch:
                    if (row["kind"] not in {"removal", "replacement", "wording"}
                            or row["target"] not in {"exact", "unresolved"} or row["result"] not in CHANGE_RESULTS):
                        raise ValueError("Invalid change record")
                    stages = ", ".join(stage_term(stage) for stage in row["stages"])
                    lines.append(f"  (.{row['kind']}, .{row['target']}, [{stages}], .{row['result']})")
                typ = "ChangeKind × TargetResolution × List Stage × RecordedChange"
                test = f"fun (kind, target, stages, expected) => decide (classify {day_term(str(as_of))} kind target stages = expected)"
            else:
                for row in batch:
                    if row["result"] not in COMPARISONS:
                        raise ValueError("Invalid edition comparison")
                    lines.append(f"  ({observation_term(row['before'])}, {observation_term(row['after'])}, .{row['result']})")
                typ = "EditionObservation × EditionObservation × EditionComparison"
                test = "fun (before, after, expected) => decide (compareEditions before after = expected)"
            path = work / f"{prefix}{i:04}.lean"
            body = ",\n".join(lines)
            path.write_text(preamble + f"def checked : List ({typ}) := [\n{body}\n]\n"
                            f"\nexample : checked.all ({test}) = true := by decide +kernel\n", encoding="utf-8")
            batches.append((path, len(batch)))

    def check(batch) -> dict:
        path, count = batch
        subprocess.run(["lake", "env", "lean", str(path.resolve())], check=True)
        return {"file": path.name, "records": count, "sha256": digest(path)}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(check, batches))


def audit(args: argparse.Namespace) -> dict:
    sources = OfficialSources(args.official_cache, offline=True)
    records, coverage = load_changes(args.feed_manifest, sources, args.as_of)
    snapshots = finance_editions(args.documents, sources, records, args.as_of)
    candidates = bulk_candidates(args.database, records)
    batches = proof_modules(records, snapshots, args.as_of, args.work, args.jobs)
    args.output.mkdir(parents=True, exist_ok=True)
    effects, editions = args.output / "official-changes.jsonl.gz", args.output / "edition-comparisons.jsonl.gz"
    write_rows(effects, records)
    write_rows(editions, snapshots)
    report = {
        "as_of": str(args.as_of), "official": coverage, "bulk_inventory": candidates,
        "official_results": dict(sorted(Counter(row["result"] for row in records).items())),
        "official_kinds": dict(sorted(Counter(row["kind"] for row in records).items())),
        "official_target_address_evidence": dict(sorted(Counter(row["affected_path_evidence"] for row in records).items())),
        "edition_comparisons": {day: dict(sorted(Counter(s["result"] for s in snapshots
                                if s["after_source"]["edition"] == day).items()))
                                for day in sorted({s["after_source"]["edition"] for s in snapshots})},
        "ledger_hashes": {path.name: digest(path) for path in (effects, editions)},
        "source_hashes": {str(path): digest(path) for path in (*args.feed_manifest, args.documents,
                           Path("UKLaw/Interpretation/ProvisionChanges.lean"),
                           Path("UKLaw/Interpretation/ProvisionCommencement.lean"),
                           Path("UKLaw/Core.lean"), Path("audit/provision_changes.py"),
                           Path("audit/provision_commencement.py"), Path("audit/clml.py"))},
        "lean_batches": batches,
    }
    (args.output / "verification.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    return report


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--as-of", type=date.fromisoformat, default=date(2026, 12, 11))
    parser.add_argument("--official-cache", type=Path, default=CACHE / "official")
    parser.add_argument("--feed-manifest", type=Path, action="append")
    parser.add_argument("--documents", type=Path, default=RESULT / "edition-sources.json")
    parser.add_argument("--database", type=Path, default=DEFAULT_RUN / "corpus.duckdb")
    parser.add_argument("--output", type=Path, default=RESULT)
    parser.add_argument("--work", type=Path, default=RUN / "proofs")
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    args.feed_manifest = args.feed_manifest or FEED_MANIFESTS
    summary = audit(args)
    print(json.dumps({key: summary[key] for key in
                     ("bulk_inventory", "official_results", "edition_comparisons", "ledger_hashes")}, indent=2))


if __name__ == "__main__":
    main()
