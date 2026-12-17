"""Reconcile legal commencement and ending evidence for the 2026 primary cohort."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict, dataclass, replace
from itertools import batched, chain, groupby
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .primary_commencement import VERB, cited_roots, read_assent
from .primary_scope import printed_date
from .provision_assessment import OUTPUT as PRIOR
from .provision_assessment import (
    PRIMARY_RECEIPT,
    REVIEW_DAY,
    SUBSTANTIVE_LIMIT,
    Authority,
    ancestors,
    geography,
    json_lines,
    lean_optional,
    overlapping,
    pinned,
    publication,
    within,
)
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, lean_list
from .recovered_appointments import citation_and_qualifier, provisions, require
from .scottish_expiry import CHAMPIONSHIP, capture_championship
from .sources import CACHE, OfficialSources

OUTPUT = PRIOR.parent / "primary-lifecycle"
MODEL = Path("UKLaw/Interpretation/ProvisionLifecycle.lean")
DEFAULTS = {
    "parliamentAct": ("ukpga/1978/30", "section/4/b"),
    "northernIrelandAct": ("apni/1954/33", "section/14/1"),
}
ENDING = re.compile(r"\b(?:(?:this|the) (?:Act|Measure) (?:expires?|ceases? to (?:have effect|be in force)|is repealed|"
                    r"ceasing to have effect)|(?:is|are) repealed at the end of|expires at the end of the period)\b",
                    re.IGNORECASE)
ACT_EXCEPT = re.compile(r"Except as provided (?:in|by) subsection \((\d+)\), this Act", re.IGNORECASE)
STRUCTURAL_EXCEPT = re.compile(
    r"(?:The provisions of )?(this Act|this Part|this Chapter)\s*[, (]*"
    r"(?:except(?: for)?|apart from|other than)\s+(section [\da-z]+)[,. )]*", re.IGNORECASE)
HEADER = ["import UKLaw.Interpretation.ProvisionLifecycle",
          "open Std.Time UKLaw.Interpretation.AppointedCommencement",
          "open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle",
          "set_option maxRecDepth 8192", "set_option maxHeartbeats 0", ""]


@dataclass(frozen=True)
class Ending:
    boundary: str
    day: str


@dataclass(frozen=True)
class SourceRule:
    authority: Authority
    basis: str
    source: str


def load_json(path: Path):
    return json.loads(path.read_bytes())


def legal_defaults(sources: OfficialSources) -> dict:
    out = {}
    for maker, (owner, clause) in DEFAULTS.items():
        capture = sources.document(f"{owner}/{clause.rsplit('/', 1)[0]}", REVIEW_DAY)
        words = " ".join(source_words(capture, owner)[clause])
        if maker == "parliamentAct":
            require("where no provision is made" in words and "at the beginning of the day" in words
                    and "receives the Royal Assent" in words, f"Westminster default changed at {capture.url}")
        else:
            require("not expressed to come into force or operation on a particular day" in words
                    and "expiration of the day before the date of the passing" in words,
                    f"Northern Ireland default changed at {capture.url}")
            passing = sources.document(owner + "/section/13", REVIEW_DAY)
            require("the date on which the Bill for that Act receives the Royal Assent"
                    in " ".join(source_words(passing, owner)["section/13/1"]),
                    f"Northern Ireland passing date rule changed at {passing.url}")
        out[maker] = (f"{owner}/{clause}", capture.url)
    return out


def resolved_subject(subject: str, authority: str, index) -> tuple[str, ...]:
    direct = cited_roots(subject, authority, index)
    if direct:
        return direct
    try:
        citation, remainder = citation_and_qualifier(subject, index=index)
        return index.resolve(citation) if not remainder else ()
    except ValueError:
        return ()


def excepted_roots(subject: str, path: str, row: dict, index):
    owner = row["act"]
    if match := ACT_EXCEPT.fullmatch(subject):
        referent = f"{path.rsplit('/', 1)[0]}/{match[1]}"
        candidates = [r for r in row["readings"] if r["clause"] == referent]
        if len(candidates) != 1 or candidates[0]["outcome"] != ["delegatedAppointment"]:
            return (), ()
        wording = row["authority_text"].get(referent, "")
        verb = VERB.search(wording)
        if verb and not SUBSTANTIVE_LIMIT.search(wording):
            roots = resolved_subject(wording[:verb.start()].strip(), referent, index)
            if roots:
                return (owner,), roots
    if match := STRUCTURAL_EXCEPT.fullmatch(subject):
        excluded = resolved_subject(match[2], path, index)
        if excluded:
            if match[1].casefold() == "this act":
                return (owner,), excluded
            included = resolved_subject(match[1], path, index)
            if included and all(any(within(root, p) for root in included) for p in excluded):
                return included, excluded
    return (), ()


def additional_rule(row: dict, reading: dict, index) -> SourceRule | None:
    clause = reading["clause"]
    owner, orig = row["act"], row["authority"]["url"]
    if (clause is None or reading["outcome"][:2] != ["dated", "commencement"]
            or clause in row["current_authority_differences"] or reading["scope"]["kind"] != "readWithClause"):
        return None
    wording = row["authority_text"][clause]
    if not (verb := VERB.search(wording)):
        return None
    subject, tail = wording[:verb.start()].strip(), wording[verb.end():]
    if SUBSTANTIVE_LIMIT.search(tail):
        return None
    included, excluded = excepted_roots(subject, clause, row, index)
    if not included and not SUBSTANTIVE_LIMIT.search(subject):
        included = resolved_subject(subject, clause, index)
    if not included:
        return None
    return SourceRule(Authority(f"{owner}/{clause}", reading["outcome"][2],
                                tuple(p if p == owner else f"{owner}/{p}" for p in included),
                                tuple(f"{owner}/{p}" for p in excluded), None, "whole"),
                      "expressScopeWithExceptions" if excluded else "expressStructuralScope", orig)


def default_rule(row: dict, defaults: dict) -> SourceRule | None:
    items = row["readings"]
    if len(items) != 1 or items[0]["rule"]["timing"] != "statutoryDefault" or items[0]["scope"]["kind"] != "wholeAct":
        return None
    owner, maker = row["act"], row["maker"]
    clause, url = defaults[maker]
    day = items[0]["outcome"][2]
    require(row["assent"]["day"] == day, f"Default day differs from assent for {owner}")
    return SourceRule(Authority(clause, day, (owner,), (), None, "whole"), "statutoryDefault", url)


def act_rules(row: dict, previous: dict, default_statutes: dict, index, sources) -> tuple[SourceRule, ...]:
    rules = []
    for item in previous["authorities"]:
        a = item["reading"]
        if a["quality"] not in {"whole", "remainder"}:
            continue
        authority = Authority(a["clause"], a["day"], tuple(a["included"]), tuple(a["excluded"]),
                              None if a["territories"] is None else tuple(a["territories"]), a["quality"])
        rules.append(SourceRule(authority, "reviewedActOrAppointment", item["source"]["url"]))
    rules.extend(rule for reading in row["readings"] if (rule := additional_rule(row, reading, index)))
    if default := default_rule(row, default_statutes):
        rules.append(default)
    if row["act"] == CHAMPIONSHIP:
        appointment = capture_championship(sources)["appointment"]
        for item in appointment["table"]:
            if not item["purpose"]:
                a = Authority(appointment["clause"], appointment["day"],
                              tuple(f"{CHAMPIONSHIP}/{p}" for p in item["scope"]), (), ("scotland",), "whole")
                rules.append(SourceRule(a, "championshipAppointmentTable", appointment["url"]))
    return tuple(dict.fromkeys(rules))


def read_endings(row, original_words, revised_words):
    """Keep the original statutory wording and mark the bounded cases we resolved."""
    endings = []
    for path, wording in original_words.items():
        if not ENDING.search(wording):
            continue
        owner = row["act"]
        unchanged = revised_words is not None and revised_words.get(path) == wording
        boundary = None
        if unchanged and re.fullmatch(r"This Act ceases to have effect on \d{1,2} [A-Za-z]+ \d{4}\.", wording):
            day, = printed_date(wording)
            boundary = Ending("onDay", day)
        endings.append({"path": f"{owner}/{path}", "wording": wording, "same_in_dated_edition": unchanged,
                        "whole_act_boundary": asdict(boundary) if boundary else None})
    return endings


def path_index(rules):
    by_root = defaultdict(set)
    for index, rule in enumerate(rules):
        for root in rule.authority.included:
            by_root[root].add(index)
    return by_root


def indexed_application():
    """Keep explicit geographic qualifications associated with the actual target and clause."""
    hints = defaultdict(set)
    with gzip.open(PRIOR / "commencement-stages.jsonl.gz", "rt", encoding="utf-8") as file:
        for line in file:
            record = json.loads(line)
            claim = record.get("claim", {})
            path, clause = claim.get("path"), claim.get("clause")
            if not (path and clause):
                continue
            raw = [{k: v for k, v in fields.items() if k.endswith("TerritorialApplication")}
                   for fields in (record["attributes"], record["stage_record"]["attributes"])]
            if any(raw):
                hints[path, clause].add(geography(*raw))
    return hints


def scoped_authority(authority, lineage, applications):
    scopes = next((found for path in lineage if (found := applications.get((path, authority.clause)))), None)
    if not scopes:
        return authority
    allowed = tuple(t for t in TERRITORIES if any(scope is not None and t in scope for scope in scopes)
                    and (authority.territories is None or t in authority.territories))
    return replace(authority, territories=allowed)


def scope_covers(a: Authority, query: str, territory: str) -> bool:
    return (any(within(root, query) for root in a.included) and
            not any(overlapping(query, root) for root in a.excluded) and
            (a.territories is None or territory in a.territories))


def read_start(extent, whole, by):
    if extent == "outsidePublishedExtent":
        return ("outsidePublishedExtent",)
    if extent == "unresolvedExtent":
        return ("extentUnresolved",)
    if len(whole) > 1:
        return ("conflictingWholeDates",)
    if whole:
        day = whole[0]
        if by and by[0] < day:
            return ("conflictingWholeAndRemainderDates",)
        return ("wholeStartScheduled" if day > REVIEW_DAY else "wholeStarted", day)
    if by:
        return ("remainderScheduled" if by[0] > REVIEW_DAY else "fullyStartedBy", by[0])
    return ("noWholeAuthorityLocated",)


def read_ordinary(start, ending, outstanding):
    status = start[0]
    if status == "outsidePublishedExtent":
        return (status,)
    if status not in {"wholeStarted", "fullyStartedBy", "wholeStartScheduled"}:
        return ("startNeedsReview",)
    if outstanding:
        return ("laterEffectNeedsReview",)
    if status == "wholeStartScheduled":
        return (status,)
    if ending is None:
        return ("startedWithNoApplicableEndingLocated",)
    if ending.day < REVIEW_DAY:
        return ("endedUnderReviewedRule",)
    if ending.day == REVIEW_DAY:
        if ending.boundary == "beginsDay":
            return ("endedUnderReviewedRule",)
        if ending.boundary == "onDay":
            return ("endingBoundaryNeedsReview",)
    return ("scheduledEnding", ending)


def query_extent(current, original, prior):
    territory = prior["territory"]
    variants = current or original
    if prior["edition_reading"] == "outsideExtent":
        return "outsidePublishedExtent"
    if not variants or any(v["extent"] is None for v in variants):
        return "unresolvedExtent"
    if all(territory in v["extent"] for v in variants):
        return "insidePublishedExtent"
    if all(territory not in v["extent"] for v in variants):
        return "outsidePublishedExtent"
    return "unresolvedExtent"


def project(row, rules, by_root, material, applications, ending, scope_cases, reading_cases):
    owner, path, territory = row["act"], row["path"], row["territory"]
    original, current = material
    extent = query_extent(current.get(path), original.get(path), row)
    lineage = tuple(ancestors(path, owner))
    active = tuple(sorted({key for root in lineage for key in by_root[root]})) if row["in_original"] else ()
    direct_sources = []
    dates = set(row["corroborated_dates"]) | set(row["dates_from_clauses_with_differing_feed_dates"])
    remainder = set(row["remainder_appointments"])
    if extent == "insidePublishedExtent":
        for key in active:
            a = scoped_authority(rules[key].authority, lineage, applications)
            covers = scope_covers(a, path, territory)
            scope_cases[a, path, territory, covers] += 1
            if covers:
                direct_sources.append(key)
                (dates if a.quality == "whole" else remainder).add(a.day)
    dates, remainder = tuple(sorted(dates)), tuple(sorted(remainder))
    start = read_start(extent, dates, remainder)
    later = bool(row["later_effects"] or row["unresolved_targets_in_act"])
    ordinary = read_ordinary(start, ending, later)
    reading_cases[extent, dates, remainder, ending, later, start, ordinary] += 1
    return {"act": owner, "path": path, "territory": territory, "extent_reading": extent,
            "whole_days": dates, "remainder_days": remainder, "primary_authority_indexes": direct_sources,
            "recorded_start_days": row["corroborated_dates"],
            "statutory_start_days_where_feed_differed": row["dates_from_clauses_with_differing_feed_dates"],
            "edition_reading": row["edition_reading"], "reported_later_effects": later,
            "start": start, "ordinary": tuple(asdict(item) if isinstance(item, Ending) else item for item in ordinary)}


def address_segments(cases):
    labels = set()
    for (a, path, _, _) in cases:
        for address in (path, *a.included, *a.excluded):
            labels.update(address.split("/"))
    require("" not in labels, "A scope authority uses an empty address segment")
    return tuple(sorted(labels))


def lean_ending(ending):
    return f"(.{ending.boundary} {day_term(ending.day)})"


def lean_tagged(value):
    tag, *arguments = value
    if not arguments:
        return f".{tag}"
    argument, = arguments
    term = lean_ending(argument) if isinstance(argument, Ending) else day_term(argument)
    return f"(.{tag} {term})"


def reading_term(extent, whole, remainder, ending, outstanding, start, ordinary, count):
    whole_text = "[" + ", ".join(map(day_term, whole)) + "]"
    remainder_text = "[" + ", ".join(map(day_term, remainder)) + "]"
    return (f"(.{extent}, {whole_text}, {remainder_text}, {lean_optional(ending, lean_ending)}, "
            f"{str(outstanding).lower()}, {lean_tagged(start)}, {lean_tagged(ordinary)}, {count})")


def check_witnesses(files):
    def check(item):
        path, receipt = item
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        return receipt

    with ThreadPoolExecutor(max_workers=4) as pool:
        return list(pool.map(check, files))


def prove_scopes(cases, output, labels):
    ids = {label: index for index, label in enumerate(labels)}

    def encode(path):
        return str([ids[label] for label in path.split("/")])

    def scope(a):
        included = ", ".join(map(encode, a.included))
        excluded = ", ".join(map(encode, a.excluded))
        return f"⟨[{included}], [{excluded}], {lean_optional(a.territories, lean_list)}, .{a.quality}⟩"

    grouped = defaultdict(list)
    for (authority, path, territory, allowed), count in cases.items():
        grouped[authority].append((authority, path, territory, allowed, count))
    files = []
    for number, group in enumerate(batched(chain.from_iterable(grouped.values()), 256)):
        names = {authority: f"authority{index}" for index, authority in
                 enumerate(dict.fromkeys(authority for authority, *_ in group))}
        lines = [*HEADER, *(f"private def {name} : IndexedScope := {scope(a)}"
                            for a, name in names.items()), ""]
        rows = sum(count for *_, count in group)
        lines.append("private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [")
        lines.append(",\n".join(f"  ({names[authority]}, {encode(path)}, .{territory}, {str(allowed).lower()}, {count})"
                                for authority, path, territory, allowed, count in group))
        lines.extend(["]", "", "example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧",
                      f"    (cases.map (fun (_, _, _, _, count) => count)).sum = {rows} := by decide +kernel", ""])
        path = output / f"Scope{number:04d}.lean"
        path.write_text("\n".join(lines), encoding="utf-8")
        files.append((path, {"file": path.name, "rows": rows, "cases": len(group), "sha256": digest(path)}))
    return check_witnesses(files)


def prove_readings(cases, output):
    signature = ("TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × "
                 "Bool × StartReading × OrdinaryReading × Nat")
    review_day = day_term(REVIEW_DAY)
    test = (f"fun (extent, whole, rest, endAt, later, start, ordinary, _) => "
            f"readStart {review_day} extent whole rest == start && readOrdinary {review_day} start endAt later == ordinary")
    files = []
    for number, group in enumerate(batched(cases.items(), 96)):
        rows = sum(count for _, count in group)
        body = ",\n".join(f"  {reading_term(*case, count)}" for case, count in group)
        path = output / f"Timeline{number:04d}.lean"
        path.write_text("\n".join([*HEADER, f"private def cases : List ({signature}) := [", body, "]", "",
                                 f"example : cases.all ({test}) = true ∧",
                                 (f"    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = {rows} "
                                  ":= by decide +kernel"), ""]), encoding="utf-8")
        files.append((path, {"file": path.name, "rows": rows, "cases": len(group), "sha256": digest(path)}))
    return check_witnesses(files)


def reconcile(output, expected):
    prior = load_json(PRIOR / "coverage.json")
    require(prior["as_of"] == REVIEW_DAY, "The preceding assessment has a different date")
    for path, signature in prior["ledger_hashes"].items():
        require(digest(PRIOR / path) == signature, f"Preceding assessment ledger differs at {path}")
    primary = load_json(PRIMARY_RECEIPT)
    require(prior["input_hashes"][str(PRIMARY_RECEIPT)] == digest(PRIMARY_RECEIPT),
            "The primary commencement receipt has changed")
    acts = {r["act"]: r for r in primary["acts"]}
    previous = {r["act"]: r for r in prior["acts"]}
    sources = OfficialSources(CACHE / "official", offline=True)
    default_statutes, applications = legal_defaults(sources), indexed_application()
    scope_cases, reading_cases, totals = Counter(), Counter(), Counter()
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="lifecycle-", dir=output.parent) as temp:
        work = Path(temp)
        summaries = []
        with json_lines(work / "lifecycle.jsonl.gz") as write, gzip.open(
                PRIOR / "provisions.jsonl.gz", "rt", encoding="utf-8") as file:
            for owner, group in groupby(map(json.loads, file), key=lambda row: row["act"]):
                act = acts[owner]
                original = pinned(sources, act["authority"])
                dated = pinned(sources, previous[owner]["sources"]["dated"]) if previous[owner]["sources"]["dated"] else None
                require(read_assent(original)["day"] == act["assent"]["day"], f"Royal Assent changed for {owner}")
                original_words = {p: plain(" ".join(b)) for p, b in source_words(original, owner).items()}
                revised = {p: plain(" ".join(b)) for p, b in source_words(dated, owner).items()} if dated else None
                endings = read_endings(act, original_words, revised)
                calendar_endings = tuple(Ending(**e["whole_act_boundary"]) for e in endings if e["whole_act_boundary"])
                require(len(calendar_endings) <= 1, f"Multiple whole-Act calendar endings at {owner}")
                rules = act_rules(act, previous[owner], default_statutes, provisions(original), sources)
                by_root = path_index(rules)
                orig_paths = publication(original, owner, dated=False)
                current_paths = publication(dated, owner, dated=True) if dated else {}
                counts = Counter()
                for row in group:
                    result = project(row, rules, by_root, (orig_paths, current_paths), applications,
                                     calendar_endings[0] if calendar_endings else None, scope_cases, reading_cases)
                    counts["rows"] += 1
                    counts[f"start_{result['start'][0]}"] += 1
                    counts[f"ordinary_{result['ordinary'][0]}"] += 1
                    if not result["recorded_start_days"] and not result["statutory_start_days_where_feed_differed"]:
                        counts["new_whole_dates"] += int(bool(result["whole_days"]))
                    write(result)
                totals.update(counts)
                summaries.append({"act": owner, "counts": dict(counts), "endings": endings,
                                  "sources": previous[owner]["sources"], "rules": [asdict(r) for r in rules]})
        require(len(summaries) == len(acts) and set(acts) == {s["act"] for s in summaries}
                and totals["rows"] == sum(x["rows"] for x in prior["proofs"] if x["file"].startswith("Editions")),
                "The lifecycle ledger does not cover the previous cohort")
        proofs = work / "proofs"
        proofs.mkdir()
        labels = address_segments(scope_cases)
        json_file(work / "address-segments.json", labels)
        witnesses = prove_scopes(scope_cases, proofs, labels) + prove_readings(reading_cases, proofs)
        result = {"as_of": REVIEW_DAY, "counts": dict(totals), "acts": summaries, "proofs": witnesses,
                  "input_hashes": {str(p): digest(p) for p in (MODEL, PRIMARY_RECEIPT, PRIOR / "coverage.json", Path(__file__))},
                  "official_source_hashes": sources.used, "lifecycle_sha256": digest(work / "lifecycle.jsonl.gz"),
                  "address_segments_sha256": digest(work / "address-segments.json"),
                  "in_force_denominator": None}
        result["input_hashes"] = {str(Path(p).relative_to(Path.cwd())) if Path(p).is_absolute() else p: sha
                                  for p, sha in result["input_hashes"].items()}
        result = json.loads(json.dumps(result))
        require(expected is None or result == expected, "Primary lifecycle replay differs")
        json_file(work / "coverage.json", result)
        output.mkdir(exist_ok=True)
        (output / "proofs").mkdir(exist_ok=True)
        for path in proofs.iterdir():
            path.replace(output / "proofs" / path.name)
        for name in ("coverage.json", "address-segments.json", "lifecycle.jsonl.gz"):
            (work / name).replace(output / name)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = reconcile(args.output, load_json(args.expect) if args.expect else None)
    print(json.dumps(result["counts"], indent=2))


if __name__ == "__main__":
    main()
