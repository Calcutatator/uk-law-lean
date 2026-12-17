"""Historical commencement by territory under the Coronavirus Act 2020, ss. 87 and 100.

Only annual rows lacking both a whole start and an exclusion may change. The
subject is always the enacted address, never an amendment's target provision.
"""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

ACT = "ukpga/2020/7"
ANNUAL = Path("results/2026-12-11/primary-2020")
OUTPUT = ANNUAL / "coronavirus-followup"
CACHE_DIR = CACHE / "primary-cohorts/2020/coronavirus-followup"
PRINT = CACHE_DIR / "ukpga_20200007_en.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
PRINT_SHA = "3c50ce2bb6667734630bb45626ed24da4d6a5cc20a3efb29b52a0a59905a7712"
FIRST_SHA = "15bd513e8e2bc1c39c6e1670e7e1f11e12636022ff3b784a68f73b5353c56967"
ANNUAL_SHA = "dc685ff6a4a4cd4858591e4b61e662ed88bd2d0d4140b76a4f54d2792070d5ba"
ASSENT = "2020-03-25"
TERRITORIES = ("england", "wales", "scotland", "northernIreland")
E, W, S, N = TERRITORIES
AREAS = {1: TERRITORIES, 2: (E, W, S), 3: (E, W, N), 4: (E, W), 5: (S,), 6: (N,)}
UNKNOWN = ("extentUnresolved", "noWholeAuthorityLocated")
OUTSIDE = "outsidePublishedExtent"
# Each list follows one subsection of s.100, a, b, ... in the official print.
# s = section, q = Schedule. Suffixes select a subsection or letter, a Part of
# a Schedule, or (only for Sch.25) a paragraph. Mixed parents have no entry.
SECTION100 = {
    1: [
        "s1",
        "s2 q1",
        "q7.1 q7.2 q7.5",
        "s9",
        "s22 s23",
        "s24",
        "s25 s26 s27 s28 s29 q15",
        "s50 q20",
        "s51 q21",
        "s52 q22",
        "s54.b q24.2",
        "s55.b q25.2",
        "s58 q28",
        "s62 s63 s64 s66",
        "s68 s69",
        "s71",
        "s72 s73 s74",
        "s75",
        "s76",
        "s77.1 s77.2",
        " ".join(f"s{i}" for i in range(85, 103)),
    ],
    2: ["q7.3", "s39 s40 s41", "s77.3"],
    3: ["s61", "s78"],
    4: [
        "s3 q2",
        "s6 q5",
        "s10.1 q8",
        "s11",
        "s14 s15 q12",
        "s18.1 q13.1",
        "s19",
        "s30",
        "s33",
        "s37.1 q16.1",
        "s38.1 q17.1",
        "s45",
        "s53 q23",
        "s54.a s54.c s54.d s54.e q24.1 q24.3",
        "s55.a q25.1",
        "s56 q26",
        "s59 s60 s65 s67",
        "s79",
        "s81 q29",
        "s82",
        "s84",
    ],
    5: [
        "s4 q3",
        "s7 q6",
        "s10.2 q9",
        "s12",
        "s16 s17",
        "s18.2 q13.2",
        "s20 q14",
        "s34 s35",
        "s36",
        "s37.2 q16.2",
        "s38.2 q17.2",
        "s46",
        "s49 q19",
        "s70",
    ],
    6: [
        "s5 q4",
        "q7.4",
        "s10.3 s10.4 q10 q11",
        "s13",
        "s18.3 q13.3",
        "s21",
        "s31",
        "s32",
        "s37.3 q16.3",
        "s38.3 q17.3",
        "s42 s43 s44",
        "s47",
        "s48 q18",
        "s57 q27",
        "s80",
        "s83",
    ],
}
PART_ENDS = {
    7: (4, 7, 18, 29, 34),
    8: (2, 13, 19),
    11: (2, 19, 21, 22),
    12: (18, 35),
    13: (9, 16, 30),
    16: (5, 13, 16),
    17: (8, 13, 17),
    24: (7, 10, 13),
}
SECTION87 = [
    "s8 q7",
    "s9",
    "s10 q8 q9 q10 q11",
    "s15 q12",
    "s16",
    "s17",
    "s18 q13",
    "s19",
    "s21",
    "s25 s26 s27 s28 s29 q15",
]
DEFERRED = {root: chr(97 + i) for i, group in enumerate(SECTION87) for root in group.split()}
MIXED = {"s8", "s10", "s18", "s37", "s38", "s54", "s55", "s77", "q7", "q13", "q16", "q17", "q24", "q25"}
ALIASES = {f"{ACT}/section/100/{letter}" for letter in "klmn"}
LATER = {f"{ACT}/section/78/7/{letter}" for letter in "stuv"} | {f"{ACT}/schedule/24/paragraph/14"}
NI, SCOT, UK1, UK2, WALES = "nisr/2020/58", "ssi/2020/121", "uksi/2020/361", "uksi/2020/388", "wsi/2020/366"
ORDERS = {
    NI: ("2020-03-31", "87(8)", "Department of Health"),
    SCOT: ("2020-04-03", "87(6)", "Scottish Ministers"),
    UK1: ("2020-03-26", "87(2)(g), (h) and (i)", "Secretary of State"),
    UK2: ("2020-03-31", "87(2)", "Secretary of State"),
    WALES: ("2020-03-26", "87(4)", "Welsh Ministers"),
}
DAYS = {
    "assent": ASSENT,
    "immediate": "2020-03-26",
    "welshNine": "2020-03-27",
    "englandCare": "2020-03-31",
    "welshCare": "2020-04-01",
    "northern": "2020-04-02",
    "scottish": "2020-04-05",
}


