"""Supplement original 2009 c.20 starts with explicitly appointed whole scopes, offline only."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import late_timing_2009 as base
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .effects_2009 import OUTPUT as EFFECTS
from .numbering_2010 import normalized
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources
from .tax_appointments_2009 import node, text

OUTPUT = ROOT / "local-appointments"
MODULE = "UKLaw.Legislation.LocalAppointments2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT = "ukpga/2009/20"
O1, O2, O3 = "uksi/2009/3087", "uksi/2009/3318", "uksi/2010/881"
SCOT = "ssi/2011/337"
LOCALISM, ENGLAND, WALES = "ukpga/2011/20", "uksi/2012/628", "wsi/2012/887"
MAIN_ORDERS = {O1, O2, O3}
ORDERS = MAIN_ORDERS | set(base.ORDERS) | {SCOT}
DAY = str(AS_OF)
INPUTS = (
    MODEL,
    base.MODEL,
    ROSTER,
    base.DATED,
    base.OUTPUT / "coverage.json",
    base.OUTPUT / "timing.jsonl.gz",
    EFFECTS / "coverage.json",
    EFFECTS / "changes.jsonl.gz",
    *map(
        Path,
        (
            "audit/local_appointments_2009.py",
            "audit/late_timing_2009.py",
            "audit/provision_assessment.py",
            "audit/primary_cohort_sources.py",
            "audit/remote_gambling_2014.py",
            "audit/tax_appointments_2009.py",
            "audit/numbering_2010.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
        ),
    ),
)
NOV, DEC, JAN, APR = "2009-11-25", "2009-12-17", "2010-01-12", "2010-04-01"
MAR, JUN, WINTER = "2010-03-20", "2010-06-15", "2010-12-15"
D_END, P_END = "2012-01-15", "2012-04-01"
DUP = "schedule/4/paragraph/28/3"

# XML SHA-256, date of making or assent, complete changes feed hash.
PINS = {
    "ssi/2011/269": (
        "349036cea0b4914f045a5d18f18fff45a2273d5adf7ab736c2a06011a744022a",
        "2011-06-15",
        "83d16ea509ece267030a0a7c7ccf0497439ea1032c54d974445135b88057b191",
    ),
    "ssi/2011/291": (
        "3820a5eeb67362c5cd9d11efe57f18680021c6484c3f8de0af726bd168be31ea",
        "2011-06-29",
        "906406a2fa02d355df9ea893ef445329750182ac77f1a7c8e7f7066f29cbc4d3",
    ),
    "ssi/2011/337": (
        "9815d24a64bd10aae2853b2607851187f4d34cae84ddbc69725193285442fde7",
        "2011-09-15",
        "fba9dd721d3ee0b66f03ae399216f8046e48bcade74719d369aef9bcf6575fd7",
    ),
    "ukpga/2011/20": (
        "068a18a1995ec031f62b8765e5b1a02c80f48d59c16a45b174e3b0acd24382d9",
        "2011-11-15",
        "db0eae4d439b9235bced17e3042465c27492a63af51785f8190ae784cec90eb5",
    ),
    "uksi/2009/3087": (
        "5bcd17d863b621b48f7c4f5abc22b98077002d0d301ef2fa2174cc890fc6ca7c",
        "2009-11-24",
        "31cfa80c0f67e5aa38b9d3662bfff230c6078e970833168db34f87a01511ac34",
    ),
    "uksi/2009/3318": (
        "c69e89ffe8afc3769846daf574b224678568de9bcf22188d7e6f98bf3fb05621",
        "2009-12-16",
        "02b3d1b1fabf35d0a425a95e1103fe623090034fd2514914407107e7670acfab",
    ),
    "uksi/2010/881": (
        "e678d4c7a5ba760a123b4fb912fe2ef2fb8b0e2a25fab35b88bd865cb6ca374a",
        "2010-03-19",
        "ee57593c9c9a00c5c7b4408218535f1ce6779896954a2bada6ef398244633a46",
    ),
    "uksi/2011/1569": (
        "7299596f020092902ea4ad5310a8ad7d2e147cb2a85b109c964aba896f27dc64",
        "2011-06-23",
        "3401d3e68d5fde21c5c1b30ce04f1e9fe01006cd1f0a4db972596f0a9fd6cd14",
    ),
    "uksi/2011/1582": (
        "d9e877547eed33b6980153991d0dca513194705d2501eb81927e9cb8f405dfed",
        "2011-06-27",
        "a848c77ee5380a25efd80491c8ebf33521647b877ed113f0c0f7776e97ece1d2",
    ),
    "uksi/2012/628": (
        "39e9a3462784d9e4d66a1e1313146785c2bc8692718924cf64495e9a9a0c6278",
        "2012-03-01",
        "b4fa3ded2a8662a93500d3f972165935c4c6320e344bab609676ebae0006efb4",
    ),
    "wsi/2011/1514": (
        "5c78585b3b56462e384b954caebf5f6aebddce1edaf93a535d3e1c94b964fd33",
        "2011-06-17",
        "fc2f2ef278f6abf23159b4d07edacc1d311f78af5c1729e94d3ee909c8d2e6cf",
    ),
    "wsi/2011/1597": (
        "e1152bd54ce79402b83fbba6e7e6ca1262955de4f0de43c80e22969c48024bab",
        "2011-06-28",
        "d71a3701675c9006c0fccb18c19353aedf023194a42ff3e2964cb0d4d9f4fac1",
    ),
    "wsi/2012/887": (
        "095da72dc891712e88be45c2a870011118501384edad029847dcf2a548a48b77",
        "2012-03-14",
        "e9ad5fea11bb15f11ce4e059820a35d5ff0437e04af7fbac4125857126cd9f09",
    ),
}

MAYBE_PETITIONS = {
    "petitionJune": ("exact", JUN),
    "petitionAfterPower": ("by", JUN),
    "petitionDecember": ("exact", WINTER),
    "petitionSplit": ("by", WINTER),
}
DATES = {
    "november": ("exact", NOV),
    "december09": ("exact", DEC),
    "january10": ("exact", JAN),
    "april10": ("exact", APR),
    "completed": ("by", APR),
}
EXACT = "wholeStarted"
BOUND = "fullyStartedBy"
APRIL_SECTIONS = [23, 24, 31, *range(55, 62), 63, 65, 66, 67, 69, 70, *range(72, 84), 85]
SCHEDULES = {1: 24, 2: 5, 4: 34, 5: 19, 6: 130}
FULL_ROOTS = {
    **{f"section/{n}": ("november", O1 + "/article/2/" + ("b" if n == 71 else "c")) for n in (71, 84, 86, 87)},
    **{f"section/{n}": ("december09", O2 + "/article/2/a") for n in range(88, 114)},
    **{f"section/{n}": ("december09", O2 + "/article/2/b") for n in range(118, 121)},
    **{f"section/{n}": ("january10", O2 + "/article/3") for n in range(114, 118)},
    **{
        f"section/{n}": ("april10", O2 + "/article/4/" + chr(97 + i % 26) * (1 + i // 26))
        for i, n in enumerate(APRIL_SECTIONS)
        if n != 69
    },
    "schedule/6": ("december09", O2 + "/article/2/c"),
    **{
        f"schedule/{n}": ("april10", O2 + "/article/4/" + letter * 2)
        for n, letter in zip((1, 2, 4, 5), "defg", strict=True)
    },
}
SPLIT = {
    **{n: ("november", O1 + "/article/2/a") for n in (3, 6, 7, 8)},
    **{n: ("april10", O2 + "/article/4/o") for n in (1, 2, 4, 5)},
}
COMBINED = O2 + "/article/4/o"


def check_sources(sources):
    docs, controls = {}, {}
    for k, (sha, made, feed_pin) in PINS.items():
        doc = sources.document(k, "enacted" if k == LOCALISM else "made")
        require(sha == doc.digest, "Different XML " + k)
        if k == LOCALISM:
            require(read_assent(doc)["day"] == made, "Check Localism Act assent")
        else:
            require([e.get("Date") for e in doc.root.iter(META + "Made")] == [made], "Check making " + k)
        hist = feed_for(sources, k)
        require(
            hist["complete"] and sha256(json.dumps(hist, sort_keys=True).encode()).hexdigest() == feed_pin,
            "Recheck later changes " + k,
        )
        effects = changes(sources, hist, k)
        if k == O2 or k == ENGLAND:
            self_starts = [e for e in effects if e["affecting_act"] == k and e["type"] == "coming into force"]
            maximum = 4 if k == O2 else 20
            require(
                len(self_starts) == maximum
                and {e["affected_label"] for e in self_starts} == {f"art. {i}" for i in range(1, maximum + 1)}
                and all([t["day"] for t in e["stages"]] == [made] for e in self_starts),
                "Check order's own commencement " + k,
            )
            other = [(r["affected_label"], r["affecting_act"], r["type"]) for r in effects if r not in self_starts]
            require(
                other == ([] if k == O2 else [("art. 12", "uksi/2012/2029", "revoked")]),
                "Check order amendments " + k,
            )
        elif k == LOCALISM:
            matches = [
                r
                for r in effects
                if r["affected_label"].startswith(("s. 45", "s. 46", "s. 240", "Sch. 25 Pt. 6", "Sch. 25 Pt. 7"))
            ]
            require(
                len(matches) == 4
                and {
                    (r["affected_label"], r["affecting_act"], t["day"], t["attributes"].get("Qualification"))
                    for r in matches
                    for t in r["stages"]
                    if r["type"] == "coming into force"
                }
                == {
                    (label, key, P_END, scope)
                    for label in ("s. 46", "Sch. 25 Pt. 7")
                    for key, scope in [(ENGLAND, "for E."), (WALES, "for W.")]
                },
                "Check Localism appointment scope",
            )
        else:
            require(not effects, "Check later order changes " + k)
        rec = {"url": doc.url, "sha256": doc.digest, "day": made, "history": hist, "effects": len(effects)}
        if k != LOCALISM:
            preamble, parents = enabling_sources(doc)
            power = "148" if k in MAIN_ORDERS else "149" if k in ORDERS else "240"
            maker = (
                "Welsh Ministers"
                if k.startswith("wsi/")
                else "Scottish Ministers"
                if k.startswith("ssi/")
                else "Secretary of State"
            )
            require(
                parents == [ACT if k in ORDERS else LOCALISM]
                and "section" + power in preamble.replace(" ", "")
                and maker in preamble,
                "Check order power " + k,
            )
            rec["preamble"] = preamble
        docs[k] = doc
        controls[k] = rec
    return docs, controls


def check_act(doc, revised):
    base.controls(20, doc, revised)
    require(
        node(revised, "part-1-chapter-1").get("Status") == "Prospective"
        and node(revised, "part-1-chapter-2").get("RestrictStartDate") == P_END,
        "Recheck the dated presentation of the repealed Chapters",
    )
    for label, lo, hi in [
        ("part-1-chapter-1", 1, 9),
        ("part-1-chapter-2", 10, 22),
        ("part-1-chapter-3", 23, 24),
        ("part-2-chapter-1", 31, 33),
        ("part-2-chapter-2", 34, 35),
        ("part-2-chapter-3", 36, 54),
        ("part-3", 55, 68),
        ("part-4", 69, 69),
        ("part-5", 70, 87),
        ("part-6", 88, 120),
    ]:
        ids = [e.get("id") for e in node(doc, label).iter(LEG + "P1") if e.get("id", "").startswith("section-")]
        require(ids == [f"section-{n}" for n in range(lo, hi + 1)], "Part or Chapter scope changed")
    for p, snip in {
        "section/146/3": (
            "Part 2 of Schedule 7",
            "Part 3 of Schedule 7",
            "Part 4 of Schedule 7",
            "Part 5 of Schedule 7",
        ),
        "section/147/1": (
            "Parts 1 to 7 extend to England and Wales only",
            "same extent",
            "67(2) to (6), 85(2) to (6), 114, 116 and 117",
            "also to Scotland and Northern Ireland",
        ),
        "section/148/1": (
            "Chapters 1 and 2",
            "in relation to Wales",
            "Welsh Ministers",
            "Chapter 3 comes into force on a day appointed by the Secretary of State",
        ),
        "section/148/2": (
            "section 31 comes into force on a day appointed by the Secretary of State",
            "Chapters 2 and 3",
            "Welsh Ministers",
        ),
        "section/148/3": ("sections 62, 64 and 68 and Schedule 3", "remaining provisions", "Secretary of State"),
        "section/148/10": (
            "different days for different purposes",
            "transitional provision or savings",
            "statutory instrument",
        ),
        "section/69/1": ("principal local authority in England must prepare an assessment",),
        "section/69/3": (
            "county council",
            "other than a non-unitary district council",
            "London borough council",
            "Common Council of the City of London",
            "Council of the Isles of Scilly",
        ),
        "section/69/5": (
            "consult and seek the participation",
            "must have regard",
            "district council must co-operate",
        ),
        "section/69/8": ("non-unitary district council", "part of the area of a county council"),
        "section/10/3": ("a county council in England", "a county or county borough council in Wales"),
        "section/11/3": ("must be approved at a meeting of the authority",),
        "section/12": (
            "take or cease to take action",
            "at least the specified number",
            "live, work or study",
            "under and in accordance with any other enactment",
            "electronic form",
            "e-petition facility",
            "name and address",
            "authentication",
        ),
        "section/13": ("must send written acknowledgement", "specified period", "in the scheme"),
        "section/14/1": (
            "petition to which section 12 applies",
            "relevant matter",
            "vexatious, abusive or otherwise inappropriate",
        ),
        "section/14/5": ("one or more steps",),
        "section/14/7": ("specified period", "in writing", "reasons", "website", "inappropriate"),
        "section/14/8": ("period specified", "petition scheme"),
        "section/19": ("may by order", "may give guidance", "number to be specified", "period to be specified"),
    }.items():
        text(doc, p, *snip)
    for part in (4, 5, 6):
        text(
            doc,
            f"section/148/{part}",
            f"Part {part}",
            "comes into force on a day appointed by the Secretary of State",
        )
    require(
        {n.get("id") for n in node(doc, "section/69").iter(LEG + "P2")} == {f"section-69-{i}" for i in SPLIT},
        "Unmapped s.69 limb",
    )


def check_orders(docs, prior):
    require(set(prior["orders"]) == set(base.ORDERS), "Previous construction coverage")
    for key in base.ORDERS:
        require(docs[key].digest == prior["orders"][key]["sha256"], "Recheck prior order " + key)
    text(docs[SCOT], "article/2", "Part 5 of Schedule 7", "1st November 2011")
    text(
        docs[O1],
        "article/2",
        "in England and Wales on the day after this Order is made",
        "section 69(3), (6), (7) and (8)",
        "section 71",
        "sections 84",
        "86",
        "87",
    )
    text(
        docs[O2],
        "article/2",
        "day after this Order is made",
        "sections 88 to 113",
        "sections 118 to 120",
        "Schedule 6",
    )
    text(docs[O2], "article/3", "Sections 114 to 117", "12th January 2010")
    text(docs[O2], "article/4", "come into force on 1st April 2010")
    for i, n in enumerate(APRIL_SECTIONS):
        letter = chr(97 + i % 26) * (1 + i // 26)
        text(docs[O2], "article/4/" + letter, f"section {n} (")
    text(docs[O2], "article/4/o", "section 69", "so far as not already in force")
    for letter, n in zip("defg", [1, 2, 4, 5], strict=True):
        text(docs[O2], "article/4/" + 2 * letter, f"Schedule {n} (")
    text(docs[O2], "article/4/hh", "Part 3 of Schedule 7")
    text(docs[O2], "article/4/ii", "Part 4 of Schedule 7")
    text(
        docs[O3],
        "article/2",
        "in relation to England on the day after this Order is made",
        "for the purpose of enabling the Secretary of State",
        "make orders, give guidance or give directions",
        "Section 14(4)",
        "Section 19",
        "Section 20",
        "Section 21",
        "Section 22",
    )
    text(
        docs[O3],
        "article/3",
        "in relation to England on 15th June 2010",
        "Section 10(3) and (4)",
        "except for paragraphs (1)(d) and (3)(b)",
        "so far as not already in force",
    )
    for n in range(10, 23):
        text(docs[O3], "article/3/" + chr(97 + n - 10), f"Section {n}")
    text(
        docs[O3],
        "article/4",
        "in relation to England on 15th December 2010",
        "section 10(1) and (2)",
        "section 12(1)(d) and (3)(b)",
    )
    for k, day in [(O1, NOV), (O2, DEC), (O3, MAR)]:
        require(
            (date.fromisoformat(PINS[k][1]) + timedelta(days=1)).isoformat() == day,
            "Check time relative to making",
        )


def duplicate(original, dated, ids):
    """The two independent amendments share one normalized label."""
    evidence = []
    for doc in (original, dated):
        para = node(doc, "schedule/4/paragraph/28")
        children = [q for q in para.iter(LEG + "P2") if q.get("shortId") == "schedule-4-paragraph-28-3"]
        require(
            len(children) == 2
            and all(e.get("IdURI", "").endswith(f"/paragraph/28/3n{i}") for i, e in enumerate(children, 1)),
            "Review the two separately identified branches",
        )
        words = [normalized(q) for q in children]
        require(
            words[0].startswith("3 For paragraphs (a) and (b) substitute")
            and words[1].startswith("3 In the words after paragraph (b)")
            and "section 59" in words[1],
            "Check the two substitution instructions",
        )
        evidence.append([{"uri": q.get("IdURI"), "text": w} for q, w in zip(children, words, strict=True)])
    require(
        [e["uri"] for e in evidence[0]] == ids
        and all(a["text"].replace(" ", "") == b["text"].replace(" ", "") for a, b in zip(*evidence, strict=True))
        and node(dated, "schedule/4/paragraph/28").get("RestrictStartDate") == APR,
        "Check URI ordering, dated branches and start",
    )
    return {
        "path": ACT + "/" + DUP,
        "original": evidence[0],
        "dated": evidence[1],
        "appointment": O2 + "/article/4/ff",
        "day": APR,
    }


def endings(docs, records):
    local = docs[LOCALISM]
    for ch, n, part in [(1, 45, 6), (2, 46, 7)]:
        text(local, f"section/{n}", f"Chapter {ch} of Part 1 of the Local Democracy", "is repealed")
        text(local, f"schedule/25/part/{part}", f"Chapter {ch} of Part 1.", "Section 148(1)(a)")
    text(
        local,
        "section/240/1",
        "at the end of 2 months beginning with the day on which this Act is passed",
        "section 45",
        "Parts 6 , 8",
    )
    text(local, "section/240/2", "Subject to subsections", "Secretary of State may by order appoint")
    text(local, "section/240/3", "so far as relating to Wales", "Welsh Ministers", "section 46", "Parts 7 , 9")
    text(local, "section/240/7", "transitory or transitional provision", "savings")
    text(
        docs[ENGLAND],
        "article/5",
        "Subject to articles 9 and 10",
        "in relation to England on 1st April 2012",
        "section 46",
        "Parts 7 and 10 of Schedule 25",
    )
    text(docs[ENGLAND], "article/9", "transitional, transitory and saving provisions")
    text(docs[ENGLAND], "article/10", "billing authority", "section 69")
    text(
        docs[WALES],
        "article/3",
        "so far as relating to Wales is 1 April 2012",
        "section 46",
        "Parts 7 and 10 of Schedule 25",
    )
    text(docs[WALES], "article/4", "section 162(3)(b) and (c)", "tenancy")
    removed = [
        r
        for r in records
        if r["type"] == "repealed"
        and r["affecting_act"] == LOCALISM
        and r["affected_label"] in ("Pt. 1 Ch. 1", "Pt. 1 Ch. 2", "s. 148(1)(a)")
    ]
    require(
        len(removed) == 4
        and {
            (r["affected_label"], t["day"], t["attributes"].get("Qualification"))
            for r in removed
            for t in r["stages"]
            if t["day"]
        }
        == {
            ("Pt. 1 Ch. 1", D_END, "wholly in force"),
            ("s. 148(1)(a)", D_END, "wholly in force"),
            ("s. 148(1)(a)", P_END, "for E."),
            ("Pt. 1 Ch. 2", P_END, "for E."),
            ("Pt. 1 Ch. 2", P_END, "for W."),
        },
        "Check later removals, including the repeated s.148(1)(a) entry",
    )
    return {
        "chapter1": D_END,
        "chapter2": P_END,
        "act": LOCALISM,
        "chapter2_orders": [ENGLAND + "/article/5", WALES + "/article/3"],
        "records": {r["id"]: [r["affected_label"], r["affecting_label"]] for r in removed},
        "reserved": "Part 6 and Part 7 both list section 148(1)(a). No independent date assigned to a second repeal.",
    }


def expected_stages():
    whole = "wholly in force"
    for path, (stage, ref) in FULL_ROOTS.items():
        typ, num = path.split("/")
        if typ == "section":
            yield (f"s. {num}", ref, DATES[stage][1], whole)
        else:
            for n in range(1, SCHEDULES[int(num)] + 1):
                yield (f"Sch. {num} para. {n}", ref, DATES[stage][1], whole)
    yield ("s. 69(3)(6)(7)(8)", O1 + "/article/2/a", NOV, whole)
    yield ("s. 69(1)(2)(4)(5)", COMBINED, APR, whole)
    yield ("Sch. 7 Pt. 3", O2 + "/article/4/hh", APR, whole)
    yield ("Sch. 7 Pt. 4", O2 + "/article/4/ii", APR, whole)
    for i, n in enumerate([14, 19, 20, 21, 22]):
        label = "s. 14(4)" if n == 14 else f"s. {n}"
        yield (label, O3 + "/article/2/" + chr(97 + i), MAR, "for E. for specified purposes")
        yield (label, O3 + "/article/3/" + chr(97 + n - 10), JUN, "for E. in so far as not already in force")
    labels = {10: "10(3)(4)", 12: "12(1)(a)-(c)(2)(3)(a)", 14: "14(1)-(3)(5)-(9)"}
    for n in range(10, 19):
        yield ("s. " + labels.get(n, str(n)), O3 + "/article/3/" + chr(97 + n - 10), JUN, "for E.")
    yield ("s. 10(1)(2)", O3 + "/article/4/a", WINTER, "for E.")
    yield ("s. 12(1)(d)(3)(b)", O3 + "/article/4/b", WINTER, "for E.")


def effects(sources):
    controls = read(EFFECTS / "coverage.json")
    ledger = EFFECTS / "changes.jsonl.gz"
    require(controls["outputs"][ledger.name] == digest(ledger), "Different effects ledger")
    with gzip.open(ledger) as stream:
        records = [r["record"] for r in map(json.loads, stream) if r["record"]["affected_act"] == ACT]
    feed = controls["feeds"][ACT]
    require(
        len(records) == 869 and feed["complete"] and changes(sources, feed, ACT) == records, "Act effects differ"
    )
    starts = [r for r in records if r["type"] == "coming into force"]
    by_order = Counter(r["affecting_act"] for r in starts)
    require(
        len(starts) == 353
        and set(by_order) == ORDERS | {ACT}
        and by_order[ACT] == 24
        and sum(by_order[n] for n in base.ORDERS) == 27
        and by_order[SCOT] == 1,
        "Review whole set of directly linked orders",
    )
    require(
        {r["affecting_act"] for r in records if r["type"] == "Commencement Order"}
        == {WALES, "uksi/2011/3019", "uksi/2011/1066", O2},
        "Check additional notices about amended provisions",
    )
    found = {}
    for r in starts:
        if r["affecting_act"] not in MAIN_ORDERS:
            continue
        (t,) = r["stages"]
        a = t["attributes"]
        require(
            a.get("Applied") == "true"
            and r["affected_act"] == ACT
            and t["result"] == ("datedQualifiedStage" if r["affecting_act"] == O3 else "recordedWholeByDay"),
            "Check appointment stage",
        )
        key = (
            r["affected_label"],
            r["affecting_refs"][-1]["path"],
            t["day"],
            a.get("OtherQualification", a["Qualification"]),
        )
        require(key not in found, "Duplicate incoming appointment")
        found[key] = r["id"]
    require(len(found) == 302 and set(found) == set(expected_stages()), "Appointment coverage or scope changed")
    early = [
        r
        for r in records
        if r["type"] != "coming into force" and any(t["day"] and t["day"] <= APR for t in r["stages"])
    ]
    require(
        {(r["affected_label"], r["affecting_act"]) for r in early}
        == {
            ("s. 70(2)(b)", "uksi/2010/490"),
            ("s. 103", ACT),
            ("s. 123(4)(g)(ga)", "uksi/2010/1080"),
            ("Sch. 2", ACT),
        },
        "Review intervening effects",
    )
    return records, {
        "total": len(records),
        "starts": len(starts),
        "by_order": dict(by_order),
        "reviewed": [
            {"target": name, "authority": basis, "day": day, "scope": scope, "id": key}
            for (name, basis, day, scope), key in sorted(found.items())
        ],
        "early_effects": [[r["affected_label"], r["type"], r["affecting_act"], r["id"]] for r in early],
    }


def selected(path):
    tag, num, *parts = path.split("/")
    n = int(num)
    if tag == "section":
        sub = int(parts[0]) if n in (10, 12, 14, 69) and parts else 0
        limb = ord(parts[1]) - 96 if n == 12 and len(parts) > 1 else 0
        return ("body", n, sub, limb)
    require(tag == "schedule" and (not parts or parts[0] == "paragraph"), "Unknown address")
    return ("schedule", n, int(parts[1]) if parts else 0)


def england(n, sub, limb):
    if n == 10:
        return "petitionSplit" if sub == 0 else "petitionDecember" if sub in (1, 2) else "petitionJune"
    if n == 12:
        if (sub, limb) in {(1, 4), (3, 2)}:
            return "petitionDecember"
        if sub == 0 or (limb == 0 and sub in (1, 3)):
            return "petitionSplit"
    if (n == 14 and sub in (0, 4)) or 19 <= n <= 22:
        return "petitionAfterPower"
    return "petitionJune"


def classify(path, prior_kind):
    unit = selected(path)
    if prior_kind != "open":
        return "previouslyCovered", None
    key = "/".join(path.split("/")[:2])
    if key == "section/69":
        return SPLIT[unit[2]] if unit[2] else ("completed", COMBINED)
    if key in FULL_ROOTS:
        return FULL_ROOTS[key]
    if unit[0] == "body" and 10 <= unit[1] <= 22:
        return england(*unit[1:]), None
    return "reserved", None


def baseline(original, index, prior):
    file = base.OUTPUT / "timing.jsonl.gz"
    require(prior["as_of"] == DAY and prior["outputs"][file.name] == digest(file), "Check baseline")
    with gzip.open(file) as stream:
        lst = [r for r in map(json.loads, stream) if r["act"] == ACT]
    mapped = {r["path"]: r for r in lst}
    require(
        len(mapped) == len(lst)
        and set(mapped) == set(index)
        and Counter(r["kind"] for r in lst) == prior["acts"][ACT]["counts"],
        "Check original address set against earlier ledger",
    )
    rules = base.rules(20)
    for path, r in mapped.items():
        relative = path.removeprefix(ACT + "/")
        ids = [e["uri"] for e in index[path]]
        clock, kind, day, _ = base.classify(20, relative, rules)
        require(
            ids == r["source_ids"]
            and len(ids) == (2 if relative == DUP else 1)
            and (clock, kind, day) == (r["clock"], r["kind"], r["day"]),
            "Original identity or earlier commitment changed",
        )
    for n, size in SCHEDULES.items():
        require(
            {p for p in index if p.startswith(ACT + f"/schedule/{n}/paragraph/") and p.count("/") == 6}
            == {ACT + f"/schedule/{n}/paragraph/{j}" for j in range(1, size + 1)},
            "Incomplete schedule coverage",
        )
    require(original.digest == prior["acts"][ACT]["original"]["sha256"], "Prior relies on a different document")
    return mapped


def partition(mapping, emit):
    groups, stats, stages, dates, remaining = Counter(), Counter(), Counter(), Counter(), Counter()
    for path, row in sorted(mapping.items()):
        relative = path.removeprefix(ACT + "/")
        stage, basis = classify(relative, row["kind"])
        unit = selected(relative)
        stages[stage] += 1
        groups[unit, stage] += 1
        if basis is None:
            if stage != "previouslyCovered":
                reason = (
                    "petitions"
                    if stage in MAYBE_PETITIONS
                    else "schedule7"
                    if unit[0] == "schedule"
                    else ("promotion" if unit[1] < 10 else "governance")
                )
                remaining[reason] += 1
            continue
        require(row["kind"] == "open" and not row["day"], "Overwriting a previous whole date")
        kind, day = DATES[stage]
        start = [EXACT if kind == "exact" else BOUND, day]
        stats[kind] += 1
        dates[day] += 1
        if emit:
            emit(
                {
                    "act": ACT,
                    "path": path,
                    "source_ids": row["source_ids"],
                    "subject": unit,
                    "stage": stage,
                    "kind": kind,
                    "day": day,
                    "basis": basis,
                    "also": [O1 + "/article/2/a"] if stage == "completed" else [],
                    "start": start,
                }
            )
    require(
        stats.total() + remaining.total() + stages["previouslyCovered"] == len(mapping), "Unaccounted addresses"
    )
    return {
        "addresses": stats.total(),
        "counts": dict(stats),
        "days": dict(dates),
        "stages": dict(stages),
        "remaining": dict(remaining),
        "groups": [
            {
                "subject": list(u),
                "stage": stage,
                "count": count,
                "whole": list(DATES[stage]) if stage in DATES else None,
                "england": list(MAYBE_PETITIONS[stage]) if stage in MAYBE_PETITIONS else None,
            }
            for (u, stage), count in sorted(groups.items())
        ],
    }


def verify(sources, emit=None):
    original, dated = (sources.document(ACT, v) for v in ("enacted", DAY))
    item = read(ROSTER)["acts"][ACT]
    index = publication(original, ACT, False)
    require(
        original.digest == item["original"]["sha256"]
        and read_assent(original)["day"] == item["day"] == "2009-11-12"
        and dated.digest == read(base.DATED)["by_act"][ACT]["sha256"]
        and len(index) == item["address_count"]
        and sha256("".join(p + "\n" for p in sorted(index)).encode()).hexdigest() == item["address_sha256"],
        "Check Act editions and scope",
    )
    prior = read(base.OUTPUT / "coverage.json")
    mapping = baseline(original, index, prior)
    docs, controls = check_sources(sources)
    check_act(original, dated)
    check_orders(docs, prior)
    records, overview = effects(sources)
    dup = duplicate(original, dated, mapping[ACT + "/" + DUP]["source_ids"])
    later = endings(docs, records)
    cutoff = [
        r
        for r in records
        if r["affected_label"] in ("s. 69(1)", "s. 69(3)(f)(g)") and r["affecting_act"] == "ukpga/2026/23"
    ]
    require(
        len(cutoff) == 2 and all([t["day"] for t in r["stages"]] == ["2026-04-29"] for r in cutoff),
        "Recheck the s.69 cutoff",
    )
    text(dated, "section/69/1", "A relevant authority in England")
    partitioned = partition(mapping, emit)
    return {
        "as_of": DAY,
        "act": ACT,
        "original": item["original"],
        "dated": dated.url,
        "baseline": prior["acts"][ACT]["counts"],
        "in_force_denominator": None,
        "address_sha256": item["address_sha256"],
        "controls": controls,
        "effects": overview,
        "duplicate": dup,
        "repeals": later,
        "s69_review_cutoff": [r["id"] for r in cutoff],
        **partitioned,
        "inputs": {str(p): digest(p) for p in INPUTS},
        "sources": dict(sorted(sources.used.items())),
    }


def term(reading):
    if not reading:
        return "none"
    kind, day = reading
    return f"some (.{EXACT if kind == 'exact' else BOUND} {day_term(day)})"


def proof(result):
    lines = [
        "import " + MODULE,
        "",
        "open Std.Time UKLaw.Legislation.LocalAppointments2009",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        "",
        "private def check (tag : Stage) (whole england : Option StartReading)",
        "    (entries : List (Subject × Nat)) (total : Nat) : Bool :=",
        "  entries.all (fun (s,n) => n > 0 && decide (stage s = tag)) &&",
        "    decide (additional tag = whole) && decide (englandOnly tag = england) &&",
        "    decide ((entries.map Prod.snd).sum = total)",
        "",
    ]
    for stage, total in sorted(result["stages"].items()):
        subcounts = []
        groups = [g for g in result["groups"] if g["stage"] == stage]
        for i in range(0, len(groups), 50):
            entries = []
            subset = groups[i : i + 50]
            whole, english = {(term(g["whole"]), term(g["england"])) for g in subset}.pop()
            require(
                all((term(g["whole"]), term(g["england"])) == (whole, english) for g in subset),
                "Inconsistent stage group",
            )
            for g in subset:
                tag, *nums = g["subject"]
                entries.append(f"  (.{tag} {' '.join(map(str, nums))}, {g['count']})")
            n = sum(g["count"] for g in subset)
            lines.extend(
                [
                    f"example : check .{stage} ({whole}) ({english}) [",
                    ",\n".join(entries),
                    f"] {n} = true := by decide +kernel",
                    "",
                ]
            )
            subcounts.append(str(n))
        lines.append(f"example : {' + '.join(subcounts)} = {total} := by decide +kernel")
    for kind in ("exact", "by"):
        terms = " + ".join(str(result["stages"][stage]) for stage, clock in DATES.items() if clock[0] == kind)
        lines.append(f"example : {terms} = {result['counts'][kind]} := by decide +kernel")
    prev = result["baseline"]
    stages = result["stages"]
    reserve = " + ".join(str(stages[k]) for k in sorted([*MAYBE_PETITIONS, "reserved"]))
    lines.extend(
        [
            f"example : {reserve} = {sum(result['remaining'].values())} := by decide +kernel",
            f"example : {prev['exact']} + {prev['by']} = {stages['previouslyCovered']} := by decide +kernel",
            f"example : {result['counts']['exact']} + {result['counts']['by']} = {result['addresses']} := by decide +kernel",
            f"example : {result['addresses']} + {sum(result['remaining'].values())} = {prev['open']} := by decide +kernel",
            f"example : {stages['previouslyCovered']} + {prev['open']} = {sum(prev.values())} := by decide +kernel",
        ]
    )
    lines.append("""
