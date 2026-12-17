"""Check original address commencement for 17 public general Acts and the Broads Authority Act of 2009."""

import argparse
import csv
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from . import originals_2009 as intake
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages, enabling_sources
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines, pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

ROOT = intake.OUTPUT.parent
OUTPUT = ROOT / "westminster-timing"
WORK = CACHE / "primary-cohorts/2009/westminster-timing"
MODEL = Path("UKLaw/Legislation/WestminsterTiming2009.lean")
PINS = {
    "originals/sources.json": "7e200e7aedcb5d7badb2627e1b52f9ae0c0f8d962b69455af5132aea13b8792c",
    "originals/coverage.json": "0c55a18e98c4dd16f2362a46131d62dbae120c8ce65db9d3b5371f7a0c82b556",
    "editions/dated-sources.json": "e1bb0ad7a7ed5d71102feaa39e37d1960646a3ce73a63d883bbc40a0f077db48",
    "effects/coverage.json": "92c3b8c38b750e9b94244a17dc8b7df0142eb2ca704f0354fc477191995df282",
}
DEPENDENCIES = (MODEL, *map(Path, (
    "audit/westminster_timing_2009.py", "audit/originals_2009.py", "audit/primary_cohort.py",
    "audit/primary_cohort_sources.py", "audit/provision_assessment.py", "audit/provision_versions.py",
    "audit/provision_commencement.py", "audit/primary_commencement.py", "audit/recovered_appointments.py",
    "audit/remote_gambling_2014.py", "audit/collect_effects.py", "audit/sources.py",
    "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/ProvisionLifecycle.lean",
    "UKLaw/Interpretation/Commencement.lean", "UKLaw/Interpretation/Periods.lean",
)))
ELECTIONS = "https://electionresults.parliament.uk/general-elections.csv"
POLL_PIN = "39587839e60f8fad05483777876c934865c0be3a027b2fc95e0b115d77615783"
LIMIT = {0: 43, 1: 265, 2: 6, 3: 5, 5: 3, 6: 3, 7: 32, 8: 33, 9: 5, 11: 59, 12: 44, 13: 15,
         14: 3, 15: 6, 16: 4, 17: 7, 18: 24, 19: 6}
OWNERS = {n: f"ukpga/2009/{n}" if n else "ukla/2009/1" for n in LIMIT}
CLAUSES = {0: (3, 25, 43), 1: (263,), 2: (5,), 3: (2, 5), 5: (3,), 6: (3,), 7: (32,), 8: (31,),
           9: (3,), 11: (58,), 12: (43,), 13: (14,), 14: (3,), 15: (6,), 16: (4,), 17: (7,),
           18: (22,), 19: (6,)}
GATEWAY = {1: "263(1)", 3: "5(7)", 6: "3(1)", 7: "32(2)", 8: "31", 11: "58", 12: "43(1)",
           13: "14(3)", 16: "4(3)", 17: "7(3)", 18: "22(2)"}
# Keys include the year. Each positive authority is checked against the made
# terms, powers and complete order changes feed, including the revoked order.
ORDERS = {
    1: ("2009/296", "2009/1296", "2009/2038", "2009/3000", "2016/598"),
    3: ("2009/2466", "2010/812"), 6: ("2009/2892", "2010/1779"),
    7: ("2009/2202", "2014/1860", "2014/3200"), 8: ("2009/3332", "2010/921"),
    11: ("2009/2731", "2011/1741", "2014/2634"),
    12: ("2009/2395", "2009/3084", "2010/969", "2010/2409", "2010/2866", "2013/99"),
    13: ("2009/2500", "2009/2612", "2010/1033", "2010/1278"),
    16: ("2010/50",), 17: ("2012/1356",), 18: ("2010/37",),
}
INTERPRETATION = "ukpga/1978/30"
REVOCATION = "uksi/2010/1640"
SECOND = "uksi/2010/921"
POLL_ORDER = "uksi/2010/1033"
PRESIDENT = "uksi/2010/1837"
STARTS = {"exact": "wholeStarted", "by": "fullyStartedBy", "open": "noWholeAuthorityLocated"}
DEFAULT = "Interpretation Act 1978 s.4(b)"


def sections(*ids):
    return [f"section/{n}" for n in ids]


def schedules(*ids):
    return [f"schedule/{n}" for n in ids]


def paragraphs(schedule, *ids):
    return [f"schedule/{schedule}/paragraph/{n}" for n in ids]


