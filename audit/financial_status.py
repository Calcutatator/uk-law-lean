"""Reconcile the other legal effects on the named financial schedule entries."""

import argparse
import json
import re
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from urllib.parse import urlsplit

from .bulk import json_file
from .clml import plain
from .collect_effects import effects_in_entry, next_page
from .commencement_catalogue import source_words
from .financial_status_proofs import prove, prove_gibraltar
from .financial_status_sources import (
    CROSSWALK,
    RECEIPTS,
    receipt_file,
    schedule_entries,
)
from .instrument_dates import SEARCH, TIME, interpret, parse_opening
from .primary_scope import write_rows
from .provision_commencement import atomic_label_path, effect_record
from .reul_audit import AS_OF, RESULT, plate_text
from .reul_dashboard import FSMA
from .sources import ATOM, CACHE, META, OPEN_SEARCH, TNA, OfficialSources

CUTOFF = date(2020, 1, 31)
IP_DAY = date(2020, 12, 31)
DC_TITLE = "{http://purl.org/dc/elements/1.1/}title"
WHOLE_REMOVALS = {"regulation", "regulations", "order", "instrument", "act", "scheme", "rules", "rule"}
REMOVAL = re.compile(r"\b(?:revoked|repealed|expired|ceases? to have effect)\b", re.IGNORECASE)
EVENT_START = re.compile(
    r"^(?:these regulations|this order)(?: may be cited as .+? and)? "
    r"(?:shall )?comes? into force (?P<before>immediately before |on )"
    r"(?P<anchor>exit day|ip completion day)\.?$",
    re.IGNORECASE,
)
BARE_TIME = re.compile(rf"(\bcomes? into force )({TIME} on )", re.IGNORECASE)
COMMENCEMENT_PATH = re.compile(r"^(?:regulation|article|rule)/1(?:/|$)")
DISAPPLICATION = re.compile(
    r"expressly disapplied|paragraph 1(?:\(1\))? of schedule 5.{0,220}(?:does not|shall not) apply"
    r"|(?:does not|shall not) apply.{0,220}paragraph 1(?:\(1\))? of schedule 5",
    re.IGNORECASE,
)
FSMA_TRIGGERS = {
    "uksi/2001/2587": ("section 19 of the Act (the general prohibition) comes into force",
                       "section19GeneralProhibition"),
    "uksi/2001/2956": ("section 74(1) comes into force", "section74OfficialList"),
    "uksi/2001/2957": ("section 74(1) comes into force", "section74OfficialList"),
}
STAGED_STARTS = {
    "uksi/2000/968": ("regulation-1", "for the purposes of regulation 8 on the day after these Regulations are made",
                     "for all other purposes on 1st May 2000", None, "2000-05-01"),
    "uksi/2002/1775": ("regulation-1", "for the purpose of enabling the Authority to make rules, on 18th July 2002",
                      "otherwise, on 21st August 2002", "2002-07-18", "2002-08-21"),
    "uksi/2003/3226": ("regulation-1", "Regulation 2 shall come into force on 11th December 2003",
                      "all other Regulations thereof shall come into force on 26th December 2003", "2003-12-11", "2003-12-26"),
    "uksi/2011/99": ("regulation-1", "9th February 2011 for the purposes of",
                   "30th April 2011 for all other purposes", "2011-02-09", "2011-04-30"),
    "uksi/2013/1881": ("article-1", "Chapter 4 of Part 8 (transitional provisions in relation to permission etc.) comes into force on 2nd September 2013",
                      "This Order comes into force on 1st April 2014 to the extent it is not already in force", None, "2014-04-01"),
    "uksi/2014/208": ("article-1", "This article and articles 6 and 8 come into force on 26th February 2014",
                     "This Order comes into force on 1st April 2014, to the extent it is not already in force, immediately after",
                     "2014-02-26", "2014-04-01"),
    "uksi/2014/506": ("article-1", "This article and articles 5 and 6 come into force on 30th March 2014",
                     "Article 2 comes into force on 1st April 2014 immediately after article 14(4)",
                     "2014-03-30", "2014-04-01"),
    "uksi/2014/1292": ("article-1", "comes into force on 16th June 2014",
                      "Article 6 comes into force on 22nd July 2014", "2014-06-16", "2014-07-22"),
    "uksi/2017/1173": ("regulation-1", "This Part and Part 4 come into force on 22nd December 2017",
                      "Except as provided for in paragraph (3), Parts 2 and 3 come into force on 13th January 2018",
                      "2017-12-22", "2018-01-13"),
    "uksi/2020/1385": ("regulation-1", "The remainder of these Regulations come into force immediately before IP completion day",
                      "Part 6 come into force on IP completion day", None, "2020-12-31"),
}
STAGED_IP = {
    "uksi/2018/1149": ("on the day after the day on which they are made, subject to paragraph (3)",
                      "24, 70 and 71 come into force on exit day"),
    "uksi/2018/1184": ("This Part and Part 6 of these Regulations come into force the day after the day on which they are made",
                      "Parts 2 to 5 of these Regulations come into force on exit day"),
    "uksi/2018/1201": ("Except as provided by paragraph (3), these regulations come into force on the day after",
                      "Regulations 2 and 3(1) and Schedules 1 and 2 come into force on exit day"),
    "uksi/2018/1285": ("Parts 1 and 2 come into force on the day after",
                      "Parts 3 and 4 come into force on exit day"),
    "uksi/2018/1318": ("subject to paragraph (3), on the day after the day on which they are made",
                      "Part 2 comes into force on exit day"),
    "uksi/2018/1320": ("This regulation and Part 5 come into force on the day after",
                      "The other provisions in these Regulations come into force on exit day"),
    "uksi/2018/1394": ("The following provisions come into force on the day after",
                      "Subject to paragraph (3), these Regulations come into force on exit day"),
    "uksi/2019/325": ("Regulations 50(6), 58 and 61 to 71 come into force on the day after",
                     "Subject to paragraph (3), these Regulations come into force on exit day"),
    "uksi/2019/341": ("This regulation and Part 4 come into force on the day after",
                     "The other provisions of these Regulations come into force on exit day"),
    "uksi/2019/574": ("This Part and Part 2 come into force on the day after",
                     "Otherwise, these Regulations come into force on exit day"),
    "uksi/2019/589": ("This Part and Parts 4 and 5 come into force on the day after",
                     "Parts 2 and 3 come into force on exit day"),
    "uksi/2019/632": ("This regulation, Part 7, Part 8 and the following regulations come into force on the day after",
                     "The other provisions of these Regulations come into force on exit day"),
}
END_OF_TRANSITION_STAGES = {
    "uksi/2019/38": (
        "This regulation and regulation 3(2)(b) come into force immediately before IP completion day",
        "The remaining provisions of these Regulations come into force on exit day", "2020-12-31"),
    "uksi/2019/710": (
        "Regulations 1 and 13 to 24 come into force immediately before exit day",
        "The other provisions in these Regulations come into force on exit day", "2020-01-30"),
    "uksi/2019/1370": (
        "This regulation and regulations 2, 3 and 4 come into force immediately before exit day",
        "The remainder of these Regulations come into force on exit day", "2020-12-31"),
}
REVIEWED_OPENING_EDITS = {
    "uksi/2018/1149": {("uksi/2019/405", "reg. 5(2)")},
    "uksi/2019/38": {("uksi/2019/710", "reg. 18")},
    "uksi/2019/1361": {("uksi/2019/1390", "reg. 6")},
    "uksi/2013/419": {("uksi/2019/632", "reg. 187(2)")},
    "uksi/2013/3116": {("uksi/2019/632", "reg. 190(2)")},
    "uksi/2014/1292": {("uksi/2014/1313", "art. 2(a)"), ("uksi/2014/1313", "art. 2(b)")},
}
GIBRALTAR_EXTENSIONS = (
    ("uksi/2020/1274", "2020-12-14"), ("uksi/2021/1252", "2021-12-15"),
    ("uksi/2022/1157", "2022-12-15"), ("uksi/2023/1018", "2023-12-15"),
    ("uksi/2024/1158", "2024-12-16"), ("uksi/2025/1182", "2025-12-16"),
    ("uksi/2026/1154", "2026-12-16"),
)


