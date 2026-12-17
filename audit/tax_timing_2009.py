"""Separate original UK tax commencement, amendment and application clocks for 2009 cc.4 and 10."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import tax_appointments_2009 as tax
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .effects_2009 import OUTPUT as EFFECTS
from .equality_direct_2010 import clauses
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, OfficialSources
from .tax_appointments_2009 import node, text

OUTPUT = ROOT / "tax-timing"
MODULE = "UKLaw.Legislation.TaxTiming2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
DAY = str(AS_OF)
EDITS = ROOT / "editions/dated-sources.json"
CTA, TAX = "ukpga/2009/4", "ukpga/2009/10"
IA, EARLY_POWER = "ukpga/1978/30/section/4", "ukpga/1978/30/section/13"
Y15, CTA10 = "ukpga/2015/33", "ukpga/2010/4"
OWNERS = (CTA, TAX)
ORDERS = ("uksi/2009/3054", "uksi/2010/574", "uksi/2010/815", "uksi/2010/867")
EDIT, FUND, OM = "uksi/2009/2860", "uksi/2010/670", "uksi/2017/1204"
REM, EARLY, INSERT, PEN = "uksi/2011/2401", "uksi/2011/701", "uksi/2014/2395", "uksi/2011/2391"
THRESHOLD = "uksi/2026/1000"
INPUTS = (
    MODEL,
    ROSTER,
    EDITS,
    EFFECTS / "coverage.json",
    EFFECTS / "changes.jsonl.gz",
    tax.REVIEW,
    *map(
        Path,
        (
            "audit/tax_timing_2009.py",
            "audit/tax_appointments_2009.py",
            "audit/provision_assessment.py",
            "audit/equality_direct_2010.py",
            "audit/primary_cohort_sources.py",
            "audit/remote_gambling_2014.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
            "UKLaw/Core.lean",
        ),
    ),
)
DOCS = {
    (IA, "2009-03-26"): "5c13b231b11306a9c9da47cfa373ffbfd921b5c20893970bad68508ec2563a42",
    (IA, "2009-07-21"): "9eef81f61777fce5361c4d399a7c0b960353935d57ac1968c40fc981890095e2",
    (IA, "2015-11-18"): "65f20b6971a0d00b808b8474e9e10995da0879ecc8207ac15700aa2244036263",
    (Y15, "enacted"): "a4d80f80a550813b2bea314747870afbed0c66a40eada0ef1e871158592a156e",
    (CTA10, "enacted"): "a1a2faba7ab14fef7f1350c6d07c1ca992c29703356c484bc2977f24be84a7b7",
    (EARLY_POWER, "2010-03-03"): "c54f3807063900f018a1bdacb8422a615ba17d6b127a873f563e90a234fa9026",
    (ORDERS[0], "made"): "525991f1e6c38768565c4f77aafabb89b896e9a34601bb031dda48dfccac7c5f",
    (ORDERS[1], "made"): "602bc437d8a26f088bf30499a6fc8d93259a971d3683c3652339489b7836cefd",
    (ORDERS[2], "made"): "c3ecee425a8c1fa10606a3c9a430d2fa83212eaba9f2bced2c611da2031b8b9e",
    (ORDERS[3], "made"): "c52d15f5267b89ca6e83addec3670f595ff7959e64bfa8d233ebab9a2e0612b7",
    (EDIT, "made"): "6d09641b930fb3e080a0e3a1a09927f54a7bf441cc41f1a6c25c93f0a5d1d55c",
    (FUND, "made"): "eb86845380dd049506a9620392f0a91fc2e321106c927e67eca1aa10586069c4",
    (OM, "made"): "10cd5fa44de9a6d7dbc802bd01656e37aebb7d7588e4cef74812e5e8ef04d13f",
    (REM, "made"): "71eeb571eb9eb6812b8a5ecadc30fb2310c7f694e25fff5ca66bcf5ae4d0fd16",
    (EARLY, "made"): "c81d6a6ed10df068dcd573f1d3664373ad0dddea2d3ec60753a7849078340fb4",
    (INSERT, "made"): "a3285299c90cbedee775d37dedaca44e6502d032508091d5662663a95d92332e",
    (PEN, "made"): "5dcb1ca9b171368b3cdc3c0c93408410196923477ceb15519145c7cb3bb0bc48",
    (THRESHOLD, "made"): "49ef9a827dcf40e5acd4c20231279d64adbdcd96b87251c95ce531840cf7ebbb",
}
FEEDS = {
    Y15: (11, "7a6c10bf75530a95aa5a1b9526aed8a2bc2d25bea9c9cd93fce5fbd7cf87fbf5"),
    ORDERS[0]: (0, "c2f375404313f47c37dae6d96c4c9162057beaffcd5ba6ed0849e30c7efb4acf"),
    ORDERS[1]: (0, "5aeaa0a308e7e42b7a33f2d674bb25bb9d6dc82d553e0a08ef6901fa986b44dc"),
    ORDERS[2]: (0, "2c00da0d9589c628b60203c6b3641fe7f3da9bcbbfc45522228634eecb54398b"),
    ORDERS[3]: (0, "af80297682304a8eadae157e3922c43f102551b332abe1318f91e4d08da9e3f3"),
    EDIT: (0, "e8fdfead47dd292fcc6c3071be6d1f6f360b667ed39bd6112b41f96b85ff7682"),
    FUND: (0, "86537ece07d27094a243c3759ff180ffa8899db49f5768637bb71994107fc6db"),
    OM: (0, "22889ef37efef4fb9a8d57ff92754d4046180e69eba253366eebfc1e53211abf"),
    REM: (0, "834512df28d058ec244ff6077a9c58441e76a0ffd120300195d6d6ca89b83bdd"),
    EARLY: (13, "1edea7ea9a6163419b6d9d2f187b54562b674f2a18a89305e0e646f205c69986"),
    INSERT: (0, "64d75615e46a2072893956f62756d947d75d78ae43dab082ac0e9dc23218e772"),
    PEN: (0, "9cb8cebfc65ded7bb657e0e73b59754a0782a535ceb9ecf50e24b8881a97d20f"),
    THRESHOLD: (0, "d871cacfbc6ec4a225f609718eb8a7fcb92352d5507325bc037aef268b1c7ad8"),
}

MARCH, APRIL, JULY = "2009-03-26", "2009-04-01", "2009-07-21"
A10, A11 = "2010-04-01", "2011-04-01"
# Each explicit instrument date covers only the instructions it names. Grouping
# an address under that instrument never deems the entire address operative then.
AMEND = {
    "alcohol": ("2009-04-23", "section/11/7"),
    "tobacco": ("2009-04-22", "section/12/3"),
    "fuel": (APRIL, "section/15/10"),
    "fuelMay": ("2009-05-01", "section/15/9"),
    "septemberFuel": ("2009-09-01", "section/16/9"),
    "machines": ("2009-06-01", "section/22/12"),
    "corporate": ("2009-04-22", "section/42/12"),
    "savings": ("2009-04-29", "section/50/2"),
    "gamingVAT": ("2009-04-27", "section/113/6"),
    "gamingDuty": ("2009-04-27", "section/114/17"),
    "fundDecember": ("2009-12-01", "schedule/22/paragraph/13/1"),
    "arrangements": ("2009-04-22", "schedule/24/paragraph/12"),
    "remittance": ("2009-04-22", "schedule/27/paragraph/15/2"),
    "placeOfSupply": ("2010-01-01", "schedule/36/paragraph/14/2"),
    "landfill": ("2009-09-01", "schedule/60/paragraph/13/1"),
    "information": (A10, f"{ORDERS[0]}/article/2"),
    "records": (A10, f"{ORDERS[2]}/article/2"),
    "assessmentA": (A10, f"{ORDERS[3]}/article/2/1"),
    "assessmentB": (A11, f"{ORDERS[3]}/article/2/2"),
}
EXACT = {"ctaImmediate": MARCH, "ctaMain": APRIL, "listedAtAssent": JULY, "defaultDay": JULY, "publication": A10}
BOUNDS = {"fuelMixed": JULY, "jointUse": JULY, "splitAssessment": A11, "rates": "2011-10-31"}
RESERVES = {
    "neverStarted": "Prospective repeals explicitly never commenced and omitted in 2015.",
    "ctaMixed": "Includes a reserved part or purpose under section 1329(3).",
    "fundOrder": "No appointment under paragraph 13(2) established for these amendments.",
    "fundMixed": "Includes matter reserved by paragraph 13(2).",
    "interest": "Interest regime has multiple purpose-specific appointments.",
    "penalties": "Specific returns, taxes, duties and exceptions require separate review.",
}
RULES = {
    "ctaMain": CTA + "/section/1329/1",
    "ctaImmediate": CTA + "/section/1329/2",
    "ctaMixed": CTA + "/section/1329/3",
    "neverStarted": CTA + "/section/1329/3/a",
    "defaultDay": IA + "/b",
    "listedAtAssent": TAX + "/schedule/61/paragraph/29/1",
    "jointUse": TAX + "/schedule/61/paragraph/29",
    "fuelMixed": TAX + "/section/15/9",
    "publication": ORDERS[1] + "/article/2",
    "rates": REM + "/article/2",
    "splitAssessment": ORDERS[3] + "/article/2",
    "interest": TAX + "/section/104/3",
    "fundMixed": TAX + "/schedule/22/paragraph/13/2",
    "fundOrder": TAX + "/schedule/22/paragraph/13/2",
    **{r: p if p.startswith("uksi/") else TAX + "/" + p for r, (_, p) in AMEND.items()},
}
BODY = {
    11: (7, "alcohol"),
    12: (3, "tobacco"),
    16: (9, "septemberFuel"),
    22: (12, "machines"),
    42: (12, "corporate"),
    113: (6, "gamingVAT"),
    114: (17, "gamingDuty"),
}
STATUS = {"exact": "wholeStarted", "by": "fullyStartedBy", "open": "noWholeAuthorityLocated"}


def subject(owner, relative):
    tag, num, *tail = relative.split("/")
    n = int(num)
    if tag == "section":
        branches = {1325} if owner == CTA else {*BODY, 15, 96}
        sub = int(tail[0]) if n in branches and tail else 0
        limb = ord(tail[1]) - 96 if (n, sub) == (15, 2) and len(tail) > 1 else 0
        return ("body", n, sub, limb)
    require(tag == "schedule" and (not tail or tail[0] == "paragraph"), "Unexpected address")
    branches = {2} if owner == CTA else {22, 24, 27, 36, 51, 60, 61}
    p = int(tail[1]) if tail and n in branches else 0
    sub = int(tail[2]) if len(tail) > 2 and (n, p) in {(22, 11), (24, 2), (27, 11)} else 0
    limb = ord(tail[3]) - 96 if (n, p, sub) == (22, 11, 1) and len(tail) > 3 else 0
    return ("schedule", n, p, sub, limb)


def route(owner, selected):
    tag, n, j, *rest = selected
    if owner == CTA:
        if tag == "body":
            if n == 1325:
                return "ctaImmediate" if j in (2, 3) else "ctaMixed"
            if n == 1326:
                return "ctaMixed"
            return "ctaImmediate" if n in (1310, 1323, 1324, 1328, 1329, 1330) else "ctaMain"
        if n == 2 and j in (71, 99):
            return "neverStarted"
        return "ctaMixed" if n == 3 or (n == 2 and not j) else "ctaMain"
    require(owner == TAX, "Outside 2009 UK tax pair")
    if tag == "body":
        if n in BODY:
            end, name = BODY[n]
            return name if j < end else "defaultDay"
        if n == 15:
            if j >= 9:
                return "defaultDay"
            if j in (0, 1) or (j == 2 and not rest[0]):
                return "fuelMixed"
            return "fuelMay" if j == 2 and rest[0] in (2, 3) else "fuel"
        if n == 96 and j < 2:
            return "information"
        return {94: "publication", 101: "interest", 102: "interest", 103: "rates"}.get(n, "defaultDay")
    sub, limb = rest
    if n == 22:
        if not j or (j == 11 and not sub):
            return "fundMixed"
        if j == 11 and sub in (2, 4, 5):
            return "fundOrder"
        if j == 11 and sub == 1 and limb in (0, 1):
            return "fundDecember"
    if n == 24 and (not j or (j == 2 and sub in (0, 3)) or 4 <= j <= 10):
        return "arrangements"
    if n == 27 and (j in (0, 6, 7, 8, 9, 12, 13) or (j == 11 and sub != 2)):
        return "remittance"
    if n == 36 and j in (0, 7):
        return "placeOfSupply"
    if n == 51:
        if not j:
            return "splitAssessment"
        return "assessmentB" if 5 <= j <= 26 else "assessmentA"
    if n == 60 and j in (0, 10):
        return "landfill"
    if n == 61:
        if j < 2:
            return "jointUse"
        if j in (2, 3, 4, 24, 25, 27, 28):
            return "listedAtAssent"
    return {
        26: "savings",
        48: "information",
        50: "records",
        53: "interest",
        54: "interest",
        55: "penalties",
        56: "penalties",
    }.get(n, "defaultDay")


def clock(r):
    if r in EXACT:
        return "exact", EXACT[r], None
    if r in BOUNDS:
        return "by", BOUNDS[r], None
    if r in AMEND:
        d = AMEND[r][0]
        return "by", max(d, JULY), d
    require(r in RESERVES, "Unexpected open route")
    return "open", None, None


def qualifications(owner, selected, route_name):
    """Further controls for selected applications only. Do not assign their dates as starts."""
    if route_name == "ctaMain":
        return [CTA + "/section/1329/1", CTA + "/schedule/2"]
    if owner == CTA:
        return []
    tag, n, j, *_ = selected
    if tag == "body":
        return {
            10: [TAX + "/section/10/1", TAX + "/section/10/3"],
            83: [TAX + "/section/83"],
            94: [TAX + "/section/94", THRESHOLD + "/article/2"],
            96: [ORDERS[0]],
            114: [TAX + "/section/114/18"],
        }.get(n, [])
    if n == 22 and (not j or j >= 7):
        return [TAX + "/schedule/22/paragraph/" + str(p) for p in (12, 13, 14, 15)] + [FUND + "/article/2"]
    if n == 36:
        return [TAX + "/schedule/36/paragraph/" + str(p) for p in (14, 16, 18, 19)]
    return {
        24: [TAX + "/schedule/24/paragraph/11", TAX + "/schedule/24/paragraph/13"],
        27: [TAX + "/schedule/27/paragraph/15/1"],
        37: [TAX + "/section/83"],
        48: [ORDERS[0]],
        51: [ORDERS[3]],
        60: [TAX + "/schedule/60/paragraph/13"],
        61: [TAX + "/schedule/61/paragraph/29"],
    }.get(n, [])


def row_for(owner, path, ids):
    selected = subject(owner, path.removeprefix(owner + "/"))
    r = route(owner, selected)
    kind, day, amendment = clock(r)
    basis = RULES[r] if r != "penalties" else TAX + f"/section/{selected[1] + 51}/2"
    extra = {
        "fuelMixed": [TAX + "/section/15/10"],
        "rates": [EARLY + "/article/3", EARLY + "/article/4"],
        "neverStarted": [Y15 + "/schedule/7/paragraph/101/2", Y15 + "/schedule/7/paragraph/105"],
    }
    supporting = list(extra.get(r, []))
    if kind == "by" and r != "rates":
        supporting.append(IA + "/b")
    instruction = None
    if amendment:
        instruction = {
            "day": amendment,
            "time": "18:00" if r == "tobacco" else None,
            "scope": "named instructions only within containing group",
        }
    return {
        "act": owner,
        "path": path,
        "source_ids": ids,
        "subject": selected,
        "route": r,
        "kind": kind,
        "day": day,
        "basis": basis,
        "also": supporting,
        "start": [STATUS[kind], day] if day else [STATUS[kind]],
        "amendment_clock": instruction,
        "reservation": RESERVES.get(r),
        "selected_controls": qualifications(owner, selected, r),
    }


def dependencies(sources):
    docs, controls = {}, {}
    for (item, version), expected in DOCS.items():
        doc = sources.document(item, version)
        require(doc.digest == expected, f"Source changed {item} {version}")
        if item == IA:
            text(doc, "section/4/a", "at the beginning of that day")
            text(
                doc,
                "section/4/b",
                "where no provision is made for its coming into force",
                "beginning of the day on which the Act receives the Royal Assent",
            )
        else:
            docs[item] = doc
    text(
        docs[EARLY_POWER],
        "section/13",
        "unless the contrary intention appears",
        "necessary or expedient",
        "bringing the Act or any provision of the Act into force",
    )
    for item, (count, pin) in FEEDS.items():
        feed = feed_for(sources, item)
        events = changes(sources, feed, item)
        require(
            feed["complete"]
            and len(events) == count
            and sha256(json.dumps(feed, sort_keys=True).encode()).hexdigest() == pin,
            "Recheck intervening changes " + item,
        )
        if item == Y15:
            require(all(r["affected_label"].startswith("s. ") for r in events), "Later change to Sch 7")
        elif item == EARLY:
            mods = [r for r in events if r["type"] != "coming into force"]
            require(
                {(r["affected_label"], r["affecting_act"], r["affecting_label"]) for r in mods}
                == {("art. 3", REM, "art. 2(2)"), ("art. 4", REM, "art. 2(2)")}
                and len(mods) == 2,
                "Check 2011/701",
            )
        else:
            require(not events, "Check later order effects")
        controls[item] = {"feed": feed, "records": count}
    for item, power in zip(
        ORDERS + (EDIT, FUND, EARLY, REM, PEN, INSERT, THRESHOLD),
        (
            "96(3) to (6)",
            "94(13)",
            "98(2)",
            "99(2) and 99(3)",
            "1323 and 1324",
            "12(2)(b)",
            "104(3) to (7)",
            "104(3) to 104(5)",
            "106(2) to 106(5)",
            "106(2) to (6)",
            "94(12)",
        ),
        strict=True,
    ):
        words, parents = enabling_sources(docs[item])
        owner = CTA if item == EDIT else TAX
        require(
            power in words
            and ("Corporation Tax Act 2009" if item == EDIT else "Finance Act 2009") in words
            and (owner in parents or (item == PEN and not parents)),
            "Wrong enabling provision " + item,
        )
        controls[item]["preamble"] = words
    return docs, controls


def corporation_evidence(doc, docs, events):
    text(
        doc,
        "section/1329/1",
        "comes into force on 1 April 2009",
        "accounting periods ending on or after",
        "tax year 2009-10 and subsequent tax years",
    )
    text(
        doc,
        "section/1329/2",
        "day on which this Act is passed",
        "section 1310, b section 1323, c section 1324, d section 1325(2) and (3), e section 1328, f this section, and g section 1330",
    )
    text(
        doc,
        "section/1329/3",
        "appointed by the Treasury by order",
        "paragraphs 71 and 99 of Schedule 2",
        "section 1325(1) so far as relating",
        "Part 2 of Schedule 3",
        "section 1326 so far as relating",
    )
    text(doc, "section/1329/4", "transitional or saving provision")
    text(doc, "schedule/2/paragraph/8/1", "does not affect the operation")
    text(doc, "schedule/2/paragraph/42/1", "Until the Treasury by order appoints a day")
    correction = docs[EDIT]
    text(correction, "article/1", "18th November 2009", "other than article 6(7)(a) and (8)", "1st April 2009")
    text(correction, "article/6/7/a", "paragraph 71(1)(f)", "151F", "151E")
    text(correction, "article/6/8", "Part 2 of Schedule 3", "151F", "151E")
    removal = docs[Y15]
    day = "2015-11-18"
    require(
        read_assent(removal)["day"] == day
        and node(removal, "schedule/7/paragraph/101") in node(removal, "schedule/7/part/5").iter(),
        "Recheck removal scope",
    )
    text(
        removal,
        "schedule/7/paragraph/101",
        "omit paragraphs 71 and 99",
        "have never been brought into force",
        "omit subsections (3) and (4)",
        "omit Part 2 (prospective repeals)",
    )
    text(
        removal,
        "schedule/7/paragraph/105",
        "Part 5 of this Schedule comes into force on the day on which this Act is passed",
    )
    removed = [
        r for r in events if r["affecting_act"] == Y15 and r["affecting_label"].startswith("Sch. 7 para. 101(")
    ]
    require(
        len(removed) == 5
        and {r["affected_label"] for r in removed}
        == {"Sch. 2 para. 71", "Sch. 2 para. 99", "s. 1325(2)", "s. 1329(3)(4)", "Sch. 3 Pt. 2"}
        and all([t["day"] for t in r["stages"]] == [day] for r in removed)
        and not any(r["type"] == "coming into force" for r in events),
        "Check CTA removal and commencement",
    )
    return {
        "edit": EDIT,
        "excluded_from_deeming": ["article/6/7/a", "article/6/8"],
        "omitted": day,
        "authority": Y15 + "/schedule/7/paragraph/101",
        "start": Y15 + "/schedule/7/paragraph/105",
        "effect_ids": {r["affected_label"]: r["id"] for r in removed},
        "never_started": ["schedule/2/paragraph/71", "schedule/2/paragraph/99"],
    }


def finance_evidence(doc, revised, docs):
    for iso, p in AMEND.values():
        if p.startswith("uksi/"):
            continue
        year, month, day = map(int, iso.split("-"))
        name = {1: "January", 4: "April", 5: "May", 6: "June", 9: "September", 12: "December"}[month]
        text(doc, p, "into force", f"{day} {name} {year}")
    for path, needles in {
        "section/10/1": ("on or after 22 April 2009 but before 1 January 2010",),
        "section/12/3": ("at 6 pm",),
        "section/15/9": ("subsection (2)(b) and (c)",),
        "section/15/10": ("other amendments",),
        "section/50/2": ("that Schedule",),
        "section/83/2": ("insolvency in question occurs on or after 1 September 2008",),
        "section/83/3": ("repeal of sections 80 to 85", "repeal of that Part"),
        "section/94/13": ("This section comes into force",),
        "section/96/3": ("amendments made by this section and Schedule 48",),
        "section/98": ("Schedule 50", "amendments made by that Schedule come into force"),
        "section/99": (
            "Schedule 51",
            "amendments made by that Schedule come into force",
            "transitional provision and savings",
        ),
        "section/104": ("Sections 101 to 103 come into force", "only for specified purposes"),
        "section/106": ("Schedule 55", "That Schedule comes into force", "only for specified purposes"),
        "section/107": ("Schedule 56", "That Schedule comes into force", "only for specified purposes"),
        "section/114/18": ("do not give rise to a duty", "before 25 May 2009"),
        "schedule/22/paragraph/12": (
            "subject to paragraphs 13 and 15",
            "capital gains tax, 1 December 2009",
            "corporation tax, such day as the Treasury may by order appoint",
        ),
        "schedule/22/paragraph/13": (
            "sub-paragraph (1)(a) of paragraph 11",
            "(2), (4) and (5)",
            "in accordance with an order made by the Treasury",
        ),
        "schedule/22/paragraph/14": (
            "different cases or different purposes",
            "transitional provision and savings",
        ),
        "schedule/22/paragraph/15/2": (
            "always having had effect",
            "first day of that tax year or accounting period",
        ),
        "schedule/24/paragraph/12": ("paragraphs 2(3) and 4 to 10",),
        "schedule/27/paragraph/15": ("2 to 5, 10, 11(2) and 14", "2008-09", "other amendments"),
        "schedule/36/paragraph/14": (
            "powers",
            "on or after the day on which this Act is passed",
            "paragraph 7",
            "made before that date",
            "supplies made on or after 1 January 2010",
        ),
        "schedule/36/paragraph/16": ("supplies made on or after 1 January 2011",),
        "schedule/36/paragraph/18": ("supplies made on or after 1 January 2013",),
        "schedule/60/paragraph/13": ("repeal made by paragraph 10", "restoration of landfill sites"),
        "schedule/61/paragraph/29": (
            "Part 2",
            "Part 1 so far as relating",
            "24, 25, 27 and 28",
            "effective date of the first transaction",
            "Part 3",
            "paragraph 26",
        ),
    }.items():
        text(doc, path, *needles)
    for version, money in [(doc, "£25,000"), (revised, "£50,000")]:
        text(version, "section/94/1/b", "exceeds " + money)
        text(version, "section/94/6", "reasonable opportunity to make representations")
        text(version, "section/94/7", "latest day")
        text(version, "section/94/8", "first time", "one year beginning with that day")
        text(
            version,
            "section/94/9",
            "continue to be published",
            "one year beginning with the day on which it is first published",
        )
        text(version, "section/94/10", "to the full extent permitted")
        text(version, "section/94/11", "any appeal", "contract")
        text(version, "section/94/12", "vary the amount")
    text(docs[THRESHOLD], "article/1/2", "2nd October 2026")
    text(docs[THRESHOLD], "article/2", "94(1)(b)", "£25,000", "£50,000")
    text(docs[ORDERS[0]], "article/2", "amendments made by section 96 of and Schedule 48", "1st April 2010")
    text(
        docs[ORDERS[0]],
        "article/4",
        "section 219 or 219A",
        "before 1st April 2010",
        "section 219B",
        "section 245A",
    )
    text(docs[ORDERS[1]], "article/2", "1st April 2010", "coming into force of section 94")
    text(docs[ORDERS[2]], "article/2", "1st April 2010", "amendments made by Schedule 50")
    text(docs[ORDERS[3]], "article/2/1", "paragraphs 1 to 4 and 27 to 43", "1st April 2010")
    text(docs[ORDERS[3]], "article/2/2", "paragraphs 5 to 26", "1st April 2011")
    text(
        docs[ORDERS[3]],
        "article/3",
        "paragraph 2 is disregarded",
        "paragraph 8 of Schedule 7 to FA 1994",
        "amounts paid to the Commissioners on or before 31st March 2007",
    )
    text(docs[FUND], "article/2", "paragraph 12(2)(b)", "1st April 2010")
    text(docs[CTA10], "schedule/1/paragraph/716", "For paragraph 11(2) substitute", "paragraph 14(2)")
    text(docs[OM], "regulation/13", "omit paragraphs 8 and 11(5)")
    text(docs[OM], "regulation/1", "1st January 2018", "disposals on or after")
    text(docs[REM], "article/2/1", "section 103", "generally is 6 October 2011")
    text(docs[REM], "article/2/2", "articles 3 and 4", "only affected", "making of regulations")
    text(docs[EARLY], "article/3", "31st October 2011", "101 and 103", "102 and 103", "self-assessment amount")
    text(
        docs[EARLY],
        "article/4",
        "outstanding immediately prior to 31st October 2011",
        "on and after 31st October 2011",
    )
    text(docs[PEN], "article/2/b", "Schedule 55", "item 6", "7 to 13")
    text(docs[PEN], "article/3/1", "only have effect", "item 6", "after 19th October 2011")
    text(docs[INSERT], "article/2/1/a", "6C(5), (7), (8), (9) and (11)", "11th September 2014")

    text(
        doc,
        "schedule/36/paragraph/19",
        "would not have fallen",
        "member State before the commencement date",
        "not to be treated as made in the United Kingdom",
    )
    text(doc, "schedule/24/paragraph/11", "2(2) and 3", "party to the arrangement on or after 22 April 2009")
    text(doc, "section/50/1", "Schedule 26")
    text(doc, "section/83/1", "Schedule 37")
    for schedule, ranges in {
        22: [(1, 6), (7, 18)],
        36: [(1, 14), (15, 16), (17, 18), (19, 19)],
        61: [(1, 1), (2, 4), (5, 23), (24, 29)],
    }.items():
        for j, (a, b) in enumerate(ranges, 1):
            part = node(doc, f"schedule/{schedule}/part/{j}")
            ids = [
                int(m[1])
                for el in part.iter()
                if (m := re.fullmatch(rf"schedule-{schedule}-paragraph-(\d+)", el.get("id", "")))
            ]
            require(ids == list(range(a, b + 1)), "Recheck the scope of the Part")


def appointments(sources, events, index):
    earlier = tax.verify(sources)
    require(
        earlier == read(tax.REVIEW)
        and earlier["totals"]
        == {
            "purposeOnly": 118,
            "associatedSchedule": 4,
            "all": 122,
            "unique_targets": 50,
            "retroactive": 6,
            "whole": 0,
        },
        "Replay earlier tax appointments",
    )
    coming = [r for r in events if r["type"] == "coming into force"]
    earlier_ids = [r["effect_id"] for group in earlier["routes"].values() for r in group["records"]]
    require(
        len(coming) == 517
        and len(set(earlier_ids)) == 122
        and set(earlier_ids) == {r["id"] for r in coming if r["affecting_act"].startswith("ukpga/")}
        and sum(r["affecting_act"].startswith("uksi/") for r in coming) == 395,
        "Check complete set of appointments",
    )
    stages = [(r, t) for r in coming for t in r["stages"]]
    counts = Counter((t["qualification"], t["result"]) for r, t in stages)
    require(
        counts
        == {
            ("qualified", "datedQualifiedStage"): 545,
            ("remainder", "datedQualifiedStage"): 7,
            ("qualified", "futureDatedStage"): 4,
            ("whole", "recordedWholeByDay"): 2,
            ("remainder", "recordedRemainderByDay"): 1,
        },
        "Revisit appointment stages",
    )
    high = [
        (r["affected_label"], r["affecting_act"], t["day"])
        for r, t in stages
        if t["result"] in {"recordedWholeByDay", "recordedRemainderByDay"}
    ]
    require(
        set(high)
        == {
            ("s. 103", REM, "2011-10-06"),
            ("s. 94", ORDERS[1], A10),
            ("Sch. 55 para. 6C(5)(7)-(9)(11)", INSERT, "2014-09-11"),
        }
        and TAX + "/schedule/55/paragraph/6C" not in index,
        "Reassess original subjects",
    )
    require(
        Counter((r["affecting_act"], t["day"]) for r, t in stages if r["affecting_act"] in ORDERS)
        == {
            (ORDERS[0], A10): 15,
            (ORDERS[1], A10): 1,
            (ORDERS[2], A10): 15,
            (ORDERS[3], A10): 17,
            (ORDERS[3], A11): 19,
        },
        "Revisit amendment orders",
    )
    require(not any(r["affected_label"].startswith("Sch. 22") for r in coming), "Check new offshore fund order")
    selected = [
        r
        for r in events
        if r["affecting_act"] in (FUND, OM, THRESHOLD)
        or (r["affecting_act"] == CTA10 and "716" in r["affecting_label"])
    ]
    require(
        len(selected) == 10
        and {(r["affecting_act"], r["affected_label"], t["day"]) for r in selected for t in r["stages"]}
        == {(FUND, "Sch. 22 para. " + p, A10) for p in ("8", "9", "10", "11(1)(b)(3)", "12(2)(b)")}
        | {(OM, "Sch. 22 para. " + p, "2018-01-01") for p in ("8", "11(5)")}
        | {(CTA10, "Sch. 22 para. " + p, A10) for p in ("11(2)", "14(2)")}
        | {(THRESHOLD, "s. 94(1)(b)", "2026-10-02")},
        "Review changes to selected applications",
    )
    return {
        "earlier_primary": earlier["totals"],
        "records": len(coming),
        "stages": len(stages),
        "stage_counts": {k + "/" + v: c for (k, v), c in counts.items()},
        "order_records": dict(sorted(Counter(r["affecting_act"] for r in coming).items())),
        "whole_or_remainder": sorted(high),
        "application_controls": [r["id"] for r in selected],
    }


def signals(doc, owner, index):
    parts = clauses(doc, owner)
    out = {}
    for label, pat in [
        ("commencement", r"\b(?:com(?:e|es|ing) into force|in operation)\b"),
        ("application", r"\b(?:ha(?:ve|s|d)|takes?) effect\b"),
    ]:
        found = sorted(u for u, w in parts.items() if re.search(pat, w, re.IGNORECASE))
        require(all(owner + "/" + u in index for u in found), "Unexpected signal")
        out[label] = found
    require([len(v) for v in out.values()] == ([14, 147] if owner == CTA else [31, 218]), "Recheck timing screen")
    return out


def partition(owner, index, emit):
    groups, stats, routes = Counter(), Counter(), Counter()
    for path, entries in sorted(index.items()):
        ids = [e["uri"] for e in entries]
        require(len(ids) == 1 and ids[0] and path.startswith(owner + "/"), "Ambiguous tax provision")
        row = row_for(owner, path, ids)
        if emit:
            emit(row)
        amend = row["amendment_clock"]
        groups[row["subject"], row["route"], tuple(row["start"]), amend["day"] if amend else None] += 1
        stats[row["kind"]] += 1
        routes[row["route"]] += 1
    return {
        "addresses": stats.total(),
        "counts": dict(stats),
        "routes": dict(routes),
        "groups": [
            {"subject": list(sub), "route": r, "start": list(start), "amendment_day": d, "count": n}
            for (sub, r, start, d), n in sorted(groups.items())
        ],
    }


def verify(sources, emit=None):
    roster, dated, controls = read(ROSTER)["acts"], read(EDITS)["by_act"], read(EFFECTS / "coverage.json")
    docs, feeds = dependencies(sources)
    require(
        digest(EFFECTS / "changes.jsonl.gz") == controls["outputs"]["changes.jsonl.gz"], "Changes ledger changed"
    )
    with gzip.open(EFFECTS / "changes.jsonl.gz") as stream:
        events = [q["record"] for q in map(json.loads, stream) if q["record"]["affected_act"] in OWNERS]
    result = {"as_of": DAY, "in_force_denominator": None, "acts": {}, "controls": feeds}
    totals = Counter()
    for owner, day, maximum, schedules, count in [(CTA, MARCH, 1330, 4, 2971), (TAX, JULY, 127, 61, 1102)]:
        data = roster[owner]
        original, revised = (sources.document(owner, v) for v in ("enacted", DAY))
        require(
            original.digest == data["original"]["sha256"]
            and revised.digest == dated[owner]["sha256"]
            and read_assent(original) == {"day": day, "printed_dates": (day,)}
            and day == data["day"],
            "Review original and revised versions",
        )
        feed = controls["feeds"][owner]
        affected = [r for r in events if r["affected_act"] == owner]
        require(
            feed["complete"] and len(affected) == count and changes(sources, feed, owner) == affected,
            "Changes coverage mismatch",
        )
        index = publication(original, owner, False)
        require(
            len(index) == data["address_count"]
            and sha256("".join(p + "\n" for p in sorted(index)).encode()).hexdigest() == data["address_sha256"],
            "Unexpected addresses",
        )
        for tag, size in [("section", maximum), ("schedule", schedules)]:
            require(
                {p for p in index if p.startswith(owner + "/" + tag + "/") and p.count("/") == 4}
                == {f"{owner}/{tag}/{i}" for i in range(1, size + 1)},
                "Check chapter inventory",
            )
        if owner == CTA:
            result["prospective"] = corporation_evidence(original, docs, affected)
        else:
            finance_evidence(original, revised, docs)
            result["appointments"] = appointments(sources, affected, index)
        a = partition(owner, index, emit)
        totals.update(a["counts"])
        result["acts"][owner] = {
            **a,
            "day": day,
            "title": data["title"],
            "original": data["original"],
            "dated": dated[owner]["url"],
            "signals": signals(original, owner, index),
            "effects": count,
            "address_sha256": data["address_sha256"],
        }
    return {
        **result,
        "counts": dict(totals),
        "addresses": totals.total(),
        "inputs": {str(p): digest(p) for p in INPUTS},
        "sources": dict(sorted(sources.used.items())),
    }


def proof(result):
    lines = [
        "import " + MODULE,
        "",
        "open Std.Time UKLaw.Legislation.TaxTiming2009",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        "",
        "private def kindCode : StartReading → Nat",
        "  | .wholeStarted _ => 1",
        "  | .fullyStartedBy _ => 2",
        "  | .noWholeAuthorityLocated => 3",
        "  | _ => 0",
        "",
        "private def checkGroup (cta : Bool) (kind : Nat)",
        "    (entries : List (Subject × Route × StartReading × Option PlainDate × Nat))",
        "    (total : Nat) : Bool :=",
        "  entries.all (fun (s, r, a, d, n) => n > 0 && kindCode a == kind &&",
        "    decide ((if cta then corporation s else finance s) = r) &&",
        "    decide (reading r = a) && decide (amendmentDay r = d)) &&",
        "    decide ((entries.map (fun x => x.2.2.2.2)).sum = total)",
        "",
    ]
    for owner in OWNERS:
        row = result["acts"][owner]
        flag = "true" if owner == CTA else "false"
        terms = []
        batches = []
        for code, (kind, label) in enumerate(STATUS.items(), 1):
            filtered = [g for g in row["groups"] if g["start"][0] == label]
            subtotals = []
            for i in range(0, len(filtered), 80):
                group = filtered[i : i + 80]
                batches.append((code, group))
                subtotals.append(str(sum(g["count"] for g in group)))
            subtotal = " + ".join(subtotals) or "0"
            lines.append(f"example : {subtotal} = {row['counts'].get(kind, 0)} := by decide +kernel")
        for code, groups in batches:
            entries = []
            for g in groups:
                tag, *nums = g["subject"]
                r = "." + g["route"]
                start = "." + g["start"][0]
                if len(g["start"]) == 2:
                    start += " " + day_term(g["start"][1])
                amend = "some " + day_term(g["amendment_day"]) if g["amendment_day"] else "none"
                entries.append(f"  (.{tag} {' '.join(map(str, nums))}, {r}, {start}, {amend}, {g['count']})")
            n = sum(g["count"] for g in groups)
            terms.append(str(n))
            lines.extend(
                [
                    f"example : checkGroup {flag} {code} [",
                    ",\n".join(entries),
                    f"] {n} = true := by decide +kernel",
                    "",
                ]
            )
        lines.append(f"example : {' + '.join(terms)} = {row['addresses']} := by decide +kernel")
    for kind in STATUS:
        terms = " + ".join(str(result["acts"][k]["counts"].get(kind, 0)) for k in OWNERS)
        lines.append(f"example : {terms} = {result['counts'][kind]} := by decide +kernel")
    totals = " + ".join(str(result["acts"][k]["addresses"]) for k in OWNERS)
    lines.append(f"example : {totals} = {sum(result['counts'].values())} := by decide +kernel")
    lines.append("""