def policy(n, passed, poll="2010-05-06"):
    """Human readings tied to original subtrees. More specific readings take precedence."""
    routes = {}
    fallback = ("unresolved", None, None, "No unqualified whole-address start established")

    def assign(roots, rule):
        for root in roots:
            require(root not in routes, f"Two rules for {root}")
            routes[root] = rule

    def appointed(key, art, day, roots, note="", bound=False):
        ref = f"SI {key} art.{art}" + (f" {note}" if note else "")
        assign(roots, ("bound" if bound else "appointed", day, (key, art), ref))

    direct = ("assent", passed, None, f"s.{CLAUSES[n][-1]} at assent")
    default = ("defaultDay", passed, None, DEFAULT)
    if n == 0:
        fallback = default
        assign(sections(12, *range(26, 33), 35, 36, 40, 43) + schedules(4, 6, 7, 8),
               ("unresolved", None, None, "ss.3,25,43 and related appointed-day or transitional text held out"))
    elif n == 1:
        assign(sections(263, 264, 265), default)
        assign(sections(254), ("twoMonths", "2009-04-12", None, "s.263(2) two months beginning with assent"))
        appointed("2009/296", 3, "2009-02-21",
                  sections(*range(1, 170), 171, *range(173, 181), *range(228, 238),
                           *range(244, 254), *range(257, 263)),
                  "and Schedule, earlier limited purposes under art.2", True)
        appointed("2009/1296", 2, "2009-06-01", sections(*range(238, 244)), "and Schedule")
        appointed("2009/2038", 2, "2009-08-04",
                  sections(*range(181, 188), 205, *["204/" + s for s in
                           ("1/a", "2", "3", "4/a", "4/b", "5", "6", "8", "9", "10", "11")]), "and Schedule")
        appointed("2009/3000", 3, "2009-11-23", sections(*range(207, 228)),
                  "Part 6 with art.2 limited purposes", True)
        appointed("2009/3000", 4, "2009-12-31", sections(*range(188, 205), 206),
                  "and Schedule read with art.2 and SI 2009/2038 for s.204", True)
        appointed("2016/598", 2, "2016-05-25", sections(255, 256))
    elif n in (2, 9):
        fallback = default
    elif n == 3:
        assign(sections(1, "3/2", 4, 5) + schedules(1), ("assent", passed, None, "s.5(6) subject to s.5(7)"))
        appointed("2010/812", 2, "2010-04-12", sections(2, 3) + schedules(*range(2, 7)),
                  "remainder, s.3(2) at assent, SI 2009/2466 for specified functions", True)
    elif n == 5:
        fallback = direct
    elif n == 6:
        assign(sections(3), default)
        appointed("2009/2892", 2, "2010-04-05", sections(1))
        appointed("2010/1779", 2, "2010-07-28", sections(2))
        fallback = ("unresolved", None, None, "s.1(8) inserts the Schedule. s.3(1) names only ss.1 and 2")
    elif n == 7:
        assign(sections(*range(28, 33)), direct)
        fallback = ("unresolved", None, None, "s.32(2) England orders do not establish whole-scope commencement")
    elif n == 8:
        assign(sections(29, 31, 32, 33), default)
        appointed("2009/3332", 2, "2010-01-01", sections("4/1", "5/1", 18, "23/1/a"))
        fallback = ("unresolved", None, None,
                    "SI 2010/921 revoked by SI 2010/1640 art.2. SI 2009/3332 art.2(e) limits ss.24–25 to appeals")
    elif n == 11:
        assign(sections(*range(1, 39), 50, 57, 58, 59), ("assent", passed, None, "s.58(1),(3)(a),(6)"))
        appointed("2009/2731", 2, "2009-11-02", sections(55))
        appointed("2009/2731", 3, "2009-11-10", sections(51, 54))
        appointed("2009/2731", 4, "2010-01-13", sections(*range(42, 49), "49/1"))
        appointed("2011/1741", 2, "2011-08-08", sections(53), "and s.58(16) transfer recital")
        appointed("2014/2634", 2, "2014-10-27", sections(52), "and s.58(15) consultation recital")
    elif n == 12:
        assign(sections("1/1", "1/3", 4, 5, 7, 19, 22, 26, "32/6", 38, *range(40, 45)) +
               schedules(5) + paragraphs(6, 9, 10, 11, 27), ("assent", passed, None, "s.43(5)"))
        appointed("2009/2395", 2, "2009-09-04", sections(23, 24) + paragraphs(6, *range(1, 6), 8))
        appointed("2009/3084", 3, "2009-11-25", sections(21) + paragraphs(6, 6, 7))
        appointed("2009/3084", 4, "2010-01-01", sections(*range(12, 19), 20) + paragraphs(6, 24))
        appointed("2010/969", 2, "2010-03-26", sections(25))
        appointed("2010/2409", 2, "2010-10-01", sections(6))
        appointed("2010/2866", 3, "2010-12-01", sections("1/2", 2, 3) + schedules(1, 2) +
                  paragraphs(6, 22, 23, 25, 26))
        appointed("2010/2866", 3, "2010-12-01", sections(1), "with s.43(5)(a)", True)
        appointed("2010/2866", 4, "2011-01-01", sections(8, "31/8", 35, 36, 37))
        appointed("2013/99", 2, "2013-01-22", sections("27/1", "27/2", "27/4"))
        appointed("2013/99", 3, "2014-01-01", sections("27/3"))
        appointed("2013/99", 3, "2014-01-01", sections(27), "with art.2", True)
    elif n == 13:
        assign(sections(12, 13, 14, 15), direct)
        appointed("2009/2500", 2, "2009-10-12", sections(1, 2, "3/1", "3/2") +
                  paragraphs(1, *range(9, 17), *range(19, 30)))
        appointed("2009/2612", 2, "2009-10-26", sections("3/5", "3/6") + paragraphs(1, *range(1, 9)) + schedules(3))
        appointed("2010/1033", 2, "2010-03-29", sections(5, 6))
        if poll and poll.startswith("2010-"):
            day = (date.fromisoformat(poll) + timedelta(days=1)).isoformat()
            assign(sections(4, 10) + paragraphs(1, 17, "18/1/a", "18/1/b", "18/1/c", "18/2/a"),
                   ("afterPoll", day, ("2010/1033", 3), "SI 2010/1033 art.3 day after the first UK general election poll of 2010"))
        appointed("2010/1278", 2, "2010-05-07", sections(7))
    elif n in (14, 15, 19):
        fallback = ("twoMonths", "2010-01-12", None, f"s.{CLAUSES[n][-1]} two months beginning with assent")
    elif n == 16:
        assign(sections(4), default)
        appointed("2010/50", 2, "2010-01-13", sections(1, 2, 3), "and s.4(5) consultation recital")
    elif n == 17:
        assign(sections(5, 6, 7), direct)
        appointed("2012/1356", 4, "2012-07-06", sections("4/1") + schedules(1),
                  "remaining purposes after art.3 plus art.4(b)", True)
        appointed("2012/1356", 4, "2012-07-06", paragraphs(1, *range(1, 7)))
    elif n == 18:
        assign(sections(22, 23, 24), direct)
        appointed("2010/37", 2, "2010-04-06", sections(*range(1, 22)) + ["schedule"])
    else:
        raise ValueError(f"No reviewed chapter {n}")
    return routes, fallback

