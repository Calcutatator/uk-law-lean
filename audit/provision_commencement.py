"""Reconcile public commencement links with dated government effects and check the stages in Lean."""

import argparse
import csv
import gzip
import io
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from itertools import batched
from pathlib import Path

import duckdb

from .bulk_inputs import canonical, digest
from .clml import plain, read_document
from .clml_bulk import item_id, view
from .collect_effects import effects_in_entry
from .primary_scope import DEFAULT_MANIFESTS, DEFAULT_RUN, RESULTS, printed_date, proper_date, write_rows
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources

RESULT = RESULTS / "provision-commencement"
PARENTHESIS = re.compile(r"\(([0-9A-Za-z]+)\)")
LABEL_NUMBER = r"(?P<number>[0-9]+[A-Za-z]*)(?P<nested>(?:\s*\([0-9A-Za-z]+\))*)"
SINGLE = re.compile(rf"(?P<kind>s|section|art|article|reg|regulation|r|rule)\.?\s+{LABEL_NUMBER}", re.I)
SCHEDULE = re.compile(
    rf"(?:sch\.?|schedule)(?:\s+(?P<schedule>[0-9]+[A-Za-z]*))?"
    rf"(?:\s+(?:para\.?|paragraph)\s+{LABEL_NUMBER})?", re.I,
)
KINDS = {"s": "section", "section": "section", "art": "article", "article": "article",
         "reg": "regulation", "regulation": "regulation", "r": "rule", "rule": "rule"}
START_LANGUAGE = re.compile(r"\b(?:comes?|brought|bring) into force\b|\b(?:is|are) (?:the day|days) appointed\b",
                            re.I)
ASSENT_LANGUAGE = re.compile(r"\b(?:on the day on which this Act is passed|on (?:the day of )?Royal Assent)\b",
                             re.I)
QUALIFIED_ATTRIBUTES = ("AffectedTerritorialApplication", "AffectingTerritorialApplication",
                        "AffectedEffectsExtent", "OtherQualification", "Notes", "Comments", "AppendedCommentary")
LINK_KINDS = {"coming into force", "Commencement Order"}
KERNEL_SOURCES = tuple(Path(p) for p in ("UKLaw/Core.lean", "UKLaw/Interpretation/ProvisionCommencement.lean"))
RULE_SOURCES = (*KERNEL_SOURCES, Path("audit/provision_commencement.py"), Path("audit/collect_effects.py"))
QUALIFICATIONS = {"whole", "partly", "remainder", "qualified", "unspecified"}
OUTCOMES = {"conflictingDate", "undatedProspective", "missingDate", "futureDatedStage", "recordedWholeByDay",
            "recordedPartByDay", "recordedRemainderByDay", "datedQualifiedStage", "datedUnspecifiedScope"}


def atomic_label_path(act: str, label: str | None) -> str | None:
    label = plain(label or "")
    if match := SINGLE.fullmatch(label):
        path = f"{act}/{KINDS[match['kind'].lower()]}/{match['number']}"
    elif match := SCHEDULE.fullmatch(label):
        path = f"{act}/schedule"
        if match["schedule"]:
            path += f"/{match['schedule']}"
        if match["number"]:
            path += f"/paragraph/{match['number']}"
    else:
        return None
    return "/".join([path, *PARENTHESIS.findall(match["nested"] or "")])


def path_grade(act: str, label: str, path: str) -> str:
    if not item_id(act) or not path or (path != act and not path.startswith(act + "/")):
        return "unlinked_or_other_owner"
    wanted = atomic_label_path(act, label)
    if not wanted:
        return "non_atomic_or_unrecognised_label"
    if path == wanted:
        return "exact_label_path"
    return "ancestor_of_label_path" if wanted.startswith(path + "/") else "different_label_path"


def is_scoped(attributes: dict) -> bool:
    return any(plain(attributes.get(field, "")).casefold() not in {"", "same as affected", "none"}
               for field in QUALIFIED_ATTRIBUTES)