def compact(text):
    return re.sub("[^a-z0-9]", "", text.lower())


def norm(node):
    return " ".join(" ".join(node.itertext()).split())


def print_section(page, last, title, next_title):
    pages = (
        subprocess.check_output(
            ["pdftotext", "-layout", "-f", str(page), "-l", str(last), str(PRINT), "-"], text=True
        )
        .rstrip("\f")
        .split("\f")
    )
    require(len(pages) == last - page + 1, "Unexpected print pagination")
    text = " ".join(" ".join(p.splitlines()[2:]) for p in pages)
    return " ".join(text.split()).split(title, 1)[1].split(next_title, 1)[0].strip()


def extent_table(printed):
    # CLML promotes (4)(k)–(u) and (5)(k)–(n) to siblings. Read the six
    # sublists from the physical layout, retaining citations in every row.
    headings = re.split(r"\((\d)\) The following provisions extend to (.*?)—", printed)
    require(len(headings) == 19 and headings[0] == "", "Expected six extent lists")
    table, clauses = {}, {}
    for i, area in enumerate(
        (
            "England and Wales, Scotland and Northern Ireland",
            "England and Wales and Scotland only",
            "England and Wales and Northern Ireland only",
            "England and Wales only",
            "Scotland only",
            "Northern Ireland only",
        ),
        1,
    ):
        sub, title, bodies = headings[3 * i - 2 : 3 * i + 1]
        require(sub == str(i) and title == area, "Different territorial formula")
        parts = re.split(r"\(([a-z])\) ", bodies.strip())
        require(len(parts) == 1 + 2 * len(SECTION100[i]) and not parts[0], "Different s.100 list")
        for j, targets in enumerate(SECTION100[i]):
            letter, words = parts[2 * j + 1 : 2 * j + 3]
            require(letter == chr(97 + j), "Unordered extent list")
            cite = f"s.100({i})({letter})"
            if cite == "s.100(1)(u)":
                require(words.strip() == "this Part.", "Missing final Part")
            else:
                # Check that every clause is attached to the right section
                # and Schedule even if the scope list is reordered.
                roots = {target.split(".")[0] for target in targets.split()}
                section = (
                    8 if not any(r[0] == "s" for r in roots) else min(int(r[1:]) for r in roots if r[0] == "s")
                )
                require(re.match(rf"sections? {section}\b", words), f"Section mismatch at {cite}")
                schedules = {int(n) for n in re.findall(r"Schedules? (\d+)", words)}
                if "Schedules 10 and 11" in words:
                    schedules.add(11)
                require(schedules == {int(r[1:]) for r in roots if r[0] == "q"}, f"Schedule mismatch at {cite}")
            clauses[cite] = {"print": words.strip(), "scope": targets.split(), "territories": AREAS[i]}
            for target in targets.split():
                require(target not in table, f"Overlapping territorial scope {target}")
                table[target] = (i, cite)
    return table, clauses


def check_act(sources, receipt):
    docs = [sources.document(ACT, version) for version in ("enacted", ASSENT, str(AS_OF))]
    original, first, dated = docs
    require(
        reference(original) == receipt["original"]
        and reference(dated) == receipt["dated"]
        and first.digest == FIRST_SHA,
        "Different Coronavirus Act editions",
    )
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Different assent")
    require(
        PRINT_URL.replace("https:", "http:") in {a.get("URI") for a in original.root.iter(META + "Alternative")},
        "Missing enacted PDF link",
    )
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Different enacted print")
    timing = print_section(64, 66, "87 Commencement", "88 Power to suspend")
    extent = print_section(79, 81, "100 Extent", "101 Extension")
    for doc in docs:
        for section, printed in ((87, timing), (100, extent)):
            (node,) = [e for e in doc.root.iter(LEG + "P1") if e.get("id") == f"section-{section}"]
            require(compact(norm(node)) == compact(str(section) + printed), f"Print disagreement at s.{section}")
    require(
        timing.startswith(
            "(1) This Act comes into force on the day on which this Act is passed, subject to subsection (2)."
        )
        and "(10) Different days may be appointed" in timing
        and "for different purposes or areas." in timing,
        "Commencement hierarchy changed",
    )
    words = authority_passages(original, ACT)[0]
    for i, group in enumerate(SECTION87):
        clause = words[f"section/87/2/{chr(97 + i)}"]
        expected = [int(x[1:]) for x in group.split()]
        if i == 9:
            expected = [25, 29, 15]
        require(list(map(int, re.findall(r"\d+", clause))) == expected, "Different deferred provisions")
    parts = {s.get("id"): s for s in original.root.iter(LEG + "Part")}

    def addresses(part):
        return [identifier(n.get("IdURI")) for n in parts[part].iter(LEG + "P1") if n.get("IdURI")]

    require(addresses("part-2") == [f"{ACT}/section/{i}" for i in range(85, 103)], "Different final Part")
    for number, ends in PART_ENDS.items():
        first_para = 1
        for part, end in enumerate(ends, 1):
            require(
                addresses(f"schedule-{number}-part-{part}")
                == [f"{ACT}/schedule/{number}/paragraph/{i}" for i in range(first_para, end + 1)],
                "Different original Schedule Part",
            )
            first_para = end + 1
    for s, q, paths in ((54, 24, ["1/1", "8", "11/1", "12", "13"]), (55, 25, ["1", "2"])):
        for i, path in enumerate(paths):
            title = words[f"section/{s}/{chr(97 + i)}"]
            title = re.sub(r",? and$|[,.]$", "", title)
            require(
                title.lower() in words[f"schedule/{q}/paragraph/{path}"].lower(),
                "Section-to-Schedule link changed",
            )
    return [publication(doc, ACT, False) for doc in docs], extent_table(extent), timing


