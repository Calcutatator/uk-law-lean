"""Taxation (Cross-border Trade) Act 2018. Offline historical commencement and section 4."""
import argparse
import gzip
import hashlib
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .finance_followup_2016 import index_nodes
from .finance_followup_2023 import canonical, node, numbered, read, witness
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import TERRITORIES, json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, identifier

ROOT = Path(f"results/{AS_OF}/primary-2018")
OUTPUT = ROOT / "cross-border-trade"
MODEL = Path("UKLaw/Legislation/CrossBorderTrade2018.lean")
ANNUAL = ROOT / "coverage.json"
LEDGER = ROOT / "lifecycle.jsonl.gz"
INTAKE = ROOT / "source-capture.json"
ORDERS = ROOT / "order-changes.json"
PROFILES = ROOT.parent / "territory-profiles/profiles.json.gz"
PINS = {
    ANNUAL: "104e28a14304f9a4d15b8f2fe04580d30984b6626ef48dc14239830a770ff415",
    LEDGER: "4f079396ace0ef658695c13e82dd148b13484cc596d5bd393966138af79311a0",
    INTAKE: "4841181d0e6b24b2cd0b72058e8dd7c0f8cd9391f4e3ad7bdb4ff0a86162ba7f",
    ORDERS: "f33ac7199087d81ad2abc8c002dd2fc64207a9ec0d64eb23b014437d44bd7968",
    PROFILES: "642eab92333125e925bb560db26ce5dcd913824034226fa102bf9b4456a3b523",
}
FILES = (*PINS, MODEL, *map(Path, (
    "audit/cross_border_trade_2018.py", "audit/finance_followup_2016.py", "audit/finance_followup_2023.py",
    "audit/provision_assessment.py", "audit/provision_versions.py", "audit/sources.py",
    "audit/recovered_appointments.py", "audit/primary_cohort_sources.py", "audit/primary_commencement.py",
    "audit/provision_commencement.py", "audit/remote_gambling_2014.py", "audit/collect_effects.py",
    "audit/bulk_inputs.py", "audit/bulk.py", "UKLaw/Interpretation/ProvisionLifecycle.lean",
)))
ACT = "ukpga/2018/22"
TITLE = "Taxation (Cross-border Trade) Act 2018"
ASSENT = "2018-09-13"
REVIEW = str(AS_OF)
IP = "2020-12-31"
IA = "ukpga/1978/30"
EU, WA, POST, FUTURE = ("ukpga/" + key for key in ["2018/16", "2020/1", "2020/26", "2020/29"])
FA21, FA22, FA23, FA26 = ("ukpga/" + key for key in ["2021/26", "2022/3", "2023/30", "2026/11"])
SPECIAL = "uksi/2020/1439"
LATER = (POST, FA21, FA22, FA23, FA26, SPECIAL)
DATES = {EU: "2018-06-26", WA: "2020-01-23", POST: "2020-12-17", FUTURE: IP, FA21: "2021-06-10",
         FA22: "2022-02-24", FA23: "2023-07-11", FA26: "2026-03-18"}
# Each tuple gives the making date, authority, article and scope anchors.
ORDINARY = {
    "uksi/2018/1362": ("2018-12-13", "Treasury", 2, "16th December 2018", "paragraph 14 of Schedule 8",
                       "only insofar", "paragraph 1 of that Schedule and section 43"),
    "uksi/2019/69": ("2019-01-17", "Secretary of State", 2, "sections 10 and 15", "Schedule 3", "23rd January 2019"),
    "uksi/2019/104": ("2019-01-24", "Treasury", 2, "28th January 2019", "section 41(2)(b)", "only to the extent",
                      "import VAT", "Postal Packets"),
    "uksi/2019/429": ("2019-03-04", "Secretary of State", 2, "section 13", "Schedules 4 and 5",
                      "excluding paragraphs 22 and 30 in Schedule 4 and paragraphs 22 and 29 in Schedule 5",
                      "11.59 a.m. on 4th March 2019"),
    "uksi/2019/819": ("2019-04-05", "Treasury", 2, "8th April 2019", "paragraph 16(2)(a)", "paragraph 16(3)",
                      "only so far as relevant", "section 29(1)", "already in force"),
    "uksi/2019/914": ("2019-05-07", "Secretary of State", 2, "paragraph 30 of Schedule 4",
                      "paragraph 29 of Schedule 5", "11:59pm on 7th May 2019"),
    "uksi/2020/97": ("2020-01-28", "Secretary of State", 3, "paragraph 22 of Schedule 4",
                     "paragraph 22 of Schedule 5", "30th January 2020"),
    "uksi/2020/1642": ("2020-12-23", "Treasury", 4, "so far as not already in force", "IP completion day",
                       "Part 1 (import duty), other than paragraph 90 of Schedule 7", "Part 3", "Part 4"),
}
CONTROL_SIS = ("uksi/2020/1622", "uksi/2020/1662", "uksi/2023/918", "uksi/2024/522",
               SPECIAL, "uksi/2022/109", "uksi/2020/1312", "uksi/2020/1641", "uksi/2021/714", "uksi/2021/779")
TIMES = {"assent": ASSENT, "vat14": "2018-12-16", "preference": "2019-01-23", "dumping": "2019-03-04",
         "customs16": "2019-04-08", "remediesLast": "2019-05-07", "remedies22": "2020-01-30",
         "remediesComplete": "2020-01-30", "ip": IP, "vat2021": DATES[FA21], "finance22": DATES[FA22],
         "finance23": DATES[FA23], "remedies23": "2023-08-25", "safeguards24": "2024-05-13",
         "finance26": DATES[FA26]}