def wanted_entries(path):
    return [row for row in schedule_entries(path) if row["appointment_class"] == "no_appointment_in_reviewed_orders"]


def read_effects(receipt, sources):
    manifest = receipt["effects"]
    path = f"/changes/affected/{receipt['item']}/data.feed"
    seen, following, rows = set(), f"{TNA}{path}?results-count=100", []
    for page in manifest["pages"]:
        url = page["url"]
        if url != following or urlsplit(url).path != path:
            raise ValueError(f"Unconnected changes page for {receipt['item']}: {url}")
        capture = sources.read(url)
        if capture.digest != page["sha256"] or capture.root.tag != ATOM + "feed":
            raise ValueError(f"Changes page differs from receipt at {url}")
        root = capture.root
        total = int(root.findtext(OPEN_SEARCH + "totalResults", "-1"))
        start = int(root.findtext(OPEN_SEARCH + "startIndex", "-1"))
        entries = root.findall(ATOM + "entry")
        allowed_start = {len(seen) + 1} if total else {0, 1}
        if total != manifest["total_reported"] or start != page["start"] or start not in allowed_start or len(entries) != page["entries"]:
            raise ValueError(f"Changes page counts differ at {url}")
        for entry in entries:
            nodes = effects_in_entry(entry)
            if len(nodes) != 1:
                raise ValueError(f"Expected one official effect per Atom entry at {url}")
            element = nodes[0]
            effect_uri = urlsplit(element.get("URI", " ")).path
            atom_id = entry.findtext(ATOM + "id", "")
            key = (atom_id, effect_uri) if manifest.get("entry_identity") == "atom_id_and_official_effect_uri" else effect_uri
            row = effect_record(element, AS_OF)
            if not atom_id or not effect_uri.startswith("/id/effect/") or key in seen or row["affected_act"] != receipt["item"]:
                raise ValueError(f"Duplicate or unexpected effect at {url}: {key}")
            seen.add(key)
            rows.append({**row, "effect_uri": effect_uri, "atom_id": atom_id, "feed_url": url})
        link = root.find(f"{ATOM}link[@rel='next']")
        following = next_page(url, link.attrib["href"], path) if link is not None else ""
    if len(seen) != manifest["unique_entries"] or manifest["complete"] and (following or len(seen) != manifest["total_reported"]):
        raise ValueError(f"Changes feed completeness differs for {receipt['item']}")
    return rows