def appointment_evidence(sources, annual_orders, controls, effects):
    require([row["item"] for row in annual_orders] == list(ORDERS), "Different order inventory")
    evidence = {}
    for entry in annual_orders:
        item = entry["item"]
        day, power, maker = ORDERS[item]
        doc = sources.document(item, "made")
        require(
            reference(doc) == entry["original"] == entry["order_xml"] == entry["appointment_edition"]
            and entry["parent"] == ACT
            and entry["authority_status"] == "noLaterOrderEffectRecorded"
            and not entry["later_order_effects"]
            and entry["order_change_feed"] == controls[item]
            and changes(sources, controls[item], item) == [],
            f"Unreviewed instrument or change at {item}",
        )
        (made,) = [n.attrib for n in doc.root.iter(META + "Made")]
        preamble = norm(next(doc.root.iter(LEG + "SecondaryPrelims")))
        require(
            day == made["Date"] == entry["made"]
            and maker in preamble
            and f"section {power} of the Coronavirus Act 2020" in preamble,
            f"Maker or power at {item}",
        )
        words = {k: " ".join(v) for k, v in source_words(doc, item).items()}
        evidence[item] = {
            "source": reference(doc),
            "made": made,
            "preliminaries": preamble,
            "wording": words,
            "control": controls[item]["pages"][0],
        }
    require(
        "with the consent of the Scottish Ministers and the Northern Ireland Department of Finance and the Northern Ireland Department of Justice"
        in evidence[UK1]["preliminaries"]
        and "87(9)" in evidence[NI]["preliminaries"]
        and "87(5)" in evidence[WALES]["preliminaries"],
        "Different consent or competence recitals",
    )
    requirements = {
        NI: {
            "article/2": "2nd April 2020",
            "article/2/a": "section 10(3)",
            "article/2/b": "insofar as it relates",
            "article/2/c": "Schedule 10",
            "article/2/d": "Part 1",
            "article/2/e": "paragraphs 3, 4, 5, 6, 7, 8, 9, 10 and 19 in Part 2",
            "article/2/f": "insofar as it refers to paragraphs 5 and 9",
            "article/2/g": "Part 4",
        },
        SCOT: {"regulation/2": "5 April 2020", "regulation/2/a": "section 16", "regulation/2/b": "section 17"},
        UK1: {
            "regulation/2": "immediately after these Regulations are made",
            "regulation/2/a": "section 18 and schedule 13",
            "regulation/2/b": "section 19",
            "regulation/2/c": "section 21",
        },
        UK2: {"regulation/1/2": "England only", "regulation/2": "Part 1 of Schedule 12"},
        WALES: {
            "regulation/1/2": "in relation to Wales",
            "regulation/2": "9 a.m. on 27 March 2020",
            "regulation/2/a": "section 10",
            "regulation/2/b": "Part 1 of Schedule 8",
            "regulation/2/c": "paragraphs 11, 12 and 13 of Schedule 8",
            "regulation/3": "Part 2 of Schedule 12",
        },
    }
    for item, checks in requirements.items():
        require(
            all(fragment in evidence[item]["wording"][key] for key, fragment in checks.items()),
            f"Different limits at {item}",
        )
    for item, key, date in [(UK2, "regulation/2", "31st March 2020"), (WALES, "regulation/3", "1 April 2020")]:
        wording = evidence[item]["wording"][key]
        require(
            wording.startswith("Section 15 ") and wording.endswith(f"come into force on {date}."),
            f"Different care appointment at {item}",
        )

    # Reconcile the affected-Act feed by actual targets, clause and day. Feed
    # descriptions alone cannot lift a geographical or purpose limitation.
    def paras(schedule, *numbers):
        return [f"Sch. {schedule} para. {number}" for number in numbers]

    appointments = [
        (NI, "northern", "art. 2(a)", ["s. 10(3)"]),
        (NI, "northern", "art. 2(b)", ["s. 10(4)"]),
        (NI, "northern", "art. 2(c)", paras(10, *range(1, 20))),
        (NI, "northern", "art. 2(d)", paras(11, 1, 2)),
        (NI, "northern", "art. 2(e)", paras(11, *range(3, 11), 19)),
        (NI, "northern", "art. 2(f)", paras(11, 20)),
        (NI, "northern", "art. 2(g)", paras(11, 22)),
        (SCOT, "scottish", "reg. 2(a)", ["s. 16"]),
        (SCOT, "scottish", "reg. 2(b)", ["s. 17"]),
        (UK1, "immediate", "reg. 2(a)", ["s. 18", *paras(13, *range(1, 31))]),
        (UK1, "immediate", "reg. 2(b)", ["s. 19"]),
        (UK1, "immediate", "reg. 2(c)", ["s. 21"]),
        (UK2, "englandCare", "reg. 2", ["s. 15", *paras(12, *range(1, 19))]),
        (WALES, "welshNine", "reg. 2(a)", ["s. 10"]),
        (WALES, "welshNine", "reg. 2(b)", paras(8, 1, 2)),
        (WALES, "welshNine", "reg. 2(c)", paras(8, 11, 12, 13)),
        (WALES, "welshCare", "reg. 3", ["s. 15", *paras(12, *range(19, 36))]),
    ]
    expected = Counter(
        (item, DAYS[day], clause, target) for item, day, clause, targets in appointments for target in targets
    )
    actual = Counter()
    for effect in effects:
        require(
            not effect["affected_label"].startswith(("s. 87", "s. 100")) and effect["affected_label"] != "Act",
            "Check later effects on the controlling provisions",
        )
        if effect["type"] == "coming into force":
            (stage,) = effect["stages"]
            actual[effect["affecting_act"], stage["day"], effect["affecting_label"], effect["affected_label"]] += 1
    require(actual == expected and actual.total() == 112, "Unmatched appointed stages")
    return evidence