EXACT = {"assent", "vat14", "preference", "dumping", "remediesLast", "remedies22"}
BASES = {
    "assent": "s.57(1)(b)-(e)",
    "vat14": "s.57(3), SI 2018/1362 reg.2",
    "preference": "s.57(2)(a)(c), SI 2019/69 reg.2",
    "dumping": "s.57(2)(b), SI 2019/429 reg.2 (11.59 am)",
    "remediesLast": "s.57(2)(b), SI 2019/914 reg.2 (11.59 pm)",
    "remedies22": "s.57(2)(b), SI 2020/97 reg.3",
    "remediesComplete": "s.57(2)(b), SI 2019/429 reg.2 + SI 2019/914 reg.2 + SI 2020/97 reg.3",
    "customs16": "s.57(1)(a),(3), SI 2019/819 reg.2(1),(3)",
    "ip": "s.57(1)-(4), SI 2020/1642 reg.4",
}
SUPPORT = {
    "postTransition": ("ip", "2020 c.26 s.11 and SI 2020/1642 regs.4,9"),
    "specialProcedures": ("ip", "SI 2020/1439 reg.1(3)(c) and SI 2020/1642 reg.4"),
    "vatClarification": ("vat2021", "2021 c.26 s.98(2), Interpretation Act 1978 s.4(b)"),
    "referenceDocuments": ("finance22", "Interpretation Act 1978 s.4(b)"),
    "tariffAndDischarge": ("finance23", "Interpretation Act 1978 s.4(b), see also 2023 c.30 s.318(3)"),
    "tradeRemedies": ("remedies23", "2023 c.30 Sch.19 para.17, SI 2023/918 regs.2-3"),
    "safeguards": ("safeguards24", "2023 c.30 Sch.20 para.3, SI 2024/522 reg.2"),
    "tariffs": ("finance26", "Interpretation Act 1978 s.4(b)"),
}


def start(route):
    return ["wholeStarted" if route in EXACT else "fullyStartedBy", TIMES[route]]


def under(path, root):
    return path == root or path.startswith(root + "/")


# Omitted on the same day as the general appointment. Retain the former
# paragraph 146 lettered labels separately from the fresh (1)(a)-(c).
OMITTED = tuple("schedule/" + key for key in (
    "7/paragraph/8/2", "7/paragraph/146/a", "7/paragraph/146/b", "7/paragraph/146/c",
    "8/paragraph/64/3/c", "8/paragraph/94/2", "8/paragraph/94/4/c", "8/paragraph/94/9", "8/paragraph/132/k",
))


def originals(path):
    rel = path.removeprefix(ACT + "/")
    typ, num, *tail = rel.split("/")
    n = int(num)
    if typ == "section":
        require(1 <= n <= 58, "Unknown original section")
        subject = f".sectionNo {n}"
        if n in (25, 26):
            return subject, "hold", "2020 c.29 s.20(3) and SI 2020/1662 reg.2(s) at IP completion"
        if n in (10, 15):
            rule = "preference"
        elif n == 13:
            rule = "dumping"
        elif n in (39, 40, 44, 45, 46, 48, 49) or n >= 51:
            rule = "assent"
        else:
            rule = "ip"
    else:
        require(typ == "schedule" and 1 <= n <= 9 and (not tail or tail[0] == "paragraph"), "Unknown schedule")
        p = int(tail[1]) if tail else 0
        subject = f".scheduleNo {n} {p}"
        if n == 7 and p in (0, 90):
            return subject, "hold", "SI 2020/1642 reg.4(a) excludes para.90. No whole Schedule inference"
        if any(under(rel, root) for root in OMITTED):
            return ".scopeConflict", "hold", "Omitted or renumbered at IP completion"
        if n == 3:
            rule = "preference"
        elif n in (4, 5):
            if p == 0:
                rule = "remediesComplete"
            elif p == 22:
                rule = "remedies22"
            elif (n, p) in ((4, 30), (5, 29)):
                rule = "remediesLast"
            else:
                rule = "dumping"
        elif n == 8 and p == 14:
            rule = "vat14"
        elif any(under(rel, "schedule/7/paragraph/16/" + sub) for sub in ("2/a", "3")):
            subject, rule = ".earlyCustoms", "customs16"
        else:
            rule = "ip"
    basis = BASES[rule]
    if rule == "ip":
        if under(rel, "schedule/7/paragraph/1"):
            basis += " + SI 2019/429 reg.3 with SI 2020/1622 reg.3(b) for EU trade duties"
        elif under(rel, "schedule/7/paragraph/33"):
            basis += " as substituted by SI 2020/1439 reg.5(3)"
        elif typ == "section" and n == 41:
            basis += " (SI 2019/104 reg.2 limited purpose)"
        elif (typ == "section" and n == 43) or (typ == "schedule" and n == 8 and p in (0, 1)):
            basis += " (SI 2018/1362 reg.2 limited purpose)"
    return subject, rule, basis


def inventory(original, early, revised):
    first, historical, dated = (publication(doc, ACT, updated)
                                for doc, updated in [(original, False), (early, True), (revised, True)])
    require(first.keys() == historical.keys() and len(first) == 3382 and len(dated) == 3861 and
            len(first.keys() & dated.keys()) == 3351, "Changed address inventory")
    for group in (first, historical, dated):
        require(all(len(items) == 1 and items[0]["uri"] for items in group.values()), "Address variants")
    for group in (historical, dated):
        require(all(items[0]["extent"] == TERRITORIES for items in group.values()), "Changed territorial evidence")
    missing = first.keys() - dated.keys()
    left, before, now = map(index_nodes, (original, early, revised))
    for p in missing:
        row, = historical[p]
        require(row["uri"] == first[p][0]["uri"] and
                canonical(left[identifier(row["uri"])]) == canonical(before[identifier(row["uri"])]),
                f"Check historical evidence for {p}")
    additional = {p: now[identifier(dated[p][0]["uri"])] for p in sorted(dated.keys() - first.keys())}
    return first, missing, additional


