"""Reconstruct section 1(1) appointments and their affected provision scopes."""

import argparse
import re
from collections import Counter
from datetime import date
from pathlib import Path

from .bulk import json_file
from .clml import plain
from .commencement_catalogue import OWNER_ALIAS, START, dates_at_start, source_words
from .financial_repeal_proofs import verify_appointments
from .financial_scope import (
    CRR,
    FSMA_2000,
    OWNER_PREFIX,
    PART,
    SCOPE_SOURCE,
    UNIT_START,
    Titles,
    crr_source_order,
    known_identity,
    linked_identities,
    paths_within,
    target_prefix,
)
from .primary_scope import write_rows
from .reul_audit import AS_OF, RESULT, plate_text
from .reul_dashboard import FSMA, named_appointment_sources, read_dashboard
from .sources import CACHE, LEG, META, OfficialSources, identifier

ANNOTATION = re.compile(
    r"S\. 1\(1\) in force at (\d+)\.(\d+)\.(\d{4}) for specified purposes by S\.I\. "
    r"(\d{4})/(\d+), reg\. (\d+)\(a\)"
)
REVOCATION_PREFIX = re.compile(r"^(?:,\s*the (?:revocation|repeal) of|,?\s*so far as revoking)\s*", re.IGNORECASE)
APPOINTMENT_PARAGRAPHS = re.compile(r"\bparagraphs? ((?:\([a-z]\)(?:, |(?: and | to ))?)+)", re.IGNORECASE)
POINT_HEADER = re.compile(r"^in (.+?)[—–]$", re.IGNORECASE)
OMIT_UNDER_937 = "uksi/2013/1388"
OMISSION_ORDER = "uksi/2023/937"
EFFECTIVE_EDITION = {"uksi/2023/779", "uksi/2023/936", "uksi/2025/873", "uksi/2026/682"}
REGULATED_ACTIVITIES_ORDER = "uksi/2001/544"
DECISION = "eudn/2014/908"
MISCITED_REGULATION = "eur/2014/908"
TITLED_SOURCES = (
    (REGULATED_ACTIVITIES_ORDER, "made"), ("uksi/2023/1346", "made"), ("uksi/2022/1080", "made"),
    ("uksi/2022/1223", "made"), ("uksi/2003/1476", "made"), ("uksi/2024/1204", "made"),
    ("uksi/2021/5", "made"), ("uksi/2023/1258", "made"), (DECISION, "adopted"),
)
DC_TITLE = "{http://purl.org/dc/elements/1.1/}title"
REMAINDER_SOURCES = {
    ("uksi/2025/1078", "regulation/10/b"): [
        ("uksi/2025/1078", "regulation/9/d/i"), ("uksi/2025/1078", "regulation/9/d/ii"),
    ],
    ("uksi/2026/174", "regulation/2/b/i"): [
        ("uksi/2026/45", f"schedule/part/1:entry:{n}") for n in (3, 4, 5)
    ],
    ("uksi/2026/682", "regulation/2/b/i"): [
        ("uksi/2025/873", "regulation/4/b/ix/aa"), ("uksi/2025/873", "regulation/4/b/ix/bb"),
    ],
    ("uksi/2026/682", "regulation/2/b/ii"): [("uksi/2025/873", "regulation/4/b/x")],
}


def made_day(capture):
    nodes = list(capture.root.iter(META + "Made"))
    if len(nodes) != 1:
        raise ValueError(f"Expected a single making date in {capture.url}")
    return date.fromisoformat(nodes[0].get("Date", ""))


def appointed_paragraphs(words):
    group = APPOINTMENT_PARAGRAPHS.search(words)
    if group is None:
        raise ValueError(f"Missing specified scope in {words!r}")
    letters = re.findall(r"\(([a-z])\)", group[1])
    if " to " in group[1]:
        if len(letters) != 2 or letters[0] > letters[1]:
            raise ValueError(f"Unexpected scope range in {words!r}")
        return [chr(i) for i in range(ord(letters[0]), ord(letters[1]) + 1)]
    return letters