def subject(path):
    """Collapse only levels irrelevant to the approved s.100 and s.87 scopes."""
    require(path.startswith(ACT + "/"), "Different Act")
    kind, number, *tail = path.removeprefix(ACT + "/").split("/")
    number = int(number)
    if kind == "section":
        base = f"s{number}"
        return base, tail[0] if tail and base in MIXED else ""
    require(kind == "schedule" and (not tail or (tail[0] == "paragraph" and len(tail) >= 2)), "Unexpected address")
    base = f"q{number}"
    if not tail or number not in {*PART_ENDS, 25}:
        return base, ""
    para = int(tail[1])
    if number in (8, 11, 25):
        require(1 <= para <= {8: 19, 11: 22, 25: 2}[number], "Unknown paragraph")
        return base, str(para)
    part = next((i for i, end in enumerate(PART_ENDS[number], 1) if 1 <= para <= end), None)
    require(part is not None, "Paragraph outside original Part limits")
    return base, str(part)


def appointment(base, child, territory):
    """Whole appointments at the selected address only, after the extent gate."""
    if base not in DEFERRED:
        return "assent", "s.87(1)"
    if base in ("s18", "q13", "s19", "s21"):
        letter = {"s18": "a", "q13": "a", "s19": "b", "s21": "c"}[base]
        return "immediate", f"SI 2020/361 reg.2({letter}) immediately after making"
    if base == "s15" or base == "q12":
        if territory == E and (base == "s15" or child == "1"):
            return "englandCare", "SI 2020/388 regs.1(2), 2 (England)"
        if territory == W and (base == "s15" or child == "2"):
            return "welshCare", "WSI 2020/366 regs.1(2), 3 (Wales)"
    if territory == W:
        if base == "s10" and child == "1":
            return "welshNine", "WSI 2020/366 reg.2(a) at 9am (Wales)"
        if base == "q8" and child in ("1", "2", "11", "12", "13"):
            letter = "b" if child in ("1", "2") else "c"
            return "welshNine", f"WSI 2020/366 reg.2({letter}) at 9am (Wales)"
    if territory == S and base in ("s16", "s17"):
        return "scottish", "SSI 2020/121 reg.2(a)-(b)"
    if territory == N:
        if base == "s10" and child == "3":
            return "northern", "SR 2020/58 art.2(a)"
        if base == "q10":
            return "northern", "SR 2020/58 art.2(c)"
        if base == "q11" and child and int(child) in (*range(1, 11), 19, 22):
            letter = "d" if child in ("1", "2") else "g" if child == "22" else "e"
            return "northern", f"SR 2020/58 art.2({letter})"
    return None


def classify(table, base, child, territory):
    require(territory in TERRITORIES, "Unknown territory")
    if base in MIXED and not child:
        return None
    target = base + "." + child if base in MIXED else base
    require(target in table, f"Missing statutory extent for {target}")
    area, cite = table[target]
    if territory not in AREAS[area]:
        return "outside", cite
    rule = appointment(base, child, territory)
    if rule is None:
        return None
    kind, authority = rule
    if base in DEFERRED:
        conditions = {
            "welshNine": "(4)-(5)",
            "welshCare": "(4)-(5)",
            "northern": "(8)-(9)",
            "scottish": "(6)-(7)",
            "immediate": "(3)",
            "englandCare": "(10)",
        }
        authority = f"s.87(2)({DEFERRED[base]}), {conditions[kind]}, {authority}"
    return kind, f"{cite}, {authority}"


def reading(kind):
    return [OUTSIDE] if kind == "outside" else ["wholeStarted", DAYS[kind]]


