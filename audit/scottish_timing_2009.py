"""Initial timing of the 2009 Scottish Acts, including mixed and contingent subjects."""

import argparse
import json
import re
import subprocess
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import scottish_timing_2010 as old
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_commencement import (
    AS_OF,
    Rule,
    expected_day,
    lean_outcome,
    lean_timing,
    read_assent,
)
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, identifier, xml_url

ROOT = Path("results/2026-12-11/primary-2009")
OUTPUT = ROOT / "scottish-timing"
ORIGINALS = ROOT / "originals/sources.json"
EFFECTS = ROOT / "effects/coverage.json"
EDITS = ROOT / "editions/dated-sources.json"
INSTRUMENTS = OUTPUT / "orders.json"
MODULE = "UKLaw.Interpretation.ScottishTiming2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACTS = [f"asp/2009/{n}" for n in range(1, 13)]
COUNTS = (6, 10, 15, 5, 12, 97, 26, 3, 62, 3, 2, 100)
SPLITS = {1: {1: 3}, 4: {4: 3}, 5: {6: 4}, 9: {1: 4, 17: 3}}
MAKER = "scottishParliamentAct"
ON, NEXT, ORDERED = old.ON, old.NEXT, old.ORDERED
EVENT = Rule("commencement", "statutoryEvent")
SIX = Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 6, 0))
REST, WHOLE = ["remainder"], ["whole"]
PENSIONS = Rule("commencement", "statutoryEvent", "2009-09-01")
INTRODUCTIONS = {
    "section/1/1": [f"schedule/1/paragraph/{n}" for n in (4, 8, 9, 10, 11)],
    "section/1/3": [f"schedule/3/paragraph/{n}" for n in (1, 4, 9)],
}
sections = old.sections
DEFAULTS = {
    2: WHOLE,
    3: sections(15),
    4: ["section/4/1", "section/5"],
    6: sections(3, 4, 5, 6, 55, 71, 94, 95, 97),
    8: sections(3),
    9: ["section/1/4", "section/17/3", *sections(58, 59, 60, 62)],
    12: sections(96, 100),
}
# Ordered by the enacted commencement section. The reference number is
# independently checked in Lean for every body section or split subsection.
CLAUSES = {
    1: [
        (
            "5/1",
            ON,
            [*sections(4, 5, 6), *INTRODUCTIONS["section/1/1"], *INTRODUCTIONS["section/1/3"]],
            "sections 4 and 6 this section rules 4 and 8 to 11 of schedule 1",
        ),
        ("5/2", ON, sections(3), "Section 3 also"),
        (
            "5/3",
            PENSIONS,
            REST,
            "first day of the month which follows the month which includes the day falling 6 months after Royal Assent",
        ),
    ],
    2: [],
    3: [("15/2", SIX, REST, "except this section")],
    4: [("4/1", ORDERED, REST, "other than this subsection and section 5")],
    5: [
        (
            "11/1",
            ORDERED,
            sections(1, 2, 3),
            "Sections 1 to 3 come into force in accordance with sections 4 and 7",
        ),
        (
            "11/2",
            ON,
            [*sections(4, 5), "section/6/1", "section/6/2", *sections(7, 9, 10, 11, 12)],
            "Sections 4, 5, 6(1) and (2), 7, 9, 10, 12 and this section",
        ),
        (
            "11/3",
            EVENT,
            ["section/6/3", "section/6/4"],
            "Section 6(2) provides for the commencement of section 6(3) and (4) in particular circumstances",
        ),
        ("11/4", ORDERED, ["section/8", "schedule"], "Section 8 and the schedule"),
    ],
    6: [("97/1", ORDERED, REST, "except this section and sections 3 to 6, 55, 71, 94 and 95")],
    7: [
        ("26/2", ON, sections(24, 25, 26), "This section and sections 24 and 25"),
        ("26/3", ORDERED, REST, "The remaining provisions"),
    ],
    8: [("3/1", ORDERED, REST, "except this section")],
    9: [("62/2", ORDERED, REST, "other than sections 1(4), 17(3), 58 to 60 and this section")],
    10: [
        ("3/2", ON, sections(3), "This section comes into force"),
        ("3/3", ORDERED, REST, "The remaining provisions"),
    ],
    11: [("2/1", NEXT, WHOLE, "This Act comes into force")],
    12: [
        ("100/2", ORDERED, REST, "other than this section and sections 27 to 32, 56, 70 and 96"),
        (
            "100/3",
            EVENT,
            sections(27, 28, 29, 30, 31, 32, 56),
            "Sections 27 to 32 and 56 come into force in accordance with section 26",
        ),
        ("100/4", NEXT, sections(70), "Section 70 comes into force"),
    ],
}
QUALIFICATIONS = {
    (1, "5/1"): "partial introductions at s.1(1) and (3) only for the listed Schedule provisions",
    (1, "5/3"): "remaining purposes of s.1(1) and (3) start here",
    (5, "11/1"): "Board areas under ss.4 and 7, subject to modifications",
    (5, "11/3"): "s.6(2) revocation before roll-out or day after a rejected question",
    (12, "100/2"): "ss.44-52 have a latest appointment day, s.100(5) allows different purposes",
    (12, "100/3"): "s.26 requires an operative designation order or a later day under it",
}


def read(path):
    return json.loads(path.read_bytes())


def norm(node):
    return " ".join(" ".join(node.itertext()).split())


def clocks(n, authorities, assent):
    found = {}
    for address, rule, targets, subject in CLAUSES[n]:
        path = "section/" + address
        phrase = authorities[path]
        require(subject in phrase, f"Different target in asp {n} {path}")
        if rule == ON:
            require("into force on Royal Assent" in phrase, "Check express assent day")
        elif rule == NEXT:
            require(
                "on the day after Royal Assent" in phrase
                or "on the day after the Bill for this Act receives Royal Assent" in phrase,
                "Check next day",
            )
        elif rule == SIX:
            require(
                "at the end of the period of six months beginning with the date of Royal Assent" in phrase,
                "Check inclusive period",
            )
        elif rule == PENSIONS:
            six = date.fromisoformat(expected_day(MAKER, assent, Rule("commencement", "monthsFromAssent", 6))[2])
            require(
                (six.replace(day=1) + timedelta(days=32)).replace(day=1).isoformat() == rule.value,
                "Wrong first day after the containing month",
            )
        elif rule == ORDERED and (n, address) != (5, "11/1"):
            require(
                "order" in phrase and ("appoint" in phrase or "in accordance with provision made" in phrase),
                "Check delegated commencement",
            )
        else:
            require((n, address) in ((5, "11/1"), (5, "11/3"), (12, "100/3")), "Unknown event")
        result = expected_day(MAKER, assent, rule)
        require(result[0] in ("dated", "delegatedAppointment", "eventUnobserved"), "Clock requires review")
        found[path] = {
            "kind": rule.timing,
            "value": rule.value,
            "role": rule.role,
            "scope": targets,
            "day": result[2] if result[0] == "dated" else None,
            "text": phrase,
        }
        if (n, address) in QUALIFICATIONS:
            found[path]["qualification"] = QUALIFICATIONS[n, address]
    return found


