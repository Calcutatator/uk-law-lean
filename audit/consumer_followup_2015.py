"""Reconstruct selected historical starts from the Consumer Rights Act and its orders."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import consumer_goods as goods
from . import provision_assessment as audit
from .bulk_inputs import digest
from .primary_cohort import enabling_sources
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources

ROOT = goods.OUTPUT.parent
PARENT = ROOT / "provision-assessment"
OUTPUT = ROOT / "consumer-followup"
ACT = goods.CRA
MAIN = goods.START
AMENDMENT = goods.AMENDMENT
AS_OF = goods.AS_OF
ASSENT = "2015-03-26"
MAIN_DAY = "2015-10-01"
TRANSPORT = "2016-10-01"
ENGLAND = "uksi/2015/965"
WALES = "wsi/2015/1904"
REVOKED = "wsi/2015/1831"
EDUCATION = "uksi/2015/1575"
WELSH_EDUCATION = "wsi/2015/1605"
LIMITED = "uksi/2015/1333"
COMPETITION = "uksi/2015/1584"
OPEN = {"extentUnresolved", "noWholeAuthorityLocated"}
UK = "E+W+S+N.I."
EWN = "E+W+N.I."
GB = "E+W+S"
EW = "E+W"
S = "S"
MODEL = Path("UKLaw/Interpretation/ProvisionLifecycle.lean")
DOCUMENTS = {
    PARENT / "coverage.json": "24c9fe04aa4d83cedd4446e73a3f0d0e6608fc0df7e037279e68cc20f0191d65",
    goods.OUTPUT / "sources.json": "8678fb1e78879a7ca80e5e698fc095d1cd48c847527d8f1fa47e253303bd3481",
}
# Each entry fixes an edition date and the SHA-256 of that whole publication.
TARGETS = {
    "ukpga/1973/13": ("2015-10-01", "d002924e595722338d027af0fa0c5c5aacdd83e626b604f187f800098e4f18af"),
    "ukpga/1974/39": ("2015-09-30", "8c67ae6ca306ce14c796a1f8c9d2018b75a7d0b557172bb56d24018a935b0848"),
    "ukpga/1977/50": ("2015-10-01", "b555e807343faa72eb0046ab405d8b1ce673eaf77b4a7d8f257e28eb9bccf4d4"),
    "ukpga/1979/54": ("2015-10-01", "5586e1ced64f1deb39fe243263e6bf21e9820eb8e8399e686b2ccb8cc502fd74"),
    "ukpga/1982/29": ("2015-10-01", "8428bf7fe6e3823dff1ebdb6d37abdfab208b25ba3db2945a48209dd5752f87e"),
    "ukpga/1985/72": ("2015-10-01", "c6b3b15094f495741fa4f2b9a448a3365bf7cbce3753c11c68405fd02a7e7041"),
    "ukpga/1987/43": ("2015-09-30", "65374b5043650c36ed7af134ea55d6b5eb32683469c8d1bab438d16117093a05"),
    "ukpga/1993/11": ("2015-09-30", "61448c6373c985e20aa498d8556cdb63f0b84906d7c92bd10ff543f6eaeab553"),
    "ukpga/1996/23": ("2015-09-30", "607b56d2e895f3b9c0a79e3e1d65cba46c6741a467b89e5468f0ff2319a0a3d3"),
    "ukpga/1998/41": ("2015-10-01", "a590b45846ff46c98cad7f0cc12c82ebcc95c83ca74e3645bf5bfbc906393225"),
    "ukpga/2001/16": ("2015-10-01", "05293dce254db45b8abce990d1233f09cdb7393b8ac7c8965856d5baffe85379"),
    "ukpga/2002/40": ("2015-10-01", "edf3b4c532a51e948966e92bce0c82ee9cc01903655b9985a27ff33dd802ca52"),
    "ukpga/2003/21": ("2015-09-30", "e6d735259b624868c3c7e7ac1e7398d3d855341c69c88f1a18d010e614e9b181"),
    "ukpga/2004/8": ("2015-09-01", "28f0e6ff3fd1fa43611589145f766ad165a4d5b350973f9622123656f37d0752"),
    "uksi/2015/1630": ("2016-03-22", "0151c156bf41c1806855324c54897d64d8182bd6e1db54f001b68469b604aa75"),
}
ORDERS = {
    ENGLAND: ("100(3)(a)", "2015-03-26"),
    LIMITED: ("100(5)", "2015-05-21"),
    EDUCATION: ("100(3)(a)", "2015-07-22"),
    COMPETITION: ("100(5)", "2015-08-02"),
    MAIN: ("100(5)", "2015-08-27"),
    WELSH_EDUCATION: ("100(3)(b)", "2015-08-10"),
    REVOKED: ("100(3)(b)", "2015-10-21"),
    WALES: ("100(3)(b)", "2015-11-11"),
}
# The reader checks the named paragraphs, orders, enabling powers and limiting words.
PASSAGES = {
    ACT: {
        "section-99-1": ("amendment, repeal or revocation", "same extent as the provision concerned"),
        "section-99-2": ("Section 27 extends only to Scotland",),
        "section-99-3": ("Chapter 3 of this Part extends only to England and Wales",),
        "section-99-4": ("Subject to that", "England and Wales, Scotland and Northern Ireland"),
        "section-100-1": ("come into force on the day on which this Act is passed",),
        "section-100-2-a": ("section 48(5) to (8)",),
        "section-100-2-b": ("Chapter 3 of this Part in so far as", "powers to make regulations"),
        "section-100-2-c": ("section 88(5) to (11)",),
        "section-100-2-d": ("this Chapter",),
        "section-100-2-e": ("paragraph 12 of Schedule 5",),
        "section-100-3": ("Chapters 3 and 4 of this Part", "England", "Secretary of State", "Wales", "Welsh Ministers"),
        "section-100-4": ("Chapter 5 of this Part", "two months beginning with the day"),
        "section-100-5": ("other provisions", "Secretary of State may appoint by order"),
        "section-100-6": ("different days for different purposes",),
        "section-89": ("Higher Education Act 2004", "section 11", "section 12"),
        "section-79-2": ("only in relation to conduct", "after the commencement"),
        "section-93-10": ("Schedule 10", "has effect"),
    },
    ENGLAND: {
        "article-1-2": ("England only",),
        "article-2": ("27th May 2015", "Chapter 3 of Part 3, insofar as it is not already in force",
                      "section 77 and Schedule 5 insofar as they relate to Chapter 3", "Schedule 9"),
    },
    LIMITED: {"article-2": ("27th May 2015", "section 77 and Schedule 5 insofar as they relate to Chapter 5",
                             "to the extent that they are not already in force", "section 82")},
    EDUCATION: {
        "article-1-2": ("England only",),
        "article-2": ("Chapter 4 of Part 3", "1st September 2015"),
        "article-3": ("qualifying complaint", "continues on or after it"),
    },
    WELSH_EDUCATION: {
        "article-1-2": ("Wales only",),
        "article-2": ("Section 89", "1 September 2015"),
        "article-3": ("qualifying complaint", "continues on or after it"),
    },
    COMPETITION: {
        "article-3": ("Section 81", "3rd August 2015", "so far as it relates", "purposes of making regulations or guidance",
                      "paragraph 12", "paragraph 18", "paragraphs 20 to 22", "paragraphs 28 to 35"),
    },
    REVOKED: {"article-1-2": ("in relation to Wales",),
              "article-2": ("Chapter 3 of Part 3", "21 October 2015", "not already in force"),
              "article-3": ("Schedule 9", "21 October 2015")},
    WALES: {"article-1-2": ("in relation to Wales",),
            "article-2": ("Chapter 3 of Part 3", "23 November 2015", "not already in force"),
            "article-3": ("Schedule 9", "23 November 2015"),
            "article-4": ("(Commencement No. 2) (Wales) Order 2015 is revoked",)},
    MAIN: {
        "article-1": ("comes into force on 1st October 2015",),
        "article-3": ("come into force on 1st October 2015", "subject to article 4", "savings in articles 6 to 8"),
        "article-3-a": ("sections 1 to 47",),
        "article-3-b": ("section 48(1) to (4)",),
        "article-3-c": ("sections 49 to 76",),
        "article-3-d": ("section 77", "to the extent not already in force"),
        "article-3-e": ("sections 78 to 80",),
        "article-3-f": ("section 81", "to the extent not already in force"),
        "article-3-g": ("Schedules 1 to 4",),
        "article-3-h": ("Schedule 5", "to the extent not already in force"),
        "article-3-i": ("Schedules 6 and 7",),
        "article-3-j": ("Schedule 8", "to the extent not already in force"),
        "article-4": ("contract to supply a consumer transport service", "6th April 2016",
                      "section 48(1) to (4)", "sections 49 to 59", "paragraphs 2 to 6, 10 to 17 and 21 to 27 of Schedule 4"),
        "article-6": ("do not apply to", "6th April 2016", "continue to have effect"),
        "article-7": ("amendments made by section 80", "do not apply"),
        "article-8": ("do not affect the continuity of the law", "as if Schedule 6 to the Act were not in force"),
    },
    AMENDMENT: {"article-2-2": ("In article 4", "heading and in the opening words", "substitute “1st October 2016”"),
                "article-2-3": ("In article 6", "sub-section (2)", "substitute “1st October 2016”")},
}


def element(doc, label):
    found = doc.root.findall(f".//*[@id='{label}']")
    require(len(found) == 1, f"Missing or ambiguous address {doc.url} {label}")
    return found[0]


def check(doc, tests):
    saved = {}
    for label, snippets in tests.items():
        words = " ".join(text(p) for p in element(doc, label).iter(LEG + "Text"))
        require(all(fragment in words for fragment in snippets), f"Unexpected text {doc.url} {label}")
        saved[label] = words
    return saved


def edition(doc, owner, day):
    view = audit.edition(doc.root)
    require(view and view["act"] == owner and view["scope"] == "whole" and view["language"] == "en"
            and view["edition_selector"] == day and not view["extent_selector"], f"Wrong selector {doc.url}")


def verify_targets(sources):
    docs = {}
    for owner, (day, sha) in TARGETS.items():
        doc = sources.document(owner, day)
        require(doc.digest == sha, f"Reviewed publication changed {owner}")
        edition(doc, owner, day)
        docs[owner] = doc
    return docs


# Reviewed amending roots. Each entry binds a section or each consecutive paragraph
# to the named target provisions. A shared scope requires uniform target extent.
# A section number beginning with @ names a Schedule in the receiving enactment.
# No commencement dates are inferred from target metadata.
LINKS = (
    # Consumer Rights Act section, or Schedule / first paragraph, receiving Act,
    # section numbers (commas indicate one joint target), expected published extent.
    (80, 0, "2003/21", "120,121,123", UK),
    (89, 0, "2004/8", "11,12", EW),
    (1, 3, "1973/13", "10", UK),
    (1, 4, "1973/13", "11A", EWN),
    (1, 5, "1973/13", "12A", S),
    (1, 6, "1973/13", "14 15", UK),
    (1, 9, "1979/54", "1", UK),
    (1, 10, "1979/54", "11", EWN),
    (1, 11, "1979/54", "12 13 14 15", UK),
    (1, 15, "1979/54", "15A", EWN),
    (1, 16, "1979/54", "15B", S),
    (1, 17, "1979/54", "20 29 30 31 32 33 34 35 35A 36 48A,48B,48C,48D,48E,48F 51 52", UK),
    (1, 30, "1979/54", "53", EWN),
    (1, 31, "1979/54", "53A", S),
    (1, 32, "1979/54", "54 55", UK),
    (1, 35, "1979/54", "61 62", UK),
    (1, 39, "1982/29", "1 4 5A 6 9 10A", EWN),
    (1, 45, "1982/29", "11A 11D 11F 11G 11J", S),
    (1, 50, "1982/29", "11M,11N,11P,11Q,11R,11S", UK),
    (1, 51, "1982/29", "12", EWN),
    (1, 52, "1982/29", "18", UK),
    (4, 3, "1977/50", "1 2 3 4 5 6 7 9 12 13 14", EWN),
    (4, 14, "1977/50", "15 16 17 18 19 20 21 22 25", S),
    (4, 23, "1977/50", "26 27 28", UK),
    (4, 26, "1977/50", "@1", EWN),
    (4, 27, "1977/50", "@2", UK),
    (4, 31, "1996/23", "89 90 91", UK),
    (4, 35, "2002/40", "@15", UK),
    (6, 13, "1974/39", "161 162 163 164 165 @1", UK),
    (6, 29, "1985/72", "38 42 79 80 80 81 84 @11", GB),
    (6, 38, "1987/43", "27 28 29 30 31 32 33 34 44", UK),
    (6, 52, "1993/11", "30", UK),
    (6, 55, "1993/11", "49 56 58", GB),
    (6, 62, "2001/16", "57 65 66", UK),
    (6, 66, "2001/16", "@2", UK),
    (6, 68, "2002/40", "224 225 226 227 227A 227B 227C 227D 227E 227F 228 228 236 @14", UK),
    (7, 2, "2002/40", "210 211 213 214 217 219 219 220 229", UK),
    (8, 4, "1998/41", "47A 47B 47B 47C 47D 49 49 49A 49B 58 58A 59 71 @8", UK),
    (8, 19, "2002/40", "14 15 16", UK),
    (8, 22, "2002/40", " ".join(["@4"] * 15), UK),
)
EXTENT_LAW = {
    "2004/8": ("section-53", ("extends to England and Wales only", "Part 1", "section 45")),
    "1982/29": ("section-20-6", ("Part IA, which extends only to Scotland",
                              "extends to Northern Ireland", "Parts I and II do not extend to Scotland")),
    "1977/50": ("section-32", ("Part I of this Act extends to England and Wales and to Northern Ireland",
                              "does not extend to Scotland", "Part II of this Act extends to Scotland only",
                              "This Part of this Act extends to the whole of the United Kingdom")),
    "1974/39": ("section-193", ("extends to Northern Ireland",)),
    "1985/72": ("section-95", ("except as provided in that Schedule", "shall not extend to Northern Ireland")),
    "1987/43": ("section-49", ("shall extend to Northern Ireland with the exception", "Part 1")),
    "1993/11": ("section-68", ("section 30", "otherwise this Act does not extend to Northern Ireland")),
    "1996/23": ("section-108", ("extend to England and Wales", "to Northern Ireland",
                                "Sections 89, 90 and 91", "extend to Scotland")),
    "1998/41": ("section-76", ("extends to Northern Ireland",)),
    "2001/16": ("section-138", ("extend to the United Kingdom", "Part 2")),
    "2002/40": ("section-280", ("Otherwise, this Act extends to England and Wales, Scotland and Northern Ireland",)),
    "2003/21": ("section-411-5", ("extends to Northern Ireland",)),
}
RECEIVING_ACTS = {
    1: {1: "1973/13", 8: "1979/54", 37: "1982/29"},
    4: {2: "1977/50", 30: "1996/23", 35: "2002/40"},
    6: {12: "1974/39", 28: "1985/72", 37: "1987/43", 51: "1993/11", 61: "2001/16", 67: "2002/40"},
    7: {1: "2002/40"},
    8: {1: "1998/41", 18: "2002/40"},
}


def target_extent(doc, parents, label):
    """Use one unambiguous target and reject locally narrower or alternate versions."""
    node = element(doc, label)
    ancestor = node
    extent = None
    while ancestor is not None:
        extent = extent or ancestor.get("RestrictExtent")
        require(not ancestor.get("AltVersionRefs"), f"Alternate version {doc.url} {label}")
        ancestor = parents.get(ancestor)
    require(extent and all(p.get("RestrictExtent", extent) == extent and not p.get("AltVersionRefs")
                           for p in node.iter()), f"Mixed extent or alternate text {doc.url} {label}")
    return extent


def express_part(key, n, doc, targets, extent):
    """Prove the receiving sections are in the Part governed by the express rule."""
    if key == "2004/8":
        part, zone = "2", EW
    elif key == "1977/50" and n <= 22:
        part, zone = ("I", EWN) if n <= 13 else ("II", S)
    elif key == "1982/29" and n != 52:
        part, zone = (("I", EWN) if n <= 44 else ("IA", S) if n <= 49 else
                      ("1B", UK) if n == 50 else ("II", EWN))
    else:
        return None
    parent = "part-" + part
    members = {node.get("id") for node in element(doc, parent).iter(LEG + "P1")}
    require(zone == extent and set(targets) <= members, f"Receiving Part differs {key} {n}")
    return parent


def target_table(original, docs):
    rules = {}
    parents = {key: {c: p for p in doc.root.iter() for c in p} for key, doc in docs.items()}
    for key, (clause, test) in EXTENT_LAW.items():
        check(docs["ukpga/" + key], {clause: test})
    for number, first, key, labels, expected in LINKS:
        owner = "ukpga/" + key
        for offset, label in enumerate(labels.split()):
            n = first + offset
            base = f"schedule/{number}/paragraph/{n}" if first else f"section/{number}"
            src = element(original, base.replace("/", "-"))
            host = base
            if first:
                groups = RECEIVING_ACTS[number]
                start = max(i for i in groups if i <= n)
                require(groups[start] == key, f"Receiving Act differs for {base}")
                host = f"schedule/{number}/paragraph/{start}"
            title = docs[owner].root.findtext(".//{http://purl.org/dc/elements/1.1/}title")
            require(title and title in text(element(original, host.replace("/", "-"))),
                    f"Missing receiving title at {host}")
            targets = [("schedule-" + a[1:] if a.startswith("@") else "section-" + a) for a in label.split(",")]
            anchors = targets
            if base == "schedule/6/paragraph/36":
                require("paragraph 21(2)(b) of Schedule 11" in text(src), "Target in Sch.11 changed")
                targets = ["schedule-11-paragraph-21-2-b"]
            # Where an instruction creates a new section or paragraph, check its
            # extent as well as that of the insertion point or surrounding Schedule.
            prefix = targets[0] + "-paragraph-" if targets[0].startswith("schedule-") else "section-"
            inserted = [prefix + text(q.find(LEG + "Pnumber")) for q in list(src.iter(LEG + "P1"))[1:]]
            extents = {target_extent(docs[owner], parents[owner], ident) for ident in targets + inserted}
            require(extents == {expected}, f"Incorrect target extent for {base}: {extents}")
            # A reference to a Part, or a paragraph under the anchor for Schedule 4,
            # need not spell out the section or Schedule number being checked.
            special = {"schedule/1/paragraph/27": "Omit Part 5A", "schedule/1/paragraph/50": "Omit Part 1B"}
            anchor = base
            if number == 8 and 23 <= n <= 36:
                anchor = "schedule/8/paragraph/22"
            if base in special:
                require(special[base] in text(src), f"Missing Part repeal {base}")
            else:
                clause = text(element(original, anchor.replace("/", "-")))
                for ident in anchors:
                    kind, token = ident.split("-")
                    require(re.search(rf"\b{kind} {token}\b", clause, re.IGNORECASE) is not None,
                            f"Unverified target of {base}: {ident}")
            part = express_part(key, n, docs[owner], targets, expected)
            require(base not in rules, f"Repeated target {base}")
            rules[base] = {"target": owner, "ids": targets, "sourceAnchor": anchor, "extent": expected,
                           "titleAnchor": host, "nestedProvisionIds": inserted,
                           "extentSection": EXTENT_LAW[key][0] if key in EXTENT_LAW else None,
                           "targetPart": part, "explicitExclusions": part is not None and expected != UK}
    return rules


def read(path):
    return json.loads(path.read_bytes())


def rows(name):
    with gzip.open(PARENT / f"{name}.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            if record.get("act", record.get("record", {}).get("affected_act")) == ACT:
                yield record


def inputs():
    pins = dict(DOCUMENTS)
    for path, sha in pins.items():
        require(digest(path) == sha, f"Unreviewed source snapshot {path}")
    receipt = read(PARENT / "coverage.json")
    require(receipt["as_of"] == AS_OF, "Wrong cohort snapshot")
    pins[ROOT / "original-commencement-capture.json"] = receipt["capture_sha256"]
    pins[ROOT / "order-changes.json"] = receipt["order_effect_capture_sha256"]
    for file in ("lifecycle", "provisions", "changes"):
        name = f"{file}.jsonl.gz"
        pins[PARENT / name] = receipt["ledger_hashes"][name]
    for path, sha in pins.items():
        require(digest(path) == sha, f"Changed evidence {path}")
    return receipt, {str(p): sha for p, sha in pins.items()}


def effect_summary(row):
    return {"id": row["id"], "target": row["affected_label"], "type": row["type"],
            "source": row["affecting_act"], "clause": row["affecting_label"],
            "reportedTerritories": audit.geography(row["attributes"]),
            "stages": [s["day"] or "undated" for s in row["stages"]]}


def review_effects(sources, feed):
    effects = changes(sources, feed, ACT)
    starts = [e for e in effects if e["type"] == "coming into force"]
    later = [e for e in effects if e["type"] != "coming into force"]
    require(len(starts) == 564 and {e["affecting_act"] for e in starts} == ORDERS.keys(),
            "Appointment history changed")
    captured = list(rows("changes"))
    require(len(later) == 271 and {r["id"]: r for r in later} ==
            {r["record"]["id"]: r["record"] for r in captured}, "Later effects changed")
    pending = [effect_summary(r["record"]) for r in captured if r["target_basis"] == "unresolved"]
    early = [effect_summary(r) for r in later if any(s["day"] and s["day"] <= TRANSPORT for s in r["stages"])]
    require(len(pending) == 24 and len(early) == 8 and
            {r["source"] for r in early} == {ACT, "uksi/2015/1682", "uksi/2015/1726",
                                             "uksi/2015/1640", "ukpga/2016/22"}, "Reassess earlier changes")
    return {"feed": feed, "appointmentRecords": len(starts), "otherRecords": len(later),
            "unresolvedTargets": pending, "datedChangesThroughTransportStart": early}


WELSH = {
    WELSH_EDUCATION: ("949ad4757de123b6fc4a1778f898233e03b8f4c68b8e8bba6c3cbac04b3e3d09", {
        "article-1-2": ("gymwys o ran Cymru yn unig",),
        "article-2": ("adran 89", "i rym ar 1 Medi 2015"),
        "article-3": ("cwyn gymhwysol", "yn parhau ar y dyddiad hwnnw neu ar ei ôl"),
    }),
    REVOKED: ("66c53b54ba80506ea851053b7bc4b28c6a8f32f037ea2d136089c2f9e3bb0bd5", {
        "section-1-2": ("gymwys o ran Cymru",),
        "section-2": ("Pennod 3 o Ran 3", "21 Hydref 2015", "nad yw eisoes mewn grym"),
        "section-3": ("Atodlen 9", "21 Hydref 2015", "nad yw eisoes mewn grym"),
    }),
    WALES: ("3e117948d38f7e38419e2a9097d6a7268231ad58c83086e140af90b374df4706", {
        "section-1-2": ("gymwys o ran Cymru",),
        "section-2": ("Pennod 3 o Ran 3", "23 Tachwedd 2015", "nad yw eisoes mewn grym"),
        "section-3": ("Atodlen 9", "23 Tachwedd 2015", "nad yw eisoes mewn grym"),
        "section-4": ("(Cychwyn Rhif 2) (Cymru) 2015 wedi ei ddirymu",),
    }),
}


def welsh_appointment(sources, key, made):
    sha, clauses = WELSH[key]
    doc = sources.document(key, "made/welsh")
    citation, _ = enabling_sources(doc)
    require(doc.digest == sha and doc.root.get("{http://www.w3.org/XML/1998/namespace}lang") == "cy"
            and doc.root.get("DocumentURI") == f"http://www.legislation.gov.uk/{key}/made/welsh"
            and doc.root.find(".//" + META + "Made").get("Date") == made and
            "100(3)(b) o Ddeddf Hawliau Defnyddwyr 2015" in citation, f"Welsh edition differs for {key}")
    return {"url": doc.url, "sha256": sha, "enabling": citation, "articles": check(doc, clauses)}


def appointments(sources, capture, entry):
    documents = {}
    evidence = {}
    controls = read(ROOT / "order-changes.json")["orders"]
    roster = {a["item"]: a for a in entry["orders"]}
    require(len(entry["orders"]) == len(ORDERS) and roster.keys() == ORDERS.keys(), "Order list changed")
    effects = []
    for key, (power, made) in ORDERS.items():
        row = roster[key]
        pin = capture["orders"][key]
        require(row["parent"] == ACT and row["status"] == "read" and row["original"] == pin
                and row["order_change_feed"] == controls[key], f"Unverified appointment {key}")
        doc = audit.pinned(sources, pin)
        documents[key] = doc
        enabling, owners = enabling_sources(doc)
        require(owners == [ACT] and power in enabling.replace(" ", "")
                and row["made"] == made == doc.root.find(".//" + META + "Made").get("Date"),
                f"Power or making date changed {key}")
        observed = changes(sources, controls[key], key)
        other = [e for e in observed if e["type"] != "coming into force"]
        require(other == row["later_order_effects"], f"Differing effects {key}")
        evidence[key] = {**pin, "enabling": enabling, "made": made, "articles": check(doc, PASSAGES[key]),
                         "changes": controls[key], "otherEffects": [effect_summary(e) for e in other]}
        if key in WELSH:
            evidence[key]["welsh"] = welsh_appointment(sources, key, made)
        for e in other:
            stage, = e["stages"]
            require(stage["qualification"] == "whole" and stage["attributes"]["Applied"] == "true",
                    "Order change needs individual review")
            effects.append((key, e["type"], e["affected_label"], e["affecting_path"], stage["day"]))
    require(sorted(effects) == [
        (MAIN, "words substituted", "art. 4", AMENDMENT + "/article/2/2", "2016-03-22"),
        (MAIN, "words substituted", "art. 6(2)", AMENDMENT + "/article/2/3", "2016-03-22"),
        (REVOKED, "revoked", "Order", WALES + "/article/4", "2015-11-11")], "Changes to the orders differ")
    amendment = sources.document(AMENDMENT, "made")
    power, owners = enabling_sources(amendment)
    require(owners == [ACT] and "100(5) and (6)" in power and
            amendment.root.find(".//" + META + "Made").get("Date") == "2016-03-22", "Amendment power")
    evidence[AMENDMENT] = {"url": amendment.url, "sha256": amendment.digest, "enabling": power,
                           "articles": check(amendment, PASSAGES[AMENDMENT])}
    return documents, evidence


def verify_amended(made, consolidated):
    clauses = {"article-4": ("6th April 2016",), "article-6-2": ("6th April 2016",)}
    before = check(made, clauses)
    after = check(consolidated, {k: ("1st October 2016",) for k in clauses})
    require({k: v.replace("6th April 2016", "1st October 2016") for k, v in before.items()} == after,
            "Consolidation does not match both substitutions")
    return after


def review():
    receipt, pins = inputs()
    sources = OfficialSources(CACHE / "official", offline=True)
    capture = read(ROOT / "original-commencement-capture.json")
    entry, = [e for e in receipt["acts"] if e["act"] == ACT]
    original, dated = (audit.pinned(sources, entry["sources"][name]) for name in ("original", "dated"))
    require(all(entry["sources"][name] == capture["acts"][ACT][name] for name in ("original", "dated", "effects")),
            "Act input mismatch")
    edition(dated, ACT, AS_OF)
    require(entry["assent"] == {"day": ASSENT, "printed_dates": [ASSENT]} and
            original.root.find(".//" + META + "EnactmentDate").get("Date") == ASSENT, "Royal Assent changed")
    chapters = {}
    for chapter, low, high in ((3, 83, 88), (4, 89, 89), (5, 90, 95), (6, 96, 101)):
        ids = [p.get("id") for p in element(original, f"part-3-chapter-{chapter}").iter(LEG + "P1") if p.get("id")]
        require(ids == [f"section-{n}" for n in range(low, high + 1)], f"Chapter {chapter} changed")
        chapters[str(chapter)] = ids
    controls = review_effects(sources, entry["sources"]["effects"])
    orders, evidence = appointments(sources, capture, entry)
    crosscheck, day = goods.legislation(sources)
    model = read(goods.OUTPUT / "sources.json")
    require(crosscheck == model["legislation"] and day == MAIN_DAY == model["commencement"]
            and digest(goods.MODEL) == model["model_sha256"], "ConsumerGoods model or source binding changed")
    docs = verify_targets(sources)
    substitution = verify_amended(orders[MAIN], docs[MAIN])
    rules = target_table(original, docs)
    return (audit.publication(original, ACT, False), audit.publication(dated, ACT, True), {
        "act": ACT, "asOf": AS_OF, "original": entry["sources"]["original"], "dated": entry["sources"]["dated"],
        "assent": ASSENT, "clauses": check(original, PASSAGES[ACT]), "chaptersInPart3": chapters,
        "actChanges": controls, "orders": evidence, "amendedOrder": substitution,
        "targetsAndConsolidation": {key: {"url": doc.url, "sha256": doc.digest} for key, doc in docs.items()},
        "inheritedExtent": rules, "inputs": pins, "consumerGoodsDate": day,
        "readerAndModels": {str(p): digest(p) for p in (Path("audit/consumer_followup_2015.py"), goods.MODEL, MODEL)},
    })


# All named dates here are bound to the operative words in PASSAGES above.
RULES = {
    "assent": ("wholeStarted", ASSENT, "CRA s.100(1), (2)(a),(c)–(e)"),
    "england": ("fullyStartedBy", "2015-05-27", "CRA s.100(2)(b),(3)(a), SI 2015/965 arts.1(2), 2(a)"),
    "wales": ("fullyStartedBy", "2015-11-23", "CRA s.100(2)(b),(3)(b), WSI 2015/1904 arts.1(2), 2, 4"),
    "higherEducation": ("wholeStarted", "2015-09-01", "CRA s.100(3)(a), SI 2015/1575 arts.1(2), 2, 3"),
    "goods": ("wholeStarted", MAIN_DAY, "CRA s.100(5), SI 2015/1630 arts.3(a), 6"),
    "general": ("wholeStarted", MAIN_DAY, "CRA s.100(5), SI 2015/1630 arts.3(c),(e),(g),(i), 6–8"),
    "remainder": ("fullyStartedBy", MAIN_DAY, "CRA s.100(5),(6), SI 2015/1630 arts.3(d),(f),(h),(j), 8"),
    "transport": ("fullyStartedBy", TRANSPORT, ("CRA s.100(2)(a),(5),(6), SI 2015/1630 arts.3(b),(c),(g), "
                  "4, 6 as amended by SI 2016/484 art.2(2),(3)")),
    "outside": ("outsidePublishedExtent", None, "CRA s.99(1) and the receiving enactment's express extent"),
}
REASONS = {
    "laterAddress": "The original publication has no matching address.",
    "mixedAmendment": "The target or its full extent has not been established for this address.",
    "unconfirmedExclusion": "The published target extent alone is insufficient to exclude this territory.",
    "sameDayChange": "Three changes to Schedule 5 paragraph 10 are recorded on the general appointment day.",
    "welshSchedule": "Schedule 9 appears in the Welsh orders. Their cited power expressly identifies the Chapters.",
    "ticketingSchedule": "Section 93(10) gives Schedule 10 effect. Section 100(4) names only the Chapter.",
    "priorAuthority": "The cited Chapter or provision already has separate authority in the parent.",
}


def shape(path):
    require(path.startswith(ACT + "/"), f"Wrong owner {path}")
    labels = path[len(ACT) + 1:].split("/")
    require(len(labels) >= 2 and labels[0] in ("section", "schedule") and labels[1].isdigit(), path)
    number = int(labels[1])
    schedule = labels[0] == "schedule"
    if schedule and len(labels) > 2:
        require(len(labels) >= 4 and labels[2] == "paragraph" and labels[3].isdigit(), path)
        sub = int(labels[3])
    elif not schedule and number in (48, 88) and len(labels) > 2:
        require(labels[2].isdigit(), path)
        sub = int(labels[2])
    else:
        sub = 0
    return schedule, number, sub


def temporal(schedule, n, sub, territory):
    if schedule:
        if n == 5:
            if sub in (0, 10):
                return "sameDayChange"
            return "assent" if sub == 12 else "remainder"
        if n == 4 and (2 <= sub <= 6 or 10 <= sub <= 17 or 21 <= sub <= 27):
            return "transport"
        if n == 8:
            return "remainder"
        if n in (1, 2, 3, 4, 6, 7):
            return "general"
        return {9: "welshSchedule", 10: "ticketingSchedule"}[n]
    if 1 <= n <= 47:
        return "goods"
    if n == 48 and 5 <= sub <= 8 or n == 88 and 5 <= sub <= 11 or 96 <= n <= 101:
        return "assent"
    if 48 <= n <= 59:
        return "transport"
    if 60 <= n <= 76 or 78 <= n <= 80:
        return "general"
    if n in (77, 81):
        return "remainder"
    if 83 <= n <= 88:
        return territory
    if n == 89 and territory == "england":
        return "higherEducation"
    return "priorAuthority"


def decide(path, territory, original, links):
    """Select no rule on the basis of an edition date, feed date or an address alone."""
    if not original:
        return None, "laterAddress"
    require(territory in audit.TERRITORIES, "Unrecognized territory")
    schedule, n, sub = shape(path)
    law = "CRA s.99(4)"
    if (schedule and n in (1, 4, 6, 7, 8)) or (not schedule and n in (78, 80, 89)):
        base = f"schedule/{n}/paragraph/{sub}" if schedule else f"section/{n}"
        target = links.get(base)
        if not target:
            return None, "mixedAmendment"
        law = f"CRA s.99(1) via {base}"
        if territory not in audit.geography({"AffectedExtent": target["extent"]}):
            if target["explicitExclusions"]:
                return "outside", law
            return None, "unconfirmedExclusion"
    elif not schedule and n == 27:
        require(territory == "scotland", "Contradicts the express extent of section 27")
        law = "CRA s.99(2)"
    elif not schedule and 83 <= n <= 88:
        require(territory in ("england", "wales"), "Contradicts the express extent of Chapter 3")
        law = "CRA s.99(3)"
    key = temporal(schedule, n, sub, territory)
    if key in REASONS:
        return None, key
    require(key in RULES, "Unknown commencement")
    return key, law


def transition(key):
    mode, day, _ = RULES[key]
    return [mode, day] if day else [mode]


def address(row):
    return row["path"], row["territory"]


def partition(original, dated, evidence):
    parent = list(rows("lifecycle"))
    paired = {address(r): r for r in rows("provisions")}
    require(len(parent) == len(paired) == 10596 and {address(r) for r in parent} == paired.keys(),
            "Duplicated or missing lifecycle rows")
    require((original.keys() | dated.keys()) == {p for p, _ in paired}, "Address universe changed")
    resolved, retained, proofs = [], [], set()
    basis_counts = Counter()
    unresolved_ids = {t: {"http://www.legislation.gov.uk/id/effect/" + item["id"]
                          for item in evidence["actChanges"]["unresolvedTargets"]
                          if not item["reportedTerritories"] or t in item["reportedTerritories"]}
                      for t in audit.TERRITORIES}
    for row in parent:
        if row["start"][0] not in OPEN:
            continue
        path, territory = address(row)
        before = paired[path, territory]
        is_original = path in original
        require(before["in_original"] == is_original and len(original.get(path, ())) <= 1
                and len(dated.get(path, ())) <= 1, f"Original address mismatch {path}")
        require(not row["whole_days"] and not row["remainder_days"] and not row["recorded_start_days"]
                and row["ordinary"] == ["startNeedsReview"] and row["reported_later_effects"]
                and set(before["unresolved_targets_in_act"]) == unresolved_ids[territory], "Reassess competing evidence")
        if row["start"] == ["extentUnresolved"]:
            require(path not in dated and re.fullmatch(ACT + r"/schedule/5/paragraph/4/[a-j]", path)
                    and row["extent_reading"] == "unresolvedExtent", "Unproved original extent")
        else:
            require(row["extent_reading"] == "insidePublishedExtent" and path in dated, "Unexpected prior extent")
        output = {"act": ACT, "path": path, "territory": territory, "prior": row["start"]}
        key, basis = decide(path, territory, is_original, evidence["inheritedExtent"])
        if key is None:
            retained.append({**output, "reason": basis})
            continue
        resolved.append({**output, "start": transition(key), "basis": f"{key} | {basis}"})
        basis_counts[key] += 1
        proofs.add((*shape(path), territory, key))
    require(len(resolved) + len(retained) == 9766 and set(basis_counts) == RULES.keys(), "Partition changed")
    return resolved, retained, sorted(proofs), dict(basis_counts)


LEAN = """import UKLaw.Legislation.ConsumerGoods
import UKLaw.Interpretation.ProvisionLifecycle