def verify_editions(editions, table):
    original, first, dated = editions
    require(
        (len(original), len(first), len(dated)) == (4966, 4660, 1687)
        and set(first) <= set(original)
        and set(dated) - set(original) == LATER,
        "Unexpected address universe",
    )
    require({k for k, v in original.items() if len(v) != 1} == ALIASES, "Different address collision")
    require(
        all(identifier(v[0]["uri"]) == k for k, v in original.items() if k not in ALIASES),
        "Noncanonical original URI",
    )
    for path in ALIASES:
        letter = path[-1]
        require(
            [identifier(v["uri"]) for v in original[path]]
            == [f"{ACT}/part/2/section/100/{letter}n{i}" for i in (1, 2)],
            "Different collision",
        )
    broad = []
    visited = set()
    for path in sorted(original):
        base, child = subject(path)
        key = base + "." + child if base in MIXED and child else base
        if path not in first:
            require(base in DEFERRED and path not in dated, "Unexpected first-day omission")
        if path in first and path in dated:
            require(
                [v["extent"] for v in first[path]] == [v["extent"] for v in dated[path]],
                "Dated extent differs from first-day publication",
            )
        if key in MIXED:
            continue
        visited.add(key)
        area, cite = table[key]
        if path in first and any(v["extent"] != AREAS[area] for v in first[path]):
            # Only a mixed section's broad UK annotation may be narrowed, and
            # only by the more specific, printed territorial limb.
            require(
                base in MIXED
                and base.startswith("s")
                and child
                and area != 1
                and all(v["extent"] == TERRITORIES for v in first[path]),
                f"Territory discrepancy at {path}",
            )
            broad.append({"path": path, "published": TERRITORIES, "statutory": AREAS[area], "basis": cite})
    require(visited == table.keys() and len(broad) == 27, "Unexpected statutory and published crosswalk")
    return broad


def transition(table, editions, row):
    path, t, prior = row["path"], row["territory"], row["start"]
    require(t in TERRITORIES and row["act"] == ACT and path.startswith(ACT + "/"), "Different lifecycle key")
    if path in LATER or path in ALIASES:
        return None
    require(path in editions[0], "Missing original provision")
    result = classify(table, *subject(path), t)
    if prior[0] not in UNKNOWN:
        require(result and prior == reading(result[0]), f"Conflict with prior reading at {path} in {t}")
        return None
    require(
        len(prior) == 1 and not row["whole_days"] and not row["remainder_days"],
        "Unexpected positive date on an unresolved row",
    )
    if result is None:
        return None
    kind, cite = result
    if kind != "outside":
        require(
            path in editions[1] and all(t in v["extent"] for v in editions[1][path]),
            "Whole start lacks a first-day address or territorial support",
        )
    return {"act": ACT, "path": path, "territory": t, "prior": prior, "start": reading(kind), "basis": cite}


def reconcile(editions, table, rows):
    seen = set()
    resolutions = []
    groups = Counter()
    before, after, by_rule, unresolved, by_territory = Counter(), Counter(), Counter(), Counter(), Counter()
    for row in rows:
        k, t, prior = row["path"], row["territory"], row["start"]
        require((k, t) not in seen, "Duplicate lifecycle address and territory")
        seen.add((k, t))
        before[prior[0]] += 1
        update = transition(table, editions, row)
        after[(update["start"] if update else prior)[0]] += 1
        if prior[0] not in UNKNOWN:
            continue
        base, child = ("withheld", "") if k in ALIASES | LATER else subject(k)
        kind = "hold"
        if update:
            kind = classify(table, base, child, t)[0]
            by_rule[kind] += 1
            by_territory[t, update["start"][0]] += 1
            resolutions.append(update)
        elif k in LATER:
            unresolved["later insertions"] += 1
        elif k in ALIASES:
            unresolved["colliding addresses"] += 1
        elif base in MIXED and not child:
            unresolved["mixed extent parent"] += 1
        else:
            require(base in DEFERRED, f"Unexpected missing start at {k}")
            unresolved[f"appointment not established for whole address and territory ({base})"] += 1
        groups[base, child, t, prior[0], kind] += 1
    require(
        seen == {(k, t) for k in set(editions[0]) | set(editions[2]) for t in TERRITORIES},
        "Incomplete address-by-territory join",
    )
    require(
        groups.total() == len(resolutions) + unresolved.total() == sum(before[k] for k in UNKNOWN),
        "Unbalanced reconciliation",
    )
    summary = {
        "prior": dict(sorted(before.items())),
        "after": dict(sorted(after.items())),
        "transitions": len(resolutions),
        "by_rule": dict(sorted(by_rule.items())),
        "by_territory": {t: {a: by_territory[t, a] for a in ("wholeStarted", OUTSIDE)} for t in TERRITORIES},
        "retained": unresolved.total(),
        "retained_reasons": dict(sorted(unresolved.items())),
        "proof_groups": len(groups),
        "proof_rows": groups.total(),
    }
    return resolutions, groups, summary