# SHA-256 of every supplementary CLML capture, including each assent-day statute.
SUPPLEMENTARY = {
    "uksi/2009/1296/made": "8e42ba0b82bd3851d471ba85816b4e47f7c00990ab61678c5255cf27201499d0",
    "uksi/2009/2038/made": "3f7957db755ba652f70c61f64fe597b120a013f050dc3db759debcb930685817",
    "uksi/2009/2202/made": "c04fd6c8fc8d0abb4ccddbeaf2a8e76dbb0642bce6310e01803d45327e642ddc",
    "uksi/2009/2395/made": "7e00e568c76611894d3e71de59730a2d96081dc5c98091d5c62c7917d975d995",
    "uksi/2009/2466/made": "dd78c1d0d31228ccd408876fac6567fbdbb941beb7173435411f969c2e967afd",
    "uksi/2009/2500/made": "eacfbdb5cf5e01146af82cfbd5baf954cfba0d1c794c9e32f0f63b49cdd0dfa9",
    "uksi/2009/2612/made": "0403d252d9c62681aad53ddf84c420d7b202a2c4be3a00ac263cde8d9b528a28",
    "uksi/2009/2731/made": "661210df31aa8ba0b2eabc406947261360eb5e39fe512669dca0bba4f29d6a91",
    "uksi/2009/2892/made": "e08be3cbf3881fdce01da799f3d1b7ffcd6fcf966628d972f050c5791d430c36",
    "uksi/2009/296/made": "0d9efee13296eab0ecdd06a2561c1f8ef41027e670b137390d41f132d68ad321",
    "uksi/2009/3000/made": "e4fb49c6b6b612406d7083c0089adfc24bcebbd62f5c544c9becaf005dc145e2",
    "uksi/2009/3084/made": "94cd1d590c05c31a16e0e8cab68f0d81552c59049ab749cb4346a9b29b0d367a",
    "uksi/2009/3332/made": "905008892c7cf7baddabf49f901e2ab088042dd80701098597f7c27a9b1798ba",
    "uksi/2010/1033/made": "963652ee3746afa1e8d4d4b251970b48455de934022947b3be2b5bfaa3c892a2",
    "uksi/2010/1278/made": "c007e6a47cc98f684781b106d985449069aab90167fd04e8f1d6aed5968867e2",
    "uksi/2010/1640/made": "7d9ad265ae5a7ca339a27033fd254ddfab88ae57d1f562b3a2d4398f298efb7f",
    "uksi/2010/1779/made": "25e9b85ea236675573389772025936e2192a24ac794d23d0a883b3de208f3109",
    "uksi/2010/1837/made": "ab9da951520d13098c11e15f4dc51cb3ba58158d1e89e83401e14c00b41dd99d",
    "uksi/2010/2409/made": "a9e065ac2ceb41cea8460b97139b5e229374cb5ae394fad4ab8ccf8eff247822",
    "uksi/2010/2866/made": "e8f8e3e150842808a9758063296cd956e48269f66d304dd664d0c4871ac2f7e6",
    "uksi/2010/37/made": "c6d86f5873f70da4cc43a65390549016e83026b5e6750080c9b0acea148e3655",
    "uksi/2010/50/made": "b47786e7ff68b1cb28ccdaa149992484991efdbc6c383ec9c86fd966077e85f5",
    "uksi/2010/812/made": "0e38579723b5fe73f52ce21769fbe2e6c1f08d878904dc241e6b999af44ba451",
    "uksi/2010/921/made": "bb9f1ad77889aa2c546c3492f3be1dc118afb63f66605c3ae4d2527e0255f7a0",
    "uksi/2010/969/made": "5070b2052d405b7895a8df5c6621bad90b17a43a35f3f9bf57b390066f6924a2",
    "uksi/2011/1741/made": "9d19136c82b38e75a59f52bd655f1460be74c5dfffe5b61e59a3c45dc7d9a016",
    "uksi/2012/1356/made": "9a250d624c90a2dd31c5789c37cea9125fb0011fd82806b0756c8aaf8df7b529",
    "uksi/2013/99/made": "22017abf5a9206c87505aadee1d7911575a583b57d4469668dde286954a785f4",
    "uksi/2014/1860/made": "fae87268194358aee5dc65a3ae4adc80ea567da6b2014fc97b46e9a137d2706b",
    "uksi/2014/2634/made": "b7d4447d628f4692497716122d7a30563bb407eb092c5209558278a124cbe261",
    "uksi/2014/3200/made": "73ef8e5e7fc97a3673d816642e7d4a2af1f556132d23cdce2c69b6b5f69b5a6d",
    "uksi/2016/598/made": "60d2b400763dbc55eb03dbe1efc50469d483ae7b840647df1f4ff0abf4099355",
    "uksi/2010/921/2010-06-22": "8f45d6fab5be8565ca238645a2c2931decdae97ec39d8defaec77cf0c3c7ec8d",
    "ukpga/2009/13/2010-05-07": "a930537a2da286cb0c987517a38571d7258767889f8111fd446cb1a24623fcce",
    "ukpga/1978/30/2009-02-12": "c90238fa18a6d61a8a30e61b54a03447cb9b9dd36749b2852c1f11712255233d",
    "ukpga/1978/30/2009-03-12": "849c7f071375aa09584afe1ebee1e4940fb208693df28e60a249dda8772b7474",
    "ukpga/1978/30/2009-05-21": "4f7242847dd98e03a1529c5b92ce1dddaa088dfd2d3b4241a71c649032e80992",
    "ukpga/1978/30/2009-07-02": "091d6617074c28f8aac56ff95fb99ba4dd38f16177961568ef48ceb010d111fa",
    "ukpga/1978/30/2009-07-21": "40f8e679e2d58a2d7aaa0b55625b39b2172764933428b6d70c64d909a4fefd3a",
    "ukpga/1978/30/2009-11-12": "aabe09bd32d65ef098af4d6cf0ad724fc5e28f2a5f7823947f053afc26808bd7",
}


def supplementary(sources, key, version="made"):
    doc = sources.document(key, version)
    require(doc.digest == SUPPLEMENTARY[f"{key}/{version}"], f"Different supplementary source {doc.url}")
    return doc


def at(doc, label):
    hits = doc.root.findall(f".//*[@id='{label}']")
    require(len(hits) == 1, f"Missing or ambiguous {doc.url}#{label}")
    return hits[0]


def poll_evidence(online):
    path = WORK / "elections.csv"
    if online and not path.exists():
        WORK.mkdir(parents=True, exist_ok=True)
        with urlopen(ELECTIONS, timeout=60) as response:
            path.write_bytes(response.read())
    require(digest(path) == POLL_PIN, "Review changed general election results")
    with path.open(encoding="utf-8-sig", newline="") as stream:
        events = [r for r in csv.DictReader(stream) if r["Is notional"] == "false" and
                  r["Polling date"].startswith("2010-")]
    require(len(events) == 1 and events[0]["Polling date"] == "2010-05-06" and
            events[0]["Parliament number"] == "55", "Check the first UK parliamentary general election in 2010")
    return {"url": ELECTIONS, "sha256": POLL_PIN, "record": events[0]}