example : generalPeriod .ctaMain (.accounting ⟨2009,3,31,by decide⟩) = .ruledOut ∧
  generalPeriod .ctaMain (.accounting mainDay) = .established ∧
  generalPeriod .ctaMain (.income 2008) = .ruledOut ∧
  generalPeriod .ctaMain (.capitalGains 2009) = .established ∧
  generalPeriod .ctaImmediate (.income 2010) = .unverified := by decide +kernel

example : tobaccoFrom ⟨⟨2009,4,22,by decide⟩, ⟨64799,by decide⟩⟩ = false ∧
  tobaccoFrom ⟨⟨2009,4,22,by decide⟩, ⟨64800,by decide⟩⟩ = true ∧
  sdltWindow ⟨2009,4,21,by decide⟩ = false ∧ sdltWindow ⟨2009,4,22,by decide⟩ = true ∧
  sdltWindow ⟨2009,12,31,by decide⟩ = true ∧ sdltWindow ⟨2010,1,1,by decide⟩ = false ∧
  gamingNoticePermittedByDate ⟨2009,5,24,by decide⟩ = false ∧
  gamingNoticePermittedByDate ⟨2009,5,25,by decide⟩ = true := by decide +kernel

example : vatSupply 1 ⟨2010,1,1,by decide⟩ = .established ∧
  vatSupply 2 ⟨2010,12,31,by decide⟩ = .ruledOut ∧
  vatSupply 2 ⟨2011,1,1,by decide⟩ = .established ∧
  vatSupply 3 ⟨2012,12,31,by decide⟩ = .ruledOut ∧
  newlyUK 3 ⟨2013,1,1,by decide⟩ .established .ruledOut = .established ∧
  newlyUK 3 ⟨2013,1,1,by decide⟩ .established .established = .ruledOut ∧
  newlyUK 3 ⟨2013,1,1,by decide⟩ .established .unverified = .unverified := by decide +kernel