def partition(n, default, clauses):
    count = COUNTS[n - 1]
    splits = SPLITS.get(n, {})
    units = [
        (number, sub)
        for number in range(1, count + 1)
        for sub in (range(1, splits[number] + 1) if number in splits else [0])
    ]
    names = [f"section/{num}" + (f"/{sub}" if sub else "") for num, sub in units]
    targets = {0: default, **{j: c["scope"] for j, c in enumerate(clauses.values(), 1)}}
    references = {str(i): p for i, p in enumerate(["default", *clauses]) if targets[i]}
    if n == 1:
        references["4"] = "mixed introductions"
    residual = [i for i, paths in targets.items() if paths == REST]
    require(
        len(residual) <= 1
        and all(p in names for paths in targets.values() for p in paths if p.startswith("section/")),
        "Wrong or overlapping residual scope",
    )
    bands = []
    for path, (number, sub) in zip(names, units, strict=True):
        hits = [i for i, paths in targets.items() if path in paths or paths == WHOLE]
        if n == 1 and path in INTRODUCTIONS:
            require(not hits and residual == [3], "Whole clock on a mixed introductory subsection")
            hits = [4]
        require(len(hits or residual) == 1, f"Missing or overlapping rule {n} {path}")
        (ref,) = hits or residual
        if bands and bands[-1][3] == ref:
            start, position, length, _ = bands[-1]
            if (not position and not sub and start + length == number) or (
                position and sub and start == number and position + length == sub
            ):
                bands[-1][2] += 1
                continue
        bands.append([number, sub, 1, ref])
    require(set(references) == {str(ref) for *_, ref in bands}, "Unused reference")
    return {
        "sections": count,
        "splits": {str(k): v for k, v in splits.items()},
        "units": len(units),
        "references": references,
        "bands": bands,
    }


def original_scope(n, doc, words):
    owner = f"asp/2009/{n}"
    (body,) = doc.root.findall(f"./{LEG}Primary/{LEG}Body")
    numbered = [
        (p.get("id"), identifier(p.get("IdURI", "")))
        for p in body.iter(LEG + "P1")
        if p.get("id", "").startswith("section-")
    ]
    require(
        numbered == [(f"section-{i}", f"{owner}/section/{i}") for i in range(1, COUNTS[n - 1] + 1)],
        "Changed original section identifiers",
    )
    for section, count in SPLITS.get(n, {}).items():
        (node,) = body.findall(f".//*[@id='section-{section}']")
        require(
            [p.get("id") for p in node.iter(LEG + "P2") if p.get("id", "").startswith("section-")]
            == [f"section-{section}-{i}" for i in range(1, count + 1)],
            "Changed split subsection inventory",
        )
    if n == 2:
        (schedules,) = doc.root.findall(f"./{LEG}Primary/{LEG}Schedules")
        require(
            "financial year 2009/10" in words["section/1/1"]
            and not re.search(
                r"commenc|into force|into operation|Royal Assent",
                norm(body) + " " + norm(schedules),
                re.IGNORECASE,
            ),
            "Check Budget Act for a distinct commencement clause",
        )
    for _, _, paths, _ in CLAUSES[n]:
        for path in paths:
            if path.startswith("schedule"):
                require(
                    sum(identifier(e.get("IdURI", "")) == owner + "/" + path for e in doc.root.iter()) == 1,
                    f"Different Schedule target {path}",
                )


def limitations(n, words, day):
    def part(*paths):
        return {"section/" + p: words["section/" + p] for p in paths}

    if n == 1:
        found = part("5/1", "5/2", "5/3")
        require(
            "section 1(1) in so far as it introduces them" in found["section/5/1"]
            and "paragraphs 1, 4 and 9 of schedule 3 (and section 1(3) in so far as it introduces those paragraphs)"
            in found["section/5/1"]
            and "may be moved only by a member of the SPCB" in found["section/5/2"],
            "Review partial introduction or motion restriction",
        )
        return {
            "partial_introductions": INTRODUCTIONS,
            "assent": day,
            "remaining": PENSIONS.value,
            "authority": found,
        }
    if n == 4:
        found = part("4/2", "4/3", "4/3/a", "4/3/b", "3/2")
        require(
            "always had effect" in found["section/4/2"]
            and "settled before" in found["section/4/3/a"]
            and "determined before" in found["section/4/3/b"],
            "Check deemed effect and finality exceptions",
        )
        return {"retrospective_after_commencement": found}
    if n == 5:
        found = part(
            "4/1",
            "4/2",
            "4/3",
            "4/4",
            "6/1",
            "6/2",
            "6/2/a",
            "6/2/b",
            "6/3",
            "6/3/a",
            "6/3/b",
            "6/3/c",
            "6/3/d",
            "6/4",
            "7/1",
            "7/2",
            "7/3",
            "7/3/a",
            "7/3/b",
        )
        require(
            "areas specified in the order" in found["section/4/1"]
            and "not specified in the pilot order" in found["section/7/1"]
            and "before a roll-out order is made" in found["section/6/2/a"]
            and "but is not agreed" in found["section/6/2/b"]
            and "day after the question is put" in found["section/6/2"]
            and "When a roll-out order is made section 6 is repealed" in found["section/7/2"],
            "Different pilot conditions",
        )
        return {"pilot": found}
    if n == 10:
        require(
            "different days may be appointed for different purposes" in words["section/3/3"], "Check purpose power"
        )
        return {"purpose_power": words["section/3/3"]}
    if n == 12:
        found = part(
            "24/1",
            "24/1/a",
            "24/1/b",
            "26/1",
            "26/1/a",
            "26/1/b",
            "26/2",
            "26/2/a",
            "26/2/b",
            "100/2",
            "100/3",
            "100/5",
        )
        require(
            "sections 44 to 52, being no later than 18 months" in found["section/100/2"]
            and "different purposes" in found["section/100/5"]
            and "Sections 27 to 32 and 56 have effect only from" in found["section/26/1"]
            and "section 24(1) comes into force" in found["section/26/1/a"]
            and "such later day or days" in found["section/26/1/b"],
            "Check designation or long stop",
        )
        latest = expected_day(MAKER, day, Rule("latestAppointment", "monthsFromAssent", 18))[2]
        return {
            "section/100/2": {"scope": sections(*range(44, 53)), "latest_appointment": latest},
            "designation_text": found,
            "designation_day": None,
        }
    return {}


def enactments(sources, law):
    captures = read(ORIGINALS)["originals"]
    require(
        {k for k in captures if k.startswith("asp/")} == set(ACTS), "Different Scottish registration inventory"
    )
    rows = {}
    for n, owner in enumerate(ACTS, 1):
        doc = sources.document(owner, "enacted")
        require(reference(doc) == captures[owner]["original"], "Changed Scottish original")
        assent = read_assent(doc)
        day = assent["day"]
        require(
            assent["printed_dates"] == (day,)
            and day.startswith("2009-")
            and law["order_start"] <= day < law["cutover"],
            "Check assent and governing law",
        )
        words, authorities, headings = authority_passages(doc, owner)
        require(bool(headings) == bool(CLAUSES[n]), "Different commencement heading")
        original_scope(n, doc, words)
        clauses = clocks(n, authorities, day)
        scope = DEFAULTS.get(n, [])
        default = {
            "scope": scope,
            "day": day if scope else None,
            "authority": old.ORDER + "/schedule/1/paragraph/2/b",
            "url": xml_url(old.ORDER, "made"),
        }
        rows[owner] = {
            "title": text(next(doc.root.iter(LEG + "Title"))),
            "day": day,
            "regime": old.EARLY,
            "default": default,
            "clauses": clauses,
            "limits": limitations(n, words, day),
            "original": reference(doc),
            "body": partition(n, scope, clauses),
        }
    return rows