def read_base(original, early, dated, events):
    require(read_assent(original)["day"] == ASSENT, "Assent")
    for n, (lo, hi) in enumerate([(1, 38), (39, 40), (41, 43), (44, 50), (51, 53), (54, 58)], 1):
        ids = [e.get("id") for e in node(original, f"part/{n}").iter(LEG + "P1")
               if e.get("id", "").startswith("section-")]
        require(ids == [f"section-{k}" for k in range(lo, hi + 1)], f"Part {n} membership")
    for n, label in enumerate(["3(5)", "3(6)", "10", "13", "13", "20", "29", "43", "50"], 1):
        ref = node(original, f"schedule/{n}").find(LEG + "Reference")
        require(ref is not None and text(ref) == "Section " + label, "Schedule linkage")
    witness(original, "section/57/1", "day on which this Act is passed", "other than the provisions mentioned",
            "regulations or public notice", "Part 2", "44 to 46", "48 and 49", "Part 5", "this Part")
    witness(original, "section/57/2", "Secretary of State", "section 10 and Schedule 3",
            "section 13 and Schedules 4 and 5", "section 15", "paragraph 1 of Schedule 7", "EU trade duties")
    witness(original, "section/57/3", "remaining provisions", "Treasury")
    witness(original, "section/57/4", "different purposes or areas", "a time on a day")
    witness(original, "section/57/5", "statutory instrument")
    witness(original, "section/51", "regulations", "Treasury", "amending", "on or after 1 April 2022",
            "unless approved", "period of 28 days")
    witness(original, "section/52", "appoint")
    for key, anchors in {
        "3/4": ("storage procedure", "transit procedure", "inward processing procedure", "temporary admission"),
        "4/1": ("free-circulation procedure", "time of the acceptance"),
        "4/2": ("storage procedure", "transit procedure", "inward processing procedure", "not incurred"),
        "4/3": ("no entitlement", "purported", "breach by any person", "breach first occurs"),
        "4/4": ("authorised use procedure or temporary admission procedure", "accepted by HMRC",
                "lower than the normal rate", "at the normal rate", "further liability", "earlier liability"),
        "4/5": ("section 19(5)",), "4/6": ("while the procedure has effect", "at any time after", "HMRC officer"),
        "4/7": ("normal rate", "section 19(4) were ignored"),
        "19/5": ("partial relief", "additional charges", "does not exceed"),
    }.items():
        witness(original, "section/" + key, *anchors)
    for section in ("57", "3/4", "4", "19/5"):
        require(len({canonical(node(doc, "section/" + section)) for doc in (original, early, dated)}) == 1,
                f"Check s.{section} editions")
    require(not any(under(r["path"] or "", ACT + "/section/57") for e in events for r in e["affected_refs"]),
            "Recheck commencement authority")


def appointments(sources, baseline, intake, events, docs):
    orders = next(a["orders"] for a in baseline["acts"] if a["act"] == ACT)
    by_key = {row["item"]: row for row in orders}
    ctrl = read(ORDERS)["orders"]
    starts = [e for e in events if e["type"] == "coming into force"]
    require(len(events) == 804 and len(starts) == 471 and len(orders) == 8 and
            {e["affecting_act"] for e in starts} == ORDINARY.keys() == by_key.keys() and
            all(e["attributes"]["AffectedExtent"] == "E+W+S+N.I." for e in starts),
            "Check orders, stages or territorial scope")
    record = {}
    for key, (made, maker, n, *anchors) in ORDINARY.items():
        doc, row = sources.document(key, "made"), by_key[key]
        day, = [e.get("Date") for e in doc.root.iter(META + "Made")]
        preamble = text(next(doc.root.iter(LEG + "SecondaryPreamble")))
        require(day == made and maker in preamble and "57" in preamble and TITLE in preamble
                and intake["orders"][key] == {"url": doc.url, "sha256": doc.digest}
                and row["status"] == ("enablingCitationUnresolved" if key == "uksi/2019/819" else "read")
                and (key != "uksi/2019/819" or "52(5) and 57(3) of the " + TITLE in preamble) and row["authority_status"] == "noLaterOrderEffectRecorded"
                and not row["later_order_effects"] and row["order_change_feed"] == ctrl[key]
                and ctrl[key]["complete"] and all(e["type"] == "coming into force" and e["affecting_act"] == key
                                                   for e in changes(sources, ctrl[key], key)), f"Order control {key}")
        docs[key] = doc
        record[key] = {"made": day, "power": preamble, "appointment": witness(doc, f"regulation/{n}", *anchors),
                       "url": doc.url, "feed_stages": sorted({t["day"] for e in starts
                                                             if e["affecting_act"] == key for t in e["stages"]}),
                       "later_order_effects": 0}
    witness(docs["uksi/2019/429"], "regulation/3", "EU trade duties", "immediately after", "section 3")
    for item, n in [("2019/429", 4), ("2019/914", 3), ("2020/97", 4)]:
        witness(docs["uksi/" + item], f"regulation/{n}", "subject to", "TRA")
    d = docs["uksi/2020/1642"]
    for n, phrase in enumerate(["continue to have effect", "has no effect", "subordinate legislation", "EUCL"], 5):
        witness(d, "regulation/" + str(n), phrase)
    witness(d, "regulation/9", "Taxation (Post-transition Period) Act 2020", "not already in force",
            "IP completion day", "other than paragraph 7(3) of Schedule 2")
    return record