def assess_stage(attributes: dict, as_of: date, extra_scope: bool = False) -> dict:
    raw_day = attributes.get("Date", "")
    day = proper_date(raw_day)
    invalid = bool(raw_day and day is None)
    prospective = attributes.get("Prospective", "").lower() in {"true", "1"}
    qual = plain(attributes.get("Qualification", "")).casefold()
    qualifications = {"wholly in force": "whole", "partly in force": "partly",
                      "in force in so far as not already in force": "remainder"}
    qualification = qualifications.get(qual, "qualified" if qual else "unspecified")
    scoped = extra_scope or is_scoped(attributes)
    if invalid or (prospective and day is not None):
        result = "conflictingDate"
    elif day is None:
        result = "undatedProspective" if prospective else "missingDate"
    elif day > as_of:
        result = "futureDatedStage"
    elif scoped:
        result = "datedQualifiedStage"
    else:
        result = {"whole": "recordedWholeByDay", "partly": "recordedPartByDay",
                  "remainder": "recordedRemainderByDay", "qualified": "datedQualifiedStage",
                  "unspecified": "datedUnspecifiedScope"}[qualification]
    return {"attributes": dict(attributes), "day": day.isoformat() if day else "", "invalid_date": invalid,
            "prospective": prospective, "qualification": qualification, "additional_scope": scoped,
            "result": result}


def refs(element, field: str) -> list[dict]:
    root = element.find(META + field)
    if root is None:
        return []
    return [
        {"tag": node.tag.rsplit("}", 1)[-1], "text": plain("".join(node.itertext())),
         "path": canonical(node.get("URI", "")), "up_to": canonical(node.get("UpTo", "")),
         "attributes": dict(node.attrib)}
        for node in root.iter() if node is not root and (node.get("URI") or node.get("UpTo"))
    ]


def single_exact_ref(act: str, label: str, records: list[dict]) -> str | None:
    if len(records) != 1:
        return None
    node = records[0]
    if node["up_to"] or node["tag"].endswith("Range"):
        return None
    return node["path"] if path_grade(act, label, node["path"]) == "exact_label_path" else None


def effect_record(element, as_of: date) -> dict:
    attrs = dict(element.attrib)
    affected = canonical(attrs.get("AffectedURI", ""))
    affecting = canonical(attrs.get("AffectingURI", ""))
    affected_label = attrs.get("AffectedProvisions", "")
    affecting_label = attrs.get("AffectingProvisions", "")
    affected_refs = refs(element, "AffectedProvisions")
    affecting_refs = refs(element, "AffectingProvisions")
    savings, authority = refs(element, "Savings"), refs(element, "CommencementAuthority")
    scoped = is_scoped(attrs) or element.find(META + "Savings") is not None
    stages = []
    for node in element.findall(f"./{META}InForceDates/{META}InForce"):
        stage = assess_stage(node.attrib, as_of, scoped or node.find(META + "CommencingSavings") is not None)
        stage["commencing_refs"] = refs(node, "CommencingProvisions")
        stage["commencing_savings"] = refs(node, "CommencingSavings")
        stages.append(stage)
    return {
        "type": attrs.get("Type", ""), "attributes": attrs, "id": attrs.get("EffectId", ""),
        "affected_act": affected, "affecting_act": affecting, "affected_label": affected_label,
        "affecting_label": affecting_label, "affected_refs": affected_refs, "affecting_refs": affecting_refs,
        "affected_path": single_exact_ref(affected, affected_label, affected_refs),
        "affecting_path": single_exact_ref(affecting, affecting_label, affecting_refs),
        "savings": savings, "commencement_authority_refs": authority, "stages": stages,
    }


def edge_key(affected: str, affecting: str, affected_label: str, affecting_label: str, kind: str) -> tuple:
    return affected, affecting, plain(affected_label).casefold(), plain(affecting_label).casefold(), kind.casefold()


def record_key(row: dict) -> tuple:
    return edge_key(row["affected_act"], row["affecting_act"], row["affected_label"], row["affecting_label"], row["type"])