def ss(*items):
    return [f"s. {x}" for x in items]


def sch(n, *items):
    return [f"sch. {n} para. {x}" for x in items]


# Read the instrument separately from the National Archives changes listing.
# Each stage lists its article, date, and expected editorial labels (including
# ranges and abbreviated Schedule names). These labels are not legal subjects
# outside this reconciliation.
ORDERS = {
    "ssi/2009/172": (
        4,
        "section 4(1)",
        ["The appointed day", "coming into force is 17th June 2009"],
        [("2", "2009-06-17", ss(1, 2, 3))],
    ),
    "ssi/2009/242": (
        5,
        "section 4(1)",
        [
            "coming into force of sections 1 to 3",
            "Fife Health Board",
            "Dumfries and Galloway Health Board",
            "is 24th June 2009",
        ],
        [("2", "2009-06-24", ss(1, 2, 3), "qualified")],
    ),
    "ssi/2009/433": (
        5,
        "section 11(4)",
        ["coming into force of paragraph 1 of the schedule", "is 8th January 2010"],
        [("2", "2010-01-08", sch(1, 1))],
    ),
    "ssi/2009/393": (
        6,
        "sections 94(1) and 97(1)",
        [
            "means 26th November 2009",
            "only for that purpose",
            "Section 79(1), (2)(a) to (d) and (3)",
            "Section 82(1) and (2)(f)",
            "Section 96 Only for the purpose of giving effect",
            "Schedule 3, paragraphs 2, 7 and 14",
        ],
        [
            (
                "2 Sch.",
                "2009-11-26",
                ss(
                    1,
                    2,
                    *range(7, 42),
                    *range(43, 55),
                    *range(72, 79),
                    "79(1)(2)(a)-(d)(3)",
                    80,
                    81,
                    "82(1)(2)(f)",
                    83,
                    91,
                    92,
                    93,
                )
                + sch(1, *range(1, 15))
                + sch(3, 2, 7, 14),
            ),
            ("2 Sch.", "2009-11-26", ss(96), "qualified"),
        ],
    ),
    "ssi/2010/401": (
        6,
        "sections 94(1) and 97(1)",
        [
            "on 29th November 2010",
            "paragraphs 13 and 14 of Schedule 2",
            "on 24th December 2010",
            "section 79(2)(e) to (g) and (i)",
            "section 82(2)(a) to (e)",
            "section 96 so far as not already in force",
            "schedule 2 so far as not already in force",
            "schedule 3 so far as not already in force",
            "on 1st June 2011",
            "section 79(2)(h)",
        ],
        [
            ("2(a)", "2010-11-29", ss(60)),
            ("2(b)", "2010-11-29", sch(2, 13, 14)),
            ("3(a)", "2010-12-24", ss(56, 57, 58)),
            ("3(b)", "2010-12-24", ss(61)),
            ("3(c)", "2010-12-24", ss(*range(65, 71))),
            ("3(d)", "2010-12-24", ss("79(2)(e)-(g)(i)")),
            ("3(e)", "2010-12-24", ss("82(2)(a)-(e)")),
            ("3(f)", "2010-12-24", ss(96), "remainder"),
            ("3(g)", "2010-12-24", sch(2, *range(1, 13))),
            ("3(h)", "2010-12-24", sch(3, 1, 3, 4, 5, 6, *range(8, 14))),
            ("4(a)", "2011-06-01", ss(59)),
            ("4(b)", "2011-06-01", ss("79(2)(h)")),
        ],
    ),
    "ssi/2010/129": (
        7,
        "section 26(3)",
        ["on 2nd April 2010", "section 1(5)", "section 12", "section 16", "section 20"],
        [(f"2({a})", "2010-04-02", ss(n)) for a, n in zip("abcd", ["1(5)", 12, 16, 20], strict=True)],
    ),
    "ssi/2010/277": (
        7,
        "section 26(3)",
        [
            "so far as not already in force",
            "on 14th November 2010",
            "does not apply to section 23",
            "Section 18(2) comes into force on that date immediately after section 19(2)",
        ],
        [
            ("2", "2010-11-14", ss("1(1)-(4)(6)-(9)", *range(2, 12), 13, 14, 15, 17, "18(1)", 19, 21, 22)),
            ("2", "2010-11-14", ss("18(2)"), "qualified"),
        ],
    ),
    "ssi/2010/368": (
        7,
        "section 26(3)",
        ["Section 23 of", "comes into force on 14th November 2010"],
        [("2", "2010-11-14", ss(23))],
    ),
    "ssi/2010/115": (
        8,
        "section 3(1)",
        [
            "in so far as they are not already in force",
            "24th March 2010 in respect of offences committed on or after that date",
        ],
        [("2", "2010-03-24", ss(1, 2))],
    ),
    "ssi/2010/357": (
        9,
        "section 62(2)",
        [
            "on 1st December 2010",
            "the provisions of the 2009 Act, insofar as not already in force, other than",
            "section 52",
            "section 53(2)(a) to (d)",
        ],
        [
            (
                "2(a)",
                "2010-12-01",
                ss(
                    "1(1)-(3)",
                    *range(2, 15),
                    16,
                    "17(1)(2)",
                    *range(18, 52),
                    "53(1)(2)(e)-(g)(3)-(5)",
                    54,
                    55,
                    56,
                    57,
                    61,
                )
                + sch(1, *range(1, 35))
                + ["sch. 2", "sch. 3"]
                + sch(4, *range(1, 19))
                + sch(5, *range(1, 8))
                + ["sch. 6"],
            )
        ],
    ),
    "ssi/2013/341": (
        9,
        "section 62(2)",
        ["on 16th December 2013", "section 52", "section 53(2)(a) to (d)"],
        [("2(a)", "2013-12-16", ss(52)), ("2(b)", "2013-12-16", ss("53(2)(a)-(d)"))],
    ),
    "ssi/2010/132": (
        10,
        "section 3(3)",
        ["in so far as it is not already in force, is 30th April 2010"],
        [("2", "2010-04-30", ss(1, 2) + [f"sch. para. {i}" for i in range(1, 4)])],
    ),
    "ssi/2009/341": (
        12,
        "section 100(2) and (5)",
        [
            "on 31st October 2009",
            "sections 1 to 24, 26, 33 to 43, 53 to 55, 57 to 62, 74 to 95, 97 and 98",
            "section 99, but only insofar as it relates",
            "paragraphs 1, 2 and 7 of schedule 2",
            "Sections 63 to 69 and 71 to 73 come into force on 1st April 2010",
            "Sections 44 to 52 come into force on 1st January 2011",
        ],
        [
            (
                "2(2)(a)",
                "2009-10-31",
                ss(*range(1, 25), 26, *range(33, 44), 53, 54, 55, *range(57, 63), *range(74, 96), 97, 98),
            ),
            ("2(2)(b)", "2009-10-31", ss(99), "qualified"),
            ("2(2)(c)", "2009-10-31", sch(2, 1, 2, 7)),
            ("2(3)", "2010-04-01", ss(*range(63, 70), 71, 72, 73)),
            ("2(4)", "2011-01-01", ss(*range(44, 53))),
        ],
    ),
}
CONTROLS = {
    "ssi/2010/50": (
        5,
        "sections 3(2)(a) and 19 of the Public Appointments and Public Bodies etc. (Scotland) Act 2003",
        [
            "day after the day on which it is made",
            "Paragraph 2 (",
            "of the schedule to the Health Boards",
            "Act 2009 is repealed",
        ],
        [],
    ),
    "ssi/2013/364": (
        5,
        "sections 4(1) and 10(2)",
        [
            "comes into force on 31st December 2013",
            "(Commencement No. 1) Order 2009 is revoked",
            "section 1(1) to (5) and (7) of the Act continues in force",
            "Section 6(4) of the Act has effect only in respect of the specified areas",
            "Fife Health Board",
            "Dumfries and Galloway Health Board",
        ],
        [],
    ),
}