def application_dates(original, effects):
    # A separate feed category concerns the end of a business-tenancy period.
    # It does not appoint the start of either primary section.
    words = authority_passages(original, ACT)[0]
    feed = [e for e in effects if e["type"] == "Appointed day(s)"]
    require(
        Counter(e["affected_label"] for e in feed) == {"s. 82(12)": 10, "s. 83(7)": 6},
        "Review other appointments before proceeding",
    )
    readings = {}
    for section, sub in ((82, 12), (83, 7)):
        rule = words[f"section/{section}/1"]
        definition = words[f"section/{section}/{sub}"]
        require(
            "during the relevant period" in rule
            and "beginning with the day after the day on which this Act is passed" in definition
            and "ending with 30 June 2020 or such later date" in definition,
            "Different relevant period",
        )
        label = f"s. {section}({sub})"
        readings[label] = {
            "rule": rule,
            "definition": definition,
            "separate_feed_rows": [e["id"] for e in feed if e["affected_label"] == label],
        }
    return readings


def verify(sources):
    require(
        str(AS_OF) == "2026-12-11" and digest(ANNUAL / "coverage.json") == ANNUAL_SHA, "Different annual receipt"
    )
    coverage = json.loads((ANNUAL / "coverage.json").read_bytes())
    original = ANNUAL / "source-capture.json"
    controls = ANNUAL / "order-changes.json"
    ledger = ANNUAL / "lifecycle.jsonl.gz"
    require(
        digest(original) == coverage["capture_sha256"]
        and digest(controls) == coverage["order_effect_capture_sha256"]
        and digest(ledger) == coverage["ledger_hashes"][ledger.name],
        "Different supporting annual inputs",
    )
    receipt = json.loads(original.read_bytes())["acts"][ACT]
    editions, (table, clauses), timing = check_act(sources, receipt)
    broad = verify_editions(editions, table)
    (act,) = [r for r in coverage["acts"] if r["act"] == ACT]
    effects = changes(sources, receipt["effects"], ACT)
    instruments = appointment_evidence(
        sources, act["orders"], json.loads(controls.read_bytes())["orders"], effects
    )
    with gzip.open(ledger, "rb") as stream:
        resolutions, groups, summary = reconcile(
            editions, table, (r for r in map(json.loads, stream) if r["act"] == ACT)
        )
    evidence = {
        "act": ACT,
        "review_day": str(AS_OF),
        "assent": ASSENT,
        "annual_inputs": {
            "coverage.json": ANNUAL_SHA,
            **{p.name: digest(p) for p in (original, controls, ledger)},
        },
        "editions": [
            receipt["original"],
            {"url": f"{TNA}/{ACT}/{ASSENT}/data.xml", "sha256": FIRST_SHA},
            receipt["dated"],
        ],
        "address_counts": {
            "original": len(editions[0]),
            "first_day": len(editions[1]),
            "review_day": len(editions[2]),
        },
        "print": {"url": PRINT_URL, "sha256": PRINT_SHA, "section_87": timing, "section_100": clauses},
        "schedule_part_last_paragraph": PART_ENDS,
        "broad_annotations": broad,
        "withheld_collisions": sorted(ALIASES),
        "later_insertions": sorted(LATER),
        "act_effects": receipt["effects"],
        "effects_count": len(effects),
        "commencement_stages": sum(e["type"] == "coming into force" for e in effects),
        "application_dates": application_dates(sources.document(ACT, "enacted"), effects),
        "instruments": instruments,
        "days": DAYS,
    }
    return resolutions, groups, summary, evidence