def supporting(sources, docs):
    record = {}
    for key, day in DATES.items():
        docs[key] = d = sources.document(key, "enacted")
        require(read_assent(d)["day"] == day, "Check assent of " + key)
    for key in CONTROL_SIS:
        docs[key] = d = sources.document(key, "made")
        feed = feed_for(sources, key)
        require(feed["complete"], "Incomplete controls for " + key)
        effects = changes(sources, feed, key)
        other = [e for e in effects if e["type"] != "coming into force"]
        made, = [e.get("Date") for e in d.root.iter(META + "Made")]
        if key == SPECIAL:
            require(made == "2020-12-15" and len(effects) == 14 and len(other) == 5 and
                    {(e["affected_label"], e["type"]) for e in other} ==
                    {("reg. 1-4", "applied (with modifications)"), ("reg. 2", "words substituted")},
                    "Review SI 2020/1439 reg.5")
        elif key == "uksi/2021/714":
            require([(e["affected_label"], e["type"], e["affecting_act"]) for e in other] ==
                    [("reg. 1", "words substituted", "uksi/2021/779")], "Check displacement of omission")
        elif key == "uksi/2020/1312":
            require(not other and any(e["affected_label"] == "reg. 2" and e["affecting_act"] == "uksi/2020/1641"
                                      for e in effects), "Check VAT omission order")
        else:
            require(not effects, "Changes to " + key)
        record[key] = {"made": made, "url": d.url, "effects": len(effects),
                       "reviewed_changes": sorted(e["id"] for e in other)}
    ia = sources.document(IA, IP)
    witness(ia, "section/4", "where no provision is made", "the day on which the Act receives the Royal Assent")
    witness(ia, "section/5", "words and expressions listed in Schedule 1")
    witness(ia, "section/22", "to any Act passed after the commencement")
    witness(ia, "section/23", "to subordinate legislation made after")
    witness(ia, "schedule/1", "IP completion day", "section 39(1) to (5)")
    witness(docs[WA], "section/39", "31 December 2020 at 11.00 p.m", "at 11.00 p.m. on 31 December 2020")
    witness(docs[WA], "schedule/5/paragraph/12/b", "IP completion day", "section 39(1) to (5)")
    witness(docs[WA], "section/42/6", "31 to 40", "8 and 12(a) and (b)", "day on which this Act is passed")
    witness(docs[EU], "section/25/4", "Minister of the Crown may by regulations appoint")
    witness(docs["uksi/2020/1622"], "regulation/3", "EU(W)A 2018", "IP completion day", "b section 3")
    witness(docs[FUTURE], "section/20/3", "omit section 25", "omit section 26", "omit paragraph 8(2)")
    witness(docs[FUTURE], "section/40/7", "Minister of the Crown may by regulations appoint")
    witness(docs["uksi/2020/1662"], "regulation/2", "IP completion day", "s section 20")
    witness(docs[POST], "section/11", "regulations or order", "Section 6", "Treasury may by regulations")
    witness(docs[POST], "schedule/2/paragraph/10", "omit paragraph (c)", "omit sub-paragraphs (2) and (9)",
            "omit paragraph (k)")
    witness(docs[SPECIAL], "regulation/1/3", "day after the day", "regulation 5")
    witness(docs[SPECIAL], "regulation/5", "paragraph 16 insert", "paragraph 33")
    witness(docs["uksi/2022/109"], "regulation/1", "28th February 2022")
    witness(docs["uksi/2022/109"], "regulation/5", "Omit paragraph 90", "paragraph 158(2)")
    witness(docs["uksi/2020/1312"], "regulation/1", "section 52", "appoint")
    witness(docs["uksi/2020/1312"], "regulation/2", "paragraph 94(4)", "omit paragraph (c)")
    witness(docs["uksi/2020/1641"], "regulation/2", "IP completion day", "Schedule")
    witness(docs["uksi/2020/1641"], "schedule/paragraph/9", "2020/1312")
    witness(docs["uksi/2021/714"], "regulation/10", "Schedule 8 omit paragraph 14")
    witness(docs["uksi/2021/714"], "regulation/1", "1st July 2021")
    witness(docs["uksi/2021/779"], "regulation/1", "11.00 p.m. on 30th June 2021")
    witness(docs["uksi/2021/779"], "regulation/2", "1st July 2021", "1st August 2021")
    witness(docs[FA21], "section/98", "section 42 of TCTA 2018", "deemed always to have had effect")
    witness(docs[FA22], "section/75", "After section 32 of TCTA 2018 insert")
    witness(docs[FA23], "section/317", "Section 24 of TCTA 2018", "determining the value of any goods")
    witness(docs[FA23], "section/318", "paragraph 17 of Schedule 1", "on or after the day", "omit paragraph 90")
    witness(docs[FA26], "section/109", "Section 8 of TCTA 2018", "After subsection (3)", "After subsection (8)")
    for n, p, k, day in [(19, 17, "uksi/2023/918", "25th August 2023"), (20, 3, "uksi/2024/522", "13th May 2024")]:
        witness(docs[FA23], f"schedule/{n}/paragraph/{p}", "day on which this Act is passed",
                "remaining provisions", "Secretary of State may by regulations appoint")
        witness(docs[k], "regulation/2", day, "Schedule " + str(n), "not already in force")
    witness(docs["uksi/2023/918"], "regulation/3", "does not apply", "before the appointed date")
    for key, phrase in {
        "uksi/2020/1622": "25(4)", "uksi/2020/1662": "40(7)", "uksi/2023/918": "17(2)",
        "uksi/2024/522": "3(2)", SPECIAL: "51(1)", "uksi/2022/109": "51(1)", "uksi/2020/1641": "52",
    }.items():
        require(phrase in text(next(docs[key].root.iter(LEG + "SecondaryPreamble"))), f"Power in {key}")
    return record