def interpretation(sources, day):
    doc = supplementary(sources, INTERPRETATION, day)
    clauses = {str(n): text(at(doc, f"section-{n}")) for n in (4, 5, 22, 26)}
    require("at the beginning of that day" in clauses["4"] and
            "where no provision is made for its coming into force" in clauses["4"] and
            "day on which the Act receives the Royal Assent" in clauses["4"] and
            "unless the contrary intention appears" in clauses["5"] and
            "to any Act passed after the commencement of this Act" in clauses["22"] and
            "on 1st January 1979" in clauses["26"] and
            "“Month” means calendar month." in text(at(doc, "schedule-1")), "Check the 1978 Act at assent")
    return {"url": doc.url, "clauses": clauses, "schedule_1": "“Month” means calendar month."}


def original_terms(n, original, owner, records):
    clauses = {f"section/{number}": text(at(original, f"section-{number}")) for number in CLAUSES[n]}
    _, _, heads = authority_passages(original, owner)
    expected = {0: [25], 1: [98, 211, 263], 2: [], 3: [], 9: []}.get(n, CLAUSES[n])
    require(set(heads) == set(sections(*expected)), "Unexpected commencement headings")
    terms = " ".join(clauses.values())
    if n in (2, 9):
        require("into force" not in text(next(original.root.iter(LEG + "Body"))).lower()
                and "deemed to have been appropriated" in terms and
                ("25 November 2008" if n == 2 else "18 June 2009") in terms, "Appropriation application changed")
    else:
        require("into force" in terms, "Missing commencement language")
    if n == 0:
        q = {r["affected_label"] for r in records if r["type"] == "coming into force"
             and any(s["qualification"] == "qualified" for s in r["stages"])}
        require(q == {*(f"s. {m}" for m in range(26, 33)), "Sch. 8 Pt. 2", "Sch. 8 Pt. 3"} and
                "Sections 26 to 32 shall come into force as from the appointed day" in terms and
                "not earlier than 3 months after the passing" in terms and
                "by resolution of the Authority" in terms and "newspaper circulating" in terms and
                "28 days from the date of the publication of the notice in the London Gazette" in terms,
                "Recheck the Broads notice and the qualified stages")
    if n == 1:
        require("does not apply to section 254" in terms and "2 months beginning with the date of Royal Assent" in terms,
                "Check the s.254 exception")
        require([u.get("id") for u in at(original, "part-6").iter(LEG + "P1")
                 if u.get("id", "").startswith("section-")] == [f"section-{i}" for i in range(207, 228)],
                "Check Banking Part 6")
        require([u.get("id") for u in at(original, "section-204").iter(LEG + "P2")] ==
                [f"section-204-{i}" for i in range(1, 12)] and
                all([u.get("id") for u in at(original, f"section-204-{s}").iter(LEG + "P3")] ==
                    [f"section-204-{s}-{c}" for c in children] for s, children in ((1, "ab"), (4, "abcde"))),
                "Check s.204 split")
    if n == 3:
        require("section 2 and the Schedules mentioned in that section" in terms and
                all(f"Schedule {i}" in clauses["section/2"] for i in range(2, 7)),
                "Check the appointments under s.5(7)")
    if n == 11:
        require([u.get("id") for u in at(original, "part-1").iter(LEG + "P1") if
                 u.get("id", "").startswith("section-")] == [f"section-{j}" for j in range(1, 39)] and
                "consulted the Scottish Ministers" in terms and "have been transferred under section 30(1)" in terms,
                "Check Part 1 and prerequisites to appointing ss.52 and 53")
    if n == 12:
        for i, children in ((1, 3), (27, 4)):
            require([e.get("id") for e in at(original, f"section-{i}").iter(LEG + "P2")
                     if e.get("id", "").startswith("section-")] ==
                    [f"section-{i}-{j}" for j in range(1, children+1)], "Check split sections")
    if n in (14, 15, 19):
        require("2 months beginning with the day on which it is passed" in terms, "Check the two-month period")
    return clauses


def revocation_check(sources, records, revoked, successor, effects):
    require(len(effects) == 3 and sorted(r["type"] for r in effects) ==
            ["coming into force", "coming into force", "revoked"], "Unexpected SI 2010/921 change history")
    amendment = next(r for r in effects if r["type"] == "revoked")
    require(amendment["affecting_path"] == REVOCATION + "/article/2" and amendment["affected_label"] == "Order" and
            [(s["day"], s["qualification"]) for s in amendment["stages"]] == [("2010-06-22", "whole")],
            "Unverified revocation day or extent")
    cross = at(successor, "article-2")
    foot = cross.find(".//" + LEG + "FootnoteRef")
    require("Commencement No. 2) Order 2010 is revoked" in text(cross) and foot is not None and
            any(identifier(e.get("URI", "")) == SECOND for e in at(successor, foot.get("Ref")).iter(LEG+"Citation")),
            "Missing target in revoking instrument")
    order = text(at(revoked, "article-2"))
    require("1st July 2010" in order and "for all purposes from 1st March 2011" in order,
            "Check both future appointments")
    day = amendment["stages"][0]["day"]
    edition = supplementary(sources, SECOND, day)
    notices = [text(e) for e in edition.root.iter(LEG+"Commentary") if e.get("Type") == "F"]
    require(len(notices) == 1 and "Order revoked (22.6.2010)" in notices[0] and "2010/1640" in notices[0],
            "Check revocation-day version")
    candidates = [r for r in records if r["affecting_act"] == SECOND and r["type"] == "coming into force"]
    require(len(candidates) == 28 and all(s["day"] > day for r in candidates for s in r["stages"]) and
            any(r["affecting_act"] == REVOCATION and "revocation" in r["type"] for r in records),
            "Check the affected Act's feed against the revoked order")
    return {"revoked": SECOND, "authority": REVOCATION + "/article/2", "day": day,
            "dated_notice": notices[0], "dated": edition.url, "superseded_appointment_records": len(candidates),
            "feed_record_ids": sorted(r["id"] for r in candidates),
            "proposed": ["2010-07-01", "2011-03-01"]}