example : offshoreStart false false .absent = some december ∧
  offshoreStart true false .absent = some april2010 ∧
  offshoreStart false false (.qualifying ⟨2009,4,6,by decide⟩) = some ⟨2009,4,6,by decide⟩ ∧
  offshoreStart true false .unknown = none ∧ offshoreStart false true .absent = none ∧
  firstTransactionInScope ⟨2009,7,20,by decide⟩ = false ∧
  firstTransactionInScope faDay = true := by decide +kernel

example : constructionReturn 6 ⟨2011,10,19,by decide⟩ = false ∧
  constructionReturn 6 ⟨2011,10,20,by decide⟩ = true ∧
  constructionReturn 7 ⟨2011,10,20,by decide⟩ = false := by decide +kernel

example : earlierNotice .s219 ⟨2010,3,31,by decide⟩ = true ∧
  earlierNotice .s219A ⟨2010,3,31,by decide⟩ = true ∧
  earlierNotice .s219 april2010 = false ∧
  earlierNotice .other ⟨2010,3,31,by decide⟩ = false ∧
  disregardParagraphTwo ⟨2007,3,31,by decide⟩ .established = .established ∧
  disregardParagraphTwo ⟨2007,4,1,by decide⟩ .established = .ruledOut ∧
  disregardParagraphTwo ⟨2007,3,31,by decide⟩ .unverified = .unverified := by decide +kernel

