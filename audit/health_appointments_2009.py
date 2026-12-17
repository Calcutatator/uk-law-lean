"""Supplement original 2009 c.21 starts with explicitly appointed whole scopes, offline only."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import late_timing_2009 as base
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .effects_2009 import OUTPUT as EFFECTS
from .primary_cohort_sources import collect_feed, feed_for
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources
from .tax_appointments_2009 import node, text

OUTPUT = ROOT / "health-appointments"
MODULE = "UKLaw.Legislation.HealthAppointments2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT = "ukpga/2009/21"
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
            "audit/health_appointments_2009.py",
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


PINS = {
    "nisr/2012/389": (
        "439de60bb9b8ff5f4f79331d1347f52036ba4670a9ac810e5679ed40327ecd3b",
        "2012-10-25",
        "a3b524e18b0186376e3cd4b909b676246d9432c01f4f817ae2156fd6976051a4",
    ),
    "nisr/2012/68": (
        "e8eb76687504ce3560b5e9b9524fc23096f3a6860f17881caf8d0975c5169a51",
        "2012-02-23",
        "7187a350bfd4a6651fd04b36be33423d633845617f62ee23c9ea5f69fb450d6e",
    ),
    "uksi/2010/1068": (
        "d276bb4a2e9f039ad148ddc8dde4bcbc21bee4984b50b2325cfe1775dd16163f",
        "2010-03-29",
        "d24fe212b12e83043ae75a77cadfd4cb8ecfc3618e833fcd01b3ecd758c4b390",
    ),
    "uksi/2010/1863": (
        "56c54dcc485c4bfe331cd64232f4ff5b84175917819faadda809e993c6788e05",
        "2010-07-20",
        "83e01dc4a1075ad818f489d1a7cec97b06f5c33efaf156cb358a460155769f87",
    ),
    "uksi/2010/30": (
        "bd4328360e6cd3b97e268ca3d3605bd0f1a9f5d15f2b6befdd4cc9e2afb0dde2",
        "2010-01-07",
        "24ba0c772d59dd29e8f6ee7bcee3ec17318ebf63263954e5bcd0e51858dbc1b9",
    ),
    "uksi/2010/779": (
        "f8398c141b5dce6793d7ecb91292e559dd07be0e6641d58f9dd7b2e697800cd0",
        "2010-03-12",
        "229900ad78f623fb607c47d57315b5de7bd4636aadcf0bde10f19f7fc9373e13",
    ),
    "uksi/2011/1255": (
        "5ff0a7f3bda9eab90e83f3c288f5153d445b3934b575dd6290c481e928683d36",
        "2011-05-09",
        "00979c004dd30749bca4c0ff9fd4e631271a7920f3aa59b32a951008a910cd32",
    ),
    "uksi/2012/1902": (
        "bcf8dc3995539f28822f07cec7690d654f24375a22d78526eb752959e6f6bd50",
        "2012-07-18",
        "324ac2f681891da2b131c7dd837e96b78b563b2cf14e7191a963438780756f5b",
    ),
    "uksi/2012/2647": (
        "909ff557f2197fec295a54516ff91010f8dcce80278bae405899ea7b57d76d75",
        "2012-10-19",
        "88f1d0bcc5952e4d2c5e631ac1c54a1851dfb97df290bf903aa7fc3108aac9db",
    ),
}

PINS.update(
    {
        "wsi/2010/930": (
            "32fe547ef96ec22d2d019a5ab9db93bce54974a3f55f64a88d48eff71556b1ad",
            "2010-03-23",
            "6dd0f566900e345f1f9dde2a0e54dd6cc8aca0261d95f47dd40f79d8406e7248",
        ),
        "wsi/2011/2362": (
            "6452992c43a108b62f22f66f569c4bfae7fa467c0a0e86498d55d182981d53f9",
            "2011-09-27",
            "9d76ae9be5555838654160c10385d8ba2a2cded91f04010ea5cfd2f909efe929",
        ),
        "wsi/2012/1288": (
            "5e24bf6ca7edaa671e0074353a0ef9cea057dfa145aead076560eb904769e49f",
            "2012-05-14",
            "0a2a24b349749ae73a714801e4b2d27f4ebc347e190710d1776dde91aa83a595",
        ),
        "wsi/2023/1039": (
            "bed270824ddc88b2d913be75cf1d07e92f35c201be2992bde61ca8c3bd7f4a01",
            "2023-09-22",
            "f8d2c8e2d477bdfeaf938044939ae79a5a0f623237ec3a7b737b4d1b4470f33c",
        ),
    }
)
W1, W2, W3, W4 = sorted(["wsi/2010/930", "wsi/2011/2362", "wsi/2012/1288", "wsi/2023/1039"])
NI = "nisr/2012/68"
NI2 = "nisr/2012/389"
FIRST = "uksi/2010/30"
PHARM = "uksi/2010/779"
DISPLAY = "uksi/2010/1068"
AMEND = "uksi/2011/1255"
CARE = "uksi/2010/1863"
LISTS = "uksi/2012/1902"
REPEALS = "uksi/2012/2647"
WALES = {"wsi/2010/930", "wsi/2011/2362", "wsi/2012/1288", "wsi/2023/1039"}
JAN = "2010-01-19"
FEB = "2010-02-15"
APR = "2010-04-01"
MAY = "2010-05-24"
OCT = "2010-10-01"
MAR = "2012-03-01"
SEP = "2012-09-01"
DAYS = {
    "january": JAN,
    "february": FEB,
    "quality": APR,
    "qualityBound": APR,
    "pharmacyBound": MAY,
    "welsh": APR,
    "welshLater": "2023-09-26",
    "vending": "2012-02-01",
    "advertising": "2015-04-06",
    "october": OCT,
    "northernBound": MAR,
    "september": SEP,
}
WHOLE = "wholly in force"
LIMIT = "for specified purposes"
REST = "in force in so far as not already in force"
POWER = ACT + "/section/40/6"
BOUNDS = {"qualityBound", "pharmacyBound", "northernBound", "vending", "advertising"}


def roots():
    out = {}

    def add(stage, order, art, items, extra=()):
        for n in items:
            key = f"section/{n}" if isinstance(n, int) else n
            require(key not in out, "Overlapping root")
            out[key] = (stage, order + "/article/" + art, list(extra))

    add("january", FIRST, "2/a", range(1, 8))
    add("january", FIRST, "2/b", [11, 12, 13, "schedule/1"])
    add("january", FIRST, "2/d", [f"schedule/3/paragraph/{n}" for n in range(1, 14)])
    add("january", FIRST, "2/e", ["schedule/3/paragraph/18/1/a"])
    add("welsh", W1, "2/a", [f"schedule/3/paragraph/{n}" for n in range(14, 18)])
    add("welshLater", W4, "2", ["section/31/2"])
    add("vending", W2, "2", [22], [POWER + "/b", DISPLAY + "/article/2/1/a", AMEND + "/article/2/b"])
    add(
        "advertising",
        W3,
        "2/3/a",
        [20],
        [POWER + "/b", DISPLAY + "/article/2/2/a", AMEND + "/article/2/c", NI2 + "/article/2/2/a"],
    )
    add("january", FIRST, "2/g", [33])
    add("january", FIRST, "2/h", [36])
    add("february", FIRST, "3/a", [16, 17])
    add("february", FIRST, "3/b", [f"section/18/{p}" for p in (1, 2, 3, 4, 6, 7, "8/a", 10, 11)])
    add("qualityBound", FIRST, "4", [8, 9, "section/9/5", 10], [POWER + "/a"])
    add("quality", FIRST, "4", [f"section/9/{n}" for n in range(1, 10) if n != 5])
    add("pharmacyBound", PHARM, "2/2", [25], [PHARM + "/article/2/1"])
    add("october", CARE, "2", [35, "schedule/5"])
    add("northernBound", NI, "2", [23], [POWER + "/b"])
    for i in range(4):
        add("september", LISTS, "2/" + chr(97 + i), [26 + i])
    return out


def check_sources(sources):
    docs, controls = {}, {}
    for k, (sha, made, pin) in PINS.items():
        doc = sources.document(k, "made")
        pre, parents = enabling_sources(doc)
        maker = (
            "Department of Health, Social Services and Public Safety"
            if k.startswith("nisr/")
            else "Secretary of State"
        )
        power = "40(3)" if k.startswith("nisr/") else "40(1)"
        if k in WALES:
            maker = "Welsh Ministers"
            power = {W1: "40(2)(a)", W4: "40(2)(c)"}.get(k, "40(2)(b)")
        if k == W1:
            require("consulted the Secretary of State" in pre, "Check Welsh consultation")
        require(
            doc.digest == sha
            and [e.get("Date") for e in doc.root.iter(META + "Made")] == [made]
            and parents == [ACT]
            and maker in pre
            and power in pre,
            "Check appointment authority " + k,
        )
        if k == FIRST:
            require(
                all(
                    snippet in pre
                    for snippet in (
                        "40(9) to (12)",
                        "consulted the Welsh Ministers",
                        "Scottish Ministers",
                        "Department of Health, Social Services and Public Safety in Northern Ireland",
                    )
                ),
                "Check statutory consultation recital",
            )
        # The publisher delivered this feed in a smaller page. Pin that exact
        # response rather than depending on a second failure of a large page.
        hist = (
            collect_feed(sources, f"/changes/affected/{k}/data.feed", 50, atom_and_effect_identity=True)
            if k == LISTS
            else feed_for(sources, k)
        )
        require(
            hist["complete"] and sha256(json.dumps(hist, sort_keys=True).encode()).hexdigest() == pin,
            "Recheck intervening changes " + k,
        )
        events = changes(sources, hist, k)
        if k == DISPLAY:
            require(
                len(events) == 5
                and {
                    (r["affected_label"], r["affecting_act"], r["type"], t["day"])
                    for r in events
                    for t in r["stages"]
                }
                == {
                    ("art. 1", k, "coming into force", made),
                    ("art. 2", k, "coming into force", made),
                    ("art. 1(2)(b)", AMEND, "substituted", "2011-05-09"),
                    ("art. 2(1)(1A)", AMEND, "substituted for art. 2(1)", "2011-05-09"),
                    ("art. 2(2)", AMEND, "words substituted", "2011-05-09"),
                },
                "Recheck SI 2011/1255",
            )
        else:
            require(not events, "Later order changes " + k)
        docs[k] = doc
        controls[k] = {"url": doc.url, "sha256": sha, "made": made, "preamble": pre, "history": hist}
    for owner, path, words in [
        (
            W1,
            "2",
            [
                "1 April 2010",
                "paragraphs 14 to 17 of Schedule 3",
                "paragraphs 18 and 19 of Schedule 3 except in so far as they relate to amendments of the National Health Service (Wales) Act 2006",
                "section 19 in so far as it relates",
            ],
        ),
        (W2, "2", ["1 February 2012", "section 22", "not already in force"]),
        (
            W3,
            "2/2",
            [
                "3 December 2012",
                "section 21",
                "sections 7A, 7B and 7C",
                "large shops other than bulk tobacconists and specialist tobacconists",
            ],
        ),
        (W3, "2/3", ["6 April 2015", "section 20", "section 21", "sections 7A, 7B and 7C"]),
        (W4, "2", ["26 September 2023", "section 31(2)"]),
        (
            FIRST,
            "2",
            [
                "19th January 2010",
                "sections 1 to 7",
                "sections 11 to 13",
                "Schedule 1",
                "section 15(1)",
                "for the purposes only",
                "paragraphs 1 to 13 of Schedule 3",
                "paragraphs 18 and 19 of Schedule 3 except",
                "National Health Service (Wales) Act 2006",
                "section 19 in so far as it relates",
                "section 33",
                "section 36",
            ],
        ),
        (
            FIRST,
            "3",
            [
                "15th February 2010",
                "sections 16 and 17",
                "section 18",
                "except in relation to any references",
                "52B, 52C, 52D or 52E",
                "(5), (8), (9) or (12)",
                "Schedule 2",
                "section 15(2)",
                "except in relation to the references to section 52D",
            ],
        ),
        (FIRST, "4", ["1st April 2010", "sections 8 to 10", "in so far as not already in force"]),
        (CARE, "2", ["1st October 2010", "section 35", "Schedule 5"]),
        (
            PHARM,
            "2/1",
            ["18th March 2010", "section 25", "only for the purpose of making regulations under section 128A"],
        ),
        (PHARM, "2/2", ["24th May 2010", "section 25", "in so far as not already in force"]),
        (
            LISTS,
            "2",
            [
                "1st September 2012",
                "section 26",
                "section 27",
                "section 28",
                "section 29",
                "section 38",
                "in so far at is relates",
                "Schedule 6",
                "in so far as not already in force",
            ],
        ),
        (
            REPEALS,
            "2",
            ["31st October 2012", "section 38", "the entries in Schedule 6", "in so far as not already in force"],
        ),
        (NI, "2", ["In so far as not already in force", "section 23", "1 st March 2012"]),
        (
            NI2,
            "2/1",
            [
                "31 October 2012",
                "section 21",
                "large shops other than bulk tobacconists and specialist tobacconists",
            ],
        ),
        (NI2, "2/2", ["6 April 2015", "section 20", "section 21", "sections 7A, 7B and 7C"]),
        (DISPLAY, "1", ["this Order applies to England"]),
        (DISPLAY, "2/2", ["1st October 2013", "section 20", "section 21", "sections 7A, 7B and 7C"]),
        (AMEND, "1", ["this Order applies to England", "Commencement No.3 Order"]),
        (
            AMEND,
            "2",
            [
                "for paragraph (1) substitute",
                "1st October 2011",
                "section 22",
                "6th April 2012",
                "section 21",
                "sections 7A, 7B and 7C",
                "large shops other than bulk tobacconists and specialist tobacconists",
                "for “1st October 2013” substitute “6th April 2015”",
            ],
        ),
    ]:
        text(docs[owner], "article/" + path, *words)
    return controls


def check_act(doc, revised):
    base.controls(21, doc, revised)
    for p, snips in {
        "section/39": ["extends to England and Wales only", "same extent", "Northern Ireland"],
        "section/40/1": ["Secretary of State may by order"],
        "section/40/2": [
            "Welsh Ministers",
            "section 19 and Schedule 3",
            "National Health Service (Wales) Act 2006",
            "sections 20 to 24 and Schedule 4",
            "sections 30 to 32",
        ],
        "section/40/3": [
            "sections 20 to 24",
            "Department of Health, Social Services and Public Safety in Northern Ireland",
        ],
        "section/40/4": ["different purposes or different areas"],
        "section/40/6": [
            "for the purposes of making regulations",
            "day on which this Act is passed",
            "sections 8, 9 (5) and 10",
            "sections 20 to 23",
        ],
        "section/40/8": ["section introducing the Schedule", "so far as relating"],
        "section/40/13": ["Welsh Ministers", "consult the Secretary of State"],
        "section/9/2": ["12 months beginning with 1 April 2009", "each subsequent period of 12 months"],
        "section/9/5": ["Regulations under subsection (1) or (3) of section 8"],
        "section/18/8/a": ["subsection (4)", "(6A)"],
        "section/23": ["Children and Young Persons", "(Northern Ireland) Order 1991"],
        "section/20": ["in England and Wales or Northern Ireland"],
        "section/21": ["Displays on a website 7D"],
        "section/22": ["Sales from vending machines in England and Wales", "Children and Young Persons Act 1933"],
        "schedule/3/paragraph/18/1/a": ["under the National Health Service Act 2006", "paragraph 11 or 13"],
        "schedule/3/paragraph/18/1/b": ["National Health Service (Wales) Act 2006", "paragraph 15 or 17"],
        "schedule/3/paragraph/19": ["a person appointed at any time"],
    }.items():
        text(doc, p, *snips)
    for n in range(9, 13):
        text(doc, f"section/40/{n}", "consult")
    for p in (5, 8, 9, 12):
        text(doc, f"section/18/{p}", "52")
    for p in (1, 2, 3, 4, 6, 7, "8/a", 10, 11):
        require(
            not any("52" + letter in text(doc, f"section/18/{p}") for letter in "BCDE"), "Check the s.18 exception"
        )
    for n, maximum in [(1, 15), (3, 19), (5, 15)]:
        ids = [
            q.get("id")
            for q in node(doc, f"schedule/{n}").iter(LEG + "P1")
            if q.get("id", "").startswith("schedule-")
        ]
        require(ids == [f"schedule-{n}-paragraph-{p}" for p in range(1, maximum + 1)], "Schedule scope changed")


def matched():
    for path, (stage, ref, _) in roots().items():
        if path.startswith(("section/18/", "section/9/")) or path in ("section/20", "section/22", "section/25"):
            continue
        if path == "section/9":
            yield "s. 9(1)-(4)(6)-(9)", ref, APR, WHOLE
            yield "s. 9(5)", ref, APR, REST
        elif path.startswith("section/"):
            label = "s. 31(2)" if path == "section/31/2" else "s. " + path.split("/")[1]
            yield label, ref, DAYS[stage], REST if stage in BOUNDS else WHOLE
        elif path in ("schedule/1", "schedule/5"):
            for p in range(1, 16):
                yield f"Sch. {path[-1]} para. {p}", ref, DAYS[stage], WHOLE
        else:
            p = path.split("/")[3]
            yield "Sch. 3 para. " + p, ref, DAYS[stage], LIMIT if p == "18" else WHOLE
    yield "s. 18", FIRST + "/article/3/b", FEB, LIMIT
    yield "s. 25", PHARM + "/article/2", "2010-03-18", LIMIT
    yield "s. 25", PHARM + "/article/2", MAY, REST
    for area, k, art in [("W.", W3, "3"), ("E.", DISPLAY, "2/2"), ("N.I.", NI2, "2/2")]:
        yield "s. 20", k + "/article/" + art + "/a", "2015-04-06", f"for {area} in so far as not already in force"
        yield "s. 21", k + "/article/" + art + "/b", "2015-04-06", f"for {area} for specified purposes"
    for area, k, art, day in [
        ("W.", W3, "2/2", "2012-12-03"),
        ("E.", DISPLAY, "2/1A", "2012-04-06"),
        ("N.I.", NI2, "2/1", "2012-10-31"),
    ]:
        yield "s. 21", k + "/article/" + art + "/a", day, f"for {area} for specified purposes"
    yield "s. 22", W2 + "/article/2", "2012-02-01", "for W. in so far as not already in force"
    yield "s. 22", DISPLAY + "/article/2/1/a", "2011-10-01", "for E. in so far as not already in force"


def effects(sources):
    ledger = EFFECTS / "changes.jsonl.gz"
    cov = read(EFFECTS / "coverage.json")
    require(digest(ledger) == cov["outputs"][ledger.name], "Check changes")
    with gzip.open(ledger) as stream:
        events = [e["record"] for e in map(json.loads, stream) if e["record"]["affected_act"] == ACT]
    feed = cov["feeds"][ACT]
    require(
        feed["complete"] and len(events) == 223 and changes(sources, feed, ACT) == events, "Act effects differ"
    )
    starts = [r for r in events if r["type"] == "coming into force"]
    lookup = set(matched())
    found = {}
    for r in starts:
        for t in r["stages"]:
            attrs = t["attributes"]
            key = (
                r["affected_label"],
                r["affecting_refs"][-1]["path"],
                t["day"],
                attrs.get("OtherQualification", attrs.get("Qualification")),
            )
            if key in lookup:
                require(
                    key not in found and r["affecting_act"] in PINS and attrs["Applied"] == "true",
                    "Check appointment stage",
                )
                found[key] = r["id"]
    require(
        len(starts) == 146
        and {r["affecting_act"] for r in starts} == set(PINS) - {AMEND}
        and set(found) == lookup,
        f"Recheck scope {lookup - set(found)}",
    )
    exceptions = [r for r in events if r["affecting_act"] == "uksi/2010/279" and r["type"] == "excluded"]
    require(
        {r["affected_label"] for r in exceptions} == {"s. 8(1)", "s. 8(3)"}
        and all([t["day"] for t in r["stages"]] == [APR] for r in exceptions),
        "Check exclusions",
    )
    bad_refs = [r for r in starts if r["affecting_act"] == W3 and r["affecting_label"].startswith("art. 3")]
    welsh = sources.document(W3, "made")
    require(
        len(bad_refs) == 7 and not welsh.root.findall(".//*[@id='article-3']"), "Check Welsh published references"
    )
    text(welsh, "article/2/3/a", "section 20")
    text(welsh, "article/2/3/b", "section 21")
    return {
        "starts": len(starts),
        "instruments": dict(Counter(r["affecting_act"] for r in starts)),
        "welsh_reference_review": [
            {
                "id": r["id"],
                "feed": r["affecting_label"],
                "made": r["affecting_label"].replace("art. 3", "art. 2(3)"),
            }
            for r in bad_refs
        ],
        "matched": [
            {"target": name, "basis": basis, "day": day, "scope": scope, "id": key}
            for (name, basis, day, scope), key in sorted(found.items())
        ],
        "s8_exclusions": [r["id"] for r in exceptions],
        "recorded_omissions": [
            r["affected_label"] for r in events if r["type"] == "omitted" and any(t["day"] for t in r["stages"])
        ],
    }


def subject(path):
    tag, num, *tail = path.split("/")
    n = int(num)
    if tag == "section":
        sub = int(tail[0]) if n in (9, 18, 31) and tail else 0
        limb = ord(tail[1]) - 96 if (n, sub) == (18, 8) and len(tail) > 1 else 0
        return ("body", n, sub, limb)
    require(tag == "schedule" and (not tail or tail[0] == "paragraph"), "Unknown address")
    p = int(tail[1]) if tail else 0
    sub = int(tail[2]) if len(tail) > 2 and ((n, p) == (3, 18) or (n == 4 and p in (4, 6, 7, 9))) else 0
    limb = ord(tail[3]) - 96 if (n, p, sub) == (3, 18, 1) and len(tail) > 3 else 0
    return ("schedule", n, p, sub, limb)


def classify(path, prior_kind, policy):
    if prior_kind != "open":
        return "previous", None, []
    parts = path.split("/")
    return next(
        (policy[p] for i in range(len(parts), 1, -1) if (p := "/".join(parts[:i])) in policy),
        ("reserved", None, []),
    )


def verify(sources, emit=None):
    original, revised = (sources.document(ACT, v) for v in ("enacted", DAY))
    item = read(ROSTER)["acts"][ACT]
    index = publication(original, ACT, False)
    require(
        original.digest == item["original"]["sha256"]
        and read_assent(original)["day"] == item["day"] == "2009-11-12"
        and revised.digest == read(base.DATED)["by_act"][ACT]["sha256"]
        and len(index) == item["address_count"]
        and sha256("".join(p + "\n" for p in sorted(index)).encode()).hexdigest() == item["address_sha256"],
        "Check original inventory",
    )
    check_act(original, revised)
    controls = check_sources(sources)
    overview = effects(sources)
    prior = read(base.OUTPUT / "coverage.json")
    ledger = base.OUTPUT / "timing.jsonl.gz"
    require(prior["as_of"] == DAY and prior["outputs"][ledger.name] == digest(ledger), "Check previous ledger")
    with gzip.open(ledger) as stream:
        lst = [r for r in map(json.loads, stream) if r["act"] == ACT]
    mapped = {r["path"]: r for r in lst}
    require(
        len(mapped) == len(lst)
        and set(mapped) == set(index)
        and Counter(r["kind"] for r in lst) == prior["acts"][ACT]["counts"],
        "Prior mismatch",
    )
    rules = base.rules(21)
    policy = roots()
    require({ACT + "/" + p for p in policy} <= set(mapped), "Missing root")
    groups, stats, stages, days = Counter(), Counter(), Counter(), Counter()
    for full, r in sorted(mapped.items()):
        path = full.removeprefix(ACT + "/")
        ids = [e["uri"] for e in index[full]]
        require(
            ids == r["source_ids"]
            and len(ids) == 1
            and base.classify(21, path, rules)[1:3] == (r["kind"], r["day"]),
            "Check identity and prior reading",
        )
        stage, basis, extra = classify(path, r["kind"], policy)
        selected = subject(path)
        groups[selected, stage] += 1
        stages[stage] += 1
        if not basis:
            continue
        require(r["kind"] == "open" and r["day"] is None, "Overlapping start")
        day = DAYS[stage]
        kind = "by" if stage in BOUNDS else "exact"
        stats[kind] += 1
        days[day] += 1
        if emit:
            emit(
                {
                    "act": ACT,
                    "path": full,
                    "source_ids": ids,
                    "subject": selected,
                    "stage": stage,
                    "kind": kind,
                    "day": day,
                    "basis": basis,
                    "also": extra,
                    "start": ["fullyStartedBy" if kind == "by" else "wholeStarted", day],
                }
            )
    return {
        "act": ACT,
        "as_of": DAY,
        "baseline": prior["acts"][ACT]["counts"],
        "counts": dict(stats),
        "addresses": stats.total(),
        "stages": dict(stages),
        "days": dict(days),
        "remaining": stages["reserved"],
        "in_force_denominator": None,
        "controls": controls,
        "effects": overview,
        "original": item["original"],
        "groups": [{"subject": list(u), "stage": stage, "count": n} for (u, stage), n in sorted(groups.items())],
        "inputs": {str(p): digest(p) for p in INPUTS},
        "sources": dict(sorted(sources.used.items())),
    }


def proof(result):
    lines = [
        "import " + MODULE,
        "",
        "open Std.Time UKLaw.Legislation.HealthAppointments2009",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        "",
        "private def check (tag : Stage) (whole : Option StartReading)",
        "    (entries : List (Subject × Nat)) (total : Nat) : Bool :=",
        "  entries.all (fun (s,n) => n > 0 && decide (stage s = tag)) &&",
        "    decide (reading tag = whole) && decide ((entries.map Prod.snd).sum = total)",
        "",
    ]
    for stage, total in sorted(result["stages"].items()):
        subcounts = []
        groups = [g for g in result["groups"] if g["stage"] == stage]
        for i in range(0, len(groups), 50):
            entries = []
            subset = groups[i : i + 50]
            whole = "none"
            if stage in DAYS:
                kind = "fullyStartedBy" if stage in BOUNDS else "wholeStarted"
                whole = f"some (.{kind} {day_term(DAYS[stage])})"
            for g in subset:
                tag, *nums = g["subject"]
                entries.append(f"  (.{tag} {' '.join(map(str, nums))}, {g['count']})")
            n = sum(g["count"] for g in subset)
            lines.extend(
                [
                    f"example : check .{stage} ({whole}) [",
                    ",\n".join(entries),
                    f"] {n} = true := by decide +kernel",
                    "",
                ]
            )
            subcounts.append(str(n))
        lines.append(f"example : {' + '.join(subcounts)} = {total} := by decide +kernel")
    terms = " + ".join(str(result["stages"][k]) for k in DAYS if k not in BOUNDS)
    stages = result["stages"]
    prev = result["baseline"]
    lines.extend(
        [
            f"example : {terms} = {result['counts']['exact']} := by decide +kernel",
            f"example : {sum(stages[k] for k in BOUNDS)} = {result['counts']['by']} := by decide +kernel",
            f"example : {result['counts']['exact']} + {result['counts']['by']} = {result['addresses']} := by decide +kernel",
            f"example : {result['addresses']} + {stages['reserved']} = {prev['open']} := by decide +kernel",
            f"example : {stages['previous']} + {prev['open']} = {sum(prev.values())} := by decide +kernel",
        ]
    )
    lines.append("""
