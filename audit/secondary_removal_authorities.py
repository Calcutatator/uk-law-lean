"""Compare whole-removal records with the legislation that gives them effect."""

import argparse
import json
import re
import subprocess
from collections import Counter
from datetime import date, timedelta
from itertools import batched
from pathlib import Path
from urllib.error import HTTPError
from xml.etree import ElementTree as ET

from .bulk_inputs import digest
from .clml import plain
from .clml_bulk import WHOLE_SCOPES, document_record
from .commencement_catalogue import source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .instrument_dates import DAY, calendar_day, interpret, parse_opening, title_key
from .local_act_prints import download_pdf
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date, write_rows
from .provision_commencement import day_term
from .published_inventory import historical_links
from .qualified_removals import (
    fiscal,
    making_assumption,
    preserve_application,
    secondary_dates,
    sentence_timing,
)
from .recovered_appointments import require
from .removal_evidence import prove_evidence
from .removal_scopes import (
    anchored_start,
    assembly_day,
    exact_start,
    footnote_target,
    other_table,
    packaging_date,
    table_authority,
)
from .secondary_effects import (
    BASE,
    CATALOGUE,
    CURRENT_CATALOGUE,
    OUTPUT,
    cohort_registrations,
    json_gzip,
)
from .secondary_removal_prints import WORK, read_print, reviewed_print
from .sources import ATOM, CACHE, LEG, OfficialSources, identifier, xml_url

CANDIDATES = OUTPUT / "incoming-effects.jsonl.gz"
COMPARISONS = {"uksi/2025/290", "uksi/2025/689", "uksi/2025/800"}
MODEL = Path("UKLaw/Interpretation/RemovalAuthority.lean")
CLOCK_MODEL = Path("UKLaw/Interpretation/CommencementClock.lean")
OWN_SUBJECT = r"(?:This (?:Order|Instrument|Scheme)|These (?:Regulations|Rules))"
EXPIRY = re.compile(rf"^{OWN_SUBJECT}\s+(?:shall\s+)?(?:expires?|ceases? to have effect) "
                    rf"(?P<boundary>at the end of|on) (?P<day>{DAY})\.$", re.IGNORECASE)
REVOCATION_LIST = re.compile(r"^(?:The following (?:instruments|regulations|orders|rules|provisions)|The following) "
                             r"(?:are|shall be) revoked\s*[:—–-]$", re.IGNORECASE)
NAMES_ACT = re.compile(rf"^(.+?)\s+(?:is|are|shall be) (?:hereby )?revoked(?: in its entirety)?(?: on (?P<day>{DAY}))?\.$", re.IGNORECASE)
NAMES_SCHEDULE_LIST = re.compile(
    rf"^The instruments listed in paragraph (\d+) of Schedule (\d+) are revoked(?: on (?P<day>{DAY}))?\.$", re.IGNORECASE)
REVOCATION_ANNOTATION = re.compile(r"\s+\(revoked\)$", re.IGNORECASE)
NI_NUMBER = re.compile(r"\s+\(S\.?\s*R\.?\s*(\d{4})\s*(?:/|No\.)\s*(\d+)\)\s*[.;]?$", re.IGNORECASE)
END_OF_WRITTEN_DAY = re.compile(rf"\bremains? in force until the end of {DAY}\.$", re.IGNORECASE)
OPENING = re.compile(r"^(?:article|regulation|rule|section)/[12](?:/|$)")
WHOLE_TERM = re.compile(r"^This Order has effect for a period of ([1-9][0-9]?) years? beginning with the day after "
                        r"the date on which it is made\.$", re.IGNORECASE)
TITLE_ALONE = re.compile(r"^The title of these Regulations is .+\.$", re.IGNORECASE)
TITLE_NEXT_START = re.compile(rf"^They come into force on (?P<day>{DAY})\.$", re.IGNORECASE)


def located_path(effect, owner):
    refs = [row for row in effect["affecting_refs"] if row["path"].startswith(f"{owner}/")]
    if not refs or any(row["up_to"] or row["tag"].endswith("Range") for row in refs):
        return ""
    paths = {row["path"].removeprefix(f"{owner}/") for row in refs}
    narrowest = max(paths, key=len)
    if any(narrowest != path and not narrowest.startswith(f"{path}/") for path in paths):
        return ""
    return narrowest