def classify_effect(row, disproved):
    if (row["affected_act"], row["affecting_act"], row["affecting_label"]) in disproved:
        return "omittedBeforeStart"
    if row["type"].casefold() == "power to revoke conferred":
        return "confersPower"
    if not REMOVAL.search(row["type"]):
        return "other"

    label = plain(row["affected_label"]).casefold()
    is_whole = label in WHOLE_REMOVALS or label.startswith(("regulations (", "regulation (", "order (", "act ("))
    if not is_whole:
        return "possiblePartialEnding"
    stages = row["stages"]
    if stages and all((s["day"] and s["day"] > str(AS_OF)) or (s["prospective"] and not s["day"]) for s in stages):
        return "futureOrProspectiveEnding"
    return "possibleWholeEnding"


def text_capture(sources, receipt):
    text = next((t for t in receipt["texts"] if "url" in t), None)
    if text is None:
        return None, "unavailable"
    capture = sources.document(receipt["item"], text["edition"])
    if text["sha256"] != capture.digest or text["url"] != capture.url:
        raise ValueError(f"Text differs from receipt at {capture.url}")
    return capture, "dated" if text["edition"] == str(AS_OF) else "original"


def possible_opening_change(effects, act, opening_paths):
    return any(
        row["type"].lower() in {"substituted", "amended", "words substituted", "words inserted", "word substituted"}
        and (row["affecting_act"], row["affecting_label"]) not in REVIEWED_OPENING_EDITS.get(act, ())
        and (path := atomic_label_path(act, row["affected_label"])) is not None
        and any(written == path or written.startswith(path + "/") or path.startswith(written + "/")
                for written in opening_paths)
        for row in effects
    )