SCH19 = FA23 + "/schedule/19/paragraph/"
SCH20 = FA23 + "/schedule/20/paragraph/"
S7 = "schedule/7/paragraph/146/1"
OVERRIDES = {
    "section/1/1": (POST + "/section/2/2/a", "existing text becomes subsection (1)"),
    "section/2/1": (POST + "/section/2/3/a", "existing text becomes subsection (1)"),
    **{S7 + suffix: (POST + "/schedule/1/paragraph/10/3/a", "existing text becomes sub-paragraph (1)")
       for suffix in ("", "/a", "/b", "/c")},
    "schedule/4/paragraph/20/1/a": (SCH19 + "4/5/a/i", "become paragraph (a)"),
    "schedule/5/paragraph/19/1/a": (SCH19 + "11/5/a/i", "become paragraph (a)"),
    "schedule/5/paragraph/20/1/a": (SCH19 + "11/7/a/i", "become paragraph (a)"),
    "schedule/5A": (SCH20 + "2", "After Schedule 5 of that Act insert— Schedule 5A"),
}


def inserted(key):
    for stem, subject in (
        (POST + "/section/1", "postTransition"), (POST + "/section/2", "postTransition"),
        (POST + "/schedule/1", "postTransition"), (SPECIAL + "/regulation/5", "specialProcedures"),
        (FA21 + "/section/98", "vatClarification"), (FA22 + "/section/75", "referenceDocuments"),
        (FA23 + "/section/317", "tariffAndDischarge"), (FA23 + "/section/318", "tariffAndDischarge"),
        (FA23 + "/schedule/19", "tradeRemedies"), (FA23 + "/schedule/20", "safeguards"),
        (FA26 + "/section/109", "tariffs"),
    ):
        if under(key, stem):
            return subject
    raise ValueError(f"No reviewed authority for {key}")


def later_paths(docs, revised, additional, events):
    by_ref = defaultdict(list)
    for e in events:
        if e["affecting_act"] in LATER:
            for ref in e["affecting_refs"]:
                by_ref[ref["path"]].append(e)
    source = {key: elem for owner in LATER for key, elem in index_nodes(docs[owner]).items()
              if key in by_ref}
    comments = {e.get("id"): {identifier(t.get("URI")) for t in e.iter() if t.get("URI")} & source.keys()
                for e in revised.root.iter(LEG + "Commentary")}
    blocks = {k: [(trail, child.tag, canonical(child)) for group in el.iter(LEG + "BlockAmendment")
                  for trail, child in numbered(group)] for k, el in source.items()}
    result = {}
    for p, target in additional.items():
        rel = p.removeprefix(ACT + "/")
        if rel in OVERRIDES:
            key, phrase = OVERRIDES[rel]
            require(key in source and phrase in text(source[key]), "Check individually bound address " + p)
            mode = "individual"
        else:
            marker = target.find(LEG + "Pnumber")
            require(marker is not None, f"Missing revised number at {p}")
            refs = {r for x in marker.iter() if x.tag in (LEG + "Addition", LEG + "Substitution")
                    for r in comments[x.get("CommentaryRef")]}
            terms = tuple(rel.split("/"))
            body = canonical(target)
            exact = {r for r in refs for t, tag, wording in blocks[r]
                     if terms[-len(t):] == t and wording == body}
            # The existing conjunction 'or' is outside the insertion in s.317(3).
            if rel == "section/24/1/aa":
                exact = {r for r in refs for t, tag, wording in blocks[r]
                         if t == ("aa",) and wording + "or" == body and r == FA23 + "/section/317/3"}
            require(len(exact) == 1, f"Ambiguous source for {p}: {exact}")
            key, = exact
            mode = "existingOr" if rel == "section/24/1/aa" else "matchingText"
        subject = inserted(key)
        route, basis = SUPPORT[subject]
        stage = {"specialProcedures": "2020-12-16", "vatClarification": IP}.get(subject, TIMES[route])
        evidence = [e for e in by_ref[key] if any(t["day"] == stage for t in e["stages"])]
        require(evidence, f"Check effect stage in {key}")
        result[p] = {"instruction": key, "matched": mode, "stage": stage, "bound": TIMES[route],
                     "subject": "." + subject, "route": route, "basis": f"{key} via {basis}",
                     "effects": sorted(e["id"] for e in evidence)}
    require(Counter(x["matched"] for x in result.values()) ==
            {"matchingText": 499, "existingOr": 1, "individual": 10}, "Revisit wording comparisons")
    return result


def profile_rows():
    # Keep only rows for this Act while checking the actual published dictionary.
    head, rest = gzip.decompress(PROFILES.read_bytes()).split(b',"rows":[', 1)
    rows, tail = rest.split(b'],"profiles":', 1)
    data = json.loads(head + b',"profiles":' + tail)
    pairs = re.findall(rb'\["(ukpga/2018/22/[^"]+)",(\d+)\]', rows)
    selection = {p.decode(): [data["results"][i] for i in data["profiles"][int(code)]] for p, code in pairs}
    require(data["as_of"] == REVIEW and len(selection) == len(pairs) == 3892
            and all(len(group) == len(TERRITORIES) for group in selection.values()), "Profile universe")
    return selection


def transition(row, route, basis, missing):
    prior = "extentUnresolved" if missing else "noWholeAuthorityLocated"
    extent = "unresolvedExtent" if missing else "insidePublishedExtent"
    require(row["act"] == ACT and row["path"].startswith(ACT + "/") and row["territory"] in TERRITORIES
            and row["start"] == [prior] and row["extent_reading"] == extent and row["reported_later_effects"] is True
            and not row["whole_days"] and not row["remainder_days"] and row["ordinary"] == ["startNeedsReview"],
            "Not an eligible unresolved pair")
    return {"act": ACT, "path": row["path"], "territory": row["territory"], "prior": row["start"],
            "start": start(route), "basis": basis + (" (extent in 2018-09-13 edition)" if missing else "")}