def feed_records(manifest: Path, sources: OfficialSources, as_of: date) -> tuple[list[dict], dict]:
    data = json.loads(manifest.read_bytes())
    pages = {}
    for feed in data["feeds"]:
        for page in feed["pages"]:
            url, fingerprint = page["url"], page["sha256"]
            if url in pages and pages[url]["sha256"] != fingerprint:
                raise ValueError(f"Distinct receipts for the same feed page {url}")
            pages[url] = page
    records = {}
    types = Counter()
    for url, page in sorted(pages.items()):
        if not url.startswith(TNA + "/changes/"):
            raise ValueError(f"Unexpected source {url}")
        capture = sources.read(url)
        if capture.digest != page["sha256"] or capture.root.tag != ATOM + "feed":
            raise ValueError(f"Feed capture does not match receipt {url}")
        entries = capture.root.findall(ATOM + "entry")
        if len(entries) != page["entries"]:
            raise ValueError(f"Feed page entry count differs at {url}")
        elements = [(entry.findtext(ATOM + "id", ""), element) for entry in entries
                    for element in effects_in_entry(entry)]
        if len(elements) != page["effect_entries"]:
            raise ValueError(f"Feed page effect count differs at {url}")
        for entry_id, element in elements:
            kind = element.get("Type", "")
            types[kind] += 1
            if kind not in LINK_KINDS:
                continue
            row = effect_record(element, as_of)
            key = json.dumps(row, ensure_ascii=False, sort_keys=True)
            entry = records.setdefault(key, {**row, "captures": []})
            entry["captures"].append({"url": url, "sha256": capture.digest, "entry_id": entry_id})
    return [records[key] for key in sorted(records)], {"feeds": len(data["feeds"]),
            "complete_feeds": sum(feed["complete"] for feed in data["feeds"]), "pages": len(pages),
            "raw_effects": sum(types.values()), "link_effect_occurrences": sum(types[k] for k in LINK_KINDS)}


def cited_provision_and_parents(path: str, owner: str) -> list[str]:
    keys = []
    while path.startswith(owner + "/"):
        if path.rsplit("/", 1)[-1] not in {"section", "regulation", "article", "rule", "paragraph", "schedule"}:
            keys.append(path)
        path = path.rsplit("/", 1)[0]
    return keys


def days_named_in_authority(text: str, corroborated_assent: str = "") -> dict[str, str]:
    text = plain(text)
    if not START_LANGUAGE.search(text):
        return {}
    days = dict.fromkeys(printed_date(text), "date_in_operative_clause")
    if corroborated_assent and ASSENT_LANGUAGE.search(text):
        days.setdefault(corroborated_assent, "assent_expression_with_matching_source_dates")
    return days