# This is a second transcription of s.100, ordered by subject rather than
# printed citation. In this model, a Schedule index is its Part number for
# Schedules 7, 12, 13, 16, 17, 24 and its paragraph for Schedules 8, 11, 25.
LEAN = """import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.CoronavirusFollowup2020
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionLifecycle

set_option maxHeartbeats 0
set_option maxRecDepth 8192

inductive Subject where
  | withheld
  | sec (number limb : Nat)
  | sch (number partOrParagraph : Nat)
deriving DecidableEq

inductive Area where
  | uk | gb | ewNi | ew | scotland | ni | unknown
deriving DecidableEq

def included (t : Territory) : Area → Bool
  | .uk => true
  | .gb => t != .northernIreland
  | .ewNi => t != .scotland
  | .ew => t == .england || t == .wales
  | .scotland => t == .scotland
  | .ni => t == .northernIreland
  | .unknown => false

def threeParts : Nat → Area
  | 1 => .ew
  | 2 => .scotland
  | 3 => .ni
  | _ => .unknown

/-- Extent of the original limb under s.100. Zero is the parent for a mixed scope.
    Section letters (a)–(e) are coded 1–5. Section 8 as a whole is withheld. -/
def extent : Subject → Area
  | .withheld => .unknown
  | .sec n k =>
    match n with
    | 1 | 2 | 9 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 50 | 51 | 52 | 58
      | 62 | 63 | 64 | 66 | 68 | 69 | 71 | 72 | 73 | 74 | 75 | 76 => .uk
    | 39 | 40 | 41 => .gb
    | 61 | 78 => .ewNi
    | 3 | 6 | 11 | 14 | 15 | 19 | 30 | 33 | 45 | 53 | 56 | 59 | 60 | 65 | 67
      | 79 | 81 | 82 | 84 => .ew
    | 4 | 7 | 12 | 16 | 17 | 20 | 34 | 35 | 36 | 46 | 49 | 70 => .scotland
    | 5 | 13 | 21 | 31 | 32 | 42 | 43 | 44 | 47 | 48 | 57 | 80 | 83 => .ni
    | 10 => if k == 4 then .ni else threeParts k
    | 18 | 37 | 38 => threeParts k
    | 54 => if k == 2 then .uk else if 1 ≤ k ∧ k ≤ 5 then .ew else .unknown
    | 55 => if k == 2 then .uk else if k == 1 then .ew else .unknown
    | 77 => if k == 3 then .gb else if k == 1 || k == 2 then .uk else .unknown
    | _ => if 85 ≤ n ∧ n ≤ 102 then .uk else .unknown
  | .sch n k =>
    match n with
    | 1 | 15 | 20 | 21 | 22 | 28 => .uk
    | 2 | 5 | 8 | 12 | 23 | 26 | 29 => .ew
    | 3 | 6 | 9 | 14 | 19 => .scotland
    | 4 | 10 | 11 | 18 | 27 => .ni
    | 7 => match k with
      | 1 | 2 | 5 => .uk
      | 3 => .gb
      | 4 => .ni
      | _ => .unknown
    | 13 | 16 | 17 => threeParts k
    | 24 => if k == 2 then .uk else if k == 1 || k == 3 then .ew else .unknown
    | 25 => if k == 2 then .uk else if k == 1 then .ew else .unknown
    | _ => .unknown

def deferred : Subject → Bool
  | .sec n _ => [8, 9, 10, 15, 16, 17, 18, 19, 21, 25, 26, 27, 28, 29].contains n
  | .sch n _ => [7, 8, 9, 10, 11, 12, 13, 15].contains n
  | .withheld => false

inductive Event where
  | hold | outside | assent | immediate | welshNine | englandCare | welshCare | northern | scottish
deriving DecidableEq, BEq

/-- SI 2020/361 is immediate after making. WSI 2020/366 reg.2 states 9am.
    The two events retain separate labels even when projecting to calendar days. -/
def appointed (p : Subject) (t : Territory) : Event :=
  match p, t with
  | .sec 18 _, _ | .sec 19 _, _ | .sec 21 _, _ | .sch 13 _, _ => .immediate
  | .sec 15 _, .england | .sch 12 1, .england => .englandCare
  | .sec 15 _, .wales | .sch 12 2, .wales => .welshCare
  | .sec 10 1, .wales => .welshNine
  | .sch 8 k, .wales => if [1,2,11,12,13].contains k then .welshNine else .hold
  | .sec 16 _, .scotland | .sec 17 _, .scotland => .scottish
  | .sec 10 3, .northernIreland | .sch 10 _, .northernIreland => .northern
  | .sch 11 k, .northernIreland =>
    if (1 ≤ k ∧ k ≤ 10) ∨ k = 19 ∨ k = 22 then .northern else .hold
  | _, _ => .hold

def timing (p : Subject) (t : Territory) : Event :=
  if deferred p then appointed p t else .assent

def propose (p : Subject) (t : Territory) (old : StartReading) : Event :=
  match old with
  | .extentUnresolved | .noWholeAuthorityLocated =>
    if extent p = .unknown then .hold
    else if included t (extent p) then timing p t else .outside
  | _ => .hold

theorem onlyUnresolved (p : Subject) (t : Territory) (old : StartReading)
    (changed : propose p t old ≠ .hold) :
    old = .extentUnresolved ∨ old = .noWholeAuthorityLocated := by
  cases old <;> simp_all [propose]

theorem outsideRequiresExclusion (p : Subject) (t : Territory) (old : StartReading)
    (excluded : propose p t old = .outside) :
    extent p ≠ .unknown ∧ included t (extent p) = false := by
  have never : timing p t ≠ .outside := by
    unfold timing
    split
    · unfold appointed
      split <;> simp
      all_goals split <;> simp
    · simp
  rcases onlyUnresolved p t old (by simp [excluded]) with h | h <;> subst old <;>
    simp only [propose] at excluded
  all_goals
    by_cases h : extent p = .unknown
    · simp [h] at excluded
    · cases e : included t (extent p) <;> simp_all

theorem noAssentOnDeferred (p : Subject) (t : Territory) (old : StartReading)
    (d : deferred p = true) : propose p t old ≠ .assent := by
  have never : appointed p t ≠ .assent := by
    unfold appointed
    split <;> simp
    all_goals split <;> simp
  cases old <;> simp [propose, timing, d]
  all_goals
    split
    · simp
    · split <;> simp [never]

theorem noMixedParentOrUnsupportedInsertion (p : Subject) (t : Territory) (old : StartReading)
    (unsupported : extent p = .unknown) : propose p t old = .hold := by
  cases old <;> simp [propose, unsupported]

example : propose (.sec 10 4) .northernIreland .extentUnresolved = .hold ∧
    propose (.sch 11 20) .northernIreland .extentUnresolved = .hold ∧
    propose (.sch 11 19) .northernIreland .extentUnresolved = .northern ∧
    propose (.sch 11 22) .northernIreland .extentUnresolved = .northern ∧
    propose (.sch 12 1) .wales .extentUnresolved = .hold ∧
    propose (.sch 12 2) .england .extentUnresolved = .hold ∧
    propose (.sec 15 0) .england .extentUnresolved = .englandCare ∧
    propose (.sec 15 0) .wales .extentUnresolved = .welshCare ∧
    propose (.sec 77 3) .northernIreland .noWholeAuthorityLocated = .outside ∧
    propose (.sch 21 0) .scotland .extentUnresolved = .assent := by decide +kernel

def calendar : Event → Option PlainDate
  | .hold | .outside => none
%%DATES%%

def transition (event : Event) : Option StartReading :=
  match event with
  | .hold => none
  | .outside => some (readStart %%REVIEW%% .outsidePublishedExtent [] [])
  | _ => (calendar event).map (fun d => readStart %%REVIEW%% .insidePublishedExtent [d] [])

theorem projection (event : Event) :
    transition event = (if event = .outside then some .outsidePublishedExtent
      else (calendar event).map StartReading.wholeStarted) := by
  cases event <;> decide +kernel

/-- In ss.82(12) and 83(7) the relevant period begins the following day.
    This checks the initial boundary only. Extensions can affect the end. -/
def relevantPeriodStart (passed : PlainDate) := passed.addDays 1

theorem tenancyTiming :
    propose (.sec 82 0) .england .extentUnresolved = .assent ∧
    propose (.sec 82 0) .wales .extentUnresolved = .assent ∧
    propose (.sec 83 0) .northernIreland .extentUnresolved = .assent ∧
    (calendar .assent).map relevantPeriodStart = some ⟨2020, 3, 26, by decide +kernel⟩ ∧
    (calendar .assent).map relevantPeriodStart ≠ calendar .assent := by decide +kernel

/-- Python checks original membership, labels and scope selection. Each case is
    the multiplicity of one combination of all inputs and the expected event.
    The kernel checks the event and the partition of the complete open set. -/
structure Group where
  subject : Subject
  territory : Territory
  prior : StartReading
  expected : Event
  count : Nat

def groups : List Group := [
%%GROUPS%%]

def checked (g : Group) : Bool :=
  g.count > 0 && propose g.subject g.territory g.prior == g.expected

theorem allCases : groups.all checked = true := by decide +kernel

def count (event : Event) : Nat :=
  groups.foldl (fun n g => if g.expected == event then n + g.count else n) 0

theorem partition :
%%PARTITION%% := by decide +kernel

end UKLaw.CoronavirusFollowup2020
"""