def support(sources, histories, poll):
    president = supplementary(sources, PRESIDENT)
    transfer = text(at(president, "article-3-1"))
    require("18th August 2010" in text(at(president, "article-1")) and
            "exercisable concurrently with the Lord President" in transfer and
            "Political Parties and Elections Act 2009, excluding sections 9(9) to (11) and 19(5) to (7)" in transfer
            and any(r["affecting_act"] == PRESIDENT and r["affecting_label"] == "art. 3" and
                    r["stages"][0]["day"] == "2010-08-18" for r in histories[12]), "Check concurrency under art.3(1)(j)")
    post_poll = (date.fromisoformat(poll)+timedelta(days=1)).isoformat()
    edition = supplementary(sources, OWNERS[13], post_poll)
    notes = [text(e) for e in edition.root.iter(LEG+"Commentary") if e.get("Type") == "I" and
             "7.5.2010" in text(e) and ("2010/1033" in text(e) or "2010/1278" in text(e))]
    require(len(notes) == 6 and any("18(1)" in line and "specified purposes" in line for line in notes),
            "Check the poll's relationship to Schedule 1")
    return {"lord_president": {"url": president.url, "article_3_1": transfer},
            "poll_day_after": {"url": edition.url, "notes": notes}}


def check_orders(sources, histories):
    results = {}
    docs, controls = {}, {}
    for chapter, refs in ORDERS.items():
        for number in (*refs, *(("2010/1640",) if chapter == 8 else ())):
            key = "uksi/" + number
            doc = docs[key] = supplementary(sources, key)
            made = doc.root.find(f"{META}Metadata/{META}SecondaryMetadata/{META}Made").get("Date")
            preamble, powers = enabling_sources(doc)
            require(OWNERS[chapter] in powers and GATEWAY[chapter] in preamble,
                    f"Check the enabling citation at {key}")
            if chapter == 12 and number in ("2010/2409", "2010/2866", "2013/99"):
                require(PRESIDENT in powers and "Lord President" in preamble and made >= "2010-08-18",
                        "Check concurrent powers")
            if number in ("2014/2634", "2010/50"):
                require("consulted the Scottish Ministers" in preamble, "Check Scottish consultation")
            if number == "2011/1741":
                require("has satisfied the requirements of section 58(16)" in preamble and "uksi/2010/21" in powers,
                        "Check transfer condition")
            if chapter == 7:
                require("England only" in text(at(doc, "article-1")), "Territorial basis changed")
            if key == POLL_ORDER:
                require("day after the day on which the poll is taken at a parliamentary general election" in
                        text(at(doc, "article-3")) and "first or only time in 2010" in text(at(doc, "article-3"))
                        and "exception of the full-out words" in text(at(doc, "article-3")), "Check poll trigger")
            feed = feed_for(sources, key)
            events = controls[key] = changes(sources, feed, key)
            require(not events or key == SECOND, f"Unreviewed order effect on {key}")
            results[key] = {"url": doc.url, "sha256": doc.digest, "chapter": chapter, "made": made,
                            "preamble": preamble, "operative_text": " ".join(
                                text(e) for tag in ("Body", "Schedules") for e in doc.root.iter(LEG + tag)),
                            "changes": feed, "effects": events}
    return results, docs, revocation_check(sources, histories[8], docs[SECOND], docs[REVOCATION], controls[SECOND])

def subject(n, path):
    parts = path.split("/")
    if parts[0] == "section":
        number = int(parts[1])
        depth = {(1, 204): 1, (3, 3): 1, (7, 16): 1, (8, 2): 1, (8, 4): 1, (8, 5): 1, (8, 23): 1, (11, 49): 1,
                 (12, 1): 1, (12, 27): 1, (12, 31): 1, (12, 32): 1, (13, 3): 1, (17, 4): 1}.get((n, number), 0)
        if len(parts) > 2 and ((n, number) == (1, 204) and parts[2] in ("1", "4")
                               or (n, number) == (8, 23) and parts[2] == "1"):
            depth = 2
        return "body", number, "/".join(parts[2:2+depth])
    require(parts[0] == "schedule", "Unexpected original path")
    # 0 denotes an unnumbered Schedule. n1 and n2 are the two additional
    # publisher identifiers on Appropriation schedules, distinct from 1,2.
    schedule = 0 if len(parts) == 1 else (100+int(parts[1][1:]) if parts[1].startswith("n") else int(parts[1]))
    paragraph = int(parts[3]) if len(parts) >= 4 and parts[2] == "paragraph" and n in (12, 13, 17) else 0
    limb = "/".join(parts[4:6]) if (n, schedule, paragraph) == (13, 1, 18) else ""
    return "schedule", schedule, paragraph, limb


def classify(relative, routes, fallback):
    parts = relative.split("/")
    for k in range(len(parts), 0, -1):
        key = "/".join(parts[:k])
        if key in routes:
            return routes[key]
    return fallback


def check_rule(n, rule, docs, passed):
    mode, day, order, _ = rule
    if not order:
        return
    number, article = order
    key = f"uksi/{number}"
    require(number in ORDERS[n] and key != SECOND, "Rejected order or order for another Act")
    doc = docs[key]
    made = doc.root.find(f"{META}Metadata/{META}SecondaryMetadata/{META}Made").get("Date")
    require(passed <= made <= day <= str(AS_OF), f"Invalid appointment chronology in {key}")
    terms = text(at(doc, f"article-{article}"))
    if mode == "afterPoll":
        require(key == POLL_ORDER and article == 3, "Unexpected poll route")
    else:
        d = date.fromisoformat(day)
        literal = rf"\b{d.day}(st|nd|rd|th)? {d.strftime('%B')} {d.year}\b"
        require(bool(re.search(literal, terms)), f"Review date {day} at {key} art.{article}")


def histories_from(sources, ledger, feeds):
    saved = defaultdict(list)
    with gzip.open(ledger) as stream:
        for record in map(json.loads, stream):
            row = record["record"]
            if row["affected_act"] in OWNERS.values():
                saved[row["affected_act"]].append(row)
    result = {}
    for n, owner in OWNERS.items():
        events = result[n] = changes(sources, feeds[owner], owner)
        require(sorted(events, key=lambda x: x["id"]) == sorted(saved[owner], key=lambda x: x["id"]),
                f"Different changes for {owner}")
        found = {r["affecting_act"] for r in events if r["type"] == "coming into force" and
                 r["affecting_act"] != owner}
        require(found == {"uksi/" + key for key in ORDERS.get(n, ())}, f"Check order roster at {owner}")
    return result