def appointments(sources, acts, effects):
    captured = read(INSTRUMENTS)
    require(set(captured) == set(ORDERS) | set(CONTROLS), "Unexpected set of instruments")
    orders = {}
    expected = Counter()
    observed = Counter()
    for owner, records in effects.items():
        for row in records:
            if row["type"] != "coming into force":
                continue
            (stage,) = row["stages"]
            require(
                row["affected_act"] == owner
                and row["attributes"]["AffectedExtent"] == "S"
                and not stage["invalid_date"]
                and not stage["prospective"],
                "Check scope of Scottish stage",
            )
            observed[
                (
                    owner,
                    row["affecting_act"],
                    row["affecting_label"],
                    stage["day"],
                    row["affected_label"].lower(),
                    stage["qualification"],
                )
            ] += 1
    for item, (n, power, fragments, groups) in {**ORDERS, **CONTROLS}.items():
        owner = ACTS[n - 1]
        doc = sources.document(item, "made")
        require(reference(doc) == captured[item]["original"], "Changed as-made order")
        preamble, _ = enabling_sources(doc)

        def normalize(t):
            return re.sub("[^a-z0-9]", "", t.lower())

        title = " of the " + acts[owner]["title"] if item != "ssi/2010/50" else ""
        require(
            preamble.startswith("The Scottish Ministers make the following Order")
            and normalize(power + title) in normalize(preamble),
            "Different maker or enabling provision",
        )
        body = norm(next(doc.root.iter(LEG + "Body")))
        if item == "ssi/2009/393":
            body += " " + norm(next(doc.root.iter(LEG + "Schedule")))
        require(all(f in body for f in fragments), f"Changed order scope {item}")
        (made,) = [x.get("Date") for x in doc.root.iter(META + "Made")]
        require(acts[owner]["day"] <= made, "Order predates Royal Assent")
        later = changes(sources, captured[item]["effects"], item)
        entries = [(x["type"], x["affecting_act"], x["affecting_label"], x["stages"][-1]["day"]) for x in later]
        if item == "ssi/2009/242":
            require(
                Counter(entries)
                == Counter(
                    [("revoked", "ssi/2013/364", "art. 2", "2013-12-31")]
                    + [("coming into force", item, "", made)] * 2
                ),
                "Pilot order control changed",
            )
        else:
            require(not entries, "Unreviewed change to order")
        stages = []
        for article, day, labels, *qualification in groups:
            require(made <= day, "Order made after appointed day")
            kind = qualification[0] if qualification else "whole"
            stages.append({"article": article, "day": day, "recorded_scope": kind, "labels": labels})
            expected.update((owner, item, "art. " + article, day, label, kind) for label in labels)
        orders[item] = {
            "parent": owner,
            "made": made,
            "enabling": preamble,
            "reviewed_phrases": fragments,
            "records": stages,
            "later_index": entries,
        }
    require(expected == observed, "Index and order readings disagree " + str((observed - expected).most_common(3)))
    return orders


def pilot(sources, orders, records):
    revoke = "2013-12-31"
    note = text(next(sources.document("ssi/2013/364", "made").root.iter(LEG + "ExplanatoryNotes")))
    require(
        "brings the pilot scheme to an end in terms of section 6 of the 2009 Act" in note,
        "Check pilot termination",
    )
    act = sources.document(ACTS[4], "enacted")
    paths = [
        identifier(x.get("IdURI", ""))
        for x in act.root.iter(LEG + "P1")
        if x.get("id", "").startswith("schedule-")
    ]
    require(paths == [ACTS[4] + f"/schedule/paragraph/{k}" for k in (1, 2)], "Check unnumbered Schedule")
    repeal = (date.fromisoformat(orders["ssi/2010/50"]["made"]) + timedelta(days=1)).isoformat()
    require(repeal == "2010-02-14" and orders["ssi/2013/364"]["made"] <= revoke, "Check control dates")
    other = []
    for row in records:
        if row["type"] == "coming into force":
            continue
        stage = row["stages"][-1]
        if row["type"] == "repealed (cond.)":
            require(
                stage["qualification"] == "qualified"
                and stage["attributes"]["OtherQualification"] == "that being the date the pilot order is revoked"
                and [r["path"] for r in stage["commencing_refs"]] == ["ssi/2013/364/article/2"],
                "Changed pilot condition",
            )
        other.append(
            (row["type"], row["affected_label"], row["affecting_act"], row["affecting_label"], stage["day"])
        )
    require(
        Counter(other)
        == Counter(
            [
                ("repealed (cond.)", label, ACTS[4], f"s. 6(3)({letter})", revoke)
                for letter, label in zip("aabcd", ss("1(6)", "1(8)", "2-5", "6(1) (2)", 7), strict=True)
            ]
            + [
                ("restricted", "s. 6(4)", "ssi/2013/364", "art. 3(2)", revoke),
                ("repealed", "Sch. para. 2", "ssi/2010/50", "art. 3", repeal),
            ]
        ),
        "Check 2009 asp 5 controls",
    )
    return {
        "sole_schedule": paths,
        "pilot_order_revocation": revoke,
        "recorded_effects": other,
        "explanatory_note": note,
        "day_if_first_trigger": revoke,
        "exact_first_trigger": None,
    }