def schedule_blocks(capture, schedule_part=None):
    matches = [
        node for node in capture.root.iter(LEG + ("Part" if schedule_part else "Schedule"))
        if node.get("id") == (f"schedule-part-{schedule_part}" if schedule_part else "schedule")
    ]
    if len(matches) != 1:
        raise ValueError(f"Expected a single revocation schedule scope at {capture.url}")
    body = matches[0] if schedule_part else matches[0].find(LEG + "ScheduleBody")
    for i, block in enumerate(body.iter(LEG + "Text"), 1):
        source_part = f"schedule/part/{schedule_part}" if schedule_part else "schedule"
        yield f"{source_part}:entry:{i}", block


def next_sibling_children(words, path):
    return [(key, value[0]) for key, value in words.items()
            if key.startswith(path + "/") and key.count("/") == path.count("/") + 1 and value]


def printed_fragments(wording, base):
    range_words = re.fullmatch(r"in (.+?) the words from “([^”]+)” to “([^”]+)”", wording, re.IGNORECASE)
    if range_words and (anchors := paths_within(range_words[1], base)):
        return [], [{"path": anchors[0], "from": range_words[2], "through": range_words[3]}]
    definitions = re.fullmatch(r"in (.+?), the definitions of (.+)", wording, re.IGNORECASE)
    if definitions and (anchors := paths_within(definitions[1], base)):
        names = re.findall(r"“([^”]+)”", definitions[2])
        return [], [{"path": anchors[0], "definitions": names}]
    main, separator, after = wording.partition(" and the words after point ")
    if separator and (paths := paths_within(main, base)):
        return paths, [{"path": paths[-1][:-1], "after_point": after}]
    return None


def detailed_crr_paths(body, base):
    """The subordinate roman designators in the two own-funds provisions."""
    roman_points = ("i", "ii", "iia", "iib", "iic")
    if base == ("article", "81") and body == "paragraph 1(a)(i) to (iic), (b) and (c)":
        stem = (*base, "1")
    elif re.fullmatch(r"in Article 82 \(.+\), points \(a\)\(i\) to \(iic\), \(b\) and \(c\)", body, re.IGNORECASE):
        stem = ("article", "82")
    else:
        return None
    return [(*stem, "a", point) for point in roman_points] + [(*stem, "b"), (*stem, "c")]


def target_row(stage, part, address, wording, titles, crr_order, *, owner=None, base=(), links=()):
    body = wording.strip(" ,.;")
    body = re.sub(r"^(?:the )?remaining provisions of ", "", body, flags=re.IGNORECASE)
    qualifier = "remaining" if wording.strip().lower().startswith("the remaining provisions of ") else "ordinary"
    if re.search(r"\bto the extent that it is not (?:already )?revoked\b", body, re.IGNORECASE):
        qualifier = "remaining"
        body = re.split(r"\s+to the extent that it is not ", body, maxsplit=1, flags=re.IGNORECASE)[0]
    target_title = None
    fragments = []
    boundary = re.split(r"\s+except for\s+", body, maxsplit=1, flags=re.IGNORECASE)
    if len(boundary) == 2:
        target_title, body = boundary
        owner = titles.resolve(target_title)
        paths = paths_within(body)
        scope = "except" if paths else "unresolved"
    elif owner:
        paths = paths_within(body, base, crr_order if owner == CRR else ())
        if not paths and owner == CRR:
            paths = detailed_crr_paths(body, base)
        if not paths and (parts := printed_fragments(body, base)):
            paths, fragments = parts
        scope = "only" if paths or fragments else "unresolved"
    else:
        anchor, target_title = target_prefix(body)
        anchor = re.sub(r"\s+of,\s+and\s+", " and ", anchor, flags=re.IGNORECASE)
        owner = titles.resolve(target_title)
        paths = paths_within(anchor, source_order=crr_order if owner == CRR else ()) if anchor else []
        scope = ("only" if paths else "unresolved") if anchor else "whole"
        if not owner and not anchor and UNIT_START.match(body):
            scope = "unresolved"
    return {
        "order": stage["order"], "stage": stage["regulation"], "day": stage["day"], "act_schedule_part": part,
        "address": address, "printed_text": wording, "title": target_title, "item": owner,
        "scope": scope, "paths": paths or [], "fragments": fragments, "qualifier": qualifier,
        "citation_candidates": links, "prior_omission_day": None,
    }


