"""Check the waiting provisions and cross-references of Northern Ireland road orders."""

import argparse
import itertools
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .instrument_dates import calendar_day, title_key
from .ni_revocation_tables import START, scheduled_row
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require
from .secondary_effects import BASE, cohort_registrations, incoming, json_gzip
from .secondary_effects import OUTPUT as EFFECTS
from .secondary_removal_prints import WORK as CURRENT
from .secondary_removal_prints import clock_time, read_print
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = EFFECTS / "ni-waiting"
WORK = CURRENT.parent / "2024-2025"
MODEL = Path("UKLaw/Legislation/NorthernIrelandWaiting.lean")
BELFAST = "nisr/2025/97"
BAYS = "nisr/2025/116"
DUNGANNON = "nisr/2026/142"
FORMER = "nisr/2018/146"
AMENDMENT = "nisr/2024/220"
SHORT_TITLE = "nisr/2024/9"
INSTRUMENTS = {BELFAST, BAYS, DUNGANNON}
COMPARATORS = {FORMER, AMENDMENT, SHORT_TITLE}
CITY = "nisr/2025/130"
GLENGALL = "nisr/2025/131"
MIDDLEPATH = "nisr/2025/153"
AMENDERS = {
    CITY: ("In Part 1 of Schedule 2 after item 325", "In Part 2 of Schedule 2—", "In Part 5 of Schedule 2"),
    GLENGALL: ("Schedule 2 to the Parking and Waiting Restrictions", "In Part 2 delete", "addition to Schedule 1"),
    "nisr/2025/145": ("After item no. 160 of Schedule 1",),
    "nisr/2025/152": ("addition to Part 1 of Schedule 1",),
    MIDDLEPATH: ("In Part 1 of Schedule 2 for item no. 1",),
    "nisr/2025/181": ("addition to Part 1 of Schedule 2",),
    "nisr/2026/28": ("In Part 2 of Schedule 2 after item no. 171",),
    "nisr/2026/97": ("In Part 2 of Schedule 2 after item no. 172",),
    "nisr/2026/164": ("In Schedule 1 after item no. 162", "In Schedule 2—"),
}
CODE_COMMENCEMENT = "2017-12-28"
TRIGGER = re.compile(r"(\d+)\. Save as provided in Article (\d+), a person shall not cause or permit a vehicle to wait—")


def capture_prints(sources, receipts, catalogue):
    require(set(receipts) == INSTRUMENTS | COMPARATORS | set(AMENDERS), "Unexpected road-order sources")
    result = {}
    for item, receipt in receipts.items():
        require(receipt["edition"] == "printed", "Expected original printed edition")
        first = read_print(sources, item, receipt, catalogue[item], work=WORK)
        path = WORK / (item.replace("/", "-") + ".pdf")
        pages = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True).split("\f")
        require(plain(first) == plain(pages[0]), "PDF page sequence differs")
        result[item] = pages
    return result


def reviewed_changes(sources, catalogue):
    effects = []
    feeds = []
    for period in ("2024-2025", "2026"):
        path = BASE / (period + "-effects/incoming.json")
        feed, = (r for r in json.loads(path.read_bytes())["feeds"]
                 if r["path"] == f"/changes/affected/nisr/{period}/data.feed")
        require(feed["complete"], "Incomplete incoming Northern Ireland feed")
        feeds.append(feed)
        effects.extend(incoming(sources, feed, catalogue, set(period.split("-"))))
    later = {}
    for item in sorted(INSTRUMENTS):
        rows = [r for r in effects if r["affected_act"] == item]
        require(all(re.match(r"^Sch\. [12](?:\b|\.)", r["affected_label"]) for r in rows),
                f"Later changes may affect a reviewed article or revocation schedule for {item}")
        later[item] = [{"address": r["affected_label"], "type": r["type"], "authority": r["affecting_act"],
                        "article": r["affecting_label"], "entry": r["entry"]} for r in rows]
    return effects, later, feeds