namespace ConsumerRights2015
open Std.Time UKLaw.Interpretation.ProvisionLifecycle
open UKLaw.Interpretation.AppointedCommencement (Territory)
open UKLaw.Legislation.ConsumerGoods (commencement)

inductive Zone where
  | uk | ew | ewn | s | gb | unknown
deriving DecidableEq

def Zone.includes (z : Zone) (t : Territory) : Bool :=
  match z with
  | .uk => true
  | .s => t == .scotland
  | .ew => t == .england || t == .wales
  | .ewn => t != .scotland
  | .gb => t != .northernIreland
  | .unknown => false

inductive Basis where
  | assent | england | wales | higherEducation | goods | general | remainder | transport | outside
deriving DecidableEq

/-- The sublabel is a Schedule paragraph, or a subsection for ss.48 and 88.
    Zero denotes the parent when a sublabel is material. -/
structure Address where
  schedule : Bool
  number : Nat
  sub : Nat
  territory : Territory
  target : Zone

def inherited (a : Address) : Bool :=
  if a.schedule then [1,4,6,7,8].contains a.number else [78,80,89].contains a.number

def scope (a : Address) : Zone :=
  if inherited a then a.target
  else if !a.schedule && a.number == 27 then .s
  else if !a.schedule && 83 <= a.number && a.number <= 88 then .ew
  else .uk