def nested_targets(words, address, text, stage, part, titles, crr_order, owner, base):
    children = next_sibling_children(words, address)
    if children:
        heading = POINT_HEADER.fullmatch(text)
        anchors = paths_within(heading[1], base) if heading else None
        if not owner or not anchors or len(anchors) != 1:
            raise ValueError(f"Unresolved nested provision scope at {stage['order']} {address}")
        for path, wording in children:
            yield from nested_targets(words, path, wording, stage, part, titles, crr_order, owner, anchors[0])
    else:
        yield target_row(stage, part, address, text, titles, crr_order, owner=owner, base=base)


def revocation_rows(capture, words, stage, scope_path, titles, crr_order):
    lead = words[scope_path][0]
    part = PART.match(lead)
    if part is None:
        raise ValueError(f"Expected a Schedule 1 Part at {capture.url} {scope_path}")
    remainder = REVOCATION_PREFIX.sub("", lead[part.end():]).strip()
    if remainder.startswith("("):
        # The heading can repeat Schedule 1's title before the operative words.
        _, _, remainder = remainder.partition(")")
        remainder = REVOCATION_PREFIX.sub("", remainder).strip()
    schedule = SCOPE_SOURCE.search(remainder)
    if not schedule:
        schedule = re.search(r" (?:listed in|specified in) the schedule to these regulations", remainder, re.IGNORECASE)
    if schedule:
        source_part = schedule[1] if schedule.lastindex else None
        owner = CRR if "Capital Requirements Regulation" in remainder[:schedule.start()] else None
        base = ()
        for path, block in schedule_blocks(capture, source_part):
            text = plain("".join(block.itertext()))
            if heading := POINT_HEADER.fullmatch(text):
                anchors = paths_within(heading[1])
                if not owner or not anchors or len(anchors) != 1:
                    raise ValueError(f"Could not read the scope header at {capture.url} {path}: {text}")
                base = anchors[0]
                continue
            row = target_row(stage, int(part[1]), path, text, titles, crr_order, owner=owner, base=base,
                             links=linked_identities(block))
            yield row
            if base and text.endswith("."):
                base = ()
        return

    children = next_sibling_children(words, scope_path)
    if children:
        heading = OWNER_PREFIX.sub("", remainder.strip(" —–;"))
        # A heading such as "the following instruments" sets a list boundary.
        known_container, instrument = target_prefix(heading)
        ident = titles.resolve(instrument) if instrument else None
        base = paths_within(known_container) if ident and known_container else ()
        if known_container and (base is None or len(base) != 1):
            raise ValueError(f"Unresolved scope container at {capture.url} {scope_path}")
        for path, text in children:
            yield from nested_targets(words, path, text, stage, int(part[1]), titles, crr_order,
                                      ident, base[0] if base else ())
    else:
        yield target_row(stage, int(part[1]), scope_path, remainder, titles, crr_order)


def stages_of(capture, item, titles, crr_order):
    words = source_words(capture, item)
    for path, passages in words.items():
        if path.startswith("regulation/1/"):
            for text in passages:
                alias = OWNER_ALIAS.fullmatch(text)
                if alias and (owner := titles.resolve(alias["title"])):
                    titles.add(alias["alias"], owner)
    for path, body in words.items():
        if not re.fullmatch(r"regulation/\d+/a", path) or not body or not body[0].startswith("section 1(1)"):
            continue
        regulation = path.rsplit("/", 1)[0]
        header = words[regulation][0]
        lead = START.search(header)
        if not lead:
            raise ValueError(f"Missing start day at {capture.url} {regulation}")
        timing, rest, clock = dates_at_start(header[lead.end():], regulation, made_day(capture), {})
        if rest or clock:
            raise ValueError(f"Unexpected qualification in {header!r}")
        selected = appointed_paragraphs(body[0])
        available = [key.rsplit("/", 1)[1] for key, text in next_sibling_children(words, regulation)
                     if PART.match(text)]
        if selected != available:
            raise ValueError(f"Section 1(1) appointment and Schedule 1 paragraphs differ at {capture.url} {path}")
        stage = {"order": item, "regulation": regulation, "day": timing.day, "date_wording": header,
                 "scope_wording": body[0], "paragraphs": selected}
        rows = [row for key in selected
                for row in revocation_rows(capture, words, stage, f"{regulation}/{key}", titles, crr_order)]
        yield stage, rows