def corroborate_authority_dates(records: list[dict], manifests: list[Path], sources: OfficialSources,
                                as_of: date) -> dict:
    by_authority = defaultdict(list)
    for row in records:
        if row["affecting_path"] and any(stage["day"] for stage in row["stages"]):
            by_authority[row["affecting_act"]].append(row)
    inputs = {}
    for manifest in manifests:
        data = json.loads(manifest.read_bytes())
        items = ({r["url"]: r["sha256"] for r in data["official_xml"]} if "official_xml" in data
                 else data.get("legislation_gov_uk", data))
        for url, fingerprint in items.items():
            if not url.startswith(TNA + "/") or not url.endswith("/data.xml"):
                continue
            path, edition, extent = view(url)
            date_view = proper_date(edition)
            if extent or (edition not in {"made", "enacted"} and (date_view is None or date_view > as_of)):
                continue
            if any(path == owner or path.startswith(owner + "/") for owner in by_authority):
                if url in inputs and inputs[url] != fingerprint:
                    raise ValueError(f"Distinct receipts for the same authority {url}")
                inputs[url] = fingerprint
    exact_sources = set()
    for url, fingerprint in sorted(inputs.items()):
        capture = sources.read(url)
        if capture.digest != fingerprint:
            raise ValueError(f"Authority capture differs from receipt {url}")
        owner = canonical(capture.root.get("IdURI", ""))
        path, edition, _ = view(url)
        if owner not in by_authority or (path != owner and not path.startswith(owner + "/")):
            continue
        document = read_document(capture, edition if proper_date(edition) else as_of.isoformat(),
                                 include_prospective=True)
        prelims = capture.root.find(f"./{LEG}Primary/{LEG}PrimaryPrelims/{LEG}DateOfEnactment")
        metadata = capture.root.find(f"./{META}Metadata/{META}PrimaryMetadata/{META}EnactmentDate")
        assent = metadata.get("Date", "") if metadata is not None else ""
        if prelims is None or printed_date(plain("".join(prelims.itertext()))) != (assent,):
            assent = ""
        days = defaultdict(dict)
        for passage in document.passages:
            days[passage.source.path].update(days_named_in_authority(passage.text, assent))
        for row in by_authority[owner]:
            authority = row["affecting_path"]
            for stage in row["stages"]:
                for clause in cited_provision_and_parents(authority, owner):
                    if kind := days[clause].get(stage["day"]):
                        exact_sources.add(url)
                        stage.setdefault("operative_date_matches", []).append({
                            "url": url, "sha256": capture.digest, "edition": edition,
                            "cited_provision": authority, "date_clause": clause, "date_basis": kind,
                        })
                        break
    return {"source_captures_examined": len(inputs), "source_captures_with_date_match": len(exact_sources),
            "stages_with_operative_date_match": sum(bool(s.get("operative_date_matches"))
                                                   for row in records for s in row["stages"])}


def lex_links(conn, records: list[dict], output: Path) -> dict:
    published = defaultdict(list)
    for row in records:
        if item_id(row["affected_act"]) and item_id(row["affecting_act"]):
            published[record_key(row)].append(row)
    by_kind, by_pair = Counter(), Counter()
    affected_grades, affecting_grades = Counter(), Counter()
    source_acts: set[str] = set()
    target_acts: set[str] = set()
    authorities = defaultdict(Counter)
    matched_keys = set()
    matched_rows = 0
    cursor = conn.execute("""
        select changed_url, changed_provision, changed_provision_url, affecting_url,
               affecting_provision, affecting_provision_url, type_of_effect
        from amendment where type_of_effect in ('coming into force','Commencement Order')
    """)
    while batch := cursor.fetchmany(8192):
        for source_act_uri, source_label, source_path, authority_uri, authority_label, authority_path, kind in batch:
            by_kind[kind] += 1
            act, authority = canonical(source_act_uri or ""), canonical(authority_uri or "")
            source_path, authority_path = canonical(source_path or ""), canonical(authority_path or "")
            source_label, authority_label = source_label or "", authority_label or ""
            affected_grades[kind, path_grade(act, source_label, source_path)] += 1
            affecting_grades[kind, path_grade(authority, authority_label, authority_path)] += 1
            if not (item_id(act) and item_id(authority)):
                by_pair[kind, "unresolved_owner"] += 1
                continue
            source_acts.add(act)
            target_acts.add(authority)
            by_pair[kind, "same_item" if act == authority else "separate_items"] += 1
            authorities[authority][kind] += 1
            key = edge_key(act, authority, source_label, authority_label, kind)
            if key in published:
                matched_keys.add(key)
                matched_rows += 1
                for row in published[key]:
                    match = row.setdefault("lex_match", {"rows": 0, "affected_exact": 0, "affecting_exact": 0})
                    match["rows"] += 1
                    match["affected_exact"] += int(row["affected_path"] == source_path)
                    match["affecting_exact"] += int(row["affecting_path"] == authority_path)
    with output.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as zipped:
        with io.TextIOWrapper(zipped, encoding="utf-8", newline="") as stream:
            writer = csv.writer(stream)
            writer.writerow(("authority", "provision_commencement_rows", "commencement_order_rows"))
            for authority, kinds in sorted(authorities.items()):
                writer.writerow((authority, kinds["coming into force"], kinds["Commencement Order"]))

    def breakdown(counter: Counter) -> dict:
        return {kind: {k: v for (owner, k), v in sorted(counter.items()) if owner == kind} for kind in sorted(by_kind)}

    return {"rows_by_type": dict(sorted(by_kind.items())), "affected_identifiers": len(source_acts),
            "authority_identifiers": len(target_acts), "by_owner_pair": breakdown(by_pair),
            "affected_link_grades": breakdown(affected_grades), "affecting_link_grades": breakdown(affecting_grades),
            "matching_official_edges": len(matched_keys), "rows_matching_official_edges": matched_rows}


