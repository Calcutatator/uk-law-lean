"""Historical starts and extent for open National Security Act 2023 provisions."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .additional_followups import validate
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .commencement_followups import PRIOR
from .finance_originals import same_text
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources
from .tax_insertions_2017 import named, signature, unique
from .tax_parts import evidence

DAY = str(AS_OF)
ACT = "ukpga/2023/32"
BASE = Path("results/2026-12-11")
ANNUAL = BASE / "primary-2023" / "coverage.json"
LEDGER = ANNUAL.parent / "lifecycle.jsonl.gz"
DECISIONS = BASE / "territory-decisions" / "coverage.json"
PROFILES = DECISIONS.parent / "profiles.json.gz"
OUTPUT = ANNUAL.parent / "national-security"
LIFECYCLE = Path("UKLaw/Interpretation/ProvisionLifecycle.lean")
FILES = (
    ANNUAL,
    LEDGER,
    DECISIONS,
    PROFILES,
    LIFECYCLE,
    *(
        Path(f"audit/{n}.py")
        for n in (
            "national_security_2023",
            "additional_followups",
            "commencement_followups",
            "commencement_catalogue",
            "finance_originals",
            "primary_cohort_sources",
            "primary_commencement",
            "provision_versions",
            "remote_gambling_2014",
            "sources",
            "tax_insertions_2017",
            "tax_parts",
        )
    ),
)

EXACT, BOUND = "wholeStarted", "fullyStartedBy"
ASSENT, DEC, JUL = "2023-07-11", "2023-12-20", "2025-07-01"
WEAPONS, THREATS, BODIES = "2026-06-29", "2026-07-08", "2026-07-17"
FIRST, SECOND = "uksi/2023/1272", "uksi/2025/674"
STATE_THREATS, POLICING, DESIGNATIONS = "ukpga/2026/24", "ukpga/2026/20", "uksi/2026/847"
S = ACT + "/section/"

# Schedule -> Part of the Act containing the section that introduces it.
SCHEDULE_PART = {**dict.fromkeys(range(1, 7), 1), **dict.fromkeys(range(7, 13), 2),
                 **dict.fromkeys(range(13, 16), 4), 16: 5}
INTRODUCED_BY = {1: 16, 2: 23, 3: 24, 4: 25, 5: 26, 6: 27, 7: 39, 8: 43, 9: 51, 10: 54, 11: 57, 12: 58,
                 13: 66, 14: 70, 15: 73, 16: 88}
PART_SECTIONS = {1: (1, 38), 2: (39, 62), 3: (63, 64), 4: (65, 83), 5: (84, 92), 6: (93, 102)}
APPOINTED = {
    1: (DEC, FIRST + "/regulation/2/a"),
    2: (DEC, FIRST + "/regulation/2/b"),
    3: (DEC, FIRST + "/regulation/2/c"),
    4: (JUL, SECOND + "/regulation/2"),
}
# Part 5 sections never appointed. Section 92 has its own appointment and is already closed.
PROSPECTIVE = {str(n) for n in range(84, 92)}

# Inserted text: (source, source block label, element tag, printed number, address in this Act).
UNITS = {
    THREATS: [
        *((STATE_THREATS, "section-2-2", "P1", n, "section/" + n) for n in ("17A", "17B", "17C")),
        *((STATE_THREATS, "section-1-2", "P1", n, "section/" + n) for n in ("33A", "33B")),
        *((STATE_THREATS, "section-3-2", "P1", "33" + c, "section/33" + c) for c in "CDEFGH"),
        *((STATE_THREATS, "schedule-paragraph-24-a-i", "P4", n, "section/33/3/a/" + n) for n in ("viii", "ix", "x")),
        (STATE_THREATS, "schedule-paragraph-24-b", "P2", "5", "section/33/5"),
        (STATE_THREATS, "section-5-2-a", "P3", "ba", "section/96/4/ba"),
        (STATE_THREATS, "section-5-2-b", "P3", "za", "section/96/6/za"),
        *((STATE_THREATS, "section-5-2-c", "P2", n, "section/96/" + n) for n in ("6A", "6B", "6C")),
    ],
    WEAPONS: [
        *((POLICING, "section-232-2-a-i", "P3", n, "schedule/7/paragraph/7/1/" + n) for n in ("za", "zb")),
        (POLICING, "section-232-2-b", "P2", "1A", "schedule/7/paragraph/7/1A"),
    ],
    BODIES: [(DESIGNATIONS, "schedule", "Schedule", "6A", "schedule/6A")],
}
SOURCE_VERSION = {STATE_THREATS: "enacted", POLICING: "enacted", DESIGNATIONS: "made"}
BASIS = {
    THREATS: STATE_THREATS + "/section/7/1",
    WEAPONS: POLICING + "/section/255/3/i",
    BODIES: DESIGNATIONS + "/regulation/1/2",
}
WEAPONS_PARENTS = {"schedule/7/paragraph/7", "schedule/7/paragraph/7/1"}
PENDING_PARENTS = {"schedule/7", "schedule/7/paragraph/8", "schedule/7/paragraph/8/4"}
OMISSIONS = {
    "schedule/7/paragraph/7/1/a": ("offensive weapons,", POLICING + "/section/232/2/a/ii"),
    "schedule/7/paragraph/7/2": (None, POLICING + "/section/232/2/c"),
}
# Every effect in the official feed, by type and affecting instrument.
FEED_TYPES = {
    ("coming into force", ACT): 349,
    ("coming into force", FIRST): 259,
    ("coming into force", SECOND): 69,
    ("words inserted", STATE_THREATS): 18,
    ("inserted", STATE_THREATS): 8,
    ("inserted", POLICING): 5,
    ("words substituted", STATE_THREATS): 4,
    ("excluded", "uksi/2025/676"): 3,
    ("words omitted", POLICING): 2,
    ("applied by 2020 c. 17, s. 69A(5) (as substituted)", STATE_THREATS): 2,
    ("extended (with modifications)", "uksi/2024/993"): 1,
    ("applied by 2020 c. 17, s. 69A (as inserted)", ACT): 1,
    ("applied by 1989 c. 6, s. 11(3) (as substituted)", ACT): 1,
    ("applied (with modifications)", "uksi/2025/685"): 1,
    ("applied (with modifications)", "uksi/2025/684"): 1,
    ("excluded (temp.)", "uksi/2025/685"): 1,
    ("excluded (temp.)", "uksi/2025/684"): 1,
    ("word inserted", STATE_THREATS): 1,
    ("inserted", DESIGNATIONS): 1,
    ("applied (with modifications)", "uksi/2025/676"): 1,
}
# Effects that add or remove text at the addresses this review dates.
TEXT_EFFECTS = {
    ("inserted", "s. 17A-17C and cross-heading", "s. 2(2)"): THREATS,
    ("inserted", "s. 33A 33B and cross-heading", "s. 1(2)"): THREATS,
    ("inserted", "s. 33C-33H and cross-heading", "s. 3(2)"): THREATS,
    ("inserted", "s. 33(3)(a)(viii)-(x)", "Sch. para. 24(a)(i)"): THREATS,
    ("inserted", "s. 33(5)", "Sch. para. 24(b)"): THREATS,
    ("inserted", "s. 96(4)(ba)", "s. 5(2)(a)"): THREATS,
    ("inserted", "s. 96(6)(za)", "s. 5(2)(b)"): THREATS,
    ("inserted", "s. 96(6A)-(6C)", "s. 5(2)(c)"): THREATS,
    ("inserted", "Sch. 7 para. 7(1)(za)(zb)", "s. 232(2)(a)(i)"): WEAPONS,
    ("inserted", "Sch. 7 para. 7(1A)", "s. 232(2)(b)"): WEAPONS,
    ("words omitted", "Sch. 7 para. 7(1)(a)", "s. 232(2)(a)(ii)"): WEAPONS,
    ("words omitted", "Sch. 7 para. 7(2)", "s. 232(2)(c)"): WEAPONS,
    ("inserted", "Sch. 6A", "Sch."): BODIES,
    # Recorded without a commencement date. The target addresses are left open.
    ("inserted", "Sch. 7 para. 8(4)(ea)", "s. 239(6)"): "",
    ("inserted", "Sch. 7 para. 8(4A)", "s. 239(7)"): "",
    ("inserted", "Sch. 7 para. 8(7)(8)", "s. 239(8)"): "",
}


def prior_rows():
    require(digest(ANNUAL) == "54e16206dc217ddf48860f26785321913f7a2ca092148232d62228143f10458e",
            "Annual receipt changed")
    annual = json.loads(ANNUAL.read_bytes())
    require(annual["as_of"] == DAY and digest(LEDGER) == annual["ledger_hashes"][LEDGER.name],
            "Annual ledger changed")
    require(digest(DECISIONS) == "3598f282560ed8f81b182ca80193139ac0006f6fd73f1a5adabaeb59ea388ff2"
            and digest(PROFILES) == "7a6ec0e6bec89571c5b1d36c33755438c49a1c4f048293477dc86c324cdf497d",
            "Territory decision baseline changed")
    decisions = json.loads(DECISIONS.read_bytes())
    require(decisions["as_of"] == DAY and decisions["in_force_denominator"] is None
            and decisions["outputs"]["profiles.json.gz"] == digest(PROFILES)
            and decisions["unresolved_by_registration"][ACT] == {"noWholeAuthorityLocated": 10092},
            "Unexpected open total in the territory decisions")
    with gzip.open(PROFILES) as fp:
        profiles = json.load(fp)
    states = {
        (path, t): profiles["results"][idx]
        for path, group in profiles["rows"]
        if path.startswith(ACT + "/")
        for t, idx in zip(TERRITORIES, profiles["profiles"][group], strict=True)
    }
    require(profiles["as_of"] == DAY and len(states) == 15072, "Unexpected National Security Act baseline")
    unreviewed = []
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            first, day, ordinary, reading, source = states.pop((row["path"], row["territory"]))
            require(source == "annual" and first == row["start"][0]
                    and day == (row["start"][1] if len(row["start"]) > 1 else "")
                    and ordinary == row["ordinary"][0] and reading == row["edition_reading"],
                    "Prior assessment differs")
            if first in PRIOR:
                require(first == "noWholeAuthorityLocated"
                        and row["extent_reading"] == PRIOR[first] and row["ordinary"] == ["startNeedsReview"]
                        and not row["whole_days"] and not row["remainder_days"]
                        and row["reported_later_effects"] is True, "Inconsistent baseline")
                unreviewed.append(row)
    require(not states and len(unreviewed) == 10092, "Unexpected open population")
    return unreviewed, next(a for a in annual["acts"] if a["act"] == ACT)


def parse(path):
    require(path.startswith(ACT + "/"), "Wrong Act")
    tag, number, *rest = path[len(ACT) + 1:].split("/")
    require(tag in ("section", "schedule") and re.fullmatch(r"[1-9]\d*[A-Z]?", number), "Unexpected address")
    if tag == "schedule" and rest:
        require(rest[0] == "paragraph" and rest[1].isdigit(), "Unexpected schedule hierarchy")
        rest = rest[1:]
    return tag, number, rest


def inserted(path):
    """Return the day of the instrument that inserted the address, or None for original text."""
    suffix = path[len(ACT) + 1:]
    for day, units in UNITS.items():
        for *_, target in units:
            if suffix == target or suffix.startswith(target + "/"):
                return day, target
    return None


def inserting(target):
    """The provision of the inserting instrument that adds the unit at target."""
    (source, block), = [(u[0], u[1]) for units in UNITS.values() for u in units if u[4] == target]
    if block == "schedule":
        return source + "/regulation/2/3"
    return source + "/" + block.replace("-", "/")


def classify(path, territory):
    """Return ((mode, day, basis) or None, Lean address term)."""
    require(territory in TERRITORIES, "Unknown territory")
    tag, number, rest = parse(path)
    suffix = path[len(ACT) + 1:]
    if found := inserted(path):
        day, target = found
        term = {THREATS: ".inserted .stateThreats", WEAPONS: ".inserted .weapons",
                BODIES: ".inserted .designatedBodies"}[day]
        return (EXACT, day, inserting(target) + " + " + BASIS[day]), term
    if tag == "section":
        require(number in PROSPECTIVE, f"Unreviewed section address {path}")
        return None, ".partFive"
    n = int(number)
    if n == 16:
        return None, ".partFive"
    require(1 <= n <= 15, f"Unreviewed schedule {path}")
    day, appointment = APPOINTED[SCHEDULE_PART[n]]
    basis = appointment + f" + {S}{INTRODUCED_BY[n]}"
    if n == 1 and not rest:
        # The Schedule contains amendments whose extent is not yet verified, so the container stays open too.
        return None, ".electoralAmendment 0"
    if n == 1 and rest:
        p = int(rest[0])
        require(p in (1, 2, 3), "Schedule 1 has three amending paragraphs")
        term = f".electoralAmendment {p}"
        if p == 1 and territory == "northernIreland":
            return (EXACT, day, basis + " + " + S + "98/2"), term
        return None, term
    if suffix in PENDING_PARENTS:
        return None, ".pendingInsertionParent"
    if suffix in WEAPONS_PARENTS:
        return (BOUND, WEAPONS, basis + " + " + POLICING + "/section/232/2 + " + BASIS[WEAPONS]), ".weaponsParent"
    return (EXACT, day, basis), f".schedule {n}"


def made_day(doc):
    (made,) = [e.get("Date") for e in doc.root.iter(META + "Made")]
    return made


def passage(doc, label):
    return text(named(doc.root, label))


def add_months(day, months):
    y, m = divmod(day.month - 1 + months, 12)
    return date(day.year + y, m + 1, day.day)


def current_edition(s):
    doc = s.document(ACT, DAY)
    data = edition(doc.root)
    # This capture carries no language marker, unlike the editions read by tax_parts.reviewed_edition.
    require(data and data["act"] == ACT and data["scope"] == "whole" and data["language"] == ""
            and not data["extent_selector"] and data["edition_selector"] == DAY
            and data["self_uri"].replace("http:", "https:") == doc.url
            and doc.root.get("RestrictExtent") == "E+W+S+N.I.", "Unexpected 11 December 2026 edition")
    return doc


def act_checks(s, original, current):
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Unexpected assent")
    require([e.text for e in original.root.iter("{http://purl.org/dc/elements/1.1/}title")]
            == ["National Security Act 2023"], "Unexpected short title")
    control = {}
    for label, needles in {
        "section-98": ("extends to England and Wales, Scotland and Northern Ireland",
                       "same extent in the United Kingdom as the provision to which it relates"),
        "section-99": ("Section 22 extends to",),
        "section-100": ("on such day as the Secretary of State may by regulations appoint",
                        "Sections 95 to 102 come into force on the day on which this Act is passed",
                        "different days for different purposes or areas"),
        "section-102": ("may be cited as the National Security Act 2023",),
        "schedule-1-paragraph-1": ("Electoral Law Act (Northern Ireland) 1962 (c.14 (N.I.)) is amended",),
        "schedule-1-paragraph-2": ("Representation of the People Act 1983 is amended",),
        "schedule-1-paragraph-3": ("Political Parties, Elections and Referendums Act 2000 is amended",),
    }.items():
        left, right = named(original.root, label), named(current.root, label)
        require(all(n in text(left) for n in needles) and same_text(left, right) == "identical",
                f"Recheck {label}")
        control[label] = text(left)
    parts = {}
    for part in original.root.iter(LEG + "Part"):
        if not re.fullmatch(r"part-\d", part.get("id", "")):
            continue
        numbers = [int(n.get("id")[8:]) for n in part.iter(LEG + "P1")
                   if re.fullmatch(r"section-\d+", n.get("id", ""))]
        parts[int(part.get("id")[5:])] = (numbers[0], numbers[-1])
        require(numbers == list(range(numbers[0], numbers[-1] + 1)), "Non-contiguous Part")
    require("Part 2 of Schedule 1 amends" in passage(original, "section-16"), "Recheck section 16")
    require(parts == PART_SECTIONS, "Unexpected division of the Act into Parts")
    links = {}
    for n, section in INTRODUCED_BY.items():
        schedule = named(original.root, f"schedule-{n}")
        lo, hi = PART_SECTIONS[SCHEDULE_PART[n]]
        require(text(schedule.find(LEG + "Reference")) == f"Section {section}" and lo <= section <= hi
                and f"Schedule {n}" in passage(original, f"section-{section}"),
                f"Schedule {n} is not introduced within the expected Part")
        paragraphs = [int(p.get("id").rsplit("-", 1)[1]) for p in schedule.iter(LEG + "P1")
                      if re.fullmatch(rf"schedule-{n}-paragraph-\d+", p.get("id", ""))]
        require(paragraphs == list(range(1, len(paragraphs) + 1)), f"Schedule {n} numbering")
        links[str(n)] = {"section": section, "part": SCHEDULE_PART[n], "paragraphs": len(paragraphs)}
    return control, links


def orders(s):
    checks = {
        FIRST: {
            "regulation-1-2": "extend to England and Wales, Scotland and Northern Ireland",
            "regulation-2": "come into force on 20th December 2023",
            "regulation-2-a": "Part 1 (espionage, sabotage and persons acting for foreign powers)",
            "regulation-2-b": "Part 2 (prevention and investigation measures)",
            "regulation-2-c": "Part 3 (review of the operation of Parts 1 and 2 etc)",
            "regulation-3": "section 9(1) of the Official Secrets Act 1911",
        },
        SECOND: {
            "regulation-1-2": "extend to England and Wales, Scotland and Northern Ireland",
            "regulation-2": "Part 4 of the National Security Act 2023 (foreign activities and foreign influence "
                            "registration scheme) comes into force on 1st July 2025",
        },
    }
    details = {}
    for si, labels in checks.items():
        doc = s.document(si, "made")
        require(enabling_sources(doc)[1] == [ACT] and made_day(doc) == {FIRST: "2023-11-27", SECOND: "2025-06-10"}[si],
                f"Check identity of {si}")
        clauses = {label: passage(doc, label) for label in labels}
        require(all(needle in clauses[label] for label, needle in labels.items()), f"Check wording of {si}")
        require(not changes(s, feed_for(s, si), si), f"{si} has been amended")
        details[si] = {"made": made_day(doc), "incoming_effects": 0, "clauses": clauses}
    require("Part 5" not in json.dumps(details), "An order mentions Part 5")
    return details


def feed_checks(s, links):
    feed = changes(s, feed_for(s, ACT), ACT)
    require(Counter((r["type"], r["affecting_act"]) for r in feed) == Counter(FEED_TYPES), "Unexpected effects")
    starts = [r for r in feed if r["type"] == "coming into force"]
    schedule_entries = {}
    for n, link in links.items():
        n = int(n)
        label = re.compile(rf"Sch\.? {n} para\. (\d+)$")
        subset = [r for r in starts if label.match(r["affected_label"])]
        if n == 16:
            require(all(r["affecting_act"] == ACT and [z["day"] for z in r["stages"]] == [""] for r in subset),
                    "Schedule 16 has a recorded appointment")
            continue
        day, appointment = APPOINTED[link["part"]]
        si, clause = appointment.split("/regulation/")
        clause = "reg. " + clause.split("/")[0] + "".join(f"({c})" for c in clause.split("/")[1:])
        recorded = [r for r in subset if r["affecting_act"] == si]
        require(sorted(int(label.match(r["affected_label"])[1]) for r in recorded)
                == list(range(1, link["paragraphs"] + 1))
                and all(r["affecting_label"] == clause and [(z["day"], z["qualification"]) for z in r["stages"]]
                        == [(day, "whole")] for r in recorded), f"Schedule {n} feed entries differ")
        schedule_entries[str(n)] = len(recorded)
    for n in PROSPECTIVE:
        subset = [r for r in starts if r["affected_label"] == "s. " + n]
        require(len(subset) == 1 and subset[0]["affecting_act"] == ACT
                and [z["day"] for z in subset[0]["stages"]] == [""], f"Section {n} has a recorded start")
    later = []
    for r in feed:
        key = r["type"], r["affected_label"], r["affecting_label"]
        if key not in TEXT_EFFECTS:
            continue
        day = TEXT_EFFECTS[key]
        require([z["day"] for z in r["stages"]] == [day] and r["affecting_act"] == {
            THREATS: STATE_THREATS, WEAPONS: POLICING, BODIES: DESIGNATIONS, "": POLICING}[day],
            f"Effect day differs for {key}")
        later.append({"id": r["id"], "type": r["type"], "affected": r["affected_label"],
                      "affecting_act": r["affecting_act"], "affecting": r["affecting_label"], "day": day})
    require(len(later) == len(TEXT_EFFECTS), "Missing text effect")
    return {"commencement_entries": len(starts), "schedule_entries": schedule_entries, "text_effects": later}


def instruments(s):
    threats = s.document(STATE_THREATS, "enacted")
    policing = s.document(POLICING, "enacted")
    bodies = s.document(DESIGNATIONS, "made")
    require(read_assent(threats)["day"] == THREATS
            and "comes into force on the day on which it is passed" in passage(threats, "section-7-1")
            and "extends to England and Wales, Scotland and Northern Ireland" in passage(threats, "section-6-1")
            and "same extent as the provision amended" in passage(threats, "section-6-2"),
            "Check the State Threats Act commencement and extent")
    assent = date.fromisoformat(read_assent(policing)["day"])
    clause = passage(policing, "section-255-3")
    require(assent.isoformat() == "2026-04-29"
            and "at the end of the period of two months beginning with the day on which this Act is passed" in clause
            and passage(policing, "section-255-3-i").strip() == "i section 232;"
            # The two-month period ends on the day before the corresponding date. The section starts then.
            and add_months(assent, 2).isoformat() == WEAPONS,
            "Check Crime and Policing Act section 232 timing")
    (part,) = [p for p in policing.root.iter(LEG + "Part")
               if any(n.get("id") == "section-232" for n in p.iter(LEG + "P1"))]
    extent = passage(policing, "section-254-2")
    require(part.get("id") == "part-15" and "z10 Part 15 (except section 236 and Schedule 27)" in extent
            and "section 232" not in passage(policing, "section-254-8"),
            "Check Crime and Policing Act section 232 extent")
    made = date.fromisoformat(made_day(bodies))
    require(made.isoformat() == "2026-07-16" and (made + timedelta(days=1)).isoformat() == BODIES
            and "day after the day on which they are made" in passage(bodies, "regulation-1-2")
            and "extend to England and Wales, Scotland and Northern Ireland" in passage(bodies, "regulation-1-3")
            and "insert Schedule 6A" in passage(bodies, "regulation-2-3")
            and ACT in enabling_sources(bodies)[1], "Check the designation regulations")
    return {STATE_THREATS: threats, POLICING: policing, DESIGNATIONS: bodies}


def insertions(docs, current):
    verified = {}
    for day, units in UNITS.items():
        for source, block, tag, number, target in units:
            doc = docs[source]
            root = doc.root.find(".//" + LEG + "Schedules") if block == "schedule" else named(doc.root, block)
            found = [n for b in root.iter(LEG + "BlockAmendment") for n in b.iter(LEG + tag)
                     if (n.findtext(LEG + "Pnumber") if tag != "Schedule" else text(n.find(LEG + "Number")))
                     == (number if tag != "Schedule" else "Schedule " + number)]
            require(len(found) == 1, f"Locate inserted {target}")
            label = target.replace("/paragraph/", "-paragraph-").replace("/", "-")
            require(same_text(found[0], named(current.root, label)) == "identical", f"Inserted text differs {target}")
            verified[target] = {"day": day, "source": source, "block": block, "number": number}
    return verified


def same_address(original, revised, path):
    """Original text unchanged, or changed only by the reviewed omissions and insertions."""
    suffix = path[len(ACT) + 1:]
    left, right = unique(original, path), unique(revised, path)
    require(right is not None, f"Missing current provision {path}")
    if inserted(path):
        require(left is None, f"Inserted address already in the enacted text {path}")
        return "verifiedInsertion"
    require(left is not None, f"Missing original {path}")
    if identical := same_text(left, right):
        return identical
    a, sa = signature(left)
    b, sb = signature(right)
    if suffix in OMISSIONS:
        words, _ = OMISSIONS[suffix]
        if words is None:
            definition = re.search(r' "offensive weapon" means .*?another\);', a)
            words = definition[0].strip() if definition else "\0"
        require(sa == sb and a.count(words) == 1 and b == a.replace(words, "..."), f"Omission differs at {path}")
        return "omissionOnly"
    if suffix in WEAPONS_PARENTS:
        return parent_check(left, right, revised, path)
    raise ValueError(f"Different at {path}")


def flat(node):
    return " ".join(signature(node)[0].split())


def parent_check(left, right, revised, path):
    """Removing the verified 2026 units and restoring the omitted words gives the enacted text."""
    b = flat(right)
    for target in ("schedule/7/paragraph/7/1/za", "schedule/7/paragraph/7/1/zb", "schedule/7/paragraph/7/1A"):
        unit = flat(unique(revised, ACT + "/" + target))
        if (ACT + "/" + target).startswith(path + "/"):
            require(b.count(unit) == 1, f"Inserted unit not found in {path}")
            b = b.replace(unit + " ", "", 1) if unit + " " in b else b.replace(unit, "", 1)
    a = flat(left).replace("offensive weapons,", "...", 1)
    definition = re.search(r' "offensive weapon" means .*?another\);', a)
    if path.endswith("paragraph/7"):
        require(definition is not None, "Missing definition")
        a = a.replace(definition[0], " ...", 1)
    require(a == b, f"Parent text differs beyond the reviewed changes at {path}")
    return "insertionParent"


def resolve(row, reading):
    mode, day, basis = reading
    result = {k: row[k] for k in ("path", "territory", "act")}
    result.update(basis=basis, prior=row["start"], start=[mode, day])
    validate(result, (ACT,))
    return result


def open_reason(path, term):
    if term == ".partFive":
        return "partFiveNotAppointed"
    if term == ".pendingInsertionParent":
        return "pendingInsertion"
    return "amendmentExtentUnverified"


def inventory():
    rows, annual = prior_rows()
    s = OfficialSources(CACHE / "official", offline=True)
    original = s.document(ACT, "enacted")
    current = current_edition(s)
    control, links = act_checks(s, original, current)
    data = {
        "as_of": DAY,
        "act": ACT,
        "title": "National Security Act 2023",
        "in_force_denominator": None,
        "baseline_open": len(rows),
        "dependencies": {str(p): digest(p) for p in FILES},
        "annual_authority": annual["authority_text"],
        "orders": orders(s),
        "control_text": control,
        "schedule_links": links,
        **feed_checks(s, links),
    }
    docs = instruments(s)
    data["insertions"] = insertions(docs, current)
    before, revised = evidence(original, ACT), evidence(current, ACT)
    added = {p for p in revised if inserted(p)}
    require(revised.keys() - before.keys() == added and not before.keys() - revised.keys()
            and len(before) == 3549 and len(revised) == 3768, "Check address universe")
    pending = [ACT + "/schedule/7/paragraph/8/" + k for k in ("4/ea", "4A", "7", "8")]
    require(not any(p in revised for p in pending), "Pending insertion is displayed")
    resolutions, held, by_day, checks, scope = [], Counter(), Counter(), Counter(), Counter()
    seen = set()
    for row in rows:
        path, t = row["path"], row["territory"]
        reading, term = classify(path, t)
        variants = revised[path]
        require(len(variants) == 1, f"Several versions at {path}")
        shown = read_in(variants[0][1], DAY, t)
        if reading is None:
            require(shown in ("displayedWording", "prospective"), f"Unexpected display {path}")
            require((shown == "prospective") == (term == ".partFive"), f"Prospective mismatch {path}")
            held[open_reason(path, term)] += 1
            continue
        require(row["extent_reading"] == "insidePublishedExtent" and shown == "displayedWording",
                f"Unconfirmed scope {path} {t}")
        if path not in seen:
            checks[same_address(before, revised, path)] += 1
            seen.add(path)
        by_day[reading[0], reading[1]] += 1
        scope[t] += 1
        resolutions.append(resolve(row, reading))
    used = sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest()
    require(SOURCES_SHA is None or used == SOURCES_SHA, f"Official XML inputs changed {used}")
    counts = Counter(r["start"][0] for r in resolutions)
    require(sum(counts.values()) + sum(held.values()) == len(rows), "Reconcile all rows")
    data.update(
        sources=dict(sorted(s.used.items())),
        sources_sha256=sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest(),
        resolved=len(resolutions),
        counts=dict(sorted(counts.items())),
        still_open=dict(sorted(held.items())),
        text_checks=dict(sorted(checks.items())),
        annual_later_effect_flags={"true": len(resolutions)},
        dates={f"{mode} {day}": n for (mode, day), n in sorted(by_day.items(), key=lambda kv: (kv[0][1], kv[0][0]))},
        territories=dict(scope),
    )
    return resolutions, rows, data


SOURCES_SHA = "ad15502c5e9d7e7b38b6920123fbd41f7a6059da8cd7c88dc5c02e53ad782fc9"

LEAN_HEADER = """import UKLaw.Interpretation.ProvisionLifecycle