def catalogue_title(title):
    return title_key(REVOCATION_ANNOTATION.sub("", title))


def names_target(text, target, target_title):
    text = re.sub(r"[,;] and$", "", text)
    if number := re.search(r" \(S\.I\. (\d{4})/(\d+)\)$", text):
        if target != f"uksi/{number[1]}/{int(number[2])}":
            return False
        text = text[:number.start()]
    if number := NI_NUMBER.search(text):
        if target != f"nisr/{number[1]}/{int(number[2])}":
            return False
        text = text[:number.start()]
    return title_key(text) == target_title


def direct_revocation(words, path, target, target_title):
    for line in words.get(path, ()):
        if (match := NAMES_ACT.fullmatch(line)) and names_target(match[1], target, target_title):
            return {"shape": "named_revocation", "clause": path, "wording": line,
                    "written_day": match["day"] or ""}
        if names_target(line, target, target_title):
            for depth in range(len(path.split("/")) - 1, 0, -1):
                ancestor = "/".join(path.split("/")[:depth])
                headings = [p for p in words.get(ancestor, ()) if REVOCATION_LIST.fullmatch(
                    re.sub(r"^Subject to (?:savings |paragraph \(2\), )", "", p))]
                if len(headings) == 1:
                    authority = {"shape": "named_in_revocation_list", "clause": path, "wording": line,
                                 "operative_intro": ancestor, "operative_wording": headings[0]}
                    if headings[0].startswith("Subject to "):
                        authority["qualification"] = "subject_to_savings_or_exception"
                    return authority
    return None


def revocation_boundary(words, made, authority, *, extended=False):
    if authority.get("written_day"):
        return fixed_revocation_day(authority["clause"], authority["wording"], authority["written_day"])
    if schedule := re.fullmatch(r"schedule/(\d+)/paragraph/(\d+)", authority.get("operative_intro", "")):
        governing = [(path, line, match["day"]) for path, parts in words.items() for line in parts
                     if (match := NAMES_SCHEDULE_LIST.fullmatch(line)) and match[1] == schedule[2]
                     and match[2] == schedule[1]]
        if len(governing) == 1:
            path, line, written_day = governing[0]
            authority["governing_clause"] = path
            authority["governing_wording"] = line
            if written_day:
                return fixed_revocation_day(path, line, written_day)
            return original_start(words, made, path, extended=extended)
        return None
    return original_start(words, made, authority["clause"], extended=extended)


def fixed_revocation_day(path, wording, day_text):
    if day := calendar_day(day_text):
        return {"clause": path, "wording": wording, "day": day, "boundary": "onDay",
                "source": "dated_revocation_clause"}
    return None


def original_expiry(words, path):
    for line in words.get(path, ()):
        if (match := EXPIRY.fullmatch(line)) and (day := calendar_day(match["day"])):
            return {"clause": path, "wording": line, "shape": "self_expiry",
                    "boundary": "endsDay" if match["boundary"].casefold() == "at the end of" else "onDay",
                    "day": day}
        for clause in parse_opening(line):
            if clause.end_day:
                return {"clause": path, "wording": line, "shape": "self_expiry",
                        "boundary": "endsDay" if END_OF_WRITTEN_DAY.search(line) else "onDay",
                        "day": clause.end_day}
    return None