def day_term(day: str) -> str:
    y, m, d = (int(value) for value in day.split("-"))
    return f"⟨{y}, {m}, {d}, by decide +kernel⟩"


def stage_term(stage: dict) -> str:
    raw_day = stage["day"]
    if not isinstance(raw_day, str) or (raw_day and not proper_date(raw_day)):
        raise ValueError(f"Not a normalized day: {raw_day!r}")
    if stage["qualification"] not in QUALIFICATIONS or stage["result"] not in OUTCOMES:
        raise ValueError("Unknown Lean qualification or outcome")
    flags = tuple(stage[k] for k in ("invalid_date", "prospective", "additional_scope"))
    if not all(isinstance(value, bool) for value in flags):
        raise ValueError("Expected Boolean stage flags")
    day = f"some {day_term(raw_day)}" if raw_day else "none"
    invalid, prospective, scoped = (str(value).lower() for value in flags)
    return f"⟨({day}), {invalid}, {prospective}, .{stage['qualification']}, {scoped}⟩"


def prove_stages(records: list[dict], as_of: date, work: Path, jobs: int) -> list[dict]:
    work.mkdir(parents=True, exist_ok=True)
    flat = [(row["id"], stage) for row in records for stage in row["stages"]]
    batches = []
    for i, stage_rows in enumerate(batched(flat, 128)):
        path = work / f"Stages{i:04}.lean"
        values = ",\n".join(f"  ({stage_term(stage)}, .{stage['result']})" for _, stage in stage_rows)
        path.write_text(f"""import UKLaw.Interpretation.ProvisionCommencement

open Std.Time UKLaw.Interpretation.ProvisionCommencement

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def asOf : PlainDate := {day_term(as_of.isoformat())}
private def ledger : List (Stage × RecordedStage) := [
{values}
]

theorem stageAssignmentsAgree :
    ledger.all (fun (observation, expected) => decide (recordedStageBy asOf observation = expected)) = true := by
  decide +kernel
""", encoding="utf-8")
        batches.append((path, stage_rows))

    def check(info: tuple) -> dict:
        path, batch = info
        result = subprocess.run(["lake", "env", "lean", str(path)], text=True, capture_output=True)
        if result.returncode:
            raise RuntimeError(f"{path.name} failed:\n{result.stdout}\n{result.stderr}")
        return {"file": path.name, "sha256": digest(path), "stages": len(batch),
                "first_effect": batch[0][0], "last_effect": batch[-1][0]}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        checked = list(pool.map(check, batches))
    if sum(row["stages"] for row in checked) != len(flat):
        raise ValueError("Proof batches do not cover the date ledger")
    return checked