def england_controls(original, histories, orders, docs, index, routes, fallback):
    require("the Secretary of State" in text(at(original, "section-30-1-a")) and
            "the Welsh Ministers" in text(at(original, "section-30-1-b")) and
            "extends to England and Wales only" in text(at(original, "section-32-3")),
            "Check c.7 powers and extent")
    days = {}
    refs = ("uksi/2009/2202", "uksi/2014/1860", "uksi/2014/3200")
    terms = [text(at(docs[key], "article-2")) for key in refs]
    require("With the exception of section 16(5) and Schedule 2" in terms[0] and "19th August 2009" in terms[0]
            and "confer power on the Secretary of State" in terms[1] and "not already in force" in terms[2]
            and all("Section 16(5) of, and Schedule 2" in t and "day after the day on which this Order is made" in t
                    for t in terms[1:]), "Check c.7 partial stages")
    for key in refs:
        day = "2009-08-19" if key == refs[0] else (date.fromisoformat(orders[key]["made"])+timedelta(days=1)).isoformat()
        require({(s["day"], s["qualification"]) for e in histories if e["affecting_act"] == key
                 for s in e["stages"]} == {(day, "qualified")}, "Check the restricted c.7 feed records")
        days[key] = day
    bounds = defaultdict(list)
    groups = Counter()
    for path in sorted(index):
        relative = path.removeprefix(OWNERS[7]+"/")
        if classify(relative, routes, fallback)[0] != "unresolved":
            continue
        delayed = relative in ("section/16", "section/16/5", "schedule/2") or relative.startswith(
            ("section/16/5/", "schedule/2/"))
        key = refs[2] if delayed else refs[0]
        bounds[days[key]].append(path)
        groups[subject(7, relative), key, days[key]] += 1
    return {"territory": "england", "power": text(at(original, "section-30-1")),
            "stages": days, "by": dict(bounds),
            "groups": [{"subject": s, "authority": key, "by": day, "count": count}
                       for (s, key, day), count in sorted(groups.items())]}


def crosscheck(owner, records, index, routes, fallback):
    """Compare only stages with an unambiguous single normalized affected address."""
    counts = Counter()
    for e in records:
        if e["type"] != "coming into force":
            continue
        path = e.get("affected_path")
        if path not in index or len(e["affected_refs"]) != 1 or e["affected_refs"][0].get("up_to"):
            counts["no_single_address"] += 1
            continue
        rule, when, ref, _ = classify(path.removeprefix(owner+"/"), routes, fallback)
        if rule == "unresolved":
            counts["held_open"] += 1
        elif rule == "bound":
            require(all(s["day"] and s["day"] <= when for s in e["stages"]), f"Late stage at {path}")
            counts["within_bound"] += 1
        else:
            require(e["affecting_act"] == ("uksi/" + ref[0] if ref else owner) and
                    all(s["day"] == when and s["qualification"] == "whole" for s in e["stages"]),
                    f"Conflicting direct stage for {path}")
            counts["exact_agrees"] += 1
    return dict(counts)


def verify(sources, emit=None):
    require(all(digest(ROOT / path) == pin for path, pin in PINS.items()), "Different upstream publication")
    originals = intake.read(ROOT/"originals/sources.json")["originals"]
    coverage = intake.read(ROOT/"originals/coverage.json")["acts"]
    editions = intake.read(ROOT/"editions/dated-sources.json")["by_act"]
    controls = intake.read(ROOT/"effects/coverage.json")
    ledger = ROOT/"effects/changes.jsonl.gz"
    require(digest(ledger) == controls["outputs"][ledger.name], "Different changes ledger")
    histories = histories_from(sources, ledger, controls["feeds"])
    election = poll_evidence(not sources.offline)
    first_poll = election["record"]["Polling date"]
    supporting = support(sources, histories, first_poll)
    orders, docs, revoked = check_orders(sources, histories)
    acts, interpretation_at, counts, source_ids = {}, {}, Counter(), 0
    for n, owner in OWNERS.items():
        row = coverage[owner]
        passed = row["day"]
        original = pinned(sources, originals[owner]["original"])
        dated = pinned(sources, editions[owner])
        require(original.digest == row["original"]["sha256"] and
                original.url == f"{TNA}/{owner}/enacted/data.xml" and
                dated.url == f"{TNA}/{owner}/{AS_OF}/data.xml" and
                read_assent(original) == {"day": passed, "printed_dates": (passed,)},
                f"Review official identity, edition and date at {owner}")
        if passed not in interpretation_at:
            interpretation_at[passed] = interpretation(sources, passed)
        relevant = histories[n]
        clauses = original_terms(n, original, owner, relevant)
        routes, fallback = policy(n, passed, first_poll)
        index = publication(original, owner, False)
        require(len(index) == row["address_count"] and {f"{owner}/{root}" for root in routes} <= set(index),
                f"Check the original address set at {owner}")
        require({int(p.rsplit("/", 1)[1]) for p in index if p.startswith(owner+"/section/") and p.count("/") == 4}
                == set(range(1, LIMIT[n]+1)), "Unexpected section numbers")
        for rule in set(routes.values()) | {fallback}:
            check_rule(n, rule, docs, passed)
        if n == 7:
            supporting["business_rates"] = england_controls(original, relevant, orders, docs, index, routes, fallback)
        groups, local = Counter(), Counter()
        repeated = {}
        identifiers = 0
        for path, entries in sorted(index.items()):
            relative = path.removeprefix(owner+"/")
            part = subject(n, relative)
            rule = classify(relative, routes, fallback)
            mode, when, _, basis = rule
            kind = "by" if mode == "bound" else ("open" if when is None else "exact")
            require((mode == "unresolved") == (when is None), f"Unexpected missing day at {path}")
            ids = [e["uri"] for e in entries]
            require(len(ids) == len(set(ids)) and all(identifier(s).startswith(owner + "/") for s in ids)
                    and not any(e["alternate"] for e in entries), f"Check identifiers at {path}")
            if len(ids) > 1:
                repeated[path] = ids
            identifiers += len(ids)
            start = [STARTS[kind]] + ([when] if when else [])
            if emit:
                emit({"act": owner, "path": path, "source_ids": ids, "subject": part,
                      "kind": kind, "day": when, "basis": basis, "start": start})
            groups[part, rule, tuple(start)] += 1
            local[kind] += 1
        require(repeated == row["repeated_address_uris"] and identifiers == row["source_identifier_count"],
                f"Check multiple URIs under original labels {owner}")
        counts.update(local)
        source_ids += identifiers
        acts[owner] = {"chapter": n, "title": row["title"], "day": passed,
                       "original": row["original"], "dated_control": dated.url, "clauses": clauses,
                       "addresses": len(index), "source_identifiers": identifiers, "repeated_address_uris": repeated,
                       "counts": dict(local), "effects": len(relevant),
                       "feed_control": crosscheck(owner, relevant, index, routes, fallback),
                       "commencement_effects": sum(r["type"] == "coming into force" for r in relevant),
                       "instruments": ["uksi/" + r for r in ORDERS.get(n, ())],
                       "groups": [{"subject": part, "route": mode, "day": day, "appointment": ref, "basis": why,
                                   "start": start, "count": count}
                                  for (part, (mode, day, ref, why), start), count in sorted(groups.items())]}
    return {"as_of": str(AS_OF), "in_force_denominator": None, "acts": acts, "counts": dict(counts),
            "addresses": counts.total(), "source_identifiers": source_ids, "poll": election,
            "revocation": revoked, "historical_controls": interpretation_at, "orders": orders,
            "support": supporting, "sources": dict(sorted(sources.used.items())),
            "inputs": {**{str(ROOT / k): v for k, v in PINS.items()},
                       str(ledger): digest(ledger), **{str(p): digest(p) for p in DEPENDENCIES}}}