/-! National Security Act 2023: historical starts of the reviewed addresses.
    Python binds each ledger address to one of these classes after checking the
    official text. Lean checks the start reading for every class it uses. -/

namespace NationalSecurity2023Review

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

inductive Area where
  | england | wales | scotland | northernIreland
deriving DecidableEq, Repr

inductive Insertion where
  | stateThreats      -- National Security (State Threats) Act 2026, s. 7(1)
  | weapons           -- Crime and Policing Act 2026, ss. 232(2) and 255(3)(i)
  | designatedBodies  -- S.I. 2026/847, reg. 1(2)
deriving DecidableEq, Repr

inductive Address where
  | schedule (number : Nat)            -- an original schedule address
  | electoralAmendment (paragraph : Nat) -- Schedule 1 Part 2, extent follows s. 98(2)
  | inserted (source : Insertion)
  | weaponsParent                      -- original text now containing the 2026 weapons insertion
  | pendingInsertionParent             -- an insertion recorded without any commencement date
  | partFive                           -- ss. 84 to 91 and Schedule 16, no appointment
deriving DecidableEq, Repr

def snapshot : PlainDate := {snapshot}
def december : PlainDate := {december}
def july : PlainDate := {july}

def insertionDay : Insertion → PlainDate
  | .weapons => {weapons}
  | .stateThreats => {threats}
  | .designatedBodies => {bodies}