def review_editions(sources, effects):
    """Metadata at selected gaps is a cross-check, never the default rule."""
    captures = read(EDITS)["editions"]
    result = {}
    for n, subjects in (
        (4, [4]),
        (5, [6, 8]),
        (6, [42, 62, 63, 64, *range(84, 91)]),
        (9, [15]),
        (12, [25, *range(27, 33), 56]),
    ):
        owner = ACTS[n - 1]
        doc = sources.document(owner, str(AS_OF))
        require(reference(doc) == captures[owner]["dated"], "Dated source changed")
        labels = {r["affected_label"] for r in effects[owner] if r["type"] == "coming into force"}
        result[owner] = {"source": reference(doc), "section_groups": {}}
        for number in subjects:
            (group,) = (
                x
                for x in doc.root.iter(LEG + "P1group")
                if x.find(LEG + "P1") is not None and x.find(LEG + "P1").get("id") == f"section-{number}"
            )
            restriction = {(4, 4): "2009-04-17", (5, 6): "2013-12-31", (9, 15): "2010-12-01"}.get((n, number))
            if restriction:
                require(group.get("RestrictStartDate") == restriction, "Check editorial date")
            else:
                require(
                    group.get("Status") == "Prospective" and group.get("Match") == "false",
                    "Check prospective section",
                )
            require(not any(re.match(rf"s\. {number}(?!\d)", label) for label in labels), "New indexed start")
            result[owner]["section_groups"][str(number)] = group.attrib
    return result


def summarize(acts, orders):
    counts = Counter()
    for row in acts.values():
        for _, _, length, key in row["body"]["bands"]:
            path = row["body"]["references"][str(key)]
            if key == 0:
                kind = "default"
            elif path == "mixed introductions":
                kind = "mixed"
            else:
                clause = row["clauses"][path]
                kind = "dated" if clause["day"] else ("order" if clause["kind"] == ORDERED.timing else "event")
            counts[kind] += length
    stage_counts = Counter()
    for order in orders.values():
        for stage in order["records"]:
            stage_counts[stage["recorded_scope"]] += len(stage["labels"])
    return {
        "acts": len(acts),
        "sections": sum(row["body"]["sections"] for row in acts.values()),
        "units": sum(counts.values()),
        "units_by_route": dict(counts),
        "clauses": sum(len(r["clauses"]) for r in acts.values()),
        "acts_using_default": sum(bool(r["default"]["scope"]) for r in acts.values()),
        "commencement_orders": len(ORDERS),
        "other_instruments": len(CONTROLS),
        "coming_into_force_records": sum(stage_counts.values()),
        "index_labels": dict(stage_counts),
    }


def verify(sources):
    # Keep the receipt deterministic when called inside another collector.
    client = OfficialSources(sources.directory, offline=sources.offline, timeout=sources.timeout)
    law = old.governing(client, client.document(old.REFORM, "enacted"))
    base = client.document("ukpga/1998/46/section/28", "2010-01-05")
    (group,) = base.root.iter(LEG + "P1group")
    require(
        group.get("RestrictStartDate") == "1999-07-01" and group.get("RestrictEndDate") == "2016-05-23",
        "Recheck period of the Royal Assent rule",
    )
    law["section28_edition_bounds"] = group.attrib
    prior = old.earlier_changes(client)
    acts = enactments(client, law)
    feeds = read(EFFECTS)["feeds"]
    effects = {k: changes(client, feeds[k], k) for k in ACTS}
    orders = appointments(client, acts, effects)
    pilot_result = pilot(client, orders, effects[ACTS[4]])
    markers = review_editions(client, effects)
    paired = education(client, orders)
    route = directions(acts, orders)
    counts = summarize(acts, orders)
    counts["directions"] = dict(Counter(r["direction"] for items in route.values() for r in items))
    require(sum(counts["directions"].values()) == counts["units_by_route"]["order"], "Missing order direction")
    sources.used.update(client.used)
    return {
        "as_of": str(AS_OF),
        "law": law,
        "earlier_changes": prior,
        "acts": acts,
        "orders": orders,
        "education": paired,
        "pilot": pilot_result,
        "edition_markers": markers,
        "directions": route,
        "summary": counts,
        "sources": {str(p): digest(p) for p in (ORIGINALS, EFFECTS, EDITS, INSTRUMENTS)},
        "source_hashes": dict(sorted(client.used.items())),
        "in_force_denominator": None,
    }


TEXT_PINS = {
    "2010-11-13": "45184c3245ef465fe05bbeaa0bba3c11aa0035085456b8b52e568cd9d41415d6",
    "2010-11-14": "3da0ab4d8bb5f37b1aeb7305ee4038ee9a82f09b083ac5af2476c17cd8706368",
}


def tokens(t):
    result = re.findall(r"\([a-z0-9]+\)|[A-Za-z]+|\d+|[,.]", t)
    require("".join(result) == "".join(t.split()), "Tokenization drops text")
    return result


def education(sources, orders):
    original = ACTS[6]
    owner = "asp/2004/4/section/19"
    words = authority_passages(sources.document(original, "enacted"), original)[0]
    require("Act 2004 (asp 4) (“the 2004 Act”)" in words["section/1/1"], "Check target Act")
    day = "2010-11-14"
    order = orders["ssi/2010/277"]
    require(
        all(r["day"] == day for r in order["records"])
        and "Section 18(2) comes into force on that date immediately after section 19(2)"
        in order["reviewed_phrases"],
        "Check precedence",
    )
    evidence = {}
    for version, sha in TEXT_PINS.items():
        doc = sources.document(owner, version)
        (group,) = doc.root.iter(LEG + "P1group")
        (clause,) = (p for p in group.iter(LEG + "P2") if p.get("id") == "section-19-3")
        edge = "RestrictStartDate" if version == day else "RestrictEndDate"
        require(
            reference(doc)["sha256"] == sha
            and group.get(edge) == day
            and identifier(clause.get("IdURI", "")) == owner + "/3",
            "Wrong edit boundary or text",
        )
        evidence[version] = {"source": reference(doc), "tokens": tokens(text(clause))}
    before = evidence["2010-11-13"]["tokens"]
    after = evidence[day]["tokens"]
    current = before
    steps = []
    for path in ["section/19/2", "section/18/2"]:
        phrase = words[path]
        require(phrase.startswith("In section 19(3) of the 2004 Act"), "Different education target")
        left, right = re.findall("“([^”]+)”", phrase)
        old_tokens, new_tokens = tokens(left), tokens(right)
        (i,) = [index for index in range(len(current)) if current[index : index + len(old_tokens)] == old_tokens]
        current = current[:i] + new_tokens + current[i + len(old_tokens) :]
        steps.append({"path": path, "text": phrase, "old": old_tokens, "new": new_tokens, "result": current})
    require(current == after and current != before, "Unexpected published target wording")
    return {
        "target": owner + "/3",
        "ordered_by": "ssi/2010/277/article/2/3",
        "day": day,
        "versions": evidence,
        "edits": steps,
    }