def reconcile(first, missing, later, emit):
    groups, routes, prior = Counter(), Counter(), Counter()
    seen, held = set(), {}
    profiles = profile_rows()
    marker = ACT.encode()
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if marker not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            p, t = row["path"], row["territory"]
            require((p, t) not in seen and ((p in first) != (p in later)), f"Invalid or duplicate row for {p}")
            seen.add((p, t))
            old = row["start"][0]
            prior[old] += 1
            require(profiles[p][TERRITORIES.index(t)] ==
                    [old, (row["start"] + [""])[1], row["ordinary"][0], row["edition_reading"], "annual"],
                    f"Updated status for {p}, {t}")
            if p in first:
                subject, route, basis = originals(p)
            else:
                r = later[p]
                subject, route, basis = r["subject"], r["route"], r["basis"]
            if old == "wholeStarted" or route == "assent":
                require(route == "assent" and row["start"] == start("assent"), "Assent result moved")
                continue
            if route == "hold":
                held[p] = {"subject": subject, "reason": basis}
                continue
            emit(transition(row, route, basis, p in missing))
            routes[route] += 1
            groups[subject, route, p in missing] += 1
    require(len(seen) == 4 * (len(first) + len(later)) and prior ==
            {"wholeStarted": 852, "noWholeAuthorityLocated": 14592, "extentUnresolved": 124}, "Annual balance")
    exact = sum(n for k, n in routes.items() if k in EXACT)
    historical = sum(n for (_, _, missing), n in groups.items() if missing)
    require(sum(routes.values()) + 4 * len(held) == 14716, "Open balance")
    return {"prior": dict(prior), "resolved": sum(routes.values()), "counts": {
            "previous_open": 14716, "exact": exact, "by": sum(routes.values()) - exact, "held": len(held) * 4,
            "historical_extent": historical, "later_addresses": len(later), "outside_extent": 0},
            "held": dict(sorted(held.items())), "routes": dict(sorted(routes.items())),
            "groups": [{"subject": s, "route": r, "historical_extent": m, "pairs": n}
                       for (s, r, m), n in sorted(groups.items())]}


def verify(sources, emit):
    require(all(digest(p) == sha for p, sha in PINS.items()), "Annual source receipt changed")
    baseline = read(ANNUAL)
    require(baseline["as_of"] == REVIEW and baseline["ledger_hashes"][LEDGER.name] == PINS[LEDGER] and
            baseline["capture_sha256"] == PINS[INTAKE] and baseline["order_effect_capture_sha256"] == PINS[ORDERS],
            "Annual review changed")
    intake = read(INTAKE)
    capture = intake["acts"][ACT]
    original, early, revised = (sources.document(ACT, version) for version in ("enacted", ASSENT, REVIEW))
    require(capture["title"] == TITLE and all(capture[name]["sha256"] == doc.digest and
            capture[name]["url"] == doc.url for name, doc in [("original", original), ("dated", revised)]),
            "Wrong Act or edition")
    events = changes(sources, capture["effects"], ACT)
    read_base(original, early, revised, events)
    docs = {}
    orders = appointments(sources, baseline, intake, events, docs)
    controls = supporting(sources, docs)
    first, missing, additional = inventory(original, early, revised)
    later = later_paths(docs, revised, additional, events)
    # Pin all 57 official source URLs and SHA-256s as a set, including paginated changes.
    require(hashlib.sha256(json.dumps(sources.used, sort_keys=True).encode()).hexdigest() ==
            "a0ad5f26205d8592b8b4d2f641b55879cafa852f420dfe4658a2e192d42ca0f3", "Official capture changed")
    summary = reconcile(first, missing, later, emit)
    effects = Counter((e["affecting_act"], e["type"]) for e in events)
    return {**summary, "as_of": REVIEW, "act": ACT, "title": TITLE, "assent": ASSENT, "in_force_denominator": None,
            "original_only": sorted(missing), "appointments": orders, "later": later, "controls": controls,
            "effect_inventory": [[o, k, n] for (o, k), n in sorted(effects.items())],
            "dependencies": {str(p): digest(p) for p in FILES}, "sources": dict(sorted(sources.used.items()))}