/-- The Part containing the section that introduces each schedule. -/
def partOfSchedule : Nat → Option Nat
  | 1 | 2 | 3 | 4 | 5 | 6 => some 1
  | 7 | 8 | 9 | 10 | 11 | 12 => some 2
  | 13 | 14 | 15 => some 4
  | 16 => some 5
  | _ => none

/-- S.I. 2023/1272 reg. 2(a) to (c) and S.I. 2025/674 reg. 2. Part 5 has no appointment. -/
def appointed : Nat → Option PlainDate
  | 1 | 2 | 3 => some december
  | 4 => some july
  | _ => none

def scheduleDay (n : Nat) : Option PlainDate := (partOfSchedule n).bind appointed

def wholeDates : Address → Area → List PlainDate
  | .schedule n, _ => (scheduleDay n).toList
  | .electoralAmendment 1, .northernIreland => (scheduleDay 1).toList
  | .electoralAmendment _, _ => []
  | .inserted source, _ => [insertionDay source]
  | .weaponsParent, _ => []
  | .pendingInsertionParent, _ => []
  | .partFive, _ => []

def remainderDates : Address → Area → List PlainDate
  | .weaponsParent, _ => [insertionDay .weapons]
  | _, _ => []

def result (address : Address) (area : Area) : StartReading :=
  readStart snapshot .insidePublishedExtent (wholeDates address area) (remainderDates address area)