private def prior : PlainDate := ⟨2026,10,1,by decide⟩
example : threshold prior = some 2500000 ∧ threshold newThresholdDay = some 5000000 ∧
  publicationConditions prior prior prior 2500000 .established = .ruledOut ∧
  publicationConditions prior prior prior 2500001 .established = .established ∧
  publicationConditions prior prior review 5000001 .established = .unverified ∧
  publicationConditions newThresholdDay review review 5000000 .established = .ruledOut ∧
  publicationConditions newThresholdDay review review 5000001 .established = .established ∧
  publicationConditions newThresholdDay review review 5000001 .ruledOut = .ruledOut := by decide +kernel

example : publicationWindow april2010 april2010 ⟨2011,3,31,by decide⟩ = .established ∧
  publicationWindow april2010 april2010 april2011 = .ruledOut ∧
  publicationWindow april2010 april2011 april2011 = .ruledOut ∧
  publicationWindow april2010 ⟨2011,3,31,by decide⟩ april2011 = .established ∧
  yearWindow ⟨2024,2,29,by decide⟩ prior = .unverified := by decide +kernel
""")
    return "\n".join(lines)


def report(result):
    c = result["acts"][CTA]
    f = result["acts"][TAX]
    return f"""# Original timing of two UK tax Acts

The audit accounts for {result["addresses"]:,} English-language addresses, including their parent provisions. The 11 December 2026 snapshot serves as a boundary on review. These are historical start readings. They provide no in-force percentage.

