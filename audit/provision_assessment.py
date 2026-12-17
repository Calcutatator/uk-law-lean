"""Reconcile 2026 provision commencement, dated wording and subsequent effects."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from dataclasses import asdict, dataclass, replace
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from .appointed_commencement import NUMBER
from .bulk import json_file
from .bulk_inputs import digest
from .clml import official_path, plain
from .collect_effects import effects_in_entry
from .commencement_catalogue import order_extent, source_words
from .primary_commencement import AS_OF, ORDERS, cited_roots
from .primary_commencement import OUTPUT as PRIMARY
from .provision_changes import exact_record_path
from .provision_commencement import (
    QUALIFIED_ATTRIBUTES,
    atomic_label_path,
    day_term,
    effect_record,
)
from .provision_versions import (
    EXTENT,
    TERRITORIES,
    edition,
    index_variants,
    lean_list,
    read_in,
)
from .recovered_appointments import provisions, require
from .sources import ATOM, CACHE, LEG, META, OPEN_SEARCH, OfficialSources

PRIMARY_RECEIPT = PRIMARY / "commencements.json"
OUTPUT = PRIMARY.parent / "provision-assessment"
CRIMINAL_FINANCES_REVIEW = PRIMARY.parent / "primary-2017" / "criminal-finances-commencement" / "sources.json"
REVIEW_DAY = str(AS_OF)
MODEL = Path("UKLaw/Interpretation/ProvisionAssessment.lean")
APPOINTMENTS = Path("UKLaw/Interpretation/AppointedCommencement.lean")
GEOGRAPHY = ("AffectedExtent", "AffectedEffectsExtent", "AffectingEffectsExtent",
             "AffectedTerritorialApplication", "AffectingTerritorialApplication")
NON_GEOGRAPHIC = set(QUALIFIED_ATTRIBUTES) - set(GEOGRAPHY)
RANGE_END = re.compile(r"\s*[-–]\s*")
PART = re.compile(rf"(?:Sch\.?\s+(?P<schedule>{NUMBER})\s+)?Pt\.?\s+(?P<part>{NUMBER})", re.IGNORECASE)
LIST_SUFFIX = re.compile(r"\(([a-zA-Z0-9]+)\)")
SUBSTANTIVE_LIMIT = re.compile(
    r"\b(?:except|apart from|unless|subject to|so far as|to the extent|only for|for the purposes? of)\b", re.IGNORECASE)
DISPLAY = {"displayedWording": "displayed", "prospective": "prospective", "outsideExtent": "outsideExtent"}
ANNOTATION_DATE = re.compile(r"(?P<label>.+?) in force at (?P<day>\d{1,2})\.(?P<month>\d{1,2})\."
                             r"(?P<year>\d{4}), see ", re.IGNORECASE)
# These clauses use "other provisions" relative to the preceding express commencement rules.
REST_OF_ACT = {
    ("asp/2026/11", "section/14/2"): ("section/14/1", ("section/14", "section/15")),
    ("nia/2026/1", "section/18/2"): ("section/18/1", ("section/5",)),
    ("nia/2026/2", "section/12/2"): ("section/12/1", tuple(f"section/{n}" for n in (2, 3, 4, 5, 6, 7, 10))),
    ("ukpga/2026/12", "section/5/4"): ("section/5/3", ("section/2", "section/5", "section/6")),
    ("ukpga/2026/28", "section/4/2"): ("section/4/1", ("section/1/2", "section/2/2", "section/4")),
}


@dataclass(frozen=True)
class Authority:
    clause: str
    day: str
    included: tuple[str, ...]
    excluded: tuple[str, ...]
    territories: tuple[str, ...] | None
    quality: str


@dataclass(frozen=True)
class Stage:
    path: str | None
    clause: str | None
    day: str
    territories: tuple[str, ...] | None
    quality: str


def within(parent: str, child: str) -> bool:
    return parent == child or child.startswith(parent + "/")


def overlapping(left: str, right: str) -> bool:
    return within(left, right) or within(right, left)


def ancestors(path: str, owner: str):
    while within(owner, path):
        yield path
        path = path.rpartition("/")[0]


def wholly_covers(authority: Authority, record: Stage) -> bool:
    return (authority.quality != "qualified" and bool(record.territories)
            and any(within(root, record.path) for root in authority.included)
            and not any(overlapping(record.path, root) for root in authority.excluded)
            and (authority.territories is None or all(t in authority.territories for t in record.territories)))


def agreement(record: Stage, candidates: tuple[Authority, ...]) -> str:
    if record.path is None:
        return "targetUnresolved"
    if not record.day:
        return "dateUnresolved"
    linked = [a for a in candidates if a.clause == record.clause]
    if not linked:
        return "authorityUnreviewed"
    if record.quality == "qualified":
        return "scopeUnresolved"
    same_day = [a for a in linked if record.day == a.day]
    if not same_day:
        return ("dateDisagreement" if any(a.quality == record.quality and wholly_covers(a, record) for a in linked)
                else "scopeUnresolved")
    covering = [a for a in same_day if wholly_covers(a, record)]
    if not covering:
        return "scopeUnresolved"
    if record.quality == "whole" and any(a.quality == "whole" for a in covering):
        return "wholeStartAgrees"
    return "remainderStartAgrees"


def geography(*attributes: dict) -> tuple[str, ...] | None:
    scopes = []
    for fields in attributes:
        for field in GEOGRAPHY:
            raw = plain(fields.get(field, ""))
            if not raw or raw.casefold() == "same as affected":
                continue
            codes = re.split(r"\s*\+\s*", raw)
            if not all(code in EXTENT for code in codes):
                return None
            scopes.append({EXTENT[code] for code in codes})
    return tuple(t for t in TERRITORIES if all(t in scope for scope in scopes)) if scopes else None


def scoped_stage(effect, row: dict, stage: dict, target: str | None) -> Stage:
    attrs = (row["attributes"], stage["attributes"])
    restricted = (any(plain(fields.get(k, "")).casefold() not in {"", "none", "same as affected"}
                      for fields in attrs for k in NON_GEOGRAPHIC)
                  or effect.find(META + "Savings") is not None
                  or stage["commencing_savings"]
                  or stage["commencing_refs"])
    quality = stage["qualification"]
    if restricted or quality not in {"whole", "remainder"}:
        quality = "qualified"
    day = "" if stage["invalid_date"] or stage["prospective"] else stage["day"]
    return Stage(target, row["affecting_path"], day, geography(*attrs), quality)


def range_targets(owner: str, label: str, refs: list[dict], index) -> tuple[str, ...]:
    """Require the words, tagged endpoints and order in the Act to agree."""
    ranges = [ref for ref in refs if ref["up_to"] and ref["tag"].endswith("Range")]
    pieces = RANGE_END.split(label)
    if len(ranges) != 1 or len(pieces) != 2:
        return ()
    first, last = pieces
    lower = range_endpoint(owner, first)
    if not lower:
        return ()
    if last.startswith("("):
        if not re.search(r"\([a-z0-9]+\)$", first, re.IGNORECASE):
            return ()
        last = re.sub(r"\([a-z0-9]+\)$", last, first, flags=re.IGNORECASE)
    else:
        prefix = re.sub(r"[0-9]+[a-z]*$", "", first, flags=re.IGNORECASE)
        last = prefix + last
    upper = range_endpoint(owner, last)
    if (ranges[0]["path"], ranges[0]["up_to"]) != (lower, upper) or not upper:
        return ()
    if any((ref["up_to"] or ref["path"] not in {lower, upper} and not
            (ref["path"].startswith(owner + "/") and within(ref["path"], lower) and within(ref["path"], upper)))
           for ref in refs if ref is not ranges[0]):
        return ()
    siblings = [p for p in index.paths if p.rpartition("/")[0] == lower.removeprefix(owner + "/").rpartition("/")[0]]
    left, right = lower.removeprefix(owner + "/"), upper.removeprefix(owner + "/")
    if left not in siblings or right not in siblings or siblings.index(left) >= siblings.index(right):
        return ()
    return tuple(f"{owner}/{path}" for path in siblings[siblings.index(left):siblings.index(right) + 1])


def range_endpoint(owner: str, label: str) -> str | None:
    singular = re.sub(r"^ss\.", "s.", label, flags=re.IGNORECASE)
    # Some notices pad section numbers with zeros. Tagged endpoints still have
    # to agree with the resulting address and exist in the original Act.
    singular = re.sub(r"^(s\.)\s*0*(?=[0-9])", r"\1 ", singular, flags=re.IGNORECASE)
    return atomic_label_path(owner, singular)


def sibling_targets(owner: str, label: str, refs: list[dict], addresses: set[str]) -> tuple[str, ...]:
    suffix = label.find("(")
    if suffix < 0 or any(not ref["path"] or ref["up_to"] or ref["tag"].endswith("Range") for ref in refs):
        return ()
    labels = LIST_SUFFIX.findall(label[suffix:])
    if "".join(f"({value})" for value in labels) != label[suffix:]:
        return ()
    wanted = {ref["path"] for ref in refs}
    for shared in range(len(labels) - 1):
        prefix = label[:suffix] + "".join(f"({value})" for value in labels[:shared])
        parent = atomic_label_path(owner, prefix)
        if not parent:
            continue
        siblings = tuple(f"{parent}/{value}" for value in labels[shared:])
        if (all(path in addresses and path in wanted for path in siblings)
                and len(set(siblings)) == len(siblings)
                and all(any(path == child or (path.startswith(owner + "/") and within(path, child))
                            for child in siblings) for path in wanted)):
            return siblings
    return ()


def targets(effect, row: dict, index, addresses: set[str]) -> tuple[tuple[str, ...], str]:
    owner, label, refs = row["affected_act"], plain(row["affected_label"]), row["affected_refs"]
    path, basis = exact_record_path(owner, label, refs, effect.find(META + "AffectedProvisions"))
    if path == owner or path in addresses:
        return (path,), basis
    if match := PART.fullmatch(label):
        part = f"part/{match['part']}"
        if match["schedule"]:
            part = f"schedule/{match['schedule']}/{part}"
        linked = f"{owner}/{part}"
        if (part in index.parts and linked in {r["path"] for r in refs} and
                all(not ref["up_to"] and ref["path"].startswith(owner + "/") and within(ref["path"], linked)
                    for ref in refs)):
            return tuple(f"{owner}/{p}" for p in (part, *index.parts[part])), "linkedPartAndItsSections"
    if siblings := sibling_targets(owner, label, refs, addresses):
        return siblings, "linkedSiblings"
    members = range_targets(owner, label, refs, index)
    if members and all(p in addresses for p in members):
        return members, "linkedRangeInStructuralOrder"
    if path:
        enclosing = next((p for p in ancestors(path, owner) if p in addresses), None)
        if enclosing:
            return (enclosing,), "ancestorOfUnconfirmedAddress"
    return (), "unresolved"


def pinned(sources: OfficialSources, row: dict):
    capture = sources.read(row["url"])
    require(capture.digest == row["sha256"], f"Source changed at {capture.url}")
    return capture


def raw_effects(sources: OfficialSources, feed: dict):
    require(feed["complete"], f"Incomplete official changes feed {feed['path']}")
    position = 1
    for page in feed["pages"]:
        capture = pinned(sources, page)
        entries = capture.root.findall(ATOM + "entry")
        require(capture.root.tag == ATOM + "feed" and len(entries) == page["entries"]
                and int(capture.root.findtext(OPEN_SEARCH + "totalResults", "-1")) == feed["total_reported"]
                and int(capture.root.findtext(OPEN_SEARCH + "startIndex", "-1")) == page["start"]
                and page["start"] in {position, 0} and (page["start"] == position or not entries),
                f"Feed page no longer matches pinned inventory {capture.url}")
        elements = [(entry.findtext(ATOM + "id"), effect) for entry in entries for effect in effects_in_entry(entry)]
        require(len(elements) == page["effect_entries"], f"Unexpected effect count for {capture.url}")
        for offset, (entry, effect) in enumerate(elements, 1):
            yield capture.url, offset, entry, effect
        position += len(entries)
    require(position == feed["total_reported"] + 1, f"Feed ended before the reported total for {feed['path']}")


def primary_scope(row: dict, reading: dict, index) -> tuple[tuple[str, ...], tuple[str, ...], str]:
    owner, clause, scope = row["act"], reading["clause"], reading["scope"]
    wording = row["authority_text"].get(clause, "")
    role = reading["rule"]["role"]
    if role != "commencement" or clause in row["current_authority_differences"]:
        return (), (), "qualified"
    if scope["kind"] in {"wholeAct", "structural"} and SUBSTANTIVE_LIMIT.search(wording):
        return (), (), "qualified"
    if scope["kind"] == "wholeAct":
        return (owner,), (), "whole"
    if scope["kind"] == "structural":
        return tuple(f"{owner}/{p}" for p in scope["targets"]), (), "whole"
    if (rest := REST_OF_ACT.get((owner, clause))) and scope["kind"] == "remainder":
        sibling, excluded = rest
        preceding = re.split(r"\b(?:comes?|shall come|are to come|come) into (?:force|operation)\b",
                             row["authority_text"][sibling], maxsplit=1, flags=re.IGNORECASE)[0].strip()
        require(set(cited_roots(preceding.replace(", this section", " and this section").replace(
            "(2), and", "(2) and"), sibling, index)) == set(excluded),
            f"The expressly excluded scope requires review at {owner}/{sibling}")
        return (owner,), tuple(f"{owner}/{p}" for p in excluded), "whole"
    verb = re.search(r"\b(?:comes?|are to come) into (?:force|operation)\b", wording, re.IGNORECASE)
    if verb and scope["kind"] == "qualifiedList" and not SUBSTANTIVE_LIMIT.search(wording):
        members = tuple(dict.fromkeys(root for paths in scope["resolved_members"].values() for root in paths))
        if members:
            return tuple(f"{owner}/{p}" for p in members), (), "whole"
    return (), (), "qualified"


def reviewed_repeated_appointments(owner, orders, sources):
    """Keep the original order reading and avoid a second start for a reviewed overlap."""
    if owner != "ukpga/2017/22" or not CRIMINAL_FINANCES_REVIEW.is_file():
        return {}
    review = json.loads(CRIMINAL_FINANCES_REVIEW.read_bytes())
    items = {order["item"]: order for order in orders}
    if not review["orders"].keys() <= items.keys():
        return {}
    require(review["as_of"] == REVIEW_DAY and review["act"] == owner, "The Criminal Finances review covers another edition")
    for instrument, checked in review["orders"].items():
        order = items[instrument]
        edition = order["appointment_edition"]
        require(edition == {key: checked[key] for key in ("url", "sha256")}
                and order["order_change_feed"] == checked["changes"] and not order["later_order_effects"],
                f"The reviewed commencement order has changed at {instrument}")
        pinned(sources, edition)
    first, repeated = "uksi/2017/991", "uksi/2018/78"
    first_day, repeated_day = (review["orders"][instrument]["day"] for instrument in (first, repeated))
    require(first_day < repeated_day, "The reviewed commencement order sequence has changed")
    targets = {f"schedule/1/paragraph/{number}" for number in review["whole_dates"]}
    earlier = [stage for stage in items[first]["appointments"] if stage["clause"] in ("regulation/2/k", "regulation/2/l")]
    later = [stage for stage in items[repeated]["appointments"] if stage["clause"] == "regulation/3/aa"]
    require(all(stage["day"] == first_day and not (stage["requirements"] or stage["excluded"] or stage["remainder"])
                for stage in earlier)
            and targets == {path for stage in earlier for path in stage["included"]}
            and all(stage["day"] == repeated_day and not (stage["requirements"] or stage["excluded"] or stage["remainder"])
                    for stage in later)
            and targets <= {path for stage in later for path in stage["included"]},
            "The reviewed repeated appointment scope differs")
    for path in targets:
        before, = (stage["territories"] for stage in earlier if path in stage["included"])
        after, = (stage["territories"] for stage in later if path in stage["included"])
        require(before is None or after is not None and set(after) <= set(before),
                f"The later appointment has a wider territory at {path}")
    return {(repeated, "regulation/3/aa"): targets}


def authorities(row: dict, orders: list[dict], index, sources: OfficialSources):
    owner = row["act"]
    bindings = defaultdict(list)
    repeated = reviewed_repeated_appointments(owner, orders, sources)

    def add(source, clause, day, included, excluded, territories, quality):
        authority = Authority(clause, day, included, excluded,
                              None if territories is None else tuple(territories), quality)
        if all(a != authority for a, _ in bindings[clause]):
            bindings[clause].append((authority, source))

    for reading in row["readings"]:
        if reading["clause"] is None or reading["outcome"][0] != "dated":
            continue
        included, excluded, quality = primary_scope(row, reading, index)
        add(row["authority"], f"{owner}/{reading['clause']}", reading["outcome"][2],
            included, excluded, None, quality)
        for member, roots in reading["scope"].get("resolved_members", {}).items():
            if roots and quality == "whole":
                add(row["authority"], f"{owner}/{member}", reading["outcome"][2],
                    tuple(f"{owner}/{p}" for p in roots), (), None, "whole")
    for appointment in row["whole_act_appointments"]:
        source = appointment["authority"]
        item = appointment["item"]
        try:
            extent = order_extent(source_words(pinned(sources, source), item), appointment["clause"])
        except ValueError as exc:
            if not str(exc).startswith("Unresolved extent "):
                raise
            appointment["territorial_review"] = str(exc)
            continue
        add(source, f"{item}/{appointment['clause']}", appointment["day"], (owner,), (), extent,
            "whole" if appointment["scope"] == "the Act" else "remainder")
    for order in orders:
        if not order.get("appointments"):
            continue
        source = order.get("dated_order_xml", order["order_xml"])
        pinned(sources, source)
        for stage in order["appointments"]:
            if not stage["day"]:
                continue
            already_started = repeated.get((order["item"], stage["clause"]), ())
            included = tuple(f"{owner}/{p}" for p in stage["included"] if p not in already_started)
            excluded = tuple(f"{owner}/{p}" for p in stage["excluded"])
            if not included:
                continue
            quality = "qualified" if stage["requirements"] else ("remainder" if stage["remainder"] else "whole")
            for clause in dict.fromkeys((stage["clause"], stage["date_clause"])):
                add(source, f"{order['item']}/{clause}", stage["day"], included, excluded, stage["territories"], quality)
    return bindings


def live_later_change(record: dict) -> bool:
    stages = record["stages"]
    return not stages or any(stage["invalid_date"] or stage["prospective"] or not stage["day"]
                             or stage["day"] <= REVIEW_DAY for stage in stages)


def indexed_effects(sources, row, feed, index, addresses, bindings, stage_stream, change_stream, stage_cases):
    owner = row["act"]
    whole, remainder, corrections, changes, change_descendants = (defaultdict(list) for _ in range(5))
    unresolved_changes = []
    counters = Counter()
    captured_starts = []
    for page, offset, entry, element in raw_effects(sources, feed):
        record = effect_record(element, AS_OF)
        require(record["affected_act"] == owner, f"Effect names a different affected Act at {page}")
        roots, basis = targets(element, record, index, addresses)
        source = (page, offset, entry)
        if record["type"].casefold() != "coming into force":
            name = record["attributes"].get("URI") or entry
            territories = geography(record["attributes"])
            review_at_snapshot = live_later_change(record)
            change_stream({"location": source, "targets": roots, "target_basis": basis,
                           "record": record, "review_at_snapshot": review_at_snapshot})
            counters["later_effects"] += 1
            if not review_at_snapshot:
                counters["later_effects_dated_after_snapshot"] += 1
                continue
            if not roots:
                counters["unresolved_later_effect_targets"] += 1
                unresolved_changes.append((name, territories))
            for root in roots:
                changes[root].append((name, territories))
                for parent in tuple(ancestors(root, owner))[1:]:
                    change_descendants[parent].append((name, territories))
            continue
        captured_starts.append(record)
        if basis == "ancestorOfUnconfirmedAddress":
            roots = ()
        authority, authority_basis = exact_record_path(record["affecting_act"], record["affecting_label"],
                                                      record["affecting_refs"], element.find(META + "AffectingProvisions"))
        matched_record = {**record, "affecting_path": authority}
        candidates = tuple(a for a, _ in bindings.get(authority, ()))
        for number, stage in enumerate(record["stages"], 1):
            counters["publisher_stages"] += 1
            for root in roots or (None,):
                claim = scoped_stage(element, matched_record, stage, root)
                applied = agreement(claim, candidates)
                reviewed = (tuple(dict.fromkeys(a.day for a in candidates
                                               if a.clause == claim.clause and a.quality == "whole"
                                               and wholly_covers(a, claim)))
                            if claim.path and claim.quality == "whole" else ())
                stage_cases[claim, candidates, applied, reviewed] += 1
                counters[applied] += 1
                reference = (record["attributes"].get("URI") or entry, number)
                if applied in {"wholeStartAgrees", "remainderStartAgrees"}:
                    evidence = (claim.day, claim.territories, reference)
                    (whole if applied == "wholeStartAgrees" else remainder)[root].append(evidence)
                elif applied == "dateDisagreement":
                    corrections[root].extend((day, claim.territories, reference) for day in reviewed)
                stage_stream({
                    "act": owner, "location": source, "stage": reference, "target_basis": basis,
                    "authority_basis": authority_basis, "claim": asdict(claim), "agreement": applied,
                    "reviewed_whole_dates": reviewed,
                    "attributes": record["attributes"], "stage_record": stage,
                })
        if not record["stages"]:
            counters["publisher_records_without_stage"] += 1
            stage_stream({"act": owner, "location": source, "attributes": record["attributes"],
                          "target_basis": basis, "targets": roots, "agreement": "noPublishedStage"})
    require(captured_starts == row["publisher_commencements"], f"Commencement records changed for {owner}")
    counters["publisher_start_records"] = len(captured_starts)
    return whole, remainder, corrections, changes, change_descendants, unresolved_changes, counters


def publication(capture, owner: str, dated: bool):
    entries, _ = index_variants(capture.root, owner, "")
    paths = defaultdict(list)
    for path, uri, branch, variant, repeals in entries:
        paths[path].append({"uri": uri, "alternate": branch,
                            "readings": tuple(read_in(variant, REVIEW_DAY, t) for t in TERRITORIES) if dated else (),
                            "extent": variant.scope.extent, "retained_repeals": repeals})
    return paths


def future_annotations(capture, owner: str) -> dict[str, list[dict]]:
    notes = defaultdict(list)
    for node in capture.root.iter(LEG + "Commentary"):
        if node.get("Type") != "I":
            continue
        match = ANNOTATION_DATE.match(plain("".join(node.itertext())))
        links = [official_path(link.get("URI", "")) for link in node.iter(LEG + "CitationSubRef")]
        if not match or not (path := atomic_label_path(owner, match["label"])) or len(links) != 1:
            continue
        try:
            day = date(int(match["year"]), int(match["month"]), int(match["day"])).isoformat()
        except ValueError:
            continue
        if day > REVIEW_DAY and links[0].startswith(owner + "/"):
            notes[path].append({"id": node.get("id"), "day": day, "authority": links[0]})
    return notes


def compare_edition(dates: tuple[str, ...], view: str, later_change: bool) -> str:
    if view == "outsideExtent":
        return "outsidePublishedExtent"
    if not dates:
        return "noCorroboratedDate"
    if len(dates) > 1:
        return "moreThanOneDate"
    if later_change:
        return "laterEffectNeedsReview"
    if view == "unavailable":
        return "datedAuthorityWithoutEdition"
    if view == "displayed" and dates[0] <= REVIEW_DAY:
        return "dateAndWordingAgree"
    if view == "prospective" and dates[0] > REVIEW_DAY:
        return "dateAndProspectiveWordingAgree"
    if view == "displayedWithFutureAnnotation" and dates[0] > REVIEW_DAY:
        return "dateAndFutureAnnotationAgree"
    return "dateAndWordingDiffer"


def project(owner, indexed_original, indexed_current, dated, annotations, evidence, stream, cases):
    whole, remainder, corrections, changes, descendants, unresolved, counters = evidence
    counters["original_provisions"] = len(indexed_original)
    counters["dated_provisions"] = len(indexed_current)
    counters["dated_edition_available"] = int(dated)
    counters["distinct_provisions"] = len(indexed_original.keys() | indexed_current.keys())
    for path in sorted(indexed_original.keys() | indexed_current.keys()):
        lineage = tuple(ancestors(path, owner))
        # A match to the original Act's parent does not establish a start date for wording inserted later.
        original_lineage = lineage if path in indexed_original else (path,)
        candidates = [stage for parent in original_lineage for stage in whole.get(parent, ())]
        caps = [stage for parent in original_lineage for stage in remainder.get(parent, ())]
        corrected = [stage for parent in original_lineage for stage in corrections.get(parent, ())]
        later = [effect for parent in lineage for effect in changes.get(parent, ())]
        later.extend(descendants.get(path, ()))
        for offset, territory in enumerate(TERRITORIES):
            revised = indexed_current.get(path, ())
            readings = tuple(sorted({variant["readings"][offset] for variant in revised}))
            view = (DISPLAY.get(readings[0], "other") if len(readings) == len(revised) == 1
                    else ("other" if dated else "unavailable"))
            starts = tuple(sorted({day for day, scope, _ in candidates if territory in scope}))
            reviewed_dates = tuple(sorted({day for day, scope, _ in corrected if territory in scope}))
            dates = tuple(sorted(set(starts) | set(reviewed_dates)))
            notes = tuple(n for n in annotations.get(path, ()) if dates == (n["day"],))
            if view == "displayed" and notes:
                view = "displayedWithFutureAnnotation"
            available_caps = tuple(sorted({day for day, scope, _ in caps if territory in scope}))
            relevant = sorted({effect for effect, scope in later if scope is None or not scope or territory in scope})
            outstanding = sorted({effect for effect, scope in unresolved
                                  if scope is None or not scope or territory in scope})
            result = compare_edition(dates, view, bool(relevant or outstanding))
            cases[dates, view, bool(relevant or outstanding), result] += 1
            counters[result] += 1
            stream({"act": owner, "path": path, "territory": territory, "in_original": path in indexed_original,
                    "dated_wording": readings, "edition_reading": view, "corroborated_dates": starts,
                    "dates_from_clauses_with_differing_feed_dates": reviewed_dates,
                    "conflicting_start_records": sorted({key for _, scope, key in corrected if territory in scope}),
                    "future_annotations": notes,
                    "remainder_appointments": available_caps,
                    "start_records": sorted({key for _, scope, key in candidates if territory in scope}),
                    "remainder_records": sorted({key for _, scope, key in caps if territory in scope}),
                    "later_effects": relevant, "unresolved_targets_in_act": outstanding, "result": result})
    return counters


def lean_text(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def lean_paths(paths: tuple[str, ...]) -> str:
    return "[" + ", ".join(map(lean_text, paths)) + "]"


def lean_optional(value, render) -> str:
    return "none" if value is None else f"(some {render(value)})"


def stage_term(stage: Stage, candidates: tuple[Authority, ...], result: str, reviewed: tuple[str, ...], count: int) -> str:
    authorities = []
    for a in candidates:
        scope = f"⟨{lean_paths(a.included)}, {lean_paths(a.excluded)}⟩"
        authorities.append(f"⟨{lean_text(a.clause)}, {day_term(a.day)}, {scope}, "
                           f"{lean_optional(a.territories, lean_list)}, .{a.quality}⟩")
    fields = (lean_optional(stage.path, lean_text), lean_optional(stage.clause, lean_text),
              lean_optional(stage.day or None, day_term), lean_optional(stage.territories, lean_list), f".{stage.quality}")
    return f"(⟨{', '.join(fields)}⟩, [{', '.join(authorities)}], .{result}, [{', '.join(map(day_term, reviewed))}], {count})"


def compact_stage_cases(cases):
    paths = set()
    authorities = set()
    for stage, candidates, *_ in cases:
        paths.update(path for path in (stage.path, stage.clause) if path is not None)
        authorities.update(candidates)
    for authority in authorities:
        paths.update((authority.clause, *authority.included, *authority.excluded))
    labels = sorted({part for path in paths for part in path.split("/")})
    codes = {label: str(number) for number, label in enumerate(labels)}
    encoded = {path: "/".join(codes[part] for part in path.split("/")) for path in paths}
    encoded_authorities = {authority: replace(authority, clause=encoded[authority.clause],
                            included=tuple(encoded[path] for path in authority.included),
                            excluded=tuple(encoded[path] for path in authority.excluded)) for authority in authorities}
    compact = {}
    for (stage, candidates, result, reviewed), count in cases.items():
        record = replace(stage, path=encoded.get(stage.path), clause=encoded.get(stage.clause))
        readings = tuple(encoded_authorities[authority] for authority in candidates)
        # A bijection on slash-delimited labels preserves exact matches and ancestry.
        # Also compare every applicable coverage test before giving the facts to Lean.
        require(stage.path is None or all(wholly_covers(a, stage) == wholly_covers(b, record)
                for a, b in zip(candidates, readings, strict=True)), f"Stage scope changed under encoding at {stage.path}")
        require(agreement(record, readings) == result, f"Stage agreement changed under encoding at {stage.path}")
        compact[record, readings, result, reviewed] = count
    require(len(compact) == len(cases), "Stage address encoding merged distinct cases")
    return compact, labels


def edition_term(days, view, later, result, count) -> str:
    return f"([{', '.join(map(day_term, days))}], .{view}, {str(later).lower()}, .{result}, {count})"


def prove(cases, type_name: str, signature: str, test: str, weight: str, render, directory: Path,
          *, kernel_group_size: int = 96, workers: int = 4) -> list[dict]:
    cases = list(cases.items())
    files = []
    for start in range(0, len(cases), 96):
        batch = cases[start:start + 96]
        rows = sum(count for _, count in batch)
        path = directory / f"{type_name}{start // 96:03d}.lean"
        checks = []
        for offset in range(0, len(batch), kernel_group_size):
            group = batch[offset:offset + kernel_group_size]
            group_rows = sum(count for _, count in group)
            name = "cases" if len(batch) <= kernel_group_size else f"cases{offset // kernel_group_size}"
            data = ",\n".join(f"  {render(*case, count)}" for case, count in group)
            checks.append(f"private def {name} : List ({signature}) := [\n{data}\n]\n\n"
                          f"example : {name}.all ({test}) = true ∧\n"
                          f"    ({name}.map ({weight})).sum = {group_rows} := by decide +kernel\n")
        path.write_text(
            "import UKLaw.Interpretation.ProvisionAssessment\n\n"
            "open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment\n\n"
            "set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n\n" + "\n".join(checks), encoding="utf-8")
        files.append((path, {"file": path.name, "sha256": digest(path), "cases": len(batch), "rows": rows}))

    def check(file):
        path, receipt = file
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        return receipt

    with ThreadPoolExecutor(max_workers=workers) as pool:
        return list(pool.map(check, files))


@contextmanager
def json_lines(path: Path):
    with path.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as stream:
        def append(record):
            stream.write((json.dumps(record, ensure_ascii=False, sort_keys=True, separators=(",", ":")) + "\n").encode())
        yield append


def assess(output: Path, expected: dict | None):
    primary = json.loads(PRIMARY_RECEIPT.read_bytes())
    require(primary["as_of"] == REVIEW_DAY and primary["appointments_sha256"] == digest(ORDERS),
            "Primary commencement and appointment receipts differ")
    orders = defaultdict(list)
    for order in json.loads(ORDERS.read_bytes())["orders"]:
        orders[order.get("parent")].append(order)
    feeds = {f["path"]: f for f in [*primary["feed_intake"], *primary["feed_recoveries"]]}
    sources = OfficialSources(CACHE / "official", offline=True)
    stage_cases, edition_cases, totals = Counter(), Counter(), Counter()
    acts = []
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="provision-assessment-", dir=output.parent) as temp:
        work = Path(temp)
        ledgers = ("commencement-stages.jsonl.gz", "later-effects.jsonl.gz", "provisions.jsonl.gz")
        with json_lines(work / ledgers[0]) as stages, json_lines(work / ledgers[1]) as changes, \
                json_lines(work / ledgers[2]) as provisions_stream:
            for row in primary["acts"]:
                owner = row["act"]
                original = pinned(sources, row["authority"])
                current = pinned(sources, row["at_audit_date"])
                view = edition(current.root)
                if view:
                    require(view["act"] == owner and view["scope"] == "whole" and view["edition_selector"] == REVIEW_DAY,
                            f"Dated edition is not the whole Act at {current.url}")
                index = provisions(original)
                original_paths = publication(original, owner, dated=False)
                current_paths = publication(current, owner, dated=True) if view else {}
                addresses = original_paths.keys() | current_paths.keys() | {f"{owner}/{p}" for p in index.paths}
                binding = authorities(row, orders[owner], index, sources)
                evidence = indexed_effects(sources, row, feeds[f"/changes/affected/{owner}/data.feed"],
                                           index, addresses, binding, stages, changes, stage_cases)
                notes = future_annotations(current, owner) if view else {}
                counts = project(owner, original_paths, current_paths, bool(view), notes, evidence,
                                 provisions_stream, edition_cases)
                totals.update(counts)
                acts.append({"act": owner, "title": row["title"], "counts": dict(counts),
                             "sources": {"original": row["authority"], "dated": row["at_audit_date"] if view else None},
                             "authorities": [{"reading": asdict(a), "source": source}
                                             for values in binding.values() for a, source in values]})
        proofs = work / "proofs"
        proofs.mkdir()
        verified_stages = prove(stage_cases, "Stages", "RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat",
                                "fun (r, a, expected, dates, _) => reconcileStart r a == expected && "
                                "reviewedWholeDays r a == dates",
                                "fun (_, _, _, _, count) => count", stage_term, proofs)
        verified_editions = prove(edition_cases, "Editions", "List PlainDate × EditionReading × Bool × ProvisionReading × Nat",
                                  f"fun (days, text, later, expected, _) => "
                                  f"compareWithEdition {day_term(REVIEW_DAY)} days text later == expected",
                                  "fun (_, _, _, _, count) => count", edition_term, proofs)
        receipt = {"as_of": REVIEW_DAY, "acts": acts, "counts": dict(totals), "territories": TERRITORIES,
                   "ledger_hashes": {name: digest(work / name) for name in ledgers},
                   "official_source_hashes": sources.used,
                   "input_hashes": {str(path): digest(path) for path in
                                    (PRIMARY_RECEIPT, ORDERS, MODEL, APPOINTMENTS, Path(__file__).relative_to(Path.cwd()))},
                   "proofs": [*verified_stages, *verified_editions],
                   "in_force_denominator": None}
        receipt = json.loads(json.dumps(receipt))
        require(expected is None or receipt == expected, "Provision assessment replay differs")
        json_file(work / "coverage.json", receipt)
        output.mkdir(exist_ok=True)
        (output / "proofs").mkdir(exist_ok=True)
        for file in proofs.iterdir():
            file.replace(output / "proofs" / file.name)
        for name in (*ledgers, "coverage.json"):
            (work / name).replace(output / name)
    return receipt


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    receipt = assess(args.output, json.loads(args.expect.read_bytes()) if args.expect else None)
    print(json.dumps(receipt["counts"], indent=2))


if __name__ == "__main__":
    main()