def proof(data):
    lines = [
        f"import {MODULE}",
        "",
        "open UKLaw UKLaw.Interpretation UKLaw.Interpretation.PrimaryInventory",
        "open UKLaw.Interpretation.ScottishTiming2010 UKLaw.Interpretation.PrimaryCommencement",
        "open UKLaw.Interpretation.ScottishTiming2009",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        "",
    ]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    law = data["law"]
    check(f"SourceDates.scottishInterpretationAssent = {day_term(law['reform_assent'])}")
    check(f"Scope.scotlandCutover.day = {day_term(law['cutover'])}")
    check("regime false SourceDates.scottishInterpretationAssent = .savedOrder")
    check("regime false Scope.scotlandCutover.day = .reformPartOne")
    acts = data["acts"]
    for i, owner in enumerate(ACTS, 1):
        row = acts[owner]
        day = day_term(row["day"])
        lines += ["", f"-- {owner}"]
        check(f"regime false {day} = .savedOrder")
        check(f'registeredRoute "{owner}" true (.day {day}) .unverified = .established (Regime.savedOrder.route)')
        if row["default"]["scope"]:
            check(
                f"start .savedOrder {day} .ruledOut .silent = "
                f".established (.beginningOfDay {day_term(row['default']['day'])})"
            )
        for path, c in row["clauses"].items():
            lines.append("-- " + path)
            rule = Rule(c["role"], c["kind"], c["value"])
            check(
                f"readClause .scottishParliamentAct {day} .{rule.role} {lean_timing(rule)} .unconditional = "
                + lean_outcome(expected_day(MAKER, row["day"], rule))
            )
            if c["day"]:
                value = day_term(c["day"])
                check(
                    f"start .savedOrder {day} .ruledOut (.specified {value}) = .established (.beginningOfDay {value})"
                )
            elif rule == ORDERED:
                check(f"start .savedOrder {day} .ruledOut .appointment = .needsEvidence .appointment")
        body = row["body"]
        indices = sorted(int(i) for i in body["references"])
        bands = ", ".join("⟨" + ", ".join(map(str, band)) + "⟩" for band in body["bands"])
        check(f"verifies {i} {body['sections']} {indices} [{bands}] = true")
        findings = ", ".join(direction_term(x) for x in data["directions"][owner])
        check(f"directions {i} = [{findings}]")
    lines += ["", "-- Duplicated, misassigned and missing units"]
    check("verifies 2 10 [0] [⟨1, 0, 10, 0⟩, ⟨10, 0, 1, 0⟩] = false")
    check("verifies 2 10 [0,1] [⟨1, 0, 10, 1⟩] = false")
    check("verifies 2 10 [0] [⟨1, 0, 9, 0⟩] = false")
    lines += ["", "-- asp 1 s.5"]
    a = day_term(acts[ACTS[0]]["day"])
    b = day_term(acts[ACTS[0]]["limits"]["remaining"])
    check(f"pensionsRest {a} = some {b}")
    check(f"pensionsSlice {a} .established = some {a}")
    check(f"pensionsSlice {a} .ruledOut = some {b}")
    check(f"pensionsSlice {a} .unverified = none")
    for d, member, outcome in [
        ("2009-02-24", "established", "ruledOut"),
        ("2009-02-25", "established", "established"),
        ("2009-08-31", "ruledOut", "ruledOut"),
        ("2009-08-31", "unverified", "unverified"),
        ("2009-09-01", "ruledOut", "established"),
        ("2009-09-01", "unverified", "established"),
        ("2009-09-01", "established", "established"),
    ]:
        check(f"moverRestriction {day_term(d)} .{member} = .{outcome}")
    lines += ["", "-- asp 5 s.6 and SSI 2013/364"]
    revocation = day_term(data["pilot"]["pilot_order_revocation"])
    check(f"trigger (.revocation {revocation} .established) = some {revocation}")
    check(f"trigger (.revocation {revocation} .ruledOut) = none")
    check(f"trigger (.revocation {revocation} .unverified) = none")
    check(f"trigger (.rejectedQuestion {revocation}) = some {day_term('2014-01-01')}")
    check("trigger .unknown = none")
    for area in ["fife", "dumfriesAndGalloway", "other", "unknown"]:
        for n in range(1, 9):
            outcome = (
                "ruledOut"
                if n in (6, 8) or area == "other"
                else ("unverified" if area == "unknown" else "established")
            )
            check(f"savedByRevocation .{area} {n} = .{outcome}")
    lines += ["", "-- asp 7 ss.19(2),18(2) in SSI 2010/277 order and in reverse order"]
    edits = data["education"]
    before = json.dumps(edits["versions"]["2010-11-13"]["tokens"])
    after = json.dumps(edits["versions"]["2010-11-14"]["tokens"])
    intermediate = json.dumps(edits["edits"][0]["result"])
    for function, edit, body in zip(
        ("firstEducationEdit", "secondEducationEdit"), edits["edits"], (before, intermediate), strict=True
    ):
        check(f"{function} {body} = substituteOnce {body} {json.dumps(edit['old'])} {json.dumps(edit['new'])}")
    check(f"firstEducationEdit {before} = some {intermediate}")
    check(f"checkedEdits .established {before} = some {after}")
    check(f"(secondEducationEdit {before}).bind firstEducationEdit = none")
    check(f"checkedEdits .unverified {before} = none")
    check('substituteOnce ["a", "a", "a"] ["a", "a"] ["b"] = none')
    lines += ["", "-- SSI 2010/115 art.2"]
    day = data["orders"]["ssi/2010/115"]["records"][0]["day"]
    before = (date.fromisoformat(day) - timedelta(days=1)).isoformat()
    check(f"offenceDay (some {day_term(before)}) = .ruledOut")
    check(f"offenceDay (some {day_term(day)}) = .established")
    check("offenceDay none = .unverified")
    lines += ["", "-- asp 12 ss.26, 100 and SSI 2009/341 art.2(4)"]
    latest = acts[ACTS[-1]]["limits"]["section/100/2"]["latest_appointment"]
    check(f"climateLatest = {day_term(latest)}")
    (phase,) = [r for r in data["orders"]["ssi/2009/341"]["records"] if r["article"] == "2(4)"]
    actual = day_term(phase["day"])
    for label in phase["labels"]:
        check(f"climateLimit {int(label[3:])} (some {actual}) = .established")
    check(f"climateLimit 44 (some {day_term(latest)}) = .established")
    check(f"climateLimit 44 (some {day_term('2011-02-05')}) = .ruledOut")
    check("climateLimit 44 none = .unverified")
    check(f"climateLimit 43 (some {actual}) = .unverified")
    check("advisoryDay .unresolved = none")
    lines += ["", "-- Illustrative designation facts only"]
    check(f"advisoryDay (.noLaterDay {actual}) = some {actual}")
    check(f"advisoryDay (.laterDay {actual} climateLatest) = some climateLatest")
    check(f"advisoryDay (.laterDay climateLatest {actual}) = none")
    check(f"advisoryDay (.laterDay {actual} {actual}) = none")
    return "\n".join(lines) + "\n"


def reviewed_units(n, row):
    """Expand only addresses whose enacted rule calls for an appointment."""
    for section, sub, count, index in row["body"]["bands"]:
        clause = row["clauses"].get(row["body"]["references"][str(index)], {})
        if clause.get("kind") == ORDERED.timing:
            for i in range(count):
                yield (section, sub + i) if sub else (section + i, 0)