def verify_annotations(capture, stages):
    annotations = set()
    for marker in capture.root.iter(LEG + "Commentary"):
        if marker.get("Type") != "I":
            continue
        label = plain("".join(marker.itertext()))
        if not label.startswith("S. 1(1) in force"):
            continue
        match = ANNOTATION.match(label)
        if not match:
            raise ValueError(f"Unhandled section 1(1) commencement annotation: {label}")
        d, m, y, year, number, reg = match.groups()
        annotations.add((f"uksi/{year}/{number}", f"regulation/{reg}", date(int(y), int(m), int(d)).isoformat()))
    adopted = {(stage["order"], stage["regulation"], stage["day"]) for stage in stages
               if stage["day"] <= str(AS_OF)}
    if annotations != adopted:
        raise ValueError(f"Section 1(1) timing disagreement: {sorted(annotations ^ adopted)}")
    return len(annotations)


def apply_omission(sources, original_rows):
    amendment = sources.document(OMISSION_ORDER, "made")
    day, rest, clock = dates_at_start(
        plate_text(amendment, "regulation-1-1").split("come into force ", 1)[1],
        "regulation/1/1", made_day(amendment), {},
    )
    targets = [row for row in original_rows
               if row["order"] == "uksi/2023/779" and row["stage"] == "regulation/3" and row["item"] == OMIT_UNDER_937]
    if len(targets) != 1:
        raise ValueError("No. 3 amendment target could not be identified in the made No. 1 schedule")
    row = targets[0]
    change = plate_text(amendment, "regulation-2")
    if rest or clock or day.day >= row["day"] or f"omit “{row['printed_text']}”" not in change:
        raise ValueError("No. 3 order does not support omission before the original appointment")
    revised = sources.document(row["order"], day.day)
    revised_items = [plain("".join(block.itertext())) for _, block in schedule_blocks(revised)]
    if row["printed_text"] in revised_items:
        raise ValueError("The cited 2013 item is still present in the revised No. 1 schedule")
    row["prior_omission_day"] = day.day
    row["omission_order"] = OMISSION_ORDER
    row["omission_wording"] = change


def statutory_scope_evidence(sources, rows):
    # Check the word-level targets against the applicable earlier text.
    older_article = sources.document(f"{CRR}/article/18", "2025-12-31")
    current_definitions = sources.document(f"{REGULATED_ACTIVITIES_ORDER}/article/72J", str(AS_OF))
    article_382 = sources.document(f"{CRR}/article/382", str(AS_OF))
    fragments = [f for row in rows for f in row["fragments"]]
    fragment_targets = {
        ("article", "18", "1"): (older_article, "article-18-1"),
        ("article", "72j", "3"): (current_definitions, "article-72J-3"),
        ("article", "382", "4"): (article_382, "article-382-4"),
    }
    if {tuple(f["path"]) for f in fragments} != set(fragment_targets):
        raise ValueError("The scope of the word-level revocations differs from the reviewed cases")
    for fragment in fragments:
        capture, locator = fragment_targets[fragment["path"]]
        text = plate_text(capture, locator)
        if "from" in fragment and not 0 <= text.find(fragment["from"]) < text.find(fragment["through"]):
            raise ValueError(f"Unable to match the word range in {capture.url}")
        if "definitions" in fragment and not all(f"“{name}” means" in text for name in fragment["definitions"]):
            raise ValueError(f"Unable to match the named definitions in {capture.url}")
        if "after_point" in fragment:
            point = fragment["after_point"].strip("()")
            anchor = [node for node in capture.root.iter(LEG + "P3") if node.get("id") == f"{locator}--{point}"]
            if len(anchor) != 1:
                raise ValueError(f"Unable to match the point before the revoked words in {capture.url}")

    for article in ("81", "82"):
        capture = sources.document(f"{CRR}/article/{article}", "2025-12-31")
        labels = {plain("".join(n.itertext())).strip("()").lower() for n in capture.root.iter(LEG + "Pnumber")}
        labels.update(n.get("NumberOverride", "").strip("()").lower() for n in capture.root.iter(LEG + "ListItem"))
        pieces = {
            unit[-1] for row in rows if row["order"] == "uksi/2025/873" and row["item"] == CRR
            for unit in row["paths"] if unit[:2] == ("article", article) and len(unit) > (3 if article == "81" else 2)
        }
        if not {"i", "ii", "iia", "iib", "iic", "b", "c"} <= pieces <= labels:
            raise ValueError(f"Unable to match the earlier own-funds scope in {capture.url}")