/-- Only three express statutory extent clauses justify new exclusions.
    Other target restrictions limit positive findings. -/
def exclusion (a : Address) : Bool :=
  if a.schedule then
    (a.number == 1 && ((39 <= a.sub && a.sub <= 44 || a.sub == 51) && a.target == .ewn ||
       (45 <= a.sub && a.sub <= 49 && a.target == .s))) ||
    (a.number == 4 && ((3 <= a.sub && a.sub <= 13 && a.target == .ewn) ||
       (14 <= a.sub && a.sub <= 22 && a.target == .s)))
  else a.number == 89 && a.target == .ew

def rule (original : Bool) (a : Address) : Option Basis :=
  if !original || scope a == .unknown then none
  else if !(scope a).includes a.territory then
    if exclusion a then some .outside else none
  else if a.schedule then
    match a.number with
    | 5 => match a.sub with
      | 0 | 10 => none
      | 12 => some .assent
      | _ => some .remainder
    | 8 => some .remainder
    | 4 => if [2,3,4,5,6,10,11,12,13,14,15,16,17,21,22,23,24,25,26,27].contains a.sub then
             some .transport else some .general
    | 1 | 2 | 3 | 6 | 7 => some .general
    | _ => none
  else
    let n := a.number
    if 1 <= n && n <= 47 then some .goods
    else if n == 48 && 5 <= a.sub && a.sub <= 8 then some .assent
    else if 48 <= n && n <= 59 then some .transport
    else if 60 <= n && n <= 76 || 78 <= n && n <= 80 then some .general
    else if n == 77 || n == 81 then some .remainder
    else if n == 88 && 5 <= a.sub && a.sub <= 11 then some .assent
    else if 83 <= n && n <= 88 then
      match a.territory with
      | .england => some .england
      | .wales => some .wales
      | _ => none
    else if n == 89 && a.territory == .england then some .higherEducation
    else if 96 <= n && n <= 101 then some .assent
    else none