def lean(groups, summary):
    cases = []
    for (base, child, t, prior, kind), count in sorted(groups.items()):
        if base == "withheld":
            term = ".withheld"
        else:
            code = ord(child) - 96 if child.isalpha() else int(child or 0)
            term = f".{'sec' if base[0] == 's' else 'sch'} {base[1:]} {code}"
        cases.append(f"  ⟨{term}, .{t}, .{prior}, .{kind}, {count}⟩")
    dates = "\n".join(f"  | .{k} => some {day_term(v)}" for k, v in DAYS.items())
    counts = {"hold": summary["retained"], **summary["by_rule"]}
    partition = [f"groups.length = {len(cases)}", f"(groups.map Group.count).sum = {summary['proof_rows']}"]
    partition.extend(f"count .{k} = {n}" for k, n in counts.items())
    partition.append(
        f"(groups.filter (fun g => g.expected != .hold) |>.map Group.count).sum = {summary['transitions']}"
    )
    starts = summary["transitions"] - counts["outside"]
    partition.append(f"(groups.filter (fun g => (calendar g.expected).isSome) |>.map Group.count).sum = {starts}")
    return (
        LEAN.replace("%%DATES%%", dates)
        .replace("%%REVIEW%%", day_term(str(AS_OF)))
        .replace("%%GROUPS%%", ",\n".join(cases))
        .replace("%%PARTITION%%", "    " + " ∧\n    ".join(partition))
    )


def build(output, sources, expected=None):
    resolutions, groups, summary, evidence = verify(sources)
    with TemporaryDirectory() as work:
        directory = Path(work)
        with json_lines(directory / "resolutions.jsonl.gz") as emit:
            for row in resolutions:
                emit(row)
        json_file(directory / "sources.json", evidence)
        proof = directory / "Checked.lean"
        proof.write_text(lean(groups, summary))
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        summary.update(
            {
                "act": ACT,
                "review_day": str(AS_OF),
                "historical_start_only": True,
                "reader_sha256": digest(Path(__file__)),
                "sha256": {p.name: digest(p) for p in sorted(directory.iterdir())},
            }
        )
        json_file(directory / "coverage.json", summary)
        if expected is not None:
            receipt = expected / "coverage.json" if expected.is_dir() else expected
            require(
                receipt.name == "coverage.json"
                and receipt.read_bytes() == (directory / "coverage.json").read_bytes(),
                "Different follow-up receipt",
            )
            for name in summary["sha256"]:
                require(
                    (receipt.parent / name).read_bytes() == (directory / name).read_bytes(), f"Different {name}"
                )
        output.mkdir(parents=True, exist_ok=True)
        for file in directory.iterdir():
            (output / file.name).write_bytes(file.read_bytes())
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    parser.add_argument("--download", action="store_true", help="Allow missing official inputs to be collected")
    args = parser.parse_args()
    result = build(args.output, OfficialSources(CACHE / "official", offline=not args.download), args.expect)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