def original_start(words, made, revocation_path, *, extended=False):
    opening = [(path, line) for path, parts in words.items() if OPENING.match(path) for line in parts]
    readings = [(path, clause, interpret(clause, made, AS_OF)) for path, line in opening
                for clause in parse_opening(line)]
    if len(readings) == 1 and readings[0][2]["day"]:
        path, clause, reading = readings[0]
        return {"clause": path, "wording": clause.wording, "boundary": "onDay",
                "day": reading["day"], "source": "whole_start_as_made"}
    if extended and not readings:
        title, start = words.get("regulation/1/1", ()), words.get("regulation/1/2", ())
        if (len(title) == len(start) == 1 and TITLE_ALONE.fullmatch(title[0])
                and (match := TITLE_NEXT_START.fullmatch(start[0])) and (day := calendar_day(match["day"]))):
            return {"clause": "regulation/1/2", "wording": start[0], "boundary": "onDay",
                    "day": day, "source": "whole_start_as_made_after_title", "defined_subject": title[0]}
    # A fully named clause in a multi-stage opening can have its own start.
    # Stay with the exact regulation, rule or article number in the authority.
    if re.fullmatch(r"(?:article|regulation|rule)/\d+[a-zA-Z]?", revocation_path):
        label = " ".join(revocation_path.split("/"))
        match = re.compile(rf"^{re.escape(label)},?\s+on\s+{DAY}[.;]$", re.IGNORECASE)
        candidates = [(path, line) for path, line in opening if match.fullmatch(line)]
        if len(candidates) == 1:
            clause, wording = candidates[0]
            first, = printed_date(wording)
            return {"clause": clause, "wording": wording, "boundary": "onDay",
                    "day": first, "source": "provision_start_as_made"}
    return None


def read_source(sources, item, note):
    capture = sources.document(item, note["edition"])
    require(capture.digest == note["sha256"] and capture.url == note["url"], f"Source differs at {capture.url}")
    document = document_record(capture.root, AS_OF)
    words = source_words(capture, item) if document["scope"] in WHOLE_SCOPES else {}
    _, anchors = official_evidence(sources, {capture.url: capture.digest}, AS_OF)
    made, reason = verified_making_day(anchors.get(item, []), AS_OF)
    return words, made, {"edition": note["edition"], "scope": document["scope"],
                         "making_day": made.isoformat() if made else "", "making_evidence": reason,
                         "url": capture.url, "sha256": capture.digest}


def date_agreement(source, reported):
    if not source or not reported:
        return "evidenceNeeded"
    if source["boundary"] == "endsDay" and date.fromisoformat(reported) == date.fromisoformat(source["day"]) + timedelta(days=1):
        return "recordIsFirstDayAfterExpiry"
    return "sameNamedDay" if source["day"] == reported else "differentDay"


def duration_expiry(words, path, made):
    clauses = words.get(path, ())
    if not made or len(clauses) != 1 or not (term := WHOLE_TERM.fullmatch(clauses[0])):
        return None, None
    years = int(term[1])
    start = made + timedelta(days=1)
    try:
        last_day = start.replace(year=start.year + years) - timedelta(days=1)
    except ValueError:
        if (start.month, start.day) != (2, 29):
            raise
        last_day = start.replace(year=start.year + years, day=28)
    authority = {"clause": path, "wording": clauses[0], "shape": "fixed_period_from_day_after_making"}
    boundary = {"day": str(last_day), "boundary": "endsDay", "source": "fixed_period_from_day_after_making",
                "term": {"years": years, "making_day": str(made), "first_day": str(start)}}
    return authority, boundary


def check_record(effect, source_text, titles, unambiguous_titles, *, extended=False):
    subject, owner = effect["affected_act"], effect["affecting_act"]
    reported_days = {stage["day"] for stage in effect["stages"] if stage["day"]}
    reported = next(iter(reported_days)) if len(reported_days) == 1 else ""
    row = {
        "subject": subject, "authority": owner, "effect_uri": effect["attributes"]["URI"],
        "publisher_page": effect["page"], "publisher_page_sha256": effect["page_sha256"],
        "reported_dates": sorted(reported_days), "publisher_ending_day": reported,
        "reported_scope": effect["removal"]["reading"], "recorded_savings": effect["savings"],
        "source_clause": located_path(effect, owner),
    }
    words, made, source = source_text.get(owner, ({}, None, None))
    path = row["source_clause"]
    if source is None:
        reason = "original_source_pending"
    elif not words:
        reason = "original_text_not_in_xml"
    elif not path:
        reason = "no_single_cited_address"
    elif path not in words:
        reason = "cited_address_not_in_original_text"
    else:
        reason = "unsupported_original_end_wording"
    authority, boundary = None, None
    if path and owner == subject and effect["type"].casefold() != "revoked":
        if authority := original_expiry(words, path):
            boundary = {"day": authority["day"], "boundary": authority["boundary"], "source": "cessation_clause"}
        elif extended:
            authority, boundary = duration_expiry(words, path, made)
    elif (path and (title := titles.get(subject)) in unambiguous_titles
          and (authority := direct_revocation(words, path, subject, title))):
        boundary = revocation_boundary(words, made, authority, extended=extended)
    row.update(original=source, source_authority=authority, source_boundary=boundary,
               finding=("date_from_original" if boundary else "scope_from_original_date_requires_review")
               if authority else reason)
    row["date_agreement"] = date_agreement(boundary, reported)
    return row