def infer_start(capture, act, effects):
    info = {"day": "", "rule": "", "clauses": []}
    if capture is None or not act.startswith("uksi/"):
        return info
    made = [date.fromisoformat(node.get("Date")) for node in capture.root.iter(META + "Made")]
    if len(made) != 1:
        return info
    words = source_words(capture, act)
    opening = [(locator, text) for locator, passages in words.items() if COMMENCEMENT_PATH.match(locator)
               for text in passages if not text.startswith(("“", "‘", '"')) and SEARCH.search(text)]
    info["clauses"] = [t for _, t in opening]
    if possible_opening_change(effects, act, [f"{act}/{loc}" for loc, _ in opening]):
        return info
    if act in STAGED_STARTS:
        locator, first, remainder, earlier, later = STAGED_STARTS[act]
        passage = plate_text(capture, locator)
        if first not in passage or remainder not in passage:
            raise ValueError(f"Staged commencement differs at {capture.url}")
        return {**info, "rule": "byRemainderDay", "day": later, "clauses": [passage],
                "earlier_day": earlier or (made[0] + timedelta(days=1)).isoformat()}
    if act in STAGED_IP:
        first, rest = STAGED_IP[act]
        passage = plate_text(capture, "regulation-1")
        if (first not in passage or rest not in passage or made[0] >= CUTOFF
                or DISAPPLICATION.search(plain("".join(capture.root.itertext())))):
            raise ValueError(f"Staged exit-day commencement differs at {capture.url}")
        return {**info, "rule": "byRemainderIPCompletion", "day": IP_DAY.isoformat(), "clauses": [passage],
                "made": made[0].isoformat(), "earlier_day": (made[0] + timedelta(days=1)).isoformat()}
    if act in END_OF_TRANSITION_STAGES:
        first, rest, earlier = END_OF_TRANSITION_STAGES[act]
        passage = plate_text(capture, "regulation-1")
        if (first not in passage or rest not in passage or made[0] >= CUTOFF
                or DISAPPLICATION.search(plain("".join(capture.root.itertext())))):
            raise ValueError(f"End-of-transition programme differs at {capture.url}")
        return {**info, "rule": "byRemainderIPCompletion", "day": IP_DAY.isoformat(), "clauses": [passage],
                "made": made[0].isoformat(), "earlier_day": earlier}
    if len(opening) != 1:
        return info
    _, wording = opening[0]
    if act == "uksi/2004/3380":
        commencement, split, application = wording.partition(" and has effect as respects ")
        if not split or "financial years which begin on or after 1st January 2005" not in application:
            raise ValueError(f"Accounting-period condition differs at {capture.url}")
        info["application_wording"] = application
        wording = commencement
    if act in FSMA_TRIGGERS:
        phrase, trigger = FSMA_TRIGGERS[act]
        if phrase not in wording:
            raise ValueError(f"FSMA 2000 commencement reference differs at {capture.url}")
        return {**info, "rule": "triggeredByFSMA2000", "day": "2001-12-01", "trigger": trigger}
    if act == "uksi/2019/1361" and (wording != "These Regulations come into force on exit day." or made[0] != date(2019, 10, 24)):
        raise ValueError(f"Amended commencement differs at {capture.url}")
    if event := EVENT_START.fullmatch(wording):
        anchor = event["anchor"].casefold()
        if anchor == "exit day" and (made[0] >= CUTOFF or DISAPPLICATION.search(plain("".join(capture.root.itertext())))):
            return info
        info.update(rule="anchored", day=IP_DAY.isoformat(), made=made[0].isoformat(),
                    anchor="exitDay" if anchor == "exit day" else "ipCompletionDay",
                    relation="on" if event["before"].lower().startswith("on") else "immediatelyBefore")
        return info
    clauses = parse_opening(BARE_TIME.sub(r"\1at \2", wording), capture.root.findtext(f".//{DC_TITLE}", ""))
    if len(clauses) != 1:
        return info
    clause = clauses[0]
    result = interpret(clause, made[0], AS_OF)
    if result["kind"] != "calendarDay" or result["precedes_making_day"] or clause.end_day:
        return info
    if clause.kind in {"makingDay", "daysAfterMaking"}:
        info.update(day=result["day"], rule="daysAfterMaking", made=made[0].isoformat(), offset=clause.offset)
    elif clause.kind == "namedDay":
        info.update(day=result["day"], rule="namedDay", written_time=clause.time)
    return info