def connect_remainders(rows):
    by_address = {(row["order"], row["address"]): row for row in rows}
    live = {(row["order"], row["address"]) for row in rows if row["qualifier"] == "remaining"}
    if live != set(REMAINDER_SOURCES):
        raise ValueError("An appointment to revoke the remainder needs an earlier-scope review")
    for key, sources in REMAINDER_SOURCES.items():
        row = by_address[key]
        references = []
        for source in sources:
            earlier = by_address[source]
            explicit_same_day = (
                "by virtue of regulation 3 of the Financial Services and Markets Act 2023 "
                "(Commencement No. 12 and Saving Provisions) Regulations 2026" in row["printed_text"]
                and earlier["order"] == "uksi/2026/45"
            )
            parent = row["paths"][0]
            earlier_units = earlier["paths"] + [fragment["path"] for fragment in earlier["fragments"]]
            if (earlier["item"] != row["item"] or earlier["prior_omission_day"]
                    or not earlier_units or any(path[:len(parent)] != parent for path in earlier_units)
                    or earlier["day"] > row["day"] or earlier["day"] == row["day"] and not explicit_same_day):
                raise ValueError(f"The linked appointment cannot supply the prior scope for {key}")
            references.append({"order": source[0], "address": source[1], "day": earlier["day"]})
        row["preceding_appointments"] = references


def read_savings(sources):
    expected = [
        ("uksi/2025/873", str(AS_OF), "regulation-5-1", "same effect as they had immediately before the revocation"),
        ("uksi/2025/873", str(AS_OF), "regulation-6-1", "any permission granted by the PRA"),
        ("uksi/2025/873", str(AS_OF), "regulation-6-1-b", "as if it were a notification"),
        ("uksi/2025/1293", "made", "regulation-2", "For regulation 6 substitute"),
        ("uksi/2025/1293", "made", "regulation-1-2", "day after the day on which they are made"),
        ("uksi/2026/682", "made", "regulation-1-3", "Regulation 3 comes into force on 1st January 2027"),
        ("uksi/2026/682", "made", "regulation-3", "except for the Capital Requirements Regulation Equivalence Directions 2020"),
        ("uksi/2025/1078", "made", "regulation-11-1", "5th June 2030"),
        ("uksi/2025/1078", "made", "regulation-11-1-b", "under FSMA 2000 in replacement"),
        ("uksi/2025/1078", "made", "regulation-11-2", "definition of “relevant enactment” in section 17(3)"),
        ("uksi/2025/1078", "made", "regulation-12-1", "first made before 19th January 2026"),
        ("uksi/2025/1078", "made", "regulation-12-2", "period for which it is valid under Article 12"),
        ("uksi/2025/1078", "made", "regulation-12-3", "regulation 49(1)"),
        ("uksi/2025/1078", "made", "regulation-12-3-b", "approved by the FCA in accordance with a direction of the Tribunal"),
        ("uksi/2026/45", "made", "regulation-8", "points (a) to (f) and (i) of Article 522(2)"),
    ]
    results = []
    for item, edition, locator, phrase in expected:
        capture = sources.document(item, edition)
        wording = plate_text(capture, locator)
        if phrase not in wording:
            raise ValueError(f"Unmatched saving at {capture.url} {locator}")
        results.append({"url": capture.url, "locator": locator, "wording": wording, "matched_phrase": phrase})
    return results