example : remainingDay .england 21 .qualifyingLarge = some ⟨2012,4,6,by decide⟩ ∧
  remainingDay .wales 21 .qualifyingLarge = some ⟨2012,12,3,by decide⟩ ∧
  remainingDay .northernIreland 21 .qualifyingLarge = some ⟨2012,10,31,by decide⟩ ∧
  remainingDay .england 21 .other = some generalDisplay ∧
  remainingDay .wales 21 .unresolved = none ∧
  reading (stage (.body 21 0 0)) = none := by decide +kernel

example : reading (stage (.body 18 8 1)) = some (.wholeStarted ⟨2010,2,15,by decide⟩) ∧
  reading (stage (.body 18 8 2)) = none ∧
  reading (stage (.body 18 8 0)) = none ∧
  reading (stage (.body 31 0 0)) = none := by decide +kernel
""")
    return "\n".join(lines) + "\n"


def report(result):
    return f"""# Health Act 2009 appointments

The [supplement](timing.jsonl.gz) adds {result["counts"]["exact"]} exact starts and {result["counts"]["by"]} outer bounds to 383 original addresses left open in [the first review](../late-timing/REPORT.md). It excludes all 80 earlier dates. The combined 463 addresses include {result["remaining"]} with no whole date asserted. These are historical starts. They supply no current in-force percentage.