def read_authorities(sources):
    clauses = [
        ("ukpga/2020/1/schedule/5", "enacted", "schedule-5-paragraph-1-1", "to come into force immediately before IP completion day"),
        ("ukpga/2020/1/schedule/5", "enacted", "schedule-5-paragraph-1-2", "expressly disapplied"),
        ("ukpga/2020/1/section/39", str(AS_OF), "section-39-1", "31 December 2020 at 11.00 p.m"),
        ("ukpga/2018/16/section/3", str(AS_OF), "section-3-3-a", "in force and applies"),
        ("ukpga/2018/16/section/3", str(AS_OF), "section-3-3-b", "has been notified"),
        ("uksi/2001/3538", "made", "article-2-1", "1st December 2001"),
        ("uksi/2001/3538", "made", "article-2-1", "so far as not already in force"),
        ("ukpga/2000/8/section/19", str(AS_OF), "section-19-2", "the general prohibition"),
        ("ukpga/2000/8/section/74", str(AS_OF), "section-74-1", "must maintain the official list"),
        ("uksi/2019/710", "made", "regulation-1-4", "other provisions in these Regulations come into force on exit day"),
        ("uksi/2019/710", "made", "regulation-33-b", "Regulation (EC) No 924/2009"),
        ("uksi/2019/710", "made", "regulation-25-b", "Recognised Auction Platforms Regulations 2011"),
        ("uksi/2020/1385", "made", "regulation-1-4", "remainder of these Regulations come into force immediately before IP completion day"),
        ("uksi/2020/1385", "made", "regulation-64-2", "In regulation 25 (revocation of UK instruments), omit paragraphs (b) and (c)"),
        ("uksi/2020/1385", "made", "regulation-64-4", "In regulation 33 (revocation of EU Regulations), omit paragraph (b)"),
        ("uksi/2020/1385", "made", "regulation-1-3", "Part 6 come into force on IP completion day"),
        ("uksi/2020/1385", "made", "regulation-72-4", "Omit Article 3"),
        ("uksi/2020/1385", "made", "regulation-72-7", "Omit Articles 4 to 17"),
        ("uksi/2018/1199", "made", "regulation-1", "These Regulations come into force on exit day"),
        ("uksi/2018/1199/regulation/15", str(AS_OF), "regulation-15-1", "may by regulations made by statutory instrument revoke the relevant legislation"),
        ("uksi/2018/1199/regulation/15", str(AS_OF), "regulation-15-4", "annulment in pursuance of a resolution of either House"),
        ("eur/2012/260", str(AS_OF), "article-1-1", "the sole payment service provider (PSP) involved"),
        ("eur/2012/260", str(AS_OF), "article-2", "the territory of the qualifying States"),
        ("eur/2012/260/article/3", str(AS_OF), "article-3-3", "available to consumers as payers under the payment scheme"),
        ("eur/2012/260/article/9", str(AS_OF), "article-9", "provided that the payment account is reachable in accordance with Article 3"),
        ("uksi/2019/680/regulation/11", str(AS_OF), "regulation-11-4", "continues to apply to the relevant matters after exit day"),
        ("uksi/2019/680/regulation/11", str(AS_OF), "regulation-11-5-e", "Capital Requirements (Amendment) (EU Exit) Regulations 2018"),
        ("uksi/2019/680/regulation/11", str(AS_OF), "regulation-11-5-g", "except for regulation 6(2)"),
        ("uksi/2026/682", "made", "regulation-2", "come into force on 1st January 2027"),
        ("uksi/2026/682", "made", "regulation-2-c", "revocation of regulation 11(5)(e)"),
        ("uksi/2019/589/regulation/12", str(AS_OF), "regulation-12-1", "end of 31 December 2026"),
        ("uksi/2026/1154", "made", "regulation-1", "come into force on 16th December 2026"),
        ("uksi/2026/1154", "made", "regulation-2", "for “2026” substitute “2027”"),
        ("eur/2019/2088/article/20", "adopted", "article-20-2", "This Regulation shall apply from 10 March 2021"),
        ("uksi/2003/3226", "made", "regulation-17", "a legal or equitable mortgage"),
        ("uksi/2010/2993", "made", "regulation-1", "come into force on 6th April 2011"),
        ("uksi/2010/2993", "made", "regulation-4-15", "For regulation 17, substitute"),
        ("uksi/2003/3226/regulation/17", str(AS_OF), "regulation-17", "equity of redemption of the collateral-provider shall be extinguished"),
        ("uksi/2003/3226/regulation/18", str(AS_OF), "regulation-18-1", "in any event in a commercially reasonable manner"),
        ("uksi/2003/3226/regulation/18", str(AS_OF), "regulation-18-2-a", "must account to the collateral-provider"),
        ("uksi/2003/3226/regulation/18", str(AS_OF), "regulation-18-2-b", "will remain liable to the collateral-taker"),
        ("uksi/2021/1300", "made", "regulation-1", "22nd day after the day on which they are laid"),
        ("uksi/2021/1300", "made", "regulation-7-1", "so far as it forms part of domestic law by virtue of section 3(1)"),
        ("uksi/2021/1300/schedule/1/paragraph/102", "made", "schedule-1-paragraph-102", "Regulation (EU) 2019/113"),
        ("uksi/2013/1882", "made", "article-1-1-b", "in so far as it is not already in force, on 1st April 2014"),
        ("uksi/2013/1881", str(AS_OF), "article-1-6", "1st April 2014 to the extent it is not already in force"),
        ("uksi/2013/1881", str(AS_OF), "article-14-4", "After paragraph 51 of the Schedule (policyholder advocates) insert"),
        ("uksi/2013/419", "made", "article-1-1", "comes into force on 1st April 2013"),
        ("uksi/2013/3116", "made", "article-1-1", "comes into force on 1st January 2014"),
        ("uksi/2019/632", "made", "regulation-187-2", "for “(Qualifying EU Provisions)” substitute “(Qualifying Provisions)”"),
        ("uksi/2019/632", "made", "regulation-190-2", "for “(Qualifying EU Provisions)” substitute “(Qualifying Provisions)”"),
        ("uksi/2014/1292", "made", "article-1-2", "comes into force on 1st June 2014"),
        ("uksi/2014/1292", "made", "article-1-3", "Article 6 comes into force on 1st July 2014"),
        ("uksi/2014/1313", "made", "article-1", "comes into force on 31st May 2014"),
        ("uksi/2014/1313", "made", "article-2-a", "for “1st June” substitute “16th June”"),
        ("uksi/2014/1313", "made", "article-2-b", "for “1st July” substitute “22nd July”"),
        ("uksi/2018/1149", "made", "regulation-1-3", "Regulations 2 to 4 and 24 come into force on exit day"),
        ("uksi/2019/405", "made", "regulation-1-2", "come into force on the day after the day on which they are made"),
        ("uksi/2019/405", "made", "regulation-5-1", "After regulation 69 of the EEA Passport Rights"),
        ("uksi/2019/405", "made", "regulation-5-2", "for “and 24” substitute “, 24, 70 and 71”"),
        ("uksi/2019/38", "made", "regulation-1-2", "come into force on [ date ]"),
        ("uksi/2019/710", "made", "regulation-1-2", "Regulation 38 comes into force on the day before the day on which exit day falls"),
        ("uksi/2019/710", "made", "regulation-1-3", "Regulations 1 and 13 to 24 come into force immediately before exit day"),
        ("uksi/2019/710", "made", "regulation-18", "for “on [ date ]” substitute “immediately before exit day”"),
        ("uksi/2020/1301", "made", "regulation-1", "come into force on 30th December 2020"),
        ("uksi/2020/1301", "made", "regulation-3", "for the words “exit day”, in each case, substitute “IP completion day”"),
        ("uksi/2020/1301", "made", "schedule-paragraph-43-d", "regulation 18 (the Credit Institutions"),
        ("uksi/2019/1361", "made", "regulation-1-2", "come into force on the day after the day on which they are made"),
        ("uksi/2019/1390", "made", "regulation-1-2", "This regulation and regulation 6 come into force at 11.59 pm on the day on which these Regulations are made"),
        ("uksi/2019/1390", "made", "regulation-6", "for “the day after the day on which they are made” substitute “exit day”"),
    ]
    results = []
    for item, edition, locator, phrase in clauses:
        capture = sources.document(item, edition)
        passage = plate_text(capture, locator)
        if phrase not in passage:
            raise ValueError(f"Reviewed wording differs at {capture.url} {locator}")
        results.append({"url": capture.url, "sha256": capture.digest, "locator": locator, "wording": passage})
    for item, expected in {
        "uksi/2019/405": ("2019-02-28", ""),
        "uksi/2019/1361": ("2019-10-24", "12:47:00"),
        "uksi/2019/1390": ("2019-10-24", "12:50:00"),
    }.items():
        capture = sources.document(item, "made")
        observed = [(n.get("Date"), n.get("Time", "")) for n in capture.root.iter(META + "Made")]
        if observed != [expected]:
            raise ValueError(f"Different making time for {item}: {observed}")
        results.append({"url": capture.url, "sha256": capture.digest, "making_day": expected[0], "making_time": expected[1]})
    disproved = {
        ("eur/2009/924", "uksi/2019/710", "reg. 33(b)"),
        ("uksi/2011/2699", "uksi/2019/710", "reg. 25(b)"),
    }
    return results, disproved