def replay(output: Path, work: Path, jobs: int) -> int:
    """Rebuild the proof modules from the checked ledger without the bulk inputs."""
    receipt = json.loads((output / "coverage.json").read_bytes())
    ledger = output / "stages.jsonl.gz"
    if digest(ledger) != receipt["results_sha256"][ledger.name]:
        raise ValueError("Stage ledger differs from its receipt")
    if Path("lean-toolchain").read_text().strip() != receipt["lean_toolchain"]:
        raise ValueError("Lean toolchain differs from the original run")
    for path in KERNEL_SOURCES:
        if digest(path) != receipt["rule_sources_sha256"][str(path)]:
            raise ValueError(f"Lean model differs from its receipt: {path}")
    with gzip.open(ledger, "rt", encoding="utf-8") as source:
        records = [json.loads(line) for line in source]
    proofs = prove_stages(records, date.fromisoformat(receipt["as_of"]), work / "lean", jobs)
    count = sum(batch["stages"] for batch in proofs)
    if proofs != receipt["kernel_proofs"] or count != receipt["official_stages_checked_in_lean"]:
        raise ValueError("Regenerated proofs differ from the original run")
    return count


def audit(args: argparse.Namespace) -> dict:
    sources = OfficialSources(args.official_cache, offline=True)
    records, official_coverage = feed_records(args.effects, sources, args.as_of)
    if not records:
        raise ValueError("No commencement records in the supplied feeds")
    authority_evidence = corroborate_authority_dates(records, args.authority_manifests, sources, args.as_of)
    args.output.mkdir(parents=True, exist_ok=True)
    paths = {"stage_ledger": args.output / "stages.jsonl.gz", "lex_authorities": args.output / "lex-authorities.csv.gz"}
    with duckdb.connect(str(args.run / "corpus.duckdb"), read_only=True) as conn:
        lex = lex_links(conn, records, paths["lex_authorities"])
    proofs = prove_stages(records, args.as_of, args.work / "lean", args.jobs)
    write_rows(paths["stage_ledger"], records)
    by_stage = Counter(stage["result"] for row in records for stage in row["stages"])
    return {
        "as_of": args.as_of.isoformat(), "lex_links": lex, "official_feed_coverage": official_coverage,
        "distinct_official_records": len(records), "official_effect_rows_without_in_force_elements":
            sum(not row["stages"] for row in records),
        "official_effects_with_single_exact_affected_provision": sum(bool(row["affected_path"]) for row in records),
        "official_effects_with_single_exact_authority_provision": sum(bool(row["affecting_path"]) for row in records),
        "official_effects_with_lex_match": sum("lex_match" in row for row in records),
        "official_stages_checked_in_lean": sum(by_stage.values()), "stages_by_outcome": dict(sorted(by_stage.items())),
        "authority_date_evidence": authority_evidence,
        "kernel_proofs": proofs, "lean_toolchain": Path("lean-toolchain").read_text().strip(),
        "rule_sources_sha256": {str(path): digest(path) for path in RULE_SOURCES},
        "input_sha256": {str(path): digest(path) for path in (args.effects, args.run / "corpus.duckdb",
                                                              args.run / "stage-sources.json", *args.authority_manifests)},
        "results_sha256": {path.name: digest(path) for path in paths.values()},
        "current_legal_effect_established": False, "universal_corpus_coverage_established": False,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", type=Path, default=DEFAULT_RUN)
    parser.add_argument("--output", type=Path, default=RESULT)
    parser.add_argument("--work", type=Path, default=DEFAULT_RUN / "provision-commencement")
    parser.add_argument("--official-cache", type=Path, default=CACHE / "official")
    parser.add_argument("--effects", type=Path, default=RESULT / "effects-sources.json")
    parser.add_argument("--authority-manifest", type=Path, dest="authority_manifests", action="append")
    parser.add_argument("--as-of", type=date.fromisoformat, default=date(2026, 12, 11))
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--replay", action="store_true", help="Recheck the shipped ledger and proof hashes")
    args = parser.parse_args()
    if args.replay:
        print(f"Replayed the Lean proofs for {replay(args.output, args.work, args.jobs):,} commencement stages.")
        return
    args.authority_manifests = args.authority_manifests or DEFAULT_MANIFESTS
    result = audit(args)
    (args.output / "coverage.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    count = result["official_stages_checked_in_lean"]
    print(f"Checked {count:,} official commencement stages in {len(result['kernel_proofs'])} Lean proof batches.")


if __name__ == "__main__":
    main()