def xml_record(row, sources, source_text, titles, unambiguous):
    item, subject, path = row["authority"], row["subject"], row["source_clause"]
    words, made, note = source_text[item]
    if not words or not path or item.startswith("ukpga/"):
        return row
    authority, boundary = row["source_authority"], row["source_boundary"]
    target, title = titles.get(subject), titles[item]
    if boundary:
        return row
    doc = sources.document(item, note["edition"])
    if path not in words and item == subject and path.startswith("article/"):
        other = path.replace("article/", "regulation/", 1)
        if (other in words and only_order(words, title) and (expiry := original_expiry(words, other))
                and expiry["wording"].startswith("This Order ")):
            row["address_review"] = "order_in_regulation_xml"
            authority = expiry
            boundary = {"day": expiry["day"], "boundary": expiry["boundary"], "source": "cessation_clause"}
    if not authority and item != subject and target in unambiguous:
        if path not in words and path.partition("/")[0] in ("paragraph", "article"):
            alternate = "section/" + path.partition("/")[2]
            if ((words.get("section/1") or words.get("section/1/1", ("",)))[0].startswith(
                    ("This Act of Sederunt may be cited as ", "This Order may be cited as "))
                    and (authority := direct_revocation(words, alternate, subject, target))):
                row["address_review"] = "subordinate_provision_in_section_xml"
        if path.startswith("schedule/"):
            authority = table_authority(doc.root, words, path, subject, target)
            if path == "schedule/2":
                authority = other_table(doc.root, words, subject, target)
        if item in {"uksi/2025/449", "uksi/2026/403", "nisr/2025/142"} and (citation := footnote_target(doc.root, path, subject)):
            wording, = words[path]
            if ((item.startswith("uksi/") and title_key(wording.removesuffix(" is revoked.")) == target.replace("revisionoftollorder", "revisionoftollsorder")
                 and wording.endswith(" is revoked.") and path == "article/3") or
                    (item.startswith("nisr/") and title_key(wording) == target.replace("northernireland", "")
                     and path == "regulation/7/b" and words["regulation/7"] == ("The following Regulations are revoked—",))):
                authority = {"shape": "footnoted_title_variant", "wording": wording, "clause": path, "footnote": citation}
                row["identity_review"] = {"issue": "shortened_table_title" if item.startswith("nisr/") else "title_singular_plural",
                                          "catalogue_key": target, "citation": citation}
        for line in words.get(path, ()):
            territorial = re.fullmatch(r"(.+) are revoked so far as they extend to (Scotland|England and Wales and Northern Ireland)\.", line)
            if territorial and names_target(territorial[1], subject, target):
                authority = {"shape": "territorial_revocation", "wording": line, "clause": path,
                             "territories": territorial[2].split(" and "), "qualification": "territorial"}
            if (m := re.fullmatch(r"(.+) \(“the first Regulations”\) are revoked\.", line)) and names_target(m[1], subject, target):
                authority = {"shape": "named_revocation", "wording": line, "clause": path}
    if authority and not boundary:
        governing = authority.get("governing_clause", authority["clause"])
        boundary = original_start(words, made, governing, extended=True) if not governing.startswith("schedule/") else None
        if not boundary:
            boundary = (exact_start(words, governing, made, title) or anchored_start(doc.root, words, made, title)
                        or assembly_day(item, words) or packaging_date(doc.root, words, made, authority))
    if authority:
        row.update(source_authority=authority, source_boundary=boundary, date_agreement=date_agreement(
            boundary, row["publisher_ending_day"]), finding="date_from_original" if boundary else
            "scope_from_original_date_requires_review")
    return row