## Dates and exceptions

* [SI 2010/30](https://www.legislation.gov.uk/uksi/2010/30/made) starts ss.1–7, 11–13, 33 and 36, Schedule 1 and specified Schedule 3 material on 19 January. Its preamble records consultation under [s.40(9)–(12)](https://www.legislation.gov.uk/ukpga/2009/21/section/40/enacted). Sections 16–17 and unaffected parts of s.18 start on 15 February. Article 3(b) excludes certain references in four subsections. In s.18(8) the ledger accepts only paragraph (a). Sections 15 and Schedule 2 remain partial.
* Regulations under ss.8, 9(5) and 10 had an assent-day purpose. Article 4 completes the remainder on 1 April 2010. The first reporting period in s.9(2) began a year earlier. The effects feed records exclusions under SI 2010/279 on the commencement date. Application to particular providers is reserved.
* [WSI 2010/930](https://www.legislation.gov.uk/wsi/2010/930/made) records the consultation required by s.40(13) and starts Schedule 3 paragraphs 14–17 on 1 April 2010. Article 2(b) repeats the exception in SI 2010/30 article 2(e). It excludes amendments of the NHS (Wales) Act 2006, the very class entrusted to the Welsh Ministers under s.40(2)(a). The proof checks that literal mismatch. It leaves legal construction open. Only paragraph 18(1)(a) clearly concerns the separately appointed NHS Act 2006 amendments. The Welsh limb, shared material, s.19 and the Schedule as a whole remain open.
* [SI 2010/779](https://www.legislation.gov.uk/uksi/2010/779/made) starts a specified regulation-making purpose on 18 March, with the rest of s.25 by 24 May 2010. [SI 2010/1863](https://www.legislation.gov.uk/uksi/2010/1863/made) starts s.35 and Schedule 5 on 1 October 2010. [SI 2012/1902](https://www.legislation.gov.uk/uksi/2012/1902/made) starts ss.26–29 on 1 September 2012. Its separate article 2(e) reads “in so far at is relates” in the made XML. No correction is assumed. The partial references there and in [SI 2012/2647](https://www.legislation.gov.uk/uksi/2012/2647/made) give no whole start for s.38 or Schedule 6.
* [WSI 2023/1039](https://www.legislation.gov.uk/wsi/2023/1039/made) appoints s.31(2) alone on 26 September 2023. No start follows for s.31(1). Sections 14, 30 and 32 are also reserved.

## Different days by territory

[SI 2010/1068](https://www.legislation.gov.uk/uksi/2010/1068/made) was amended by [SI 2011/1255](https://www.legislation.gov.uk/uksi/2011/1255/made). The remaining s.22 stage was 1 October 2011 in England and [1 February 2012 in Wales](https://www.legislation.gov.uk/wsi/2011/2362/made). Section 23 was completed in [Northern Ireland on 1 March 2012](https://www.legislation.gov.uk/nisr/2012/68/made). Section 20 had a remaining stage on 6 April 2015 across the three named territories.

For s.21 the orders distinguish the new ss.7A–7C from the website provision in s.7D. The qualifying large-shop dates are 6 April 2012 in England, [31 October in Northern Ireland](https://www.legislation.gov.uk/nisr/2012/389/made) and [3 December in Wales](https://www.legislation.gov.uk/wsi/2012/1288/made). Other covered cases reach 6 April 2015. The ledger withholds the whole s.21, the rest of Schedule 4 and its introducing section. Seven Welsh changes records refer to article 3. The made XML places the matching words in article 2(3). The receipt preserves both references.

## Verification

The [receipt](coverage.json) checks 146 incoming commencement records, the original XML and later changes feeds for all twelve appointing instruments and the amending order. The selected {len(result["effects"]["matched"])} matched stages include qualified dates used only to bound or reserve a scope. [Lean](Checked.lean) checks {len(result["groups"])} subject groups, split dates and disjointness with the first review against [the model](../../../../UKLaw/Legislation/HealthAppointments2009.lean). Python supplies the textual readings and grouping. Later omissions, individual applicability, qualifying shop status and the effect of savings remain separate.

Offline replay

    python -m audit.health_appointments_2009 --output .audit-cache/health-appointments/replay --expect {OUTPUT}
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