def proof(inv):
    lines = ["import UKLaw.Legislation.CrossBorderTrade2018",
             "open Std.Time UKLaw.Legislation.CrossBorderTrade2018 UKLaw.Interpretation.ProvisionLifecycle",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             "namespace UKLaw.CheckedCrossBorderTrade2018", f"def snapshot : PlainDate := {day_term(REVIEW)}"]
    for route in sorted(inv["routes"]):
        k, day = start(route)
        day = day_term(day)
        args = f"[{day}] []" if k == "wholeStarted" else f"[] [{day}]"
        lines.extend([f"example : start .{route} = .{k} {day} ∧",
                      f"    readStart snapshot .insidePublishedExtent {args} = start .{route} := by decide +kernel"])
    groups = inv["groups"]
    totals = []
    for i in range(0, len(groups), 40):
        chunk = groups[i:i+40]
        values = [f'  ({r["subject"]}, .{r["route"]}, {str(r["historical_extent"]).lower()}, {r["pairs"]})'
                  for r in chunk]
        lines += [f"private def g{i} : List (Subject × Rule × Bool × Nat) := [",
                  ",\n".join(values), "]",
                  f"example : g{i}.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))",
                  "    = true := by decide +kernel"]
        tally = []
        for expression, test in [
            ("n", lambda r: True), ("if h then n else 0", lambda r: r["historical_extent"]),
            ("match start r with | .wholeStarted _ => n | _ => 0", lambda r: r["route"] in EXACT),
            ("match start r with | .fullyStartedBy _ => n | _ => 0", lambda r: r["route"] not in EXACT),
        ]:
            count = sum(r["pairs"] for r in chunk if test(r))
            tally.append(count)
            pattern = ("_, r, _, n" if "start r" in expression else
                       "_, _, h, n" if "if h" in expression else "_, _, _, n")
            lines += [f"example : (g{i}.map (fun ({pattern}) => {expression})).sum = {count} := by decide +kernel"]
        totals.append(tally)
    for i, count in enumerate([14596, 44, inv["counts"]["exact"], inv["counts"]["by"]]):
        lines += ["example : " + " + ".join(str(t[i]) for t in totals) + f" = {count} := by decide +kernel"]
    for subject in sorted({v["subject"] for v in inv["held"].values()}):
        lines.append(f"example : rule ({subject}) = .hold := by decide +kernel")
    lines += ["""
example : rule (.scheduleNo 7 9) = .ip ∧ rule (.scheduleNo 7 90) = .hold ∧
    rule (.scheduleNo 7 0) = .hold := by decide +kernel
example : rule (.sectionNo 41) = .ip ∧ rule (.sectionNo 43) = .ip ∧
    rule (.scheduleNo 8 14) = .vat14 := by decide +kernel
example : rule (.scheduleNo 4 29) = .dumping ∧ rule (.scheduleNo 5 29) = .remediesLast ∧
    rule (.scheduleNo 5 22) = .remedies22 := by decide +kernel
example : 14596 + 120 = 14716 ∧ 14716 + 852 = 3892 * 4 := by decide +kernel

open Liability

example : review none = none ∧
    review (some ⟨.free, 3, some 6, true, []⟩) = some [.freeAcceptance 6] ∧
    review (some ⟨.free, 3, none, true, []⟩) = some [] := by decide +kernel
example : review (some ⟨.storage, 5, none, true,
    [.declarationOrSch2 10 false, .otherOfficerRequirement 5]⟩) = some [] := by decide +kernel
example : review (some ⟨.transit, 5, some 6, true, [.declarationOrSch2 10 false,
    .otherOfficerRequirement 11, .declarationOrSch2 8 true]⟩) =
    some [.firstFailure 8] := by decide +kernel
example : review (some ⟨.inward, 5, none, false, [.otherOfficerRequirement 7]⟩) =
    some [.noEntitlement 5, .firstFailure 7] := by decide +kernel
example : review (some ⟨.temporaryAdmission, 5, some 8, true, [.otherOfficerRequirement 10]⟩) =
    some [.reducedAcceptance 8, .furtherWithCredit 10] := by decide +kernel
example : review (some ⟨.authorisedUse, 5, some 8, false, []⟩) =
    some [.normalAcceptance 8] := by decide +kernel
example : review (some ⟨.authorisedUse, 5, some 3, true, []⟩) = none ∧
    review (some ⟨.temporaryAdmission, 1, some 4, true,
      [.otherOfficerRequirement 8, .otherOfficerRequirement 9]⟩) = none := by decide +kernel
example : withinCap 500 [200, 300] ∧ ¬withinCap 500 [200, 301] := by decide +kernel

end UKLaw.CheckedCrossBorderTrade2018
"""]
    return "\n".join(lines)