def read_endings(sources):
    order = sources.document("uksi/2021/1300", "made")
    laid = [date.fromisoformat(node.get("Date")) for node in order.root.iter(META + "Laid")]
    if len(laid) != 1:
        raise ValueError(f"Expected a single laying date at {order.url}")
    return {"eur/2019/113": {
        "day": (laid[0] + timedelta(days=22)).isoformat(), "boundary": "onDay",
        "authority": order.url, "locator": "regulation/7/1 and schedule/1/paragraph/102",
        "conditions": "To the extent retained under section 3(1) of the European Union (Withdrawal) Act 2018",
    }}


def gibraltar_expiry(sources):
    original = sources.document("uksi/2019/589", "made")
    first_end = plate_text(original, "regulation-12-1")
    opening = plate_text(original, "regulation-1-2")
    if "at the end of 31 December 2020" not in first_end or "This Part and Parts 4 and 5 come into force on the day after" not in opening:
        raise ValueError(f"Gibraltar starting expiry differs at {original.url}")
    changes = []
    for (item, expected_day), year in zip(GIBRALTAR_EXTENSIONS, range(2020, 2027), strict=True):
        order = sources.document(item, "made")
        title = order.root.findtext(f".//{DC_TITLE}", "")
        clauses = source_words(order, item)
        opening = [text for locator, passages in clauses.items() if COMMENCEMENT_PATH.match(locator)
                   for text in passages if SEARCH.search(text)]
        rules = parse_opening("\n\n".join(opening), title)
        wording = plate_text(order, "regulation-2")
        if (len(rules) != 1 or rules[0].day != expected_day or f'for “{year}” substitute “{year + 1}”' not in wording
                or "In regulation 12" not in wording or "in paragraph (1)" not in wording):
            raise ValueError(f"Gibraltar expiry amendment differs at {order.url}")
        changes.append({"source": order.url, "sha256": order.digest, "begins": expected_day,
                        "earlier_end": f"{year}-12-31", "expires_at_end_of": f"{year + 1}-12-31", "wording": wording})
    future = sources.document("uksi/2019/589/regulation/12", "2026-12-30")
    return {
        "original": {"url": original.url, "sha256": original.digest, "wording": first_end, "commencement": opening},
        "amendments": changes,
        "future_dated_edition": {"url": future.url, "sha256": future.digest,
                                 "wording": plate_text(future, "regulation-12-1")},
    }