def proof(result):
    ns = "UKLaw.Legislation.WestminsterTiming2009"
    lines = [f"import {ns}", "", f"open Std.Time {ns}", "open UKLaw.Interpretation.ProvisionLifecycle",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "",
             f"private def snapshot : PlainDate := {day_term(result['as_of'])}",
             f"private def poll : PlainDate := {day_term(result['poll']['record']['Polling date'])}",
             "", "private def check (chapter : Nat) (passed : PlainDate)",
             "    (entries : List (Subject × Route × StartReading × Nat)) (count : Nat) : Bool :=",
             "  entries.all (fun (s, r, a, n) => n > 0 && decide (route chapter s = r) &&",
             f"    decide ({ns}.read snapshot passed (some poll) r = a)) &&",
             "    decide ((entries.map (fun x => x.2.2.2)).sum = count)", ""]
    revoked = result["revocation"]
    for day in revoked["proposed"]:
        lines += [f"example : underSecondOrder {day_term(revoked['day'])} {day_term(day)} = .unresolved :=",
                  "  by decide +kernel", ""]
    for owner, row in result["acts"].items():
        lines.append(f"-- {owner}")
        subtotals = []
        groups = row["groups"]
        for page in range(0, len(groups), 48):
            batch = groups[page:page+48]
            entries = []
            for g in batch:
                tag, *nums, limb = g["subject"]
                subject_term = "." + tag + " " + " ".join(map(str, nums)) + " " + json.dumps(limb)
                route = "." + g["route"]
                if g["route"] in ("appointed", "bound"):
                    number, art = g["appointment"]
                    route += f" {number.replace('/', ' ')} {art} " + day_term(g["day"])
                out = "." + g["start"][0]
                if g["day"]:
                    out += " " + day_term(g["day"])
                entries.append(f"  ({subject_term}, {route}, {out}, {g['count']})")
            subtotals.append(str(sum(g["count"] for g in batch)))
            lines.extend([f"example : check {row['chapter']} {day_term(row['day'])} [",
                          ",\n".join(entries), f"] {subtotals[-1]} = true := by decide +kernel", ""])
        lines.extend([f"example : {' + '.join(subtotals)} = {row['addresses']} := by decide +kernel", ""])
    terms = " + ".join(str(a["addresses"]) for a in result["acts"].values())
    lines += ["-- Each deferred Business Rate Supplements Act group has an England-only bound.",
              "-- The combined reading stays unresolved."]
    for group in result["support"]["business_rates"]["groups"]:
        tag, *nums, limb = group["subject"]
        s = "." + tag + " " + " ".join(map(str, nums)) + " " + json.dumps(limb)
        key = group["authority"]
        y, num = key.split("/")[1:]
        lines += [f"example : businessRates true ({s}) = .bound {y} {num} 2 {day_term(group['by'])} ∧",
                  f"    businessRates false ({s}) = .unresolved := by decide +kernel"]
    lines.append(f"example : {terms} = {sum(result['counts'].values())} := by decide +kernel")
    return "\n".join(lines)+"\n"