def directions(acts, orders):
    results = {}
    for n, owner in enumerate(ACTS, 1):
        output = []
        for section, sub in reviewed_units(n, acts[owner]):
            trace = []
            for item, order in orders.items():
                if order["parent"] != owner:
                    continue
                for stage in order["records"]:
                    for label in stage["labels"]:
                        if not re.match(rf"s\. {section}(?!\d)", label):
                            continue
                        if sub:
                            require(
                                (n, section) in [(9, 1), (9, 17)]
                                and label == {1: "s. 1(1)-(3)", 17: "s. 17(1)(2)"}[section]
                                and 1 <= sub <= (3 if section == 1 else 2),
                                "Check subsection coverage",
                            )
                        trace.append(
                            {"source": item, "article": stage["article"], "day": stage["day"], "label": label}
                        )
            special = None
            if (n, section) in [(4, 4), (9, 15)]:
                require(not trace, "Specific entry has appeared for an order-wide subject")
                source = "ssi/2009/172" if n == 4 else "ssi/2010/357"
                (stage,) = orders[source]["records"]
                trace.append({"source": source, "article": stage["article"], "day": stage["day"], "label": None})
                special = "Act apart from s.4(1) and s.5" if n == 4 else "Remainder except s.52 and s.53(2)(a)-(d)"
            days = sorted({step["day"] for step in trace})
            if not days:
                kind = "untraced"
            elif n == 5:
                kind = "pilotOnly"
            elif (n, section) == (12, 99):
                kind = "purposeOnly"
            elif len(days) > 1:
                kind = "staged"
            elif any(
                x["source"] in ("ssi/2010/115", "ssi/2010/132", "ssi/2010/277", "ssi/2010/357") for x in trace
            ):
                kind = "remainder"
            else:
                kind = "named"
            output.append(
                {
                    "section": section,
                    "subsection": sub,
                    "direction": kind,
                    "days": days,
                    "trace": trace,
                    "general_words": special,
                }
            )
        results[owner] = output
    return results


def direction_term(record):
    days = record["days"]
    boundaries = [days[0], days[-1]] if len(days) > 1 else days
    value = "." + record["direction"] + "".join(" " + day_term(d) for d in boundaries)
    return f"({record['section']}, {record['subsection']}, {value})"


def report(data):
    counts = data["summary"]
    rows = []
    for n, owner in enumerate(ACTS, 1):
        row = data["acts"][owner]
        link = row["original"]["url"].removesuffix("/data.xml")
        implicit = ", ".join(map(old.display, row["default"]["scope"]))
        clues = []
        for path, c in row["clauses"].items():
            scope = ", ".join(old.display(t) if t != "schedule" else "Schedule" for t in c["scope"])
            if n == 1:
                scope = scope.replace("Sch. 1 para.", "Sch. 1 rule")
            kind = c["day"] or ("order" if c["kind"] == ORDERED.timing else "event")
            if c.get("qualification"):
                kind += " (" + c["qualification"] + ")"
            clues.append(
                f"[{old.display(path)}]({link.removesuffix('/enacted')}/{path}/enacted) → {scope} → {kind}"
            )
        rows.append(f"| [{n}]({link}) | {row['day']} | {implicit or '—'} | {'<br>'.join(clues) or '—'} |")
    table = "\n".join(rows)
    return f"""# How the 2009 Scottish Acts begin

The 12 enacted Acts have **341 body sections**. Five contain different timing
rules within one section. Counting their subsections separately gives **353 units**.
Of these, 31 use a Royal Assent default, 36 receive express dates, 2 have
mixed commencement by purpose, 275 require Ministerial appointment and 9
depend on an event. Schedule entries appear separately and are outside the 353.

These are readings of the original statutory directions. They do not measure
the number of provisions in force on 11 December 2026.

## Which law sets the clock?

The [1999 interpretation order](https://www.legislation.gov.uk/uksi/1999/1379/made)
began on the [principal appointed day](https://www.legislation.gov.uk/uksi/1998/3178/article/3/made),
1 July 1999. Article 6 and [Schedule 1 paragraph 2](https://www.legislation.gov.uk/uksi/1999/1379/schedule/1/paragraph/2/made)
supply an assent-time start to a provision with no other commencement rule.
[Scotland Act 1998 s.28(3)](https://www.legislation.gov.uk/ukpga/1998/46/section/28/2010-01-05)
takes assent to occur at the beginning of the day the Letters Patent are recorded.
The captured section version spans 1 July 1999 to 23 May 2016.
The [2010 reform, ss.55 and 58](https://www.legislation.gov.uk/asp/2010/10/enacted)
preserves the earlier Order for these Acts, all assented to before 4 June 2010.

A whole-Order XML edition dated to the first assent was unavailable. The reader
uses the original and the [ten recorded changes](https://www.legislation.gov.uk/changes/affected/uksi/1999/1379).
None identifies Schedule 1 paragraph 2. Five amendments of Schedule 2 were
checked separately for their subject matter. The calendar-month definition
is unaffected by those amendments. The Budget Act's financial year is a
period of application. No distinct commencement clause was found in its
enacted body or schedules.

## Original readings

Numbers denote sections unless designated otherwise. The default column
starts on the Royal Assent date in that row. The last column gives the
commencement clause, the provisions it addresses and the reading.
A remainder excludes the separately treated subjects in that Act.

| 2009 asp | Royal Assent | Default scope | Express directions |
|---|---|---|---|
{table}

In Act 1, the list in s.5(1) carries the introductory words of ss.1(1)
and 1(3) only for the named rules and paragraphs. Those two subsections
are counted as mixed. The rest starts on 1 September 2009, the first day
of the month after the month containing the six-month anniversary.
The earlier start for s.3 comes with a temporary restriction on who may
move a motion. The model tests members of the Scottish Parliamentary
Corporate Body (SPCB), non-members and unknown membership on both sides of the relevant period.

## The appointments

The [orders manifest](orders.json) contains 13 appointments and 2 later controls.
Across all 12 parent searches, the reader reconciles **374** entries headed
“coming into force” by instrument, article, date, lower-cased target label
and qualification. The index classifies 367 as whole, 6 as qualified and 1
as remainder. A label can describe part of a section or a Schedule. The
wording of the instrument controls the scope of the reading.

Across the **275** body units requiring appointment, 172 have a direct
direction, 81 fall within remainder wording, 5 receive stages on multiple
days, 3 are covered for two pilot areas only and 1 is covered for a limited
purpose. For **13**, the reviewed orders give no date. The earlier or
later dates in a staged unit refer to different parts or purposes.
The [receipt](sources.json) keeps every intermediate date, article and
label in `directions`. A null label flags an application of general words
without a separate entry for the subject.

* **Act 4.** [SSI 2009/172 art.2](https://www.legislation.gov.uk/ssi/2009/172/made)
  appoints 17 June 2009 for the Act under s.4(1). The exceptions in s.4(1)
  are that subsection and s.5. Sections 4(2) and (3) therefore fall within
  the direction along with ss.1–3. The earlier editorial date for the s.4
  group does not settle the timing of each subsection. Deemed retrospective
  effect under s.4(2) remains subject to the s.4(3) exceptions for claims settled or
  proceedings determined before commencement of s.4(2).
* **Act 5.** [SSI 2009/242 art.2](https://www.legislation.gov.uk/ssi/2009/242/made)
  appoints 24 June 2009 for ss.1–3 in Fife and Dumfries and Galloway
  Health Board areas. [SSI 2009/433 art.2](https://www.legislation.gov.uk/ssi/2009/433/made)
  appoints only paragraph 1 of the single unnumbered Schedule for 8 January 2010.
  The index calls it “sch. 1 para. 1”. The original address is
  `schedule/paragraph/1`. [SSI 2010/50 arts.1 and 3](https://www.legislation.gov.uk/ssi/2010/50/made)
  repeals paragraph 2 on 14 February 2010. Neither supplies a date for s.8.
* **Act 6.** [SSI 2009/393 art.2 and Schedule](https://www.legislation.gov.uk/ssi/2009/393/made)
  applies on 26 November 2009. In s.79 it covers (1), (2)(a)–(d) and (3),
  in s.82 it covers (1) and (2)(f), and s.96 is limited to giving effect to
  Schedule 3 paragraphs 2, 7 and 14.
  [SSI 2010/401 arts.2–4](https://www.legislation.gov.uk/ssi/2010/401/made)
  adds dates of 29 November 2010, 24 December 2010 and 1 June 2011.
  Section 79(2)(h) is in the last group. Sections 42, 62–64 and 84–90
  remain untraced in the reviewed orders.
* **Act 7.** [SSI 2010/129](https://www.legislation.gov.uk/ssi/2010/129/made)
  selects ss.1(5), 12, 16 and 20 for 2 April 2010.
  [SSI 2010/277 art.2](https://www.legislation.gov.uk/ssi/2010/277/made)
  appoints 14 November 2010 for the remainder except s.23, with a specific
  sequence below. [SSI 2010/368](https://www.legislation.gov.uk/ssi/2010/368/made)
  separately appoints s.23 for that same day.
* **Act 8.** [SSI 2010/115 art.2](https://www.legislation.gov.uk/ssi/2010/115/made)
  appoints 24 March 2010 for the remainder in respect of offences committed
  on or after that date. A missing date of commission stays unknown.
* **Act 9.** [SSI 2010/357 art.2(a)](https://www.legislation.gov.uk/ssi/2010/357/made)
  appoints 1 December 2010 for the remainder except s.52 and s.53(2)(a)–(d).
  That general wording includes s.15 if still outstanding, although there is
  no individual s.15 entry. Its [dated group](https://www.legislation.gov.uk/asp/2009/9/section/15/2026-12-11)
  also begins on that date. [SSI 2013/341](https://www.legislation.gov.uk/ssi/2013/341/made)
  names both exceptions for 16 December 2013.
* **Act 10.** [SSI 2010/132 art.2](https://www.legislation.gov.uk/ssi/2010/132/made)
  appoints 30 April 2010 for the remainder.
* **Act 12.** [SSI 2009/341 art.2](https://www.legislation.gov.uk/ssi/2009/341/made)
  directs the first group for 31 October 2009, limiting s.99 to Schedule 2
  paragraphs 1, 2 and 7. Sections 63–69 and 71–73 follow on 1 April 2010.
  Sections 44–52 follow on 1 January 2011, within the 4 February 2011
  limit. The limit cannot supply a missing appointment. No appointment was
  traced for s.25. Starting s.26 itself supplies no designation under s.24(1)
  and fixes no date for ss.27–32 or 56.

## Two consequences checked in Lean

**Health Boards.** [SSI 2013/364 arts.1–3](https://www.legislation.gov.uk/ssi/2013/364/made)
revoked the pilot order on 31 December 2013. Five conditional repeal records
under Act 5 s.6(3) cite that event, and the explanatory note attributes
termination to s.6. Section 6(2)(a) operates that day if revocation
precedes a roll-out order. A rejected approval question under limb (b)
instead operates the day after the question is put. Independent evidence
excluding an earlier alternative trigger is outside this review. The date
of the first trigger stays open. Article 3 continues s.1(1)–(5) and (7)
for the pilot areas and limits the effect of s.6(4) to those areas.

**Education.** Act 7 sections [19(2)](https://www.legislation.gov.uk/asp/2009/7/section/19/enacted)
and [18(2)](https://www.legislation.gov.uk/asp/2009/7/section/18/enacted)
amend the same phrase in the 2004 Act. SSI 2010/277 art.2(3) places
s.18(2) immediately after s.19(2). Lean applies those two substitutions
to the tokens of the entire [13 November subsection](https://www.legislation.gov.uk/asp/2004/4/section/19/3/2010-11-13)
and obtains the [14 November subsection](https://www.legislation.gov.uk/asp/2004/4/section/19/3/2010-11-14).
Reversing the sequence removes the unique target of the other substitution.
The check retains punctuation and references, discarding whitespace and
XML markup. It makes no claim about the tribunal's decision in any case.

## Verification boundary

The reader checks source identities, digests, assents, clauses, body addresses,
labels and selected edition markers from {len(data["source_hashes"])} distinct official responses.
[Lean](Checked.lean) checks the {counts["clauses"]} clocks, statutory defaults, the
partition and clause reference at every body unit, the order-direction
categories and date bounds, and the examples and counterexamples above.
The model takes the legal reading as input. Extraction, interpreting words,
the editorial index and CLML dates sit outside the kernel.

Prospective markup occurs at the 13 untraced sections and 7 designation
subjects. It does not prove that no appointment ever occurred. Orders address
provisions as they stand when the orders operate. Changes to Acts 6, 7 and 9
during the appointment periods preclude treating these results as proof that
all original wording commenced unchanged. Complete amendment histories,
transitional cases, the status of each Schedule paragraph and present legal
effect are outside the count.

Run `python -m audit.scottish_timing_2009 --expect` with the official cache
present to repeat the offline source checks, compile the model and compare
the regenerated outputs byte for byte.
"""