def legal_reading(start, complete, categories, ending=None):
    if ending:
        if ending["day"] > str(AS_OF):
            return "futureEndingUnderReviewedAuthority"
        if ending["day"] == str(AS_OF) and ending["boundary"] == "onDay":
            return "endingBoundaryNeedsReview"
        if ending["day"] == str(AS_OF) and ending["boundary"] == "endsDay":
            return "futureEndingUnderReviewedAuthority"
        return "endedUnderReviewedAuthority"
    if not complete or "possibleWholeEnding" in categories:
        return "removalEvidenceNeedsReview"
    if not start["day"]:
        return "needsStartAuthority"
    return "wholeStartScheduled" if start["day"] > str(AS_OF) else "startedWithNoWholeEndingLocated"


def assess(rows, directory, sources, disproved, endings, allow_pending):
    results, changes = [], []
    for row in rows:
        item = row["item"]
        path = receipt_file(directory, item)
        if not path.exists():
            if allow_pending:
                continue
            raise ValueError(f"Source collection has no receipt for {item}")
        receipt = json.loads(path.read_bytes())
        if receipt["item"] != item:
            raise ValueError(f"Receipt in the wrong slot: {path}")
        capture, text_edition = text_capture(sources, receipt)
        effects = read_effects(receipt, sources)
        start = infer_start(capture, item, effects)
        for effect in effects:
            effect["lead"] = classify_effect(effect, disproved)
        types = Counter(effect["lead"] for effect in effects)
        complete = receipt["effects"]["complete"]
        end = endings.get(item)
        results.append({
            **row, "text_edition": text_edition, "whole_start": start, "verified_whole_ending": end,
            "published_extent": capture.root.get("RestrictExtent", "") if capture else "",
            "receipt": receipt, "effects_by_category": dict(types),
            "reading": legal_reading(start, complete, types, end),
            "unappointed_here": sum(e["affecting_act"] == FSMA and e["lead"] == "futureOrProspectiveEnding" for e in effects),
        })
        changes.extend(effects)
    return results, changes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources", type=Path, default=RECEIPTS)
    parser.add_argument("--crosswalk", type=Path, default=CROSSWALK)
    parser.add_argument("--output", type=Path, default=RESULT / "financial-status")
    parser.add_argument("--work", type=Path, default=RECEIPTS / "proofs")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--allow-pending", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    authorities, disproved = read_authorities(sources)
    expiry_history = gibraltar_expiry(sources)
    rows = wanted_entries(args.crosswalk)
    results, effects = assess(rows, args.sources, sources, disproved, read_endings(sources), args.allow_pending)
    proof_receipts = prove(results, args.work, args.jobs)
    expiry_proof = prove_gibraltar(expiry_history, args.work)
    args.output.mkdir(parents=True, exist_ok=True)
    write_rows(args.output / "status-ledger.jsonl.gz", results)
    write_rows(args.output / "changes-ledger.jsonl.gz", effects)
    json_file(args.output / "authority-passages.json", authorities)
    json_file(args.output / "gibraltar-expiry.json", expiry_history)
    json_file(args.output / "coverage.json", {
        "review_day": str(AS_OF), "scheduled_rows": len(rows), "reviewed_rows": len(results),
        "official_effects": len(effects), "readings": dict(Counter(row["reading"] for row in results)),
        "editions": dict(Counter(row["text_edition"] for row in results)),
        "complete_changes_feeds": sum(row["receipt"]["effects"]["complete"] for row in results),
        "effect_leads": dict(Counter(row["lead"] for row in effects)),
        "repeated_effect_uri_rows": len(effects) - len({(row["affected_act"], row["effect_uri"]) for row in effects}),
        "gibraltar_expiry_proof": expiry_proof,
        "proofs": proof_receipts,
    })
    print(f"{len(results)} of {len(rows)} named rows have receipts. {len(effects)} official effects read.")
    print(dict(Counter(row["reading"] for row in results)))


if __name__ == "__main__":
    main()