example : result (.schedule 16) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .northernIreland = .wholeStarted december := by decide +kernel
example : result (.electoralAmendment 2) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result .weaponsParent .wales = .fullyStartedBy (insertionDay .weapons) := by decide +kernel
example : readOrdinary snapshot (result (.schedule 6) .scotland) none true = .laterEffectNeedsReview := by decide +kernel
example : compare december (insertionDay .weapons) == .lt := by decide +kernel
example : compare (insertionDay .designatedBodies) snapshot == .lt := by decide +kernel
"""


def proof(data, resolutions, rows):
    statements = {}
    by_key = {(r["path"], r["territory"]): r for r in resolutions}
    for row in rows:
        reading, term = classify(row["path"], row["territory"])
        record = by_key.get((row["path"], row["territory"]))
        if reading is None:
            require(record is None, "Open row has a record")
            expected = ".noWholeAuthorityLocated"
        else:
            require(record["start"] == list(reading[:2]), "Different proposed day")
            expected = f".{reading[0]} {day_term(reading[1])}"
        statement = f"example : result ({term}) .{row['territory']} = {expected} := by decide +kernel"
        require(statements.setdefault((term, row["territory"]), statement) == statement, "Contradictory projection")
    data["proved_classes"] = len(statements)
    header = LEAN_HEADER.format(snapshot=day_term(DAY), december=day_term(DEC), july=day_term(JUL),
                                weapons=day_term(WEAPONS), threats=day_term(THREATS), bodies=day_term(BODIES))
    counts = data["counts"]
    totals = [
        f"example : {counts.get(EXACT, 0)} + {counts.get(BOUND, 0)} = {data['resolved']} := by decide +kernel",
        f"example : {data['resolved']} + {sum(data['still_open'].values())} = {data['baseline_open']} := by decide +kernel",
        "example : " + " + ".join(str(v) for v in data["still_open"].values())
        + f" = {sum(data['still_open'].values())} := by decide +kernel",
    ]
    return header + "\n" + "\n".join(totals) + "\n\n" + "\n".join(sorted(statements.values())) + "\n\nend NationalSecurity2023Review\n"


def report(d):
    table = "\n".join(f"| {k.split()[1]} | {'exact' if k.startswith(EXACT) else 'upper bound'} | {n:,} |"
                      for k, n in d["dates"].items())
    held = d["still_open"]
    return f"""# National Security Act 2023