def report(inv):
    count = inv["counts"]
    return f"""# Taxation (Cross-border Trade) Act 2018

Historical commencement for [2018 c.22](https://www.legislation.gov.uk/ukpga/2018/22/enacted), checked against
the {REVIEW} edition. Each entry is one statutory address in one of England, Wales, Scotland or Northern Ireland.

| Prior open entries | Whole start on a named date | Fully started by a date | Still open |
|---:|---:|---:|---:|
| {count['previous_open']:,} | {count['exact']:,} | {count['by']:,} | {count['held']:,} |

The {inv['resolved']:,} positive findings concern the start of the provision at that address. They leave the
annual flag for later effects in place. The 852 starts already recorded on Royal Assent are untouched.
No territory is excluded. The assent edition and the dated edition give UK-wide published extents.
The 3,382 original and 3,861 dated addresses overlap at 3,351. Of 31 original-only addresses, the 11
within the 2019 trade remedies appointment have all four extents recovered from matching historical text.
The others remain open. Customs territory, type of movement, event date and individual application
require separate analysis. A parent date concerns the provision in its then-operative form.

## Appointment evidence

[Section 57](https://www.legislation.gov.uk/ukpga/2018/22/section/57/enacted) splits functions between the
Secretary of State and the Treasury. The review checks the making clauses and effect histories of all
eight instruments. A qualified start, such as regulation-making or public notice powers in Part 1, cannot
supply an exact day for the whole provision. Clock times below are preserved when the ledger stores a calendar day.

| Authority | Reading |
|---|---|
| [SI 2018/1362 reg 2](https://www.legislation.gov.uk/uksi/2018/1362/regulation/2/made) | Schedule 8 paragraph 14 started 16 December 2018. Paragraph 1 and section 43 started only to that extent. |
| [SI 2019/69 reg 2](https://www.legislation.gov.uk/uksi/2019/69/regulation/2/made) | Sections 10 and 15 and Schedule 3 started 23 January 2019. |
| [SI 2019/104 reg 2](https://www.legislation.gov.uk/uksi/2019/104/regulation/2/made) | Section 41(2)(b) on 28 January 2019 for a limited postal VAT purpose. |
| [SI 2019/429 regs 2–4](https://www.legislation.gov.uk/uksi/2019/429/made) | Section 13 and Schedules 4 and 5, with four paragraphs excluded, at 11.59 am on 4 March 2019. Paragraph 1 of Schedule 7 follows a separate trigger below. |
| [SI 2019/819 reg 2](https://www.legislation.gov.uk/uksi/2019/819/regulation/2/made) | Schedule 7 paragraphs 16(2)(a) and 16(3) by 8 April 2019. The preamble expressly cites s.57(3), resolving a missed enabling citation. The linked paragraphs 16(1), 3 and section 29(1) are qualified. |
| [SI 2019/914 regs 2–3](https://www.legislation.gov.uk/uksi/2019/914/made) | Schedule 4 paragraph 30 and Schedule 5 paragraph 29 at 11.59 pm on 7 May 2019. |
| [SI 2020/97 regs 3–4](https://www.legislation.gov.uk/uksi/2020/97/made) | Both paragraphs 22 on 30 January 2020, completing the original Schedules 4 and 5. Transitional modifications applied pending establishment of the Trade Remedies Authority. |
| [SI 2020/1642 regs 4–9](https://www.legislation.gov.uk/uksi/2020/1642/made) | Remaining Parts 1, 3 and 4 by IP completion, except Schedule 7 paragraph 90. Regulations 5–8 preserve or modify particular applications, including Channel Islands movements, earlier events, subordinate legislation and EU rules. |

[2020 c.1 s.39](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted) fixes IP completion at
11 pm on 31 December 2020. Schedule 5 paragraph 12(b) supplies the Interpretation Act definition.
For EU trade duties, SI 2019/429 reg 3 follows the start of 2018 c.16 s.3 immediately, under
[SI 2020/1622 reg 3(b)](https://www.legislation.gov.uk/uksi/2020/1622/regulation/3/made).
The day is an upper bound with no claim of a midnight start.

## Boundaries and changes

* Schedule 7 paragraph 90 was excluded. Its subsequent omission cannot establish commencement.
  Hold both the paragraph and the whole Schedule. SI 2022/109 reg 5 is recorded as unapplied in
  the effects feed, including the additional letters (e) and (f) in paragraph 158(2). Those letters
  are absent from this dated inventory. Finance (No. 2) Act 2023 s.318(4) also omits paragraph 90.
* Hold sections 25 and 26 and Schedule 7 paragraph 8(2) where the appointment coincides with
  [2020 c.29 s.20(3)](https://www.legislation.gov.uk/ukpga/2020/29/section/20/enacted)
  under SI 2020/1662 reg 2(s). Hold three superseded labels at Schedule 7 paragraph 146
  and five Schedule 8 omissions under 2020 c.26 Schedule 2 paragraph 10 and SI 2020/1312
  reg 2 with SI 2020/1641 reg 2 and Schedule paragraph 9.
* Schedule 8 paragraph 14 has a distinct earlier start. SI 2021/714 reg 10 later omits it.
  SI 2021/779 reg 2 moved that instrument's scheduled start from 1 July to 1 August 2021.
  The historical result is independent of the continuing effect of that omission.
* All 510 dated-only addresses have an amending instruction. The reader matches normalized text
  at 499 numbered insertions, accounts for an existing conjunction at section 24(1)(aa), and
  checks ten renumberings or Schedule-root records individually. SI 2020/1439 reg 5 took effect
  on 16 December 2020 under reg 1(3)(c), with an outer limit for the target under SI 2020/1642.
  That limit falls within s.51(5)'s 28-day period. This study makes no general finding about
  parliamentary approvals or continuing validity.
* For [2020 c.26](https://www.legislation.gov.uk/ukpga/2020/26/enacted), s.11 and SI 2020/1642
  reg 9 cover the relevant amendments by IP completion. The exception for Schedule 2 paragraph 7(3)
  is outside these insertions. For the 2021 change to s.42(4A), retrospective effect is distinct
  from the conservative 2021 assent bound. Finance Acts 2022 s.75, 2023 (No.2) ss.317–318
  and 2026 s.109 use the general start under Interpretation Act 1978 s.4(b), with s.318(3)
  governing which declarations are caught. The 2023 Schedules 19 and 20 have split starts
  completed by SI 2023/918 on 25 August 2023 and SI 2024/522 on 13 May 2024. The former
  preserves specified investigations. No future stage is inferred from an empty date.

## Import duty on declared goods

The Lean model checks the base rule in [section 4](https://www.legislation.gov.uk/ukpga/2018/22/section/4),
with the special procedures in s.3(4) and the additional-charge ceiling in s.19(5)(b).
For example, consider transit declared at time 5. A breach of a declaration term outside the
effective procedure at time 10 does not qualify under s.4(6)(a). A separate officer requirement
breached at time 11 can qualify under s.4(6)(b). If a qualifying breach also occurred at time 8,
the first event is 8 regardless of input order. Lean proves the earliest-event property and checks
the counterexamples in Checked.lean.

Facts are supplied for chargeable goods under the base rule. Missing facts and unsupported
chronologies remain undecided. Trigger records identify independent grounds without summing
liabilities. For authorised use and temporary admission the model accepts at most one qualifying
breach after or at acceptance. It leaves the quantum of credit open. It does not determine
territorial applicability, special modifications, goods status, entitlement, liability for
undeclared goods, who pays, reliefs or the tax amount.

## Replay

Run `lake build UKLaw.Legislation.CrossBorderTrade2018` and
`python -m audit.cross_border_trade_2018 --expect {OUTPUT}` with the pinned official cache.
The receipt records the 804 effects by instrument and type, including 471 commencement records,
the independent order checks, later target links and the unresolved addresses.
Python verifies the source readings and the territory ledger. Lean checks the classified scopes,
date outcomes, counts and substantive rules. Neither step establishes a count of provisions in force.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            data = verify(OfficialSources(CACHE / "official", offline=True, timeout=90), emit)
        (work / "Checked.lean").write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(data))
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])