def only_order(words, title):
    clauses = [c for line in words.get("regulation/1/1", ()) for c in parse_opening(line)]
    return len(clauses) == 1 and clauses[0].wording.startswith("This Order ") and title_key(clauses[0].cited_title) == title


def corroborate(row, sources):
    """Check editorial notes independently of the feed. Keep their evidence type distinct."""
    subject, owner = row["subject"], row["authority"]
    if (subject, owner) not in {("uksi/2026/96", "uksi/2026/142"), ("uksi/2026/609", "uksi/2026/953")}:
        return
    original = sources.document(subject, "made")
    dated = sources.document(subject, str(AS_OF))
    comments = [plain("".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary") if n.get("Type") == "F"]
    require(len(comments) == 1 and row["source_authority"] is not None, "Missing original revocation or dated annotation")
    comment = comments[0]
    election = subject == "uksi/2026/96"
    path = "article/1/1" if election else "regulation/2"
    clause, = source_words(original, subject)[path]
    scheduled, = printed_date(clause)
    match = re.fullmatch(r"(?:Order|Regulations) revoked \((\d+)\.(\d+)\.(\d{4})\) by (.+) \(S\.I\. (\d{4}/\d+)\), (.+)", comment)
    require(match and owner == "uksi/" + match[5] and match[6] == ("arts. 1(1), 2" if election else "reg. 7"),
            "The revised edition cites another instrument or provision")
    annotated = date(int(match[3]), int(match[2]), int(match[1])).isoformat()
    supporting = {"url": dated.url, "sha256": dated.digest, "annotation": comment, "day": annotated,
                  "subject_original_url": original.url, "subject_original_sha256": original.digest,
                  "original_clause": path, "scheduled_wording": clause, "scheduled": scheduled}
    row["dated_edition"] = supporting
    if election:
        require(row["source_boundary"]["day"] == annotated < scheduled, "The election revocation chronology differs")
    else:
        require(not row["source_boundary"] and annotated == row["original"]["making_day"] < scheduled,
                "The commencement regulations chronology differs")
        row["finding"] = "making_day_corroborated_by_dated_annotation"
        row["corroborated_date_agreement"] = date_agreement({"day": annotated, "boundary": "onDay"},
                                                           row["publisher_ending_day"])


def mark_evidence(rows):
    for row in rows:
        issue = row.get("identity_review", {}).get("issue")
        if issue in {"unregistered_feed_target", "feed_matches_footnote_but_not_operative_title"}:
            evidence = "differentSubject"
        elif issue in {"operative_title_competes_with_notice_and_footnote", "shortened_table_title", "title_singular_plural",
                      "operative_title_transposition", "operative_title_missing_word", "operative_title_shortened"}:
            evidence = "conflictingIdentity"
        elif row["subject"] == row["authority"] == "ssi/2026/291":
            evidence = "disputedPrint"
        elif row.get("corroborated_date_agreement"):
            evidence = "annotationOnly"
        elif not row["source_boundary"]:
            evidence = "unresolved"
        elif row["source_authority"].get("qualification") == "person_specific":
            evidence = "personSpecific"
        elif (row["source_authority"].get("qualification") or row["source_authority"].get("application")
              or row["source_authority"].get("opening_application") or row["recorded_savings"]):
            evidence = "qualified"
        elif issue:
            evidence = "namedDespiteFootnote"
        else:
            evidence = "originalClause"
        row["evidence_class"] = evidence


def printed_record(row, print_text, titles, unambiguous, work, effect):
    authority, boundary, source = reviewed_print(row, print_text, titles, unambiguous, work, effect)
    row.update(original=source, source_authority=authority, source_boundary=boundary,
               finding=("date_from_original" if boundary else "scope_from_original_date_requires_review")
               if authority else "printed_clause_needs_review")
    row["date_agreement"] = date_agreement(boundary, row["publisher_ending_day"])
    return row


def acquire_originals(capture, catalogue, effects, work=WORK):
    sources = OfficialSources(CACHE / "official", timeout=22)
    want = {row["affecting_act"] for row in effects}
    pages = {catalogue[item]["source_url"]: catalogue[item]["source_sha256"] for item in want}
    links = {}
    for url, checksum in pages.items():
        page = sources.read(url)
        require(page.digest == checksum, f"The official catalogue differs at {url}")
        for entry in page.root.findall(ATOM + "entry"):
            item = identifier(entry.findtext(ATOM + "id", ""))
            if item in want:
                links[item] = historical_links(entry, item)
    require(links.keys() == want, "The catalogue does not identify every affecting instrument")
    state = json.loads(capture.read_bytes()) if capture.is_file() else {}
    published_before_cutoff = {r["affecting_act"] for r in effects if any(s["day"] and s["day"] <= str(AS_OF)
                                                                        for s in r["stages"])}
    order = sorted(want, key=lambda a: (bool(links[a].original_prints), a not in published_before_cutoff, a))
    capture.parent.mkdir(exist_ok=True, parents=True)
    for number, item in enumerate(order, 1):
        if state.get(item, {}).get("sha256"):
            continue
        prints = links[item].original_prints
        require(len(prints) < 2, f"The catalogue lists several possible originals for {item}")
        url = prints[0] if prints else xml_url(item, "made")
        record = {"edition": "printed" if prints else "made", "url": url}
        try:
            if prints:
                path = work / (item.replace("/", "-") + ".pdf")
                download_pdf(url, path, sources)
                record["sha256"] = digest(path)
            else:
                record["sha256"] = sources.document(item, "made").digest
        except (OSError, ValueError, ET.ParseError) as error:
            record["error"] = str(error)
            if isinstance(error, HTTPError) and error.code in {401, 403, 429}:
                state[item] = record
                manifest_write(capture, state)
                raise
        state[item] = record
        manifest_write(capture, state)
        print(f"{number}/{len(order)} {item}: {record.get('error', 'original checked')}", flush=True)


def prove(rows, output):
    output.mkdir(parents=True, exist_ok=True)
    subprocess.run(["lake", "build", "UKLaw.Interpretation.RemovalAuthority"], check=True)
    proven = {}
    for n, batch in enumerate(batched(rows, 80), 1):
        terms = []
        readings = []
        for row in batch:
            boundary = row["source_boundary"]
            original = f"(some (.{boundary['boundary']} {day_term(boundary['day'])}))" if boundary else "none"
            reported = row["publisher_ending_day"]
            observed = f"(some {day_term(reported)})" if reported else "none"
            terms.append(f"compareEndingDate {original} {observed}")
            readings.append("." + row["date_agreement"])
        path = output / f"Originals{n:04}.lean"
        inputs = ",\n  ".join(terms)
        returns = ", ".join(readings)
        path.write_text(f"""import UKLaw.Interpretation.RemovalAuthority

open Std.Time UKLaw.Interpretation.RemovalAuthority
set_option maxRecDepth 8192
set_option maxHeartbeats 0

example : ([
  {inputs}
] : List DateAgreement) = [{returns}] := by decide +kernel
""", encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        proven[path.name] = digest(path)
    clocks = [b for row in rows if (b := row["source_boundary"]) and "clock" in b]
    if clocks:
        path = output / "WrittenClockTimes.lean"
        checks = []
        for boundary in clocks:
            clock = boundary["clock"]
            seconds = clock["seconds"]
            day = day_term(boundary["day"])
            checks.append(f"example : secondsAfterStartOfDay .{clock['format']} {clock['hour']} {clock['minute']} = "
                          f"some {seconds} := by decide +kernel")
            instant = f"(⟨{day}, ⟨{seconds}, by decide +kernel⟩⟩ : CivilInstant)"
            if seconds:
                before = f"(⟨{day}, ⟨{seconds - 1}, by decide +kernel⟩⟩ : CivilInstant)"
                checks.append(f"example : compare {before} {instant} = .lt := by decide +kernel")
        path.write_text("\n".join(["import UKLaw.Interpretation.CommencementClock", "",
                                   "open UKLaw UKLaw.Interpretation.CommencementClock", "", *checks, ""]), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Interpretation.CommencementClock"], check=True)
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        proven[path.name] = digest(path)
    periods = [b for row in rows if (b := row["source_boundary"]) and "term" in b]
    if periods:
        path = output / "WrittenPeriods.lean"
        checks = []
        for boundary in periods:
            term = boundary["term"]
            made, first, last = map(day_term, (term["making_day"], term["first_day"], boundary["day"]))
            checks.append(f"example : ({made} : PlainDate).addDays 1 = {first} ∧\n"
                          f"    lastDayBeginningWith {first} ({term['years']} * 12) = {last} := by decide +kernel")
        path.write_text("\n".join(["import UKLaw.Interpretation.Periods", "",
                                   "open Std.Time UKLaw.Interpretation.Periods", "", *checks, ""]), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Interpretation.Periods"], check=True)
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        proven[path.name] = digest(path)
    return proven


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cohort", choices=("2024-2025", "2026"), default="2024-2025")
    parser.add_argument("--capture", type=Path)
    parser.add_argument("--supplement", type=Path, help="additional XML or official prints for 2024–2025")
    parser.add_argument("--candidates", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true", help="capture original XML or catalogue-listed prints")
    args = parser.parse_args()
    current = args.cohort == "2026"
    parent = BASE / "2026-effects" if current else OUTPUT
    output = args.output or parent / "removal-authorities"
    capture = args.capture or parent / "removal-authorities/original-authorities.json"
    candidates = args.candidates or parent / CANDIDATES.name
    catalogue_path = CURRENT_CATALOGUE if current else CATALOGUE
    effects = [row for row in json_gzip(candidates) if row.get("removal", {}).get("target") == "wholeInstrument"]
    cohort = cohort_registrations(args.cohort)
    work = WORK.parent / args.cohort
    inputs = [capture, candidates, catalogue_path]
    if not current:
        cohort.update(cohort_registrations("2026"))
        inputs.append(CURRENT_CATALOGUE)
    supplement = args.supplement or parent / "removal-authorities/supplement.json"
    comparisons = supplement.with_name("identity-originals.json")
    if args.download:
        if current:
            acquire_originals(capture, cohort, effects, work)
        else:
            existing = json.loads(capture.read_bytes())
            local = OfficialSources(CACHE / "official", offline=True)
            needed = [row for row in effects if (item := row["affecting_act"]) in cohort and
                      (not existing.get(item, {}).get("sha256") or not read_source(local, item, existing[item])[0])]
            acquire_originals(supplement, cohort, needed, work)
            acquire_originals(comparisons, cohort, [{"affecting_act": k, "stages": []} for k in COMPARISONS], work)
        return
    sources = OfficialSources(CACHE / "official", offline=True)
    want = {row["affecting_act"] for row in effects}
    receipts = json.loads(capture.read_bytes())
    if not current and (supplement.exists() or args.supplement):
        inputs.append(supplement)
        for item, extra in json.loads(supplement.read_bytes()).items():
            require(item in want, f"Unexpected supplemental authority {item}")
            if extra.get("sha256"):
                if receipts.get(item, {}).get("sha256"):
                    require(not read_source(sources, item, receipts[item])[0], f"Cannot displace readable XML for {item}")
                receipts[item] = extra
    source_text = {act: read_source(sources, act, row) for act, row in receipts.items()
                   if act in want and row.get("sha256") and row["edition"] != "printed"}
    prints = {act: (read_print(sources, act, row, cohort[act], work), {**row, "scope": "first_page_of_original"})
              for act, row in receipts.items() if act in want and row.get("sha256") and row["edition"] == "printed"}
    print_count = len(prints)
    if not current and supplement in inputs:
        controls = json.loads(comparisons.read_bytes())
        require(controls.keys() == COMPARISONS and not want.intersection(controls), "Incorrect identity prints")
        for item, note in controls.items():
            require(note["edition"] == "printed", "Expected a printed comparison")
            prints[item] = (read_print(sources, item, note, cohort[item], work), note)
        inputs.append(comparisons)
    titles = {act: catalogue_title(r["title"].partition(" / ")[0]) for act, r in cohort.items() if r["title"]}
    unambiguous = {key for key, n in Counter(titles.values()).items() if key and n == 1}
    rows = []
    for effect in effects:
        row = check_record(effect, source_text, titles, unambiguous, extended=True)
        if row["authority"] in prints:
            printed_record(row, prints, titles, unambiguous, work, effect)
        elif row["authority"] in source_text:
            xml_record(row, sources, source_text, titles, unambiguous)
            preserve_application(row, source_text[row["authority"]][0])
        if not current and row["authority"] in source_text:
            words = source_text[row["authority"]][0]
            if row["authority"] == "ukpga/2026/2":
                sentence_timing(row, sources, words)
            elif row["authority"].startswith("ukpga/"):
                fiscal(row, effect, sources, words, titles)
            else:
                secondary_dates(row, sources, words)
            row["date_agreement"] = date_agreement(row["source_boundary"], row["publisher_ending_day"])
        making_assumption(row, sources)
        corroborate(row, sources)
        rows.append(row)
    mark_evidence(rows)
    output.mkdir(parents=True, exist_ok=True)
    ledger_path = output / "whole-removals.jsonl.gz"
    write_rows(ledger_path, rows)
    receipt = {"audit_day": str(AS_OF), "records": len(rows), "authority_identifiers": len(want),
               "authorities_with_original_capture": len(source_text) + print_count,
               "findings": dict(Counter(row["finding"] for row in rows)),
               "dates": dict(Counter(row["date_agreement"] for row in rows)),
               "input_sha256": {p.name: digest(p) for p in inputs},
               "model_sha256": digest(MODEL), "ledger_sha256": digest(ledger_path),
               "proofs": prove(rows, output / "proofs")}
    evidence_files, evidence_results = prove_evidence(rows, output)
    receipt["proofs"].update(evidence_files)
    receipt.update(evidence_results)
    receipt.update(reported_subjects=len({r["subject"] for r in rows}),
                   distinct_subject_authority_clauses=len({(r["subject"], r["authority"], r["source_clause"]) for r in rows}),
                   evidence_classes=dict(Counter(r["evidence_class"] for r in rows)),
                   identities=dict(Counter(r["identity_review"]["issue"] for r in rows if "identity_review" in r)),
                   address_reviews=dict(Counter(r["address_review"] for r in rows if "address_review" in r)),
                   reader_sha256=digest(Path(__file__)), scopes_sha256=digest(Path("audit/removal_scopes.py")),
                   xml_authorities=len(source_text), printed_authorities=print_count, identity_controls=len(prints) - print_count,
                   clock_times=sum("clock" in (row["source_boundary"] or {}) for row in rows),
                   unresolved_clocks=sum("unresolved_clock" in (row["source_boundary"] or {}) for row in rows),
                   practice_readings=sum("practice_assumption" in row for row in rows),
                   derived_fixed_periods=sum("term" in (row["source_boundary"] or {}) for row in rows),
                   clock_model_sha256=digest(CLOCK_MODEL),
                   period_model_sha256=digest(Path("UKLaw/Interpretation/Periods.lean")),
                   ni_table_reader_sha256=digest(Path("audit/ni_revocation_tables.py")),
                   qualified_reader_sha256=digest(Path("audit/qualified_removals.py")),
                   print_reader_sha256=digest(Path("audit/secondary_removal_prints.py")))
    if not current:
        receipt.update(recall_model_sha256=digest(Path("UKLaw/Legislation/SentencingRecall.lean")),
                       release_model_sha256=digest(Path("UKLaw/Legislation/ReplacementCommencement.lean")),
                       release_sources_sha256=digest(Path("UKLaw/Legislation/ReplacementCommencementSources.lean")))
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The original authority replay differs")
    manifest_write(output / "coverage.json", receipt)
    print(f"Checked {len(rows):,} whole-removal candidates against {len(source_text) + print_count:,} original authority captures.",
          flush=True)


if __name__ == "__main__":
    main()