theorem insertedAddressHasNoOriginalRule (a : Address) : rule false a = none := by
  simp [rule]

theorem unknownInheritedScopeBlocksFinding (a : Address)
    (amends : inherited a = true) (missing : a.target = .unknown) : rule true a = none := by
  simp [rule, scope, amends, missing]

theorem transportUnion {P : Type} (transport liveBy : P → Prop)
    (general : ∀ p, ¬ transport p → liveBy p)
    (deferred : ∀ p, transport p → liveBy p) : ∀ p, liveBy p := by
  intro p
  by_cases h : transport p
  · exact deferred p h
  · exact general p h

theorem remainderUnion {P : Type} (early liveBy : P → Prop)
    (started : ∀ p, early p → liveBy p)
    (remainder : ∀ p, ¬ early p → liveBy p) : ∀ p, liveBy p :=
  transportUnion early liveBy remainder started

theorem laterReviewPreserved (asOf d : PlainDate) :
    readOrdinary asOf (.wholeStarted d) none true = .laterEffectNeedsReview ∧
    readOrdinary asOf (.fullyStartedBy d) none true = .laterEffectNeedsReview := ⟨rfl, rfl⟩

example : rule true ⟨false, 27, 0, .england, .uk⟩ = none := by decide +kernel
example : rule true ⟨false, 48, 0, .england, .uk⟩ = some .transport := by decide +kernel
example : rule true ⟨true, 5, 10, .wales, .uk⟩ = none := by decide +kernel
example : rule true ⟨true, 9, 1, .wales, .uk⟩ = none := by decide +kernel
example : rule true ⟨true, 10, 1, .england, .uk⟩ = none := by decide +kernel
example : rule true ⟨true, 6, 32, .northernIreland, .gb⟩ = none := by decide +kernel
"""


def lean(evidence, proofs):
    out = [LEAN, f"def asOf : PlainDate := {day_term(AS_OF)}",
           f"def passed : PlainDate := {day_term(evidence['assent'])}",
           f"def deferred : PlainDate := {day_term(TRANSPORT)}",
           f"example : commencement = {day_term(evidence['consumerGoodsDate'])} := by decide +kernel",
           "example : readStart asOf .insidePublishedExtent [] [] = .noWholeAuthorityLocated := by decide +kernel",
           "example : readStart asOf .unresolvedExtent [] [] = .extentUnresolved := by decide +kernel", "",
           "def interpret : Basis → StartReading",
           "  | .goods | .general => readStart asOf .insidePublishedExtent [commencement] []",
           "  | .assent => readStart asOf .insidePublishedExtent [passed] []",
           "  | .higherEducation => readStart asOf .insidePublishedExtent [⟨2015, 9, 1, by decide +kernel⟩] []",
           "  | .remainder => readStart asOf .insidePublishedExtent [] [commencement]",
           "  | .transport => readStart asOf .insidePublishedExtent [] [deferred]",
           "  | .england => readStart asOf .insidePublishedExtent [] [⟨2015, 5, 27, by decide +kernel⟩]",
           "  | .wales => readStart asOf .insidePublishedExtent [] [⟨2015, 11, 23, by decide +kernel⟩]",
           "  | .outside => readStart asOf .outsidePublishedExtent [] []", ""]
    for key, (kind, day, _) in RULES.items():
        term = " " + day_term(day) if day else ""
        out.append(f"example : interpret .{key} = .{kind}{term} := by decide +kernel")
    out.extend(["", "-- Each distinct scope, ordinal, territory and inherited extent among the accepted rows.",
                "def check (x : Address × Basis) : Bool := rule true x.1 == some x.2", ""])
    examples = []
    zones = {UK: "uk", GB: "gb", EWN: "ewn", S: "s", EW: "ew"}
    for schedule, n, sub, territory, key in proofs:
        path = f"schedule/{n}/paragraph/{sub}" if schedule else f"section/{n}"
        target = evidence["inheritedExtent"].get(path)
        zone = zones[target["extent"]] if target else "unknown"
        examples.append(f"  (⟨{str(schedule).lower()}, {n}, {sub}, .{territory}, .{zone}⟩, .{key})")
    for start in range(0, len(examples), 32):
        out.extend(["example : ([", ",\n".join(examples[start:start + 32]),
                    "] : List (Address × Basis)).all check = true := by decide +kernel", ""])
    out.append("end ConsumerRights2015\n")
    return "\n".join(out)


def ledger(path, items):
    with audit.json_lines(path) as write:
        for record in items:
            write(record)


def report(ev):
    counts = ev["totals"]
    modes = counts["starts"]
    lines = [
        "# Consumer Rights Act 2015 · historical commencement",
        "",
        (f"Of {counts['examined']:,} previously unresolved address and territory pairs at {AS_OF}, "
        f"{modes['wholeStarted']:,} receive an exact start day, {modes['fullyStartedBy']:,} receive a "
        f"day by which the whole provision had started and {modes['outsidePublishedExtent']:,} "
        f"are outside an express statutory extent. {counts['held']:,} remain open."),
        "",
        ("These dates refer to original provisions. Every new positive start retains the parent’s "
        "later-effect review. This review establishes no count of provisions in force today and "
        "does not decide how later text applies to a particular transaction."),
        "",
        "## Authority for each result",
        "",
        ("The first part of each basis field identifies a row below. The second gives the extent clause. "
        "For s.99(1) it gives a key into the receiving provisions in `sources.json` under `inheritedExtent`."),
        "",
        "| Basis | Date or exclusion | Pairs | Authority |",
        "| --- | --- | ---: | --- |",
    ]
    for key, (kind, day, reason) in RULES.items():
        label = ("By " if kind == "fullyStartedBy" else "") + (day or "Outside")
        lines.append(f"| {key} | {label} | {counts['byBasis'][key]:,} | {reason} |")
    lines += [
        "",
        "## Timing and extent",
        "",
        ("- [Sections 99 and 100](https://www.legislation.gov.uk/ukpga/2015/15/part/3/chapter/6/enacted) "
        "supply the exceptions to UK extent and the rules at Royal Assent on 26 March 2015. The reader "
        "checks Part 3 chapter membership. It limits s.27 to Scotland and Chapter 3 to England and Wales."),
        ("- [SI 2015/1630 arts.3–8](https://www.legislation.gov.uk/uksi/2015/1630/made) appoints "
        "1 October 2015 for ss.1–47, matching the ConsumerGoods model. Earlier contracts may remain "
        "under former law. Article 6 also addresses earlier notices. Section 79(2) limits relevant conduct. "
        "Article 7 protects earlier contraventions. Article 8 addresses continuity and preserves the "
        "Consumer Protection Act 1987 for the named pyrotechnic regulations."),
        ("- For s.48(1)–(4), ss.49–59 and specified Schedule 4 paragraphs, the ordinary and consumer transport "
        "purposes together establish an upper bound. [SI 2016/484 art.2](https://www.legislation.gov.uk/uksi/2016/484/article/2/made) "
        "replaced 6 April 2016 with 1 October 2016. Both operative changes match "
        "[the consolidated order](https://www.legislation.gov.uk/uksi/2015/1630/2016-03-22). "
        "Section 48 as a whole also includes subsections commenced at Royal Assent."),
        ("- [SI 2015/965](https://www.legislation.gov.uk/uksi/2015/965/made) and "
        "[SI 2015/1333](https://www.legislation.gov.uk/uksi/2015/1333/made) have limited purposes for "
        "s.77 and Schedule 5. [SI 2015/1584](https://www.legislation.gov.uk/uksi/2015/1584/made) concerns "
        "specified competition provisions for regulations or guidance. The later remainder appointment "
        "gives the upper bound. Schedule 5 paragraph 12 itself started at Royal Assent."),
        ("- [WSI 2015/1904](https://www.legislation.gov.uk/wsi/2015/1904/made) revokes "
        "[WSI 2015/1831](https://www.legislation.gov.uk/wsi/2015/1831/made), made on its stated start day. "
        "The later remainder appointment supports 23 November 2015 as an upper bound in Wales. "
        "No decision is needed about the legal effect of 21 October. The dates, territorial clauses and "
        "powers match in the English and Welsh texts of all three Welsh orders. The Welsh XML for "
        "1831 and 1904 labels articles as sections. The reader checks the corresponding words directly."),
        ("- [SI 2015/1575](https://www.legislation.gov.uk/uksi/2015/1575/made) and "
        "[WSI 2015/1605](https://www.legislation.gov.uk/wsi/2015/1605/made) commence s.89 in England and "
        "Wales with separate complaint conditions. The parent already covers Wales. The receiving "
        "[Higher Education Act 2004 s.53](https://www.legislation.gov.uk/ukpga/2004/8/section/53/2015-09-01) "
        "limits ss.11–12 to England and Wales despite broad metadata on the amending Act."),
        ("- The only other new exclusions follow [Unfair Contract Terms Act 1977 s.32](https://www.legislation.gov.uk/ukpga/1977/50/section/32/2015-10-01) "
        "and [Supply of Goods and Services Act 1982 s.20(6)](https://www.legislation.gov.uk/ukpga/1982/29/section/20/2015-10-01). "
        "All three exclusions check the receiving Part and target extent. Other inherited starts require "
        "a reviewed target and uniform published extent in a historical edition. Where only the receiving "
        "metadata supports a restriction the remaining territories stay open. Application can be narrower."),
        "",
        "## Evidence that remains open",
        "",
        "| Reason | Pairs | Explanation |",
        "| --- | ---: | --- |",
    ]
    for key, count in sorted(counts["heldReasons"].items()):
        lines.append(f"| {key} | {count:,} | {REASONS[key]} |")
    lines += [
        "",
        ("The source replay includes 564 Act commencement records, 271 other Act records and all eight "
        "orders’ changes feeds. Three order changes require attention, two substitutions and a revocation. "
        "Of the 24 Act records without settled target addresses, 21 bear on every territory in the "
        "parent review and three more on England and Wales. The receipt preserves their identifiers "
        "and all eight other effects with a recorded stage by the transport date. No later effect is cleared."),
        "",
        ("For example, the original Schedule 5 paragraph 4(a)–(j) accounts for 40 pairs with no matching "
        "dated address. The historical UK extent follows s.99(4) for this standalone definition and the "
        "start follows art.3(h). The later omission remains material. A later addition with no enacted "
        "address receives no original authority."),
        "",
        "## Replay",
        "",
        "Run from the repository root with the pinned official cache and Lean toolchain.",
        "",
        "```sh",
        f"python -m audit.consumer_followup_2015 --expect {OUTPUT}",
        "```",
        "",
        (f"Python checks the original and dated CLML, named orders, changes, target mappings and all "
        f"{counts['examined']:,} eligible pairs. Lean checks the {counts['leanCases']:,} distinct accepted "
        "combinations of rule-relevant address labels and territory, the lifecycle results for each "
        "basis, and the link to ConsumerGoods. Extracting those labels, identifying targets and interpreting "
        "the legal scope of the words remain reviewed inputs to Lean. The replay compares each file byte for byte."),
    ]
    return "\n".join(lines) + "\n"


def verify_files(work, expected):
    require({p.name for p in work.iterdir()} == {p.name for p in expected.iterdir()}, "Replay file list changed")
    for p in work.iterdir():
        require(p.read_bytes() == (expected / p.name).read_bytes(), f"Byte mismatch in {p.name}")


def run(output=OUTPUT, expected=None):
    original, dated, evidence = review()
    resolved, held, proofs, counts = partition(original, dated, evidence)
    totals = {"examined": len(resolved) + len(held), "resolved": len(resolved), "held": len(held),
              "starts": dict(Counter(r["start"][0] for r in resolved)), "byBasis": counts,
              "heldReasons": dict(Counter(r["reason"] for r in held)), "leanCases": len(proofs)}
    evidence["totals"] = totals
    evidence["basis"] = RULES
    evidence["openReasons"] = REASONS
    with TemporaryDirectory(prefix="cra-followup-") as directory:
        work = Path(directory)
        ledger(work / "resolutions.jsonl.gz", resolved)
        ledger(work / "retained.jsonl.gz", held)
        proof = work / "Checked.lean"
        proof.write_text(lean(evidence, proofs), encoding="utf-8")
        (work / "REPORT.md").write_text(report(evidence), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.ConsumerGoods",
                        "UKLaw.Interpretation.ProvisionLifecycle"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
        evidence["files"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        (work / "sources.json").write_text(json.dumps(evidence, ensure_ascii=False, sort_keys=True, indent=2)
                                          + "\n", encoding="utf-8")
        if expected is not None:
            verify_files(work, expected)
        else:
            output.mkdir(parents=True, exist_ok=True)
            for p in work.iterdir():
                (output / p.name).write_bytes(p.read_bytes())
            verify_files(work, output)
    return evidence


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    arguments = parser.add_mutually_exclusive_group()
    arguments.add_argument("--output", type=Path, default=OUTPUT)
    arguments.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(json.dumps(run(args.output, args.expect)["totals"], sort_keys=True))


if __name__ == "__main__":
    main()