example : democracyRepeal = ⟨2012,1,15,by decide⟩ ∧
  petitionsRepeal = ⟨2012,4,1,by decide⟩ ∧
  enabling = ⟨2010,3,20,by decide⟩ := by decide +kernel

example : articleTwo (.body 14 4 0) .established ⟨2010,3,19,by decide⟩ = .ruledOut ∧
  articleTwo (.body 14 4 0) .established enabling = .established ∧
  articleTwo (.body 14 4 0) .ruledOut enabling = .ruledOut ∧
  articleTwo (.body 14 0 0) .established enabling = .ruledOut ∧
  articleTwo (.body 22 0 0) .unverified enabling = .unverified ∧
  additional (stage (.body 22 0 0)) = none := by decide +kernel

example : prepare .county .established first = .ruledOut ∧
  prepare .county .established ⟨2010,3,31,by decide⟩ = .ruledOut ∧
  prepare .county .established april = .established ∧
  prepare .county .ruledOut april = .ruledOut ∧
  prepare .districtUnitary .established april = .established ∧
  prepare .districtNonUnitary .established april = .ruledOut ∧
  cooperate .county .established .established .established april = .established ∧
  cooperate .county .established .unverified .established april = .unverified ∧
  prepare .county .established reviewCutoff = .unverified := by decide +kernel