def run(output=OUTPUT, expect=False):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        script = proof(data)
        path.write_text(script, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        (work / "orders.json").write_bytes(INSTRUMENTS.read_bytes())
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        files = ["orders.json", "sources.json", "Checked.lean", "README.md"]
        coverage = {
            "as_of": str(AS_OF),
            "year": 2009,
            "scope": "Scottish Acts, original commencement directions",
            "in_force_denominator": None,
            "summary": data["summary"],
            "kernel_checks": script.count("example :"),
            "inputs": data["sources"],
            "source_count": len(data["source_hashes"]),
            "code": {
                str(p): digest(p)
                for p in (
                    MODEL,
                    Path("audit/scottish_timing_2009.py"),
                    Path("audit/scottish_timing_2010.py"),
                    Path("audit/primary_cohort.py"),
                    Path("audit/primary_commencement.py"),
                    Path("audit/remote_gambling_2014.py"),
                    Path("UKLaw/Interpretation/PrimaryCommencement.lean"),
                    Path("UKLaw/Interpretation/PrimaryInventory.lean"),
                    Path("UKLaw/Interpretation/ScottishTiming2010.lean"),
                )
            },
            "outputs": {name: digest(work / name) for name in files},
        }
        json_file(work / "coverage.json", coverage)
        files.append("coverage.json")
        compare = OUTPUT if expect is True else expect
        if compare and compare.is_file():
            require(compare.name == "coverage.json", "Expected coverage.json or its directory")
            compare = compare.parent
        if compare:
            for name in files:
                require((compare / name).read_bytes() == (work / name).read_bytes(), f"Evidence changed at {name}")
        if output != compare and (not compare or output != OUTPUT):
            output.mkdir(exist_ok=True, parents=True)
            for name in files:
                if output / name != INSTRUMENTS:
                    (output / name).write_bytes((work / name).read_bytes())
    return coverage


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["summary"])