def dashboard_links(rows, titles, csv, download):
    by_item = {}
    for appointment in rows:
        by_item.setdefault(appointment["item"], []).append({
            "order": appointment["order"], "address": appointment["address"], "day": appointment["day"],
            "scope": appointment["scope"], "omitted_before_appointment": bool(appointment["prior_omission_day"]),
        })
    result = []
    for row in read_dashboard(csv, download):
        item = titles.resolve(row["title"])
        if row["financial_commencement_note"] or item in by_item:
            result.append({"dashboard_row": row["row"], "title": row["title"], "status": row["status"], "item": item,
                           "financial_note": row["financial_commencement_note"], "appointments": by_item.get(item, [])})
    return result


def named_schedule_rows(capture):
    rows = []
    for part in capture.root.iter(LEG + "Part"):
        part_id = part.get("id")
        if part_id not in {"schedule-1-part-1", "schedule-1-part-2"}:
            continue
        for index, block in enumerate(part.iter(LEG + "Text"), 1):
            title = plain("".join(block.itertext()))
            item = known_identity(title)
            links = linked_identities(block)
            if not item and len(links) == 1 and title.endswith(f"({links[0].removeprefix('uksi/')})"):
                item = links[0]
            if not item or item not in links:
                raise ValueError(f"Unable to identify Schedule 1 entry {part_id} {index} at {capture.url}")
            rows.append({"part": int(part_id[-1]), "row": index, "title": title, "item": item})
    return rows


def schedule_links(sources, appointments):
    item = f"{FSMA}/schedule/1"
    original = named_schedule_rows(sources.document(item, "enacted"))
    current = named_schedule_rows(sources.document(item, str(AS_OF)))
    if original != current:
        raise ValueError("The names or identifiers in Schedule 1 Parts 1 and 2 differ between editions")
    by_item = {}
    for row in appointments:
        if row["act_schedule_part"] <= 2 and not row["prior_omission_day"]:
            by_item.setdefault((row["act_schedule_part"], row["item"]), []).append(row)
    if by_item.keys() - {(row["part"], row["item"]) for row in current}:
        raise ValueError("An appointment to revoke under Part 1 or Part 2 names an item absent from the Part")
    for row in current:
        linked = by_item.get((row["part"], row["item"]), [])
        elapsed = [a for a in linked if a["day"] <= str(AS_OF)]
        if any(a["scope"] == "whole" for a in elapsed):
            classification = "whole_appointment_took_effect"
        elif elapsed:
            classification = "partial_appointment_took_effect"
        elif linked:
            classification = "future_appointment_only"
        else:
            classification = "no_appointment_in_reviewed_orders"
        row["appointment_class"] = classification
        row["appointments"] = [
            {"order": a["order"], "address": a["address"], "day": a["day"], "scope": a["scope"]} for a in linked
        ]
    return current


def linked_decision_discrepancy(sources, rows):
    appointed = [row for row in rows if row["item"] == DECISION and row["order"] == "uksi/2026/682"]
    if len(appointed) != 1 or appointed[0]["address"] != "regulation/2/d":
        raise ValueError("The No. 15 decision could not be matched by title")
    order = sources.document(appointed[0]["order"], "made")
    clause = next(node for node in order.root.iter() if node.get("id") == "regulation-2-d")
    notes = {note.get("id"): note for note in order.root.iter(LEG + "Footnote")}
    notes_in_clause = [notes[ref.get("Ref")] for ref in clause.iter(LEG + "FootnoteRef")]
    wrong = [note for note in notes_in_clause if MISCITED_REGULATION in linked_identities(note)]
    source = sources.document(MISCITED_REGULATION, "adopted")
    if len(wrong) != 1 or "908/2014" not in source.root.findtext(f".//{DC_TITLE}", ""):
        raise ValueError("The official evidence for the No. 15 footnote differs")
    return {"operative_item": DECISION, "footnote_target": MISCITED_REGULATION,
            "clause": order.url, "wording": plain("".join(wrong[0].itertext()))}