private def p : Petition :=
  ⟨.established, .established, some 10, some 10, .established, true, .ruledOut,
    .established, .established, .established, .established⟩

example : petitionGate ⟨2010,6,14,by decide⟩ p = .ruledOut ∧
  petitionGate june p = .established ∧
  petitionGate ⟨2010,12,14,by decide⟩ p = .established ∧
  petitionGate december p = .ruledOut ∧
  petitionGate december { p with viaFacility := .established } = .established ∧
  petitionGate june { p with requiredByScheme := none } = .unverified ∧
  petitionGate june { p with qualifyingSignatures := some 9 } = .ruledOut ∧
  petitionGate june { p with englishPrincipal := .ruledOut } = .ruledOut := by decide +kernel

example : duties december { p with electronic := false, relevant := .ruledOut } =
    ⟨.established,.ruledOut,.ruledOut,.ruledOut⟩ ∧
  duties december { p with electronic := false, publicationAppropriate := .ruledOut } =
    ⟨.established,.established,.established,.ruledOut⟩ ∧
  duties ⟨2012,3,31,by decide⟩ { p with electronic := false } =
    ⟨.established,.established,.established,.established⟩ ∧
  duties petitionsRepeal { p with electronic := false } =
    ⟨.ruledOut,.ruledOut,.ruledOut,.ruledOut⟩ := by decide +kernel