| Enacted Act | Exact day | Started by | No whole date asserted | Total |
| --- | ---: | ---: | ---: | ---: |
| [Corporation Tax Act 2009](https://www.legislation.gov.uk/ukpga/2009/4/enacted) | {c["counts"]["exact"]:,} | 0 | {c["counts"]["open"]} | {c["addresses"]:,} |
| [Finance Act 2009](https://www.legislation.gov.uk/ukpga/2009/10/enacted) | {f["counts"]["exact"]:,} | {f["counts"]["by"]} | {f["counts"]["open"]} | {f["addresses"]:,} |
| Both | {result["counts"]["exact"]:,} | {result["counts"]["by"]} | {result["counts"]["open"]} | {result["addresses"]:,} |

## Reading the ledger

Each line of [timing.jsonl.gz](timing.jsonl.gz) identifies one original address and its source URI. The basis gives a controlling provision. Where bringing an **amendment** into force differs from starting the source provision, the bound is the later of Royal Assent and the last established amendment day within the group. The amendment clock applies only to the named instructions. It cannot backdate the parent provision or resolve every revocation. Selected controls are further references for the group. An open reading withholds a whole date, including cases with known commencement for some purposes.

[Interpretation Act 1978 s.4](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2009-07-21) supplies the beginning of a specified day and, absent a commencement provision, the beginning of the assent day. The default assumes the reviewed express clauses exhaust the exceptions for these original addresses. A retrospective application condition can reach earlier transactions. [Section 13](https://www.legislation.gov.uk/ukpga/1978/30/section/13/2010-03-03) allows certain anticipatory exercises of powers. Issuing an appointment order before its appointed day does not advance the general start. The signal lists index 14 and 31 commencement phrases and 147 and 218 application phrases respectively. These lexical checks support the source review without determining the legal classification.

## Corporation Tax Act

[Section 1329](https://www.legislation.gov.uk/ukpga/2009/4/section/1329/enacted) starts {c["routes"]["ctaImmediate"]} addresses on 26 March 2009 and {c["routes"]["ctaMain"]:,} on 1 April. Its general application test concerns an accounting period **ending** on or after 1 April or an income or gains tax year starting with 2009–10. Schedule 2 saves earlier rules and sets exceptions, including paragraphs 8 and 42.

[SI 2009/2860](https://www.legislation.gov.uk/uksi/2009/2860/made) corrected prospective references. Article 1 excludes articles 6(7)(a) and (8) from its deeming rule. [Finance (No. 2) Act 2015 Schedule 7](https://www.legislation.gov.uk/ukpga/2015/33/schedule/7/enacted), paragraphs 101 and 105, expressly records that Schedule 2 paragraphs 71 and 99 never started. It removed both on 18 November 2015, together with Schedule 3 Part 2 and related provisions. Those two paragraphs cover {c["routes"]["neverStarted"]} addresses. Five mixed addresses remain unsplit at sections 1325, 1325(1), 1326 and Schedules 2 and 3. No start follows from the removal itself.

## Finance Act

* Assent was 21 July 2009. The ledger separates amendments under sections 11, 12, 15, 16, 22, 42, 50, 113 and 114 and Schedules 22, 24, 27, 36 and 60. [Section 12(3)](https://www.legislation.gov.uk/ukpga/2009/10/section/12/enacted) fixes **6 pm** on 22 April. Section 15(2)(b) and (c) use 1 May while the other amendments use 1 April. Section 114(18) separately protects the period before 25 May against the specified notice duty.
* Section 10(1) uses an effective transaction window from 22 April 2009 to 31 December inclusive. Section 83(2) reaches insolvencies from September 2008. The conditional cessation in subsection (3) remains a separate question. Schedule 61 paragraph 29 distinguishes express assent starts from an effective-date test for the first transaction.
* [Schedule 22](https://www.legislation.gov.uk/ukpga/2009/10/schedule/22/enacted) paragraphs 12–15 separate application to offshore rights, elections and commencement. [SI 2010/670](https://www.legislation.gov.uk/uksi/2010/670/made) sets 1 April 2010 for corporation tax under paragraph 12(2)(b). Capital gains tax ordinarily uses 1 December 2009. Paragraph 13(1) starts the amendment in paragraph 11(1)(a) on 1 December. No order under paragraph 13(2) was established for 11(2), (4) and (5). Seven addresses remain open including parents. The later substitution by [CTA 2010 Schedule 1 paragraph 716](https://www.legislation.gov.uk/ukpga/2010/4/schedule/1/paragraph/716/enacted) and omission under [SI 2017/1204](https://www.legislation.gov.uk/uksi/2017/1204/made) cannot supply that appointment.
* Schedule 36 specifies supply dates in 2010, 2011 and 2013. Paragraph 14(1) separately allows early exercise of powers. Paragraph 14(2) preserves a reference to earlier supplies. Paragraph 19 can prevent new UK treatment if another member State treats the services as supplied there before the applicable date.
* [SI 2009/3054](https://www.legislation.gov.uk/uksi/2009/3054/made) and [SI 2010/815](https://www.legislation.gov.uk/uksi/2010/815/made) appoint 1 April 2010 for the specified section 96 and Schedules 48 and 50 amendments. [SI 2010/867](https://www.legislation.gov.uk/uksi/2010/867/made) divides Schedule 51 between 1 April 2010 and 1 April 2011. Savings still matter. The proof tests article 4 of the first instrument for earlier inheritance tax notices and article 3 of the last for payments through 31 March 2007.
* [SI 2010/574](https://www.legislation.gov.uk/uksi/2010/574/made) starts section 94 on 1 April 2010. [SI 2026/1000](https://www.legislation.gov.uk/uksi/2026/1000/made) raises the potential lost revenue threshold from £25,000 to £50,000 on 2 October 2026. Lean tests strict excess in pence, earliest publication, and separate one-year limits from latest penalty finality and first publication. It reserves cases crossing the change and windows anchored on 29 February. Finality, notices, representations, disclosure reductions and all other conditions require independent findings under the applicable version. No individual disclosure decision follows.
* [SI 2011/2401](https://www.legislation.gov.uk/uksi/2011/2401/made) appoints section 103 generally on 6 October 2011 but treats [SI 2011/701](https://www.legislation.gov.uk/uksi/2011/701/made) articles 3 and 4 specially for regulation-making. The ledger uses 31 October as a conservative outer bound. Sections 101–102 and Schedules 53–56 retain {f["routes"]["interest"] + f["routes"]["penalties"]} open original addresses. For example [SI 2011/2391](https://www.legislation.gov.uk/uksi/2011/2391/made) limits the relevant construction return stage by both item and filing date. [SI 2014/2395](https://www.legislation.gov.uk/uksi/2014/2395/made) concerns later paragraph 6C, absent from the original Act.

The published Finance Act feed contains 517 commencement records and 559 stages, including four future stages. All 122 [earlier primary records](../tax-appointments/REPORT.md) replay without adding a whole start. Of 395 secondary records only selected instruments undergo independent legal review here. The other qualified stages cannot supply a whole date through this reader.

## Verification

[Coverage](coverage.json) pins inputs, source captures, effects and output hashes. Python checks the full original address inventories and source passages. [Lean](Checked.lean) checks the selected subjects in {len(c["groups"]) + len(f["groups"]):,} counted groups, routes, dates, totals and boundary examples against [the model](../../../../UKLaw/Legislation/TaxTiming2009.lean). Text interpretation and address grouping remain reviewable human and Python steps. There is no general proof of survival, territorial application, tax liability, elections, or every saving or later amendment.

Offline replay from the repository root

    lake build UKLaw.Legislation.TaxTiming2009
    python -m audit.tax_timing_2009 --output .audit-cache/tax-timing-2009/replay --expect {OUTPUT}
"""


def run(output=OUTPUT, expected=None, online=False):
    subprocess.run(["lake", "build", MODULE], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=not online, timeout=80), emit)
        path = work / "Checked.lean"
        path.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.collect and args.expect:
        parser.error("Replay only reads cached sources")
    print(run(args.output, args.expect, args.collect)["counts"])