def build(sources):
    inventory = named_appointment_sources(sources)
    schedule = sources.document(f"{FSMA}/schedule/1", str(AS_OF))
    titles = Titles()
    titles.read_schedule(schedule.root)
    titles.add("Financial Services and Markets Act 2000", FSMA_2000)
    for item, edition in TITLED_SOURCES:
        target = sources.document(item, edition)
        printed = target.root.findtext(f".//{DC_TITLE}", "")
        title = re.sub(r"\s*\((?:Text with EEA relevance|\d{4}/\d+/(?:EC|EU))\)", "", printed).strip()
        if not title or identifier(target.root.get("IdURI", "")) != item:
            raise ValueError(f"Unexpected primary title evidence at {target.url}")
        titles.add(title, item)
    titles.add("Capital Requirements Regulation", CRR)
    stages, rows = [], []
    crr_order = crr_source_order(sources.document(CRR, str(AS_OF)))
    for info in reversed(inventory):
        item = info["item"]
        made = sources.document(item, "made")
        for stage, scope_rows in stages_of(made, item, titles, crr_order):
            stages.append(stage)
            rows.extend(scope_rows)
        if item in EFFECTIVE_EDITION:
            current = sources.document(item, str(AS_OF))
            info["current_url"], info["current_sha256"] = current.url, current.digest
            original = source_words(made, item)
            revised = source_words(current, item)
            changed = sorted(key for key in original.keys() | revised.keys() if original.get(key) != revised.get(key))
            info["changed_addresses"] = changed
            stage_paths = [stage["regulation"] for stage in stages if stage["order"] == item]
            if any(path == scope or path.startswith(scope + "/") for path in changed for scope in stage_paths):
                raise ValueError(f"An appointment clause changed between source versions of {item}")
    apply_omission(sources, rows)
    count = verify_annotations(sources.document(f"{FSMA}/section/1", str(AS_OF)), stages)
    discrepancy = linked_decision_discrepancy(sources, rows)
    statutory_scope_evidence(sources, rows)
    if any(not row["item"] or row["scope"] == "unresolved" for row in rows):
        raise ValueError("A cited revocation entry still requires an identity or scope reading")
    connect_remainders(rows)
    return inventory, stages, rows, count, discrepancy, titles


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--csv", type=Path, default=CACHE / "reul-dashboard/final.csv")
    parser.add_argument("--output", type=Path, default=RESULT / "financial-revocation")
    parser.add_argument("--work", type=Path, default=CACHE / "financial-repeal/proofs")
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    inventory, stages, rows, counts, discrepancy, titles = build(sources)
    savings = read_savings(sources)
    crosswalk = dashboard_links(rows, titles, args.csv, args.download)
    schedule_coverage = schedule_links(sources, rows)
    batches = verify_appointments(rows, args.work, args.jobs)
    args.output.mkdir(parents=True, exist_ok=True)
    write_rows(args.output / "appointment-ledger.jsonl.gz", rows)
    write_rows(args.output / "dashboard-crosswalk.jsonl.gz", crosswalk)
    write_rows(args.output / "named-schedule-crosswalk.jsonl.gz", schedule_coverage)
    json_file(args.output / "sources-and-stages.json", {
        "review_day": str(AS_OF), "instruments": inventory, "appointments": stages,
        "reconciled_annotation_count": counts, "source_hashes": sources.used, "footnote_discrepancy": discrepancy,
    })
    json_file(args.output / "saving-sources.json", savings)
    json_file(args.output / "proof-receipt.json", {
        "batches": batches, "records": len(rows),
        "proofs": sum(batch["proofs"] for batch in batches),
    })
    print(Counter((row["scope"], bool(row["item"])) for row in rows))
    print(f"{len(stages)} stages, {len(rows)} appointment records")


if __name__ == "__main__":
    main()