""")
    return "\n".join(lines)


def report(result):
    s = result["stages"]
    remaining = result["remaining"]
    return f"""# Local Democracy, Economic Development and Construction Act 2009

The [supplemental ledger](timing.jsonl.gz) assigns {result["counts"]["exact"]:,} exact days and one upper bound to {result["addresses"]:,} of the 1,984 original addresses left open by [the first review](../late-timing/REPORT.md). The earlier 413 conclusions remain separate. Together the two reviews account for 2,397 original English-language addresses, with {sum(remaining.values())} still lacking whole start dates. These are historical dates. They give no current in-force percentage.

## Appointments covering whole original provisions

| First day or bound | New addresses | Authority and scope |
| --- | ---: | --- |
| 25 November 2009 | {s["november"]} | [SI 2009/3087 art.2](https://www.legislation.gov.uk/uksi/2009/3087/article/2/made) starts s.69(3),(6)–(8) and ss.71, 84, 86 and 87 in England and Wales, the day after making. |
| 17 December 2009 | {s["december09"]} | [SI 2009/3318 art.2](https://www.legislation.gov.uk/uksi/2009/3318/article/2/made) starts ss.88–113, 118–120 and Schedule 6 the day after making. |
| 12 January 2010 | {s["january10"]} | [Article 3](https://www.legislation.gov.uk/uksi/2009/3318/article/3/made) starts ss.114–117. |
| 1 April 2010 | {s["april10"]} | [Article 4](https://www.legislation.gov.uk/uksi/2009/3318/article/4/made) starts ss.23–24, 31, 55–61, 63, 65–67, the rest of s.69, ss.70, 72–83 and 85 and Schedules 1, 2, 4 and 5. |
| By 1 April 2010 | {s["completed"]} | The parent s.69 combines the two appointments. Its original English assessment duty in subsection (1) starts in April, after the definition and guidance provisions. |

[Sections 146–149](https://www.legislation.gov.uk/ukpga/2009/20/section/148/enacted) determine the powers, extent and separate appointment routes. SI 2009/3318 imposes no general England-only limit. Some consequential powers extend to Scotland and Northern Ireland. Amendments may follow the extent of the enactments amended. An unrestricted start remains subject to each provision's own limits. For example, the model distinguishes county assessments from non-unitary district participation under [s.69](https://www.legislation.gov.uk/ukpga/2009/20/section/69/enacted). It stops at the recorded rewrite on 29 April 2026. Other modifications and concurrent exercises of functions require separate review. The cached effects record a same-day modification of s.70(2)(b) by SI 2010/490. This audit assigns a start to the section and leaves the modified operation unresolved.

[Schedule 4 paragraph 28](https://www.legislation.gov.uk/ukpga/2009/20/schedule/4/paragraph/28/enacted) has **two subparagraphs labelled (3)**. One replaces paragraphs (a) and (b), the other replaces a reference in the words that follow. Both original identifiers survive in their original order on one normalized row. Both texts were checked against the dated edition. Article 4(ff) appoints the entire Schedule. A reference to the bare label alone would require disambiguation.

## What remains open

* {remaining["promotion"]} addresses in Part 1 Chapter 1 lack a whole appointment. [Localism Act 2011 ss.45–46](https://www.legislation.gov.uk/ukpga/2011/20/section/45/enacted) repeal Chapters 1 and 2. Chapter 1's repeal started on 15 January 2012 under [s.240(1)](https://www.legislation.gov.uk/ukpga/2011/20/section/240/enacted). The dated publication still displays the Chapter 1 heading as prospective. Its display supplies no start.
* {remaining["petitions"]} Chapter 2 addresses have English evidence under [SI 2010/881](https://www.legislation.gov.uk/uksi/2010/881/made). Article 2 gives the Secretary of State limited powers from 20 March 2010. Article 3 starts the named material on 15 June, preserving those earlier purposes. Article 4 defers ss.10(1)–(2) and 12(1)(d),(3)(b) to 15 December. No corresponding Welsh appointment was established. The Chapter 2 repeal took effect on 1 April 2012 under [SI 2012/628 art.5](https://www.legislation.gov.uk/uksi/2012/628/article/5/made) and [WSI 2012/887 art.3](https://www.legislation.gov.uk/wsi/2012/887/article/3/made). The specified English saving concerns rate relief and the Welsh saving concerns tenancies. Both Parts 6 and 7 of Schedule 25 list s.148(1)(a). No independent legal effect is inferred from its second listing.
* {remaining["governance"]} addresses in Part 2 Chapters 2–3 still need the relevant England and Wales appointments. The single Schedule 7 address spans five Parts. Parts 1, 3 and 4 have evidence. [SSI 2011/337](https://www.legislation.gov.uk/ssi/2011/337/made) deals only with the Scottish Part 5 route. Neither the other construction appointments nor the appointments of particular repeals establish the whole Schedule.

## Checks and limits

The [receipt](coverage.json) reconciles all 353 published commencement records. The Act supplies 24. Ten orders supply 329. The first three orders account for 302 records matched to the reviewed targets, days, qualifications and provisions. The other seven orders were already checked for construction. Four self-start entries for SI 2009/3318 concern its own articles. The reader keeps those apart from the appointed days. Separate generic notices about amended provisions do not add original starts.

[Lean](Checked.lean) checks {len(result["groups"])} groups against [the new model](../../../../UKLaw/Legislation/LocalAppointments2009.lean) and the earlier classification. Python handles the textual evidence and grouping. The proof tests the English petition scheme rules in [ss.12–14](https://www.legislation.gov.uk/ukpga/2009/20/section/12/enacted), including the deferred electronic facility condition, qualifying signatures, acknowledgement, active petitions, reasons and publication. Scheme approval, additional orders, lawfully counted signatures and local facts remain inputs. The repeal test concerns fresh petitions only. No conclusion follows about accrued rights, earlier liabilities or individual decisions.

Replay using the existing offline cache

    python -m audit.local_appointments_2009 --output .audit-cache/local-appointments/replay --expect {OUTPUT}
"""


def run(output=OUTPUT, expected=None):
    subprocess.run(["lake", "build", MODULE], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=True), emit)
        checked = work / "Checked.lean"
        checked.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(checked)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), "Different " + p.name)
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