def report(result):
    counts = result["counts"]
    lines = []
    for owner, row in result["acts"].items():
        values = " | ".join(str(row["counts"].get(kind, 0)) for kind in ("exact", "by", "open"))
        lines.append(f"| [{row['title']}]({TNA}/{owner}/enacted) | {values} |")
    table = "\n".join(lines)
    rates = result["support"]["business_rates"]["by"]
    feed = sum((Counter(row["feed_control"]) for row in result["acts"].values()), Counter())
    return f"""# Commencement of 18 Westminster Acts passed in 2009

The [reader](../../../../audit/westminster_timing_2009.py) checks {result['addresses']:,} original
addresses in public general chapters 1–19 except 4 and 10 and the one local Act.
**{counts['exact']:,} have an exact day, {counts['by']:,} a latest day by which the whole address
had started, and {counts['open']:,} remain open.** These are historical starts before a separate
territorial or survival assessment. No count estimates legislation still in force.

| Act as enacted | Exact day | Started by | Open |
| --- | ---: | ---: | ---: |
{table}

## A revoked appointment still appears in the parent Act's history

[Section 31]({TNA}/ukpga/2009/8/section/31/enacted) leaves sections 29 and 31–33 outside
the Treasury appointment. [SI 2009/3332 art.2]({TNA}/uksi/2009/3332/article/2/made)
started sections 4(1), 5(1), 18 and 23(1)(a) on 1 January 2010. The order limits
sections 24 and 25 to particular appeals. Those sections have no whole-address date here.

[SI 2010/921 art.2]({TNA}/uksi/2010/921/article/2/made) proposed 1 July 2010 and, for all
purposes of section 2(1), 1 March 2011. [SI 2010/1640 art.2]({TNA}/uksi/2010/1640/article/2/made)
revoked that order. The [22 June 2010 edition]({TNA}/uksi/2010/921/2010-06-22) and order
changes record agree. Both proposed starts were later. The {result['revocation']['superseded_appointment_records']}
coming-into-force records citing the revoked order are retained as history and supply no dates.
The Act feed also records later repeal. The model makes no finding of a drafting error.

## How scope changes the date

* [Banking Act s.263]({TNA}/ukpga/2009/1/section/263/enacted) places section 254 on 12 April 2009.
  Earlier purpose-only steps under [SI 2009/296]({TNA}/uksi/2009/296/made) and
  [SI 2009/3000]({TNA}/uksi/2009/3000/made) justify conservative bounds for their schedules.
  Section 204(1)(a) reached its appointed day on 4 August under
  [SI 2009/2038]({TNA}/uksi/2009/2038/made). The other limb and the complete subsection have
  a 31 December bound. Sections 170 and 172 remain open.
* [Northern Ireland Act s.5(6)–(7)]({TNA}/ukpga/2009/3/section/5/enacted) starts section 3(2)
  at assent. [SI 2009/2466]({TNA}/uksi/2009/2466/made) names certain Charity Tribunal functions.
  [SI 2010/812]({TNA}/uksi/2010/812/made) supplies a 12 April 2010 remainder bound.
* [Business Rate Supplements Act ss.30 and 32]({TNA}/ukpga/2009/7/enacted) distinguish
  England and Wales. [SI 2009/2202]({TNA}/uksi/2009/2202/made) supports {len(rates['2009-08-19'])}
  England-only bounds of 19 August 2009. [SI 2014/1860]({TNA}/uksi/2014/1860/made)
  covers regulation-making powers. [SI 2014/3200]({TNA}/uksi/2014/3200/made) supplies
  a remainder date of 2 December 2014 for section 16(5) and Schedule 2. Including the
  parent section, {len(rates['2014-12-02'])} addresses have that later bound for England. The
  separate lists appear in coverage.json under support.business_rates.by. All stay open
  in the combined ledger. Scope in Wales and substantive application remain separate questions.
* [Broads Authority Act ss.3 and 25]({TNA}/ukla/2009/1/enacted) require a resolution,
  a local newspaper notice and London Gazette publication, with a three-month minimum
  from passage and a 28-day notice period. The qualified assent stages for sections 26–32
  do not prove this. Related provisions and mixed schedules are held out conservatively.
  Some may be in force before they can operate.
* The [protocols Act s.3]({TNA}/ukpga/2009/6/section/3/enacted) names sections 1 and 2.
  The publisher dates the Schedule through section 1(8), but the order expressly names
  only section 1. The separate Schedule address remains open under this direct reading.
* [Borders Act s.58]({TNA}/ukpga/2009/11/section/58/enacted) requires Scottish consultation
  and a tribunal transfer for different sections. The reader checks the respective
  [2014]({TNA}/uksi/2014/2634/made) and [2011]({TNA}/uksi/2011/1741/made) recitals.
  Section 41(5) has a narrower appointment and stays open. For the Political Parties
  and Elections Act, [SI 2010/1837 art.3(1)(j)]({TNA}/uksi/2010/1837/article/3/made)
  includes section 43 in the Lord President's concurrent powers.
* [SI 2010/1033 art.3]({TNA}/uksi/2010/1033/article/3/made) uses the day after the first or
  only parliamentary general election poll in 2010. [Parliament's results]({result['poll']['record']['General election URL']})
  give 6 May. The [7 May version]({TNA}/ukpga/2009/13/2010-05-07) confirms sections 4 and
  10 and the named limbs of Schedule 1. Paragraph 18(1)'s final words are excluded,
  leaving the parent paragraph open. Section 7 has its own appointment under
  [SI 2010/1278]({TNA}/uksi/2010/1278/made).
* The two Appropriation Acts deem appropriations and limits to apply earlier.
  Those provisions do not set a general earlier commencement. The default comes from
  [Interpretation Act 1978 s.4(b)]({TNA}/ukpga/1978/30/section/4/2009-03-12).
  The reader checks the 1978 Act at each of the six assent dates.

## Evidence and limits

The [ledger](timing.jsonl.gz) retains all {result['source_identifiers']:,} original identifiers,
including two for Banking Act section 26(3)(a) and 56 each for labels (a), (b) and (c)
under Appropriation (No. 2) Act Schedule 2. A shared path counts once. The
[receipt](coverage.json) records clauses, dates, source hashes and all 30 linked external
orders plus the revoking instrument. The reader reopens the official source captures,
checks the complete feed against the saved Act ledger and verifies the order changes.
Among {feed.total()} commencement records, {feed['exact_agrees']} direct stages agree on date and
authority, {feed['within_bound']} fall within the bounds, {feed['held_open']} have open
targets, and {feed['no_single_address']} do not supply a single matched address in this check.

The [Lean model](../../../../{MODEL}) independently classifies the reviewed subjects.
[Kernel checks](Checked.lean) compare their grouped routes, dates and counts with the reader.
The XML-to-rule interpretation and the truth of official recitals are external premises.
Mixed parents and individual table entries may stay open even when some children started.
A later amendment, saving, expiry, repeal or a separate territorial extension can alter what
applies today. Commencement at an address does not certify every historical word there.

With the pinned captures cached, replay with
`python -m audit.westminster_timing_2009 --expect {OUTPUT}`.
"""


def run(output=OUTPUT, expected=None, online=False):
    require(not (online and expected), "Replay must be offline")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=not online, timeout=80), emit)
        path = work / "Checked.lean"
        path.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.WestminsterTiming2009"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected is not None:
            require({p.name for p in work.iterdir()} == {p.name for p in expected.iterdir()}, "Different replay files")
            for p in work.iterdir():
                require(digest(expected/p.name) == digest(p), f"Different {p.name}")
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
    print(run(args.output, args.expect, args.collect)["counts"])