The [Act as passed](https://www.legislation.gov.uk/ukpga/2023/32/enacted) and the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2023/32/2026-12-11) were compared at every ledger address. The 2023 ledger and the consolidated territory profiles agree on {d["baseline_open"]:,} open address and territory pairs, all without located whole authority. This review gives {d["counts"].get(EXACT, 0):,} exact whole starts and {d["counts"].get(BOUND, 0):,} upper bounds, and leaves {sum(held.values())} pairs open. No pair is excluded on extent. Each new date keeps the annual flag for reported later effects. These are historical start dates. They say nothing about current force, savings or the number of provisions in force.

| Day | Reading | Pairs |
| --- | --- | ---: |
{table}

## Appointments relied on

* [Section 100](https://www.legislation.gov.uk/ukpga/2023/32/section/100/enacted) leaves everything except sections 95 to 102 to regulations, which may differ by purpose or area. [Section 98](https://www.legislation.gov.uk/ukpga/2023/32/section/98/enacted) extends the Act to the whole United Kingdom. Under subsection (2), an amendment takes the extent of the provision it amends. The 11 December 2026 edition marks every reviewed address E+W+S+N.I.
* [SI 2023/1272](https://www.legislation.gov.uk/uksi/2023/1272/made), regulation 2(a) to (c), brings Parts 1, 2 and 3 into force on 20 December 2023 without any purpose limit. [SI 2025/674](https://www.legislation.gov.uk/uksi/2025/674/made), regulation 2, does the same for Part 4 on 1 July 2025. Neither instrument has been amended.
* Schedules 1 to 15 have no appointment of their own. Each is introduced by a section in Part 1, 2 or 4: sections 16, 23 to 27, 39, 43, 51, 54, 57, 58, 66, 70 and 73. The reader checks each schedule heading, the introducing section and the Part boundaries. It also requires the official effects feed to record every paragraph of each schedule as wholly in force on the same day under the same regulation, {sum(d["schedule_entries"].values())} paragraph entries in all.

## Later insertions

Inserted text takes the start of the provision that inserted it. Each inserted unit was compared with the instrument's text and with the 11 December 2026 edition.

* The [National Security (State Threats) Act 2026](https://www.legislation.gov.uk/ukpga/2026/24/enacted) came into force on Royal Assent, 8 July 2026, under section 7(1). Sections 1 to 3 and 5 and paragraph 24 of its Schedule insert sections 17A to 17C and 33A to 33H, section 33(3)(a)(viii) to (x) and (5), and section 96(4)(ba), (6)(za) and (6A) to (6C). Section 6 gives the same UK extent.
* [Section 232(2) of the Crime and Policing Act 2026](https://www.legislation.gov.uk/ukpga/2026/20/section/232/enacted) inserts Schedule 7 paragraph 7(1)(za), (zb) and (1A). Section 255(3)(i) starts it at the end of two months beginning with Royal Assent on 29 April 2026, so on 29 June 2026. Section 254(2)(z10) extends Part 15, which contains section 232, to the whole United Kingdom. Paragraph 7 and paragraph 7(1) get only an upper bound of 29 June 2026, because their present text combines words from 2023 and 2026. Paragraph 7(1)(a) and 7(2) only lost words, so their remaining text keeps 20 December 2023.
* [SI 2026/847](https://www.legislation.gov.uk/uksi/2026/847/made), made on 16 July 2026, inserts Schedule 6A from the following day, 17 July 2026, and extends to the whole United Kingdom.

## Still open

* {held.get("partFiveNotAppointed", 0)} pairs: sections 84 to 91 and Schedule 16. The feed records only the general power in section 100(1) for them, and the 11 December 2026 edition shows them as prospective. Section 92 has its own appointment.
* {held.get("amendmentExtentUnverified", 0)} pairs: the amendments in Schedule 1 Part 2. Under section 98(2) each takes the extent of the provision it amends. Paragraph 1 amends the Electoral Law Act (Northern Ireland) 1962, so it is dated for Northern Ireland only. Paragraphs 2 and 3 amend the Representation of the People Act 1983 and the Political Parties, Elections and Referendums Act 2000. Their extent was not checked against those Acts, so they stay open. Schedule 1 as a whole contains them, so it stays open as well.
* {held.get("pendingInsertion", 0)} pairs: Schedule 7, paragraph 8 and paragraph 8(4). Section 239(6) to (8) of the Crime and Policing Act 2026 inserts text there, but the feed gives no commencement date and the edition does not show the text. No bound covers the whole address.

## Checks

Python reads {len(d["sources"])} cached XML captures, listed with hashes in `coverage.json`, and the official changes feed with its {d["commencement_entries"]} commencement entries. It requires each dated original address to match the enacted text, or to differ only by the reviewed omissions and insertions ({", ".join(f"{k}: {v:,}" for k, v in d["text_checks"].items())} distinct addresses). Each dated pair must be shown as current wording for its territory. Lean checks the start reading for all {d["proved_classes"]} address classes and territories, using the shared lifecycle rules. It also reconciles the counts.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.national_security_2023 --expect {OUTPUT} --output .audit-cache/national-security-2023/replay
```
"""


def run(output=OUTPUT, expected=None):
    resolutions, rows, data = inventory()
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp)
        with json_lines(path / "resolutions.jsonl.gz") as emit:
            for row in resolutions:
                emit(row)
        checked = path / "Checked.lean"
        checked.write_text(proof(data, resolutions, rows), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", str(checked)], check=True)
        (path / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["outputs"] = {file.name: digest(file) for file in sorted(path.iterdir())}
        json_file(path / "coverage.json", data)
        if expected is not None:
            for file in path.iterdir():
                require(digest(expected / file.name) == digest(file), f"Different {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(parents=True, exist_ok=True)
            for file in path.iterdir():
                file.replace(output / file.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