def timetable(words):
    pattern = r"\(([a-p])\) ((?:at any time|during the hours) .+? of Schedule 2)[.;]"
    clauses = re.findall(pattern, words)
    require("".join(k for k, _ in clauses) == "abcdefghijklmnop", "Incomplete waiting timetable")
    residue = plain(re.sub(pattern, "", words).replace("(a) S.I. 1995/3210 (N.I. 19) 4", ""))
    require(residue in ("", "or"), "Unrecognised additional waiting restriction")
    output = {}
    for letter, clause in clauses:
        shape = re.sub(r"\d+\.\d+ [ap]\.m\.", "TIME", clause)
        require(re.fullmatch(
            r"(?:at any time|during the hours between TIME (?:and|to) TIME(?: and between TIME and TIME)? "
            r"on (?:the|all) days Monday to (?:Friday|Saturday|Sunday) inclusive"
            r"(?: during the period from 31st August to 30th June)?) on (?:a|the) lengths? of road specified in "
            r"Parts? \d+(?:, \d+)*(?: or \d+)? of Schedule 2", shape), "Unrecognised timetable qualification")
        labels, = re.findall(r"Parts? ([0-9, or]+) of Schedule 2", clause)
        parts = re.findall(r"\d+", labels)
        last = re.findall(r"Monday to (Friday|Saturday|Sunday) inclusive", clause)
        clocks = [clock_time(t) for t in re.findall(r"\d+\.\d+ [ap]\.m\.", clause)]
        require(all(clocks), "Invalid clock reading")
        times = [clock["seconds"] // 60 for clock in clocks]
        seasonal = "during the period from 31st August to 30th June" in clause
        if letter == "a":
            require("at any time" in clause and not last and not times, "First clause is no longer unrestricted by time")
            last = ["Sunday"]
        else:
            require(len(last) == 1 and len(times) == (4 if letter == "f" else 2), "Unknown time interval")
            require(all(a < b for a, b in itertools.pairwise(times)), "Invalid or overlapping time intervals")
        require(seasonal == (letter == "f"), "The annual qualification differs")
        for part in parts:
            require(part not in output, "Overlapping schedule parts")
            output[part] = {"clause": letter, "wording": clause, "last_weekday": {"Friday": 5, "Saturday": 6,
                            "Sunday": 7}[last[0]], "intervals": [times[i:i+2] for i in range(0, len(times), 2)],
                            "annual_qualification": seasonal}
    require(sorted(map(int, output)) == list(range(1, 24)), "Schedule part is unaccounted for")
    return output


def links(pages):
    body = plain(" ".join(pages[:6]))
    (prohibition, forward), = TRIGGER.findall(body)
    exceptions, = re.findall(r"Exceptions to prohibition of waiting (\d+)\.—\(1\)", body, re.IGNORECASE)
    back = re.findall(r"\((\d+)\) Nothing in Article (\d+) shall render it unlawful to cause or permit a vehicle to wait",
                      body.split("Exceptions to prohibition of waiting", 1)[1].split(" Revocations ")[0])
    revocation, = re.findall(r"Revocations (\d+)\. The provisions specified in column \(1\) of Schedule 3", body)
    heading, = re.findall(r"SCHEDULE 3 Article (\d+) REVOCATIONS", plain(" ".join(pages)), re.IGNORECASE)
    require([p for p, _ in back] == ["1", "2", "3"], "The exception paragraphs differ")
    return [int(prohibition), int(exceptions), int(revocation), int(forward), [int(r) for _, r in back], int(heading)]


def correction_pages(sources, receipts, catalogue):
    pages = {}
    for item in sorted(INSTRUMENTS | {CITY, GLENGALL, MIDDLEPATH}):
        page = sources.read(f"https://www.legislation.gov.uk/{item}/resources")
        content = page.root.find('.//*[@id="content"]')
        title = page.root.find('.//*[@id="pageTitle"]')
        require(title is not None and plain(" ".join(title.itertext())) == catalogue[item]["title"] and content is not None,
                "Resources page identity mismatch")
        pdfs = [n.get("href") for n in content.iter() if n.get("href", "").endswith(".pdf")]
        text = plain(" ".join(content.itertext()))
        require(pdfs == [receipts[item]["url"].removeprefix("https://www.legislation.gov.uk")]
                and "Correction slips if issued will be listed separately" in text
                and "There are no associated documents for this legislation." in text, "Check possible correction slips")
        pages[item] = {"url": page.url, "sha256": page.digest, "listed_correction_slips": 0}
    return pages


def authorities(sources):
    """Pin the Act titles, definition, replacement, timing and construction provisions."""
    clauses = {
        "ukpga/2003/21": {"section/411/1": ("This Act may be cited as the Communications Act 2003.",),
                          "schedule/3A/paragraph/5/1": ("“electronic communications apparatus” means",)},
        "ukpga/1984/12": {"section/110/1": ("Telecommunications Act 1984",)},
        "ukpga/2017/30": {
            "section/120": ("the Digital Economy Act 2017.",),
            "section/4/1": ("Telecommunications Act 1984 omit Schedule 2",),
            "section/4/2": ("Communications Act 2003 insert Schedule 3A",),
            "schedule/3/paragraph/1": ("Northern Ireland legislation",),
            "schedule/3/paragraph/2/1": ("passed or made before the commencement date", "unless the context"),
            "schedule/3/paragraph/2/1/a": ("existing code is to be read as a reference to the new code",),
            "schedule/3/paragraph/2/3": ("section 17(2) of the Interpretation Act 1978", "not listed in the table"),
        },
        "ukpga/2017/20": {"section/47": ("Neighbourhood Planning Act 2017",)},
        "uksi/2017/1286": {"regulation/2": ("28th December 2017",),
                           "regulation/2/a": ("section 4 (the electronic communications code)",),
                           "regulation/2/d": ("Schedule 3",)},
        "ukpga/1978/30": {"section/17/2": ("unless the contrary intention appears",),
                          "section/17/2/a": ("the provision re-enacted",),
                          "section/24/2": ("Northern Ireland legislation",)},
        "apni/1954/33": {"section/1/b": ("an Act or a statutory instrument",),
                         "section/2/1": ("unless a contrary intention appears",),
                         "section/39/2": ("that day shall not be included in the period",),
                         "section/39/3": ("that day shall be included in the period",)},
        "nisi/1997/276": {"article/2/1": ("Interpretation Act (Northern Ireland) 1954",),
                          "article/4/1": ("traffic regulation order",)},
    }
    results = {}
    for item, tests in clauses.items():
        edition = {"ukpga/2017/20": "enacted", "uksi/2017/1286": "made"}.get(item, str(AS_OF))
        capture = sources.document(item, edition)
        number = capture.root.find(f".//{META}Number").get("Value")
        require(number == item.split("/")[-1], "Document number changed")
        results[item] = {**reference(capture), "number": int(number), "words": checked(capture, item, tests)}
        if item == "ukpga/1984/12":
            schedule, = (n for n in capture.root.iter(LEG + "Schedule") if n.get("id") == "schedule-2")
            require(schedule.get("Status") == "Repealed" and schedule.get("RestrictStartDate") == CODE_COMMENCEMENT,
                    "The former telecommunications code has a different status")
            results[item]["schedule_2_repealed"] = CODE_COMMENCEMENT
    return results


def code_references(pages):
    apparatus = re.compile(r"electronic communications? apparatus as defined in Schedule (\w+) to the "
                           r"((?:Telecommunications|Communications) Act \d{4})")
    note = re.compile(r"\(([ac])\) 2003 c\. (\d+)[:;] Schedule 3A was inserted by [Ss]ection 4 of, and Schedule 1 "
                      r"to, the Digital Economy Act 2017 \(2017 c\. (\d+)\)")
    # Clause addresses were read in the originals. Bind them to each printed page in reading order.
    expected = {
        BELFAST: [(3, "5(1)(d)(vi)", "actMistitled"), (4, "6(a)(iv)", "omittedSchedule"),
                  (6, "12(1)(d)(vi)", "omittedSchedule")],
        BAYS: [(2, "4(b)(iii)", "currentDefinition"), (3, "5(a)(iv)", "currentDefinition")],
        DUNGANNON: [(3, "6(1)(d)(vi)", "currentDefinition"), (3, "7(a)(iv)", "omittedSchedule"),
                    (4, "13(b)(iv)", "currentDefinition"), (5, "15(1)(d)(vi)", "actMistitled")],
    }
    codes, notes = [], []
    for item, addresses in expected.items():
        found = [(page, match) for page, text in enumerate(pages[item], 1)
                 for match in apparatus.finditer(plain(text))]
        for (page, m), (p, article, classification) in zip(found, addresses, strict=True):
            require(p == page, "Apparatus definition moved")
            codes.append({"item": item, "page": page, "article": article, "schedule": m[1],
                          "title": m[2], "expected": classification})
        (page, m), = ((page, match) for page, text in enumerate(pages[item], 1)
                      for match in note.finditer(plain(text)))
        require((m[2], m[3]) == ("21", "20"), "Footnote chapter numbers differ")
        notes.append({"item": item, "page": page, "note": m[1], "communications_chapter": int(m[2]),
                      "digital_economy_chapter": int(m[3])})
    return codes, notes


def revocation_headings(schedules):
    """Count each printed heading once, regardless of the number of revocation rows."""
    headings = {}
    for row in schedules:
        authority = row["authority"]
        key = (row["item"], authority["clause"])
        heading = {"item": row["item"], "schedule": authority["clause"], "page": authority["heading_page"],
                   "printed": int(authority["heading_article"].split("/")[1]),
                   "governing": int(authority["governing_clause"].split("/")[1])}
        require(headings.setdefault(key, heading) == heading, "Conflicting readings of a single schedule")
    return list(headings.values())


def dungannon_heading(pages):
    text = plain(pages[8])
    descriptions = text.split("1. Irish Street")
    require(len(descriptions) == 3 and "SCHEDULE 2 Article 12 PARKING PLACES TO BE USED AS LOADING" in text
            and descriptions[1].split("SCHEDULE")[0].strip() == descriptions[2].strip().removesuffix(" 9"),
            "Duplicate descriptions in Schedule 1 Part 3 and Schedule 2 differ")
    heading, = re.findall(r"SCHEDULE 3 Article (\d+) WAITING RESTRICTIONS IN DUNGANNON", plain(pages[9]))
    governing, = TRIGGER.findall(plain(pages[4]))
    require(f"Exceptions to use as a loading bay {heading}. Articles 3 and 12(1)" in plain(pages[3]),
            "The printed cross-reference no longer identifies loading exceptions")
    return {"item": DUNGANNON, "schedule": "schedule/3", "page": 10, "printed": int(heading),
            "governing": int(governing[0])}


def amendment_review(pages, later, effects):
    require({r["authority"] for rows in later.values() for r in rows} == set(AMENDERS)
            and not any(r["affected_act"] in AMENDERS for r in effects), "Recheck the subsequent changes")
    for item, phrases in AMENDERS.items():
        text = plain(" ".join(pages[item])).split("EXPLANATORY NOTE")[0]
        for target, changes in later.items():
            if any(row["authority"] == item for row in changes):
                title = {BELFAST: "Parking and Waiting Restrictions (Belfast)", BAYS: "Loading Bays on Roads"}[target]
                require(title + " Order (Northern Ireland) 2025" in text, "Unexpected target order")
        require(all(p in text for p in phrases), f"Schedule amendments changed in {item}")
    for item in (CITY, GLENGALL):
        require("shall come into operation on 1st August 2025" in plain(pages[item][0]), "Start date changed")
    side, = re.findall(r"73\. Glengall Street \((\w+) side\)", plain(pages[BELFAST][26]))
    deletion, = re.findall(r"\(c\) delete item no\. 73 relating to Glengall Street \((\w+) side\)",
                           plain(pages[CITY][5]))
    other, = re.findall(r"In Part 2 delete item nos\. 73, 74, 75 and 76 relating to Glengall Street \((\w+) side\)",
                        plain(pages[GLENGALL][1]))
    require((side, deletion, other) == ("north", "south", "north"), "Glengall Street sides differ")
    bays = "".join(pages[BAYS][21:25]).split("SCHEDULE 2")[1].split("SCHEDULE 3")[0]
    items = list(map(int, re.findall(r"^\s*(\d+)\.\s+", bays, re.MULTILINE)))
    parts = list(map(int, re.findall(r"\bPART\s+(\d+)", bays, re.IGNORECASE)))
    proposed, = re.findall(r"In Part (\d+) of Schedule 2 for item no\. 1 substitute", plain(pages[MIDDLEPATH][0]))
    require(items == list(range(1, 25)) and not parts and
            all("1. Middlepath Street, Belfast (south side)" in plain(t) for t in (bays, pages[MIDDLEPATH][1])),
            "Loading Bays schedule structure or the description of item 1 changed")
    return {"target_sides": {BELFAST: side, CITY: deletion, GLENGALL: other},
            "loading_bays_schedule_2": {"items": items, "parts": parts, "amending_part": int(proposed)},
            "amending_phrases": AMENDERS}


def verify(receipts):
    catalogue = cohort_registrations("2024-2025") | cohort_registrations("2026")
    catalogue[FORMER], = (r for r in json_gzip(BASE / "2016-2019/registrations.jsonl.gz") if r["act"] == FORMER)
    ss = OfficialSources(CACHE / "official", offline=True)
    pages = capture_prints(ss, receipts, catalogue)
    effects, later, feeds = reviewed_changes(ss, catalogue)
    waiting = plain(" ".join(pages[BELFAST][3:6]))
    timetable_body, exceptions = waiting.split("Exceptions to prohibition of waiting")
    restrictions = timetable(timetable_body.split("permit a vehicle to wait—", 1)[1])
    require(all(x in exceptions for x in ("does not cause the vehicle to wait in the same place for more than 2 minutes",
            "throughout a period exceeding 2 minutes whether or not the vehicle is moved",
            "Parts 1, 3, 5, 6, 7, 8, 9, 10, 11, 12, 17, 19, 21, 22 or 23 of Schedule 2",
            "at any time on a Sunday", "Part 13 of Schedule 2", "Part 14 of Schedule 2"))
            and exceptions.count("between 10.00 a.m. and 2.00 p.m.") == 2, "Belfast exceptions differ")
    old, new = links(pages[FORMER]), links(pages[BELFAST])
    require(old == [12, 13, 14, 13, [12, 12, 12], 14] and new == [11, 12, 13, 13, [12, 12, 12], 14],
            "Numbered cross-references differ")
    earlier = plain(" ".join(pages[AMENDMENT][:2]))
    require(all(t in earlier for t in ("For Article 12 substitute", "12. Save as provided in Article 13",
                                       "For Article 13(2) substitute", "(2) Nothing in Article 12")),
            "The 2024 substitutions differ")
    require("S.R. 2018 No. 146 Articles 1, 2, 3, 4, 5, 6, 7, 8, 9," in plain(pages[BELFAST][39])
            and "10, 12, 13 and 14" in plain(pages[BELFAST][39]), "Earlier articles not listed for revocation")
    dungannon = plain(" ".join(pages[DUNGANNON][:5]))
    required = ("between 8.15 a.m. and 6.15 p.m. on the days Monday to Saturday inclusive",
                "14. Save as provided in Article 15", "at any time on a length of road specified in Part 1 or Part 3 of Schedule 3",
                "during the specified hours on a length of road specified in Part 2 or Part 4 of Schedule 3",
                "15.—(1) Nothing in Article 14", "specified in Schedule 2 where the person in control",
                "specified in Part 1 or Part 2 of Schedule 3 for so long as may be reasonably necessary")
    require(all(t in dungannon for t in required) and "SCHEDULE 2 Article 12 WAITING RESTRICTIONS IN BELFAST"
            in plain(pages[BELFAST][11]), "Waiting schedule or exception differs")
    prior = plain(pages[SHORT_TITLE][0])
    earlier_title = "The Parking Places on Roads and Waiting Restrictions (Dungannon) (Amendment) Order (Northern Ireland) 2024"
    require(earlier_title in prior and title_key(earlier_title) == title_key(catalogue[SHORT_TITLE]["title"]),
            "Wrong Dungannon comparator")
    starts, schedules = {}, []
    for item in sorted(INSTRUMENTS):
        start, = START.finditer(plain(pages[item][0]))
        made, = re.findall(r"Made - - - - (.+?) Coming into operation", plain(pages[item][0]))
        starts[item] = {"wording": start[0], "day": calendar_day(start[2]), "made": calendar_day(made)}
        require(CODE_COMMENCEMENT < starts[item]["made"] <= starts[item]["day"] < str(AS_OF),
                "Timing of making or commencement changed")
        for effect in effects:
            if effect["affecting_act"] != item or effect.get("removal", {}).get("target") != "wholeInstrument":
                continue
            subject = effect["affected_act"]
            target = title_key(catalogue[subject]["title"].removesuffix(" (revoked)"))
            authority, boundary, own = scheduled_row(pages[item], item, subject, target)
            require(own == title_key(catalogue[item]["title"]) and boundary["day"] == starts[item]["day"],
                    "Unexpected order or timing")
            schedules.append({"item": item, "subject": subject, "feed_address": effect["affecting_label"],
                              "authority": authority})
    headings = revocation_headings(schedules)
    require(len({(r["item"], r["subject"]) for r in schedules}) == len(schedules) == 9
            and len(headings) == 3 and {h["item"] for h in headings} == INSTRUMENTS
            and all(h["printed"] != h["governing"] for h in headings), "The mismatched schedule headings differ")
    codes, notes = code_references(pages)
    return {"audit_day": str(AS_OF), "prints": receipts, "starts": starts, "later_changes": later,
            "resources": correction_pages(ss, receipts, catalogue),
            "revocation_headings": headings, "dungannon_heading": dungannon_heading(pages[DUNGANNON]),
            "code_references": codes, "chapter_notes": notes, "authorities": authorities(ss),
            "amendment_review": amendment_review(pages, later, effects),
            "changes_feeds": feeds, "first_edition_links": old, "replacement_links": new,
            "belfast_hours": restrictions, "belfast_exceptions": exceptions.split(" Revocations ")[0],
            "dungannon_references": required, "prior_dungannon_title": earlier_title, "schedule_rows": schedules,
            "model_sha256": digest(MODEL), "reader_sha256": digest(Path(__file__)),
            "schedule_reader_sha256": digest(Path("audit/ni_revocation_tables.py"))}


def proof(result):
    tests = ["import UKLaw.Legislation.NorthernIrelandWaiting", "",
             "open Std.Time UKLaw UKLaw.Legislation.NorthernIrelandWaiting", ""]
    for name, key in [("prior", "first_edition_links"), ("replacement", "replacement_links")]:
        values = ", ".join(str(x) for x in result[key])
        tests.append(f"private def {name} : Links := ⟨{values}⟩")
    tests.extend(["example : prior.consistent = true ∧ replacement.wrongWaitingReferences = 4 ∧",
                  "    replacement.consistent = false ∧ replacement.complete = true ∧",
                  "    replacement.exceptionRef = replacement.revocations ∧",
                  "    replacement.prohibitionRefs.all (· == replacement.exceptions) = true := by decide +kernel", ""])
    headings = [(h["printed"], h["governing"]) for h in result["revocation_headings"]]
    wait = result["dungannon_heading"]
    tests.extend([f"private def revocationHeadings : List (Nat × Nat) := {headings}",
                  "example : (revocationHeadings.filter (fun pair => pair.1 != pair.2)).length = 3 := by decide +kernel",
                  f"example : ({wait['printed']} : Nat) ≠ {wait['governing']} := by decide +kernel", ""])
    authorities = result["authorities"]
    omitted = authorities["ukpga/1984/12"]["schedule_2_repealed"]
    for row in result["code_references"]:
        tests.extend([f"-- {row['item']} art. {row['article']}, p. {row['page']}",
                      (f'example : codeReference "{row["schedule"]}" "{row["title"]}" = '
                      f'.{row["expected"]} := by decide +kernel')])
    for row in result["chapter_notes"]:
        tests.extend([f"-- {row['item']} p. {row['page']}, note ({row['note']})",
                      f'example : ({row["communications_chapter"]} : Nat) = {authorities["ukpga/2003/21"]["number"]} ∧',
                      f'    ({row["digital_economy_chapter"]} : Nat) ≠ {authorities["ukpga/2017/30"]["number"]} ∧',
                      (f'    ({row["digital_economy_chapter"]} : Nat) = {authorities["ukpga/2017/20"]["number"]}'
                      ' := by decide +kernel')])
    review = result["amendment_review"]
    sides = review["target_sides"]
    loading = review["loading_bays_schedule_2"]
    tests.extend(["-- Sch. 2 Pt. 2 item 73 compared with S.R. 2025/130 and S.R. 2025/131.",
                  (f'example : "{sides[BELFAST]}" ≠ "{sides[CITY]}" ∧ "{sides[BELFAST]}" = "{sides[GLENGALL]}"'
                  ' := by decide +kernel'),
                  "-- S.R. 2025/153 addresses item 1 but also names a part absent from S.R. 2025/116.",
                  (f'example : (1 : Nat) ∈ {loading["items"]} ∧ ({loading["amending_part"]} : Nat) ∉ {loading["parts"]}'
                  ' := by decide +kernel'), ""])
    for part, row in result["belfast_hours"].items():
        times = "[" + ", ".join(f"({a}, {b})" for a, b in row["intervals"]) + "]"
        window = f"⟨{row['last_weekday']}, {times}, {str(row['annual_qualification']).lower()}⟩"
        tests.append(f"example : belfastWindow {part} = some {window} := by decide +kernel")
    for item, start in result["starts"].items():
        tests.append(f"-- {item}")
        tests.append(f"example : compare ({day_term(start['day'])} : PlainDate) {day_term(result['audit_day'])} = .lt := by decide +kernel")
        tests.append(f"example : eligibleForCodeSubstitution {day_term(start['made'])} {day_term(omitted)}"
                     " .established .ruledOut = .ruledOut := by decide +kernel")
    for row in result["schedule_rows"]:
        a = row["authority"]
        heading, governing = (a[k].split("/")[1] for k in ("heading_article", "governing_clause"))
        result_name = "established" if a["title_agrees"] else "unverified"
        tests.extend([f"-- {row['item']} and {row['subject']}",
                      f"example : ({heading} : Nat) ≠ {governing} ∧",
                      f"    wholeOrderListed true {str(a['title_agrees']).lower()} true true = .{result_name} := by decide +kernel"])
    tests.append(f"""
private def unresolved := exceptionLinked replacement ⟨.unverified, .unverified, .unverified, .unverified⟩ .unverified

private def instant (day : PlainDate) (seconds : Nat) (valid : seconds < 86400) : CivilInstant :=
  ⟨day, ⟨seconds, valid⟩⟩

example : unresolved = .unverified ∧
    waitingRule {day_term(result["starts"][BELFAST]["day"])}
      (instant {day_term("2026-12-11")} 32400 (by decide)) (belfastWindow 8)
      .established .established unresolved = .unverified := by decide +kernel

private def school : Window := ⟨5, [(510, 570), (810, 930)], true⟩
private def august := instant {day_term("2026-08-31")} 32400 (by decide)

example : school.covers (instant {day_term("2026-06-30")} 32400 (by decide)) = .established ∧
    school.covers (instant {day_term("2026-07-01")} 32400 (by decide)) = .ruledOut ∧
    school.covers august = .unverified ∧
    school.coversWithStart august .established = .established ∧
    school.coversWithStart august .ruledOut = .ruledOut ∧
    school.covers (instant {day_term("2026-09-01")} 32400 (by decide)) = .established ∧
    school.covers (instant {day_term("2026-09-01")} 30600 (by decide)) = .unverified := by decide +kernel

example : loadingHours 13 (instant {day_term("2026-12-06")} 32400 (by decide)) = .established ∧
    loadingHours 14 (instant {day_term("2026-12-06")} 32400 (by decide)) = .ruledOut ∧
    dungannonWindow 2 = some ⟨6, [(495, 1095)], false⟩ ∧
    dungannonLoadingException 2 .established .established = .established ∧
    dungannonLoadingException 3 .established .established = .ruledOut ∧
    dungannonGeneralException .unverified .established = .unverified := by decide +kernel
""")
    return "\n".join(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    receipts = json.loads(args.capture.read_bytes())
    result = verify(receipts)
    path = args.output / "Checked.lean"
    path.write_text(proof(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandWaiting"], check=True)
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    result["proof_sha256"] = digest(path)
    if args.expect:
        require(json.loads(args.expect.read_bytes()) == json.loads(json.dumps(result)), "Waiting evidence changed")
    manifest_write(args.output / "capture.json", receipts)
    manifest_write(args.output / "sources.json", result)
    print("Verified 23 timetable parts, four Belfast waiting discrepancies, three revocation headings, "
          "one waiting heading, nine code citations, three chapter notes and the two amendment conflicts.")


if __name__ == "__main__":
    main()
