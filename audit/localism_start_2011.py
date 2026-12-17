"""Reconcile the English whole start of Localism Act 2011 s.46 against earlier appointments."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF, read_assent
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ROOT = Path(f"results/{AS_OF}/primary-2011")
OUTPUT = ROOT / "localism-start"
ANNUAL = ROOT / "provision-assessment"
LEDGER = ANNUAL / "lifecycle.jsonl.gz"
TARGET_EFFECTS = ROOT.parent / "primary-2009/effects/coverage.json"
ACT, TARGET = "ukpga/2011/20", "ukpga/2009/20"
PATH = ACT + "/section/46"
FIRST, SECOND, THIRD = "uksi/2011/2896", "uksi/2012/57", "uksi/2012/411"
FOURTH, FIFTH, SEVENTH = "uksi/2012/628", "uksi/2012/1008", "uksi/2012/2029"
WALES1, WALES2 = "wsi/2012/193", "wsi/2012/887"
DAY = "2012-04-01"
ASSENT = "2011-11-15"
REVIEW = str(AS_OF)
APPOINTMENT = FOURTH + "/article/5/a"
PARALLEL = WALES2 + "/article/3/a"
ORDERS = (FIRST, SECOND, THIRD, FOURTH, FIFTH, WALES1, WALES2)
PINS = {
    ANNUAL / "coverage.json": "e0554845d5d0b6578532173c569ec79068e52ea79c328ed1a9ab2b2bf8a4b636",
    ANNUAL / "sources.json": "c002b6d42eb51c5cb2d8b54f7a0fa5a8ac4cc65932544937833c2f3389a8bc1d",
    ANNUAL / "order-changes.json": "572f4c32207d66f334c1e4cdefab30f2e7e2f30a5a1ca8620fa615e523f8462f",
    LEDGER: "c36941f1685bafbb83dc4d54688d2b3717b86ecd4daec9b96f4b11771c7c4889",
    TARGET_EFFECTS: "92c3b8c38b750e9b94244a17dc8b7df0142eb2ca704f0354fc477191995df282",
}
TARGET_PINS = {
    "enacted": "eb131d49a588be028f40153c288142e505f7cf7e59f2dda92f90cf374eebbb5f",
    REVIEW: "a642074af882c51f0e47420467c30c4ba11d3476df4411413ffad9c1e4549cd1",
}
FILES = (*PINS, *map(Path, ("audit/localism_start_2011.py", "audit/sources.py",
                            "audit/primary_commencement.py", "audit/remote_gambling_2014.py",
                            "audit/recovered_appointments.py", "audit/collect_effects.py",
                            "UKLaw/Interpretation/ProvisionLifecycle.lean")))
# Reviewed overestimates of English section numbers that can be affected by
# each earlier commencement. A gap in these broad intervals excludes a start.
# Membership cannot establish a date. Subsections, exceptions and purposes
# can narrow a range. Schedule references do not commence separate sections.
PRIOR = {
    ACT: {
        "section/240/1": [(25, 25), (38, 45), (47, 47), (71, 237)],
        "section/240/5": [(23, 37), (81, 241)],
        "section/240/6": [(114, 114)],
    },
    FIRST: {"article/2": [(8, 22), (69, 79)]},
    SECOND: {
        "article/2": [(128, 142)],
        "article/3": [(68, 69), (237, 237)],
        "article/4": [(15, 36), (70, 237)],
        "article/5": [(26, 30), (237, 237)],
    },
    THIRD: {"article/2": [(1, 14), (237, 237)]},
    FOURTH: {"article/2": [(21, 22), (237, 237)], "article/3": [(233, 233)],
             "article/4": [(191, 195), (237, 237)]},
}
STAGES = {
    FIRST: ("2011-12-02", 3, ("day after the day this Order is made",)),
    SECOND: ("2012-01-11", 11, ("15th January 2012",) * 3 + ("31st January 2012",)),
    THIRD: ("2012-02-17", 2, ("the day after the day on which this Order is made",)),
    FOURTH: ("2012-03-01", 20, ("9th March 2012", "30th March 2012", "31st March 2012",
                               "1st April 2012", "1st April 2012", "1st April 2012", "6th April 2012")),
    FIFTH: ("2012-04-03", 12, ("day after the day on which this Order is made", "3rd May 2012",
                              "4th May 2012", "31st May 2012", "15th January 2013")),
    WALES1: ("2012-01-25", 2, ("31 January 2012",)),
    WALES2: ("2012-03-14", 4, ("1 April 2012", "1 April 2012")),
}


def read(path):
    return json.loads(path.read_bytes())


def node(doc, key):
    item, = doc.root.findall(f".//*[@id='{key.replace('/', '-')}']")
    return item


def words(doc, key, *required):
    clause = text(node(doc, key))
    require(all(x in clause for x in required), f"Check wording of {key} in {doc.url}")
    return clause


def same(left, right, key):
    require("".join(words(left, key).split()) == "".join(words(right, key).split()), f"Check versions of {key}")


def no_prior(number, earlier):
    return all(not lo <= number <= hi for entry in earlier for lo, hi in entry["ranges"])


def statute(original, revised):
    require(read_assent(original)["day"] == ASSENT, "Royal Assent changed")
    words(original, "section/46", "Chapter 2 of Part 1 of the Local Democracy",
          "Construction Act 2009 (petitions to local authorities) is repealed")
    same(original, revised, "section/46")
    words(original, "section/237", "Schedule 25 (repeals and revocations) has effect")
    words(original, "schedule/25/part/7", "Petitions", "Act 2009 (c. 20)", "Chapter 2 of Part 1.")
    words(original, "section/239/5", "same extent as the provision to which it relates")
    words(original, "section/239/6", "Transport Act 1968", "Land Act 1980")
    words(original, "section/240/1", "section 45", "section 47", "Chapter 8 of Part 1", "Chapter 2 of Part 8")
    words(original, "section/240/2", "Subject to subsections (1) and (3) to (6)", "Secretary of State may by order")
    words(original, "section/240/3", "so far as relating to Wales", "Welsh Ministers may by order", "b section 46")
    words(original, "section/240/4", "Welsh Ministers may by order appoint")
    words(original, "section/240/5", "Chapter 2 of Part 5", "Chapter 3 of Part 5", "239, this section and section 241")
    words(original, "section/240/6", "Section 114", "day after the day")
    words(original, "section/240/7", "different days for different purposes", "transitory or transitional provision")
    words(original, "section/240/8", "subsection (1), (5) or (6)")
    require(len(re.findall(r"\bsection 46\b", words(original, "section/240"))) == 1, "Review express appointments")
    for p, ch, lo, hi in [(1, 4, 15, 20), (1, 8, 38, 43), (1, 10, 45, 47), (5, 2, 81, 86), (5, 3, 87, 108),
                          (8, 2, 196, 222)]:
        chapter = node(original, f"part/{p}/chapter/{ch}")
        sections = [v.get("id") for v in chapter.iter(LEG + "P1") if v.get("id", "").startswith("section-")]
        require(sections == [f"section-{n}" for n in range(lo, hi + 1)], "Check statutory Chapter boundary")
    require("Miscellaneous repeals" in words(original, "part/1/chapter/10") and
            node(revised, "part/1").get("RestrictExtent") == "E+W", "Check extent or Chapter identity")


def controls(sources, index, captures, feeds):
    made, receipt = {}, {}
    for key in (*ORDERS, SEVENTH, "uksi/2013/797"):
        doc = made[key] = sources.document(key, "made")
        record = index[key]
        day, = [e.get("Date") for e in doc.root.iter(META + "Made")]
        require(record["made"] == day and record["status"] == "read" and record["parent"] == ACT and
                record["appointment_edition"] == captures[key] == {"url": doc.url, "sha256": doc.digest},
                "Check made instrument")
        if key not in ORDERS and key != SEVENTH:
            continue
        fx = changes(sources, feeds[key], key)
        later = [e for e in fx if e["type"] != "coming into force"]
        require(feeds[key] == record["order_change_feed"] and later == record["later_order_effects"],
                "Review later effects")
        receipt[key] = {"made": day, "effects": len(fx), "noncommencement": [e["id"] for e in later]}
        if key == FOURTH or key == SEVENTH:
            count, article, owner, start = ((20, 12, SEVENTH, "2012-08-03") if key == FOURTH else
                                             (5, 5, "uksi/2013/797", "2013-04-06"))
            change, = later
            require(change["type"] == "revoked" and change["affected_label"] == f"art. {article}" and
                    change["affecting_act"] == owner and change["affecting_label"] == "art. 4" and
                    [s["day"] for s in change["stages"]] == [start] and len(fx) == count + 1 and
                    all(e["affecting_act"] == key and [s["day"] for s in e["stages"]] == [day]
                        for e in fx if e["type"] == "coming into force"), "Revisit the order chronology")
        else:
            require(not fx, f"Unexpected changes to {key}")
    words(made[SEVENTH], "article/4", "Article 12", "is revoked with effect from the commencement date")
    words(made[SEVENTH], "article/2", "day after the day on which this Order is made")
    require((date.fromisoformat(index[SEVENTH]["made"]) + timedelta(days=1)).isoformat() == "2012-08-03",
            "Wrong revocation day")
    words(made["uksi/2013/797"], "article/4", "Article 5", "No. 7", "revoked")
    return made, receipt


def order_texts(made):
    for number, key in enumerate(ORDERS, 1):
        doc, (day, count, dates) = made[key], STAGES[key]
        require(next(doc.root.iter(META + "Made")).get("Date") == day, "Check order date")
        recital = text(next(doc.root.iter(LEG + "EnactingText")))
        english = number <= 5
        power = "240(2)" if english else "240(3)"
        number_in_series = number if english else number - 5
        require(power in recital and "Localism Act 2011" in recital and
                ("Secretary of State" if english else "Welsh Ministers") in recital and
                f"CommencementNo.{number_in_series}" in words(doc, "article/1").replace(" ", ""), "Order authority")
        require([e.get("id") for e in doc.root.iter(LEG + "P1")] == [f"article-{i}" for i in range(1, count + 1)]
                and not list(doc.root.iter(LEG + "Schedule")), "Unexpected article or schedule")
        for n, when in enumerate(dates, 2):
            words(doc, f"article/{n}", when)
        mentions = [q.get("id") for q in doc.root.iter(LEG + "P1") if re.search(r"\bsection 46\b", text(q), re.IGNORECASE)]
        expected = {FOURTH: ["article-5"], WALES2: ["article-3"]}.get(key, [])
        require(mentions == expected, "Review other appointments of s.46")
    words(made[FIRST], "article/2/f", "section 69(8)")
    words(made[SECOND], "article/3/b", "section 69(1) to (7)", "prior to 1st April 2012")
    words(made[SECOND], "article/4/1/a", "Chapter 4 of Part 1")
    words(made[SECOND], "article/4/1/c", "paragraphs 40 to 53")
    words(made[THIRD], "article/2", "sections 2 to 8", "sections 11 to 14")
    earlier = []
    for key, group in PRIOR.items():
        for clause, ranges in group.items():
            body = words(made[key], clause)
            require(not re.search(r"\b(?:sections? 46|Chapter 10 of Part 1)\b", body, re.IGNORECASE), "Unexpected prior date")
            earlier.append({"clause": key + "/" + clause, "ranges": [list(r) for r in ranges], "words": body})
    require(no_prior(46, earlier) and not no_prior(69, earlier), "Check limits of the earlier orders")
    return earlier


def appointment(made):
    eng = made[FOURTH]
    art5 = words(eng, "article/5", "Subject to articles 9 and 10", "so far as they are not yet in force",
                 "come into force in relation to England on 1st April 2012")
    require(words(eng, "article/5/a") == "a section 46;" and words(eng, "article/5/b").startswith("b section 69;"),
            "Review the two different scopes")
    words(eng, "article/5/c", "Parts 7 and 10 of Schedule 25", "section 237")
    art9 = words(eng, "article/9")
    require(art9 == "9 The following transitional, transitory and saving provisions have effect.",
            "Review transitional provision")
    art10 = words(eng, "article/10", "billing authority", "section 47 of the Local Government Finance Act 1988",
                  "discretionary relief", "as amended by section 69 of the Act")
    savings = " ".join(words(eng, f"article/{n}") for n in range(9, 21))
    require(not re.search(r"petitions?|\bsection 46\b|\bPart 7 of Schedule 25\b", savings, re.IGNORECASE),
            "Review protection of prior petitions")
    words(eng, "article/12", "duty to hold a referendum")
    words(made[WALES1], "article/2", "sections 38 to 43", "section 69")
    welsh = made[WALES2]
    control = words(welsh, "article/3", "so far as relating to Wales is 1 April 2012", "subject to article 4",
                    "Parts 7 and 10 of Schedule 25")
    require(words(welsh, "article/3/a") == "a section 46;", "Parallel Welsh commencement")
    words(welsh, "article/4", "section 162(3)(b) and (c)")
    notes = [[text(cell) for cell in row] for row in made[FIFTH].root.iter() if row.tag.endswith("}tr")
             and re.search(r"\b46\b", text(row))]
    require(notes == [["Section 46 as to England", "1st April 2012", "2012/628"]], "Review later note")
    return {"english": art5, "introduction": art9, "relief": art10, "welsh": control, "later_note": notes[0]}


def act_effects(sources, feed, revised, orders):
    fx = changes(sources, feed, ACT)
    starts = [e for e in fx if e["type"] == "coming into force"]
    require(len(fx) == 1423 and len(starts) == 1028 and
            {e["affecting_act"] for e in starts} == orders.keys() and
            {k for k, v in orders.items() if v["made"] <= STAGES[FIFTH][0]} == set(ORDERS),
            "Review the earlier order inventory")
    before = Counter((e["affecting_act"], s["day"]) for e in starts for s in e["stages"] if s["day"] < DAY)
    require(before == {(FIRST, "2011-12-03"): 111, (SECOND, "2012-01-15"): 112, (SECOND, "2012-01-31"): 31,
                       (THIRD, "2012-02-18"): 20, (FOURTH, "2012-03-09"): 10, (FOURTH, "2012-03-30"): 10,
                       (FOURTH, "2012-03-31"): 13, (WALES1, "2012-01-31"): 9}, "Review earlier appointment dates")
    scope = re.compile(r"^(?:Act$|Pt\. 1$|Pt\. 1 Ch\. 10\b|s\. (?:46|239|240)\b|Sch\. 25 Pt\. 7\b)")
    relevant = [e for e in fx if scope.search(e["affected_label"])]
    require(len(relevant) == 4 and all(e["type"] == "coming into force" and
            e["attributes"]["Applied"] == "true" for e in relevant) and not any(
                scope.search(x.get("AffectedProvisions", "")) for x in revised.root.iter(META + "UnappliedEffect")),
            "Potential change to the power or appointment")
    expected = {(label, clause[:-1] + limb, DAY, area)
                for label, limb in [("s. 46", "a"), ("Sch. 25 Pt. 7", "c")]
                for clause, area in [(APPOINTMENT, "for E."), (PARALLEL, "for W.")]}
    require({(e["affected_label"], e["affecting_refs"][-1]["path"], s["day"], s["attributes"]["Qualification"])
             for e in relevant for s in e["stages"]} == expected, "Review territorial stages")
    annotations = {e.get("id"): text(e) for e in revised.root.iter(LEG + "Commentary")
                   if text(e).startswith("S. 46 in force")}
    require(set(annotations) == {e["id"] for e in relevant if e["affected_label"] == "s. 46"} and
            set(annotations.values()) == {"S. 46 in force at 1.4.2012 for E. by S.I. 2012/628, art. 5(a) (with arts. 9, 10)",
                                          "S. 46 in force at 1.4.2012 for W. by S.I. 2012/887, art. 3(a)"},
            "Check commencement notes")
    return {"effects": len(fx), "starts": len(starts), "earlier": sum(before.values()),
            "orders": {k: v["made"] for k, v in sorted(orders.items())}, "annotations": annotations}


def target_effects(sources):
    first, revised = (sources.document(TARGET, version) for version in TARGET_PINS)
    require([first.digest, revised.digest] == list(TARGET_PINS.values()), "Review target Act texts")
    words(first, "section/147/1", "Parts 1 to 7 extend to England and Wales only", "an amendment or repeal",
          "sections 67(2) to (6), 85(2) to (6), 114, 116 and 117")
    for edition in (first, revised):
        chapter = node(edition, "part/1/chapter/2")
        require([e.get("id") for e in chapter.iter(LEG + "P1")] == [f"section-{n}" for n in range(10, 23)],
                "Check target provisions")
    require(chapter.get("RestrictExtent") == "E+W" and chapter.get("RestrictStartDate") == DAY,
            "Check repeal presentation")
    fx = changes(sources, read(TARGET_EFFECTS)["feeds"][TARGET], TARGET)
    event, = [e for e in fx if e["affected_label"] == "Pt. 1 Ch. 2"]
    require(len(fx) == 869 and event["type"] == "repealed" and event["affecting_act"] == ACT and
            event["affecting_label"] == "s. 46 Sch. 25 Pt. 7" and event["attributes"]["AffectedExtent"] == "E+W"
            and event["attributes"]["Applied"] == "true", "Review corresponding target repeal")
    # The publisher keeps an undated prospective stage alongside both dated
    # appointments. It is not a third jurisdiction or evidence of an earlier day.
    prospective, eng, wal = event["stages"]
    require(prospective["prospective"] and not prospective["day"] and
            [(v["day"], v["attributes"]["Qualification"], v["attributes"]["CommencingURI"].split("/id/")[-1])
             for v in (eng, wal)] == [(DAY, "for E.", FOURTH), (DAY, "for W.", WALES2)] and
            [r["path"] for r in eng["commencing_savings"]] == [FOURTH + "/article/9", FOURTH + "/article/10"],
            "Review target timing")
    note, = [text(e) for e in revised.root.iter(LEG + "Commentary") if e.get("id") == event["id"]]
    require("Pt. 1 Ch. 2 repealed (1.4.2012 for E.W.)" in note and "2012/628, art. 5(a)(c)" in note and
            "2012/887, art. 3(a)(c)" in note, "Review target annotation")
    return {"act": TARGET, "effects": len(fx), "annotation": note, "id": event["id"],
            "territories": ["england", "wales"], "undated_prospective_stage": True}


def decision(rows, authorities):
    require(len(rows) == 4 and {r["territory"] for r in rows} == {"england", "wales", "scotland", "northernIreland"}
            and all(r["act"] == ACT and r["path"] == PATH and r["reported_later_effects"] is True for r in rows),
            "Different annual rows")
    by_area = {r["territory"]: r for r in rows}
    for area in ("scotland", "northernIreland"):
        r = by_area[area]
        require(r["start"] == r["ordinary"] == ["outsidePublishedExtent"], "Extent discrepancy")
    for area, clause, quality, status in [("wales", PARALLEL, "whole", "wholeStarted"),
                                           ("england", APPOINTMENT, "remainder", "fullyStartedBy")]:
        r = by_area[area]
        index, = r["primary_authority_indexes"]
        authority = authorities[index]
        require(authority["authority"] == {"clause": clause, "day": DAY, "included": [PATH], "excluded": [],
                                           "territories": [area], "quality": quality} and
                authority["basis"] == "appointmentWithOrderChangesChecked" and
                r["extent_reading"] == "insidePublishedExtent" and r["edition_reading"] == "displayed" and
                r["ordinary"] == ["laterEffectNeedsReview"] and r["start"] == [status, DAY] and
                r["whole_days"] == ([DAY] if quality == "whole" else []) and
                r["remainder_days"] == ([DAY] if quality == "remainder" else []), "Review annual start")
    return {"act": ACT, "path": PATH, "territory": "england", "prior": by_area["england"]["start"],
            "start": ["wholeStarted", DAY], "reported_later_effects": True, "ordinary": by_area["england"]["ordinary"],
            "basis": "Localism Act 2011 s.240(2),(7), SI 2012/628 art.5(a) with arts.9–10, no earlier English start"}


def verify(sources):
    require(all(digest(p) == expected for p, expected in PINS.items()), "Changed annual receipts or target feed")
    annual = read(ANNUAL / "coverage.json")
    capture = read(ANNUAL / "sources.json")
    feeds = read(ANNUAL / "order-changes.json")["orders"]
    require(annual["as_of"] == REVIEW and annual["ledger_hashes"][LEDGER.name] == PINS[LEDGER] and
            all(annual["capture_hashes"][p] == PINS[ANNUAL / p] for p in ("sources.json", "order-changes.json")),
            "Check 2011 annual files")
    owner, = [r for r in annual["acts"] if r["act"] == ACT]
    index = {r["item"]: r for r in owner["orders"]}
    require(len(index) == len(owner["orders"]) == 15, "Order scope changed")
    src = capture["acts"][ACT]
    original, revised = sources.document(ACT, "enacted"), sources.document(ACT, REVIEW)
    require(all(src[k]["sha256"] == d.digest and src[k]["url"] == d.url
                for k, d in [("original", original), ("dated", revised)]), "Wrong Localism Act edition")
    statute(original, revised)
    made, checks = controls(sources, index, capture["orders"], feeds)
    earlier = order_texts(made | {ACT: original})
    reviewed = appointment(made)
    effects = act_effects(sources, src["effects"], revised, index)
    target = target_effects(sources)
    with gzip.open(LEDGER) as h:
        rows = [r for line in h if PATH.encode() in line and (r := json.loads(line))["path"] == PATH]
    return {"as_of": REVIEW, "decisions": [decision(rows, owner["direct_authorities"])],
            "prior_rows": rows, "prior_checks": earlier, "controls": checks, "appointment": reviewed,
            "effects": effects, "target": target, "dependencies": {str(p): digest(p) for p in FILES},
            "source_hashes": dict(sorted(sources.used.items())), "in_force_denominator": None}


def proof(record):
    windows = ",\n".join(
        "  -- " + entry["clause"] + "\n  [" +
        ", ".join(f"({lo}, {hi})" for lo, hi in entry["ranges"]) + "]"
        for entry in record["prior_checks"])
    return """import UKLaw.Interpretation.ProvisionLifecycle

/- Earlier scopes are intentionally broader than the operative text.
   Each inner list is a set of possible section numbers for one clause. -/
namespace UKLaw.CheckedLocalism2011
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def prior : List (List (Nat × Nat)) := [
""" + windows + """
]

def possible (ranges : List (Nat × Nat)) (n : Nat) : Bool :=
  ranges.any fun (lo, hi) => decide (lo ≤ n ∧ n ≤ hi)

def earlier (n : Nat) : Bool :=
  prior.any fun group => possible group n

theorem excluded46 : earlier 46 = false := by decide +kernel

/-- If every real earlier start is inside the reviewed upper set,
    there is no such start for section 46. -/
theorem noEarlierStart (real : Nat → Prop)
    (coverage : ∀ n, real n → earlier n = true) : ¬ real 46 := by
  intro h
  have contra := coverage 46 h
  rw [excluded46] at contra
  contradiction

def april : PlainDate := ⟨2012, 4, 1, by decide⟩
def snapshot : PlainDate := ⟨2026, 12, 11, by decide⟩

/-- SI 2012/628 art.5(a) and (b) are the only direct section appointments
    examined here. Art.10 preserves billing decisions under section 69. -/
def art5 (n : Nat) (complete : Bool) : StartReading :=
  if n = 46 ∨ n = 69 then
    if complete && !earlier n && n != 69 then .wholeStarted april
    else .fullyStartedBy april
  else .noWholeAuthorityLocated

theorem priorEvidenceRetainsBound (n : Nat) (h : earlier n = true) (verified : Bool) :
    art5 n verified ≠ .wholeStarted april := by
  unfold art5
  split <;> simp [h]

example : prior.length = 12 ∧ earlier 45 ∧ earlier 47 ∧ earlier 69 := by decide +kernel
example : art5 46 false = .fullyStartedBy april ∧ art5 69 true = .fullyStartedBy april ∧
    art5 237 true = .noWholeAuthorityLocated := by decide +kernel
example : art5 46 true = .wholeStarted april := by decide +kernel
example : readStart snapshot .insidePublishedExtent [] [april] = art5 46 false := by decide +kernel
example : readStart snapshot .insidePublishedExtent [april] [] = art5 46 true := by decide +kernel
example : readOrdinary snapshot (art5 46 false) none true = .laterEffectNeedsReview ∧
    readOrdinary snapshot (art5 46 true) none true = .laterEffectNeedsReview := by decide +kernel

end UKLaw.CheckedLocalism2011
"""


def report(record):
    return f"""# Localism Act 2011, section 46

**England, 1 April 2012.** The previous assessment could establish an upper bound. This review
supports that day as the first whole commencement of [section 46]({TNA}/{ACT}/section/46/enacted).
One address and territory pair moves from a bound to an exact date. The number of historical
starts and the number requiring later-effect review stay the same. The annual ledger is unchanged.

## Why the English appointment was sufficient

[Section 240(2), (3)(b) and (7)]({TNA}/{ACT}/section/240/enacted) split the power between the Secretary
of State and Welsh Ministers and permit different dates by purpose. Section 240(1) names sections
45 and 47. Section 46 is in Chapter 10 of Part 1, outside the group starts in subsections (1) and (5).
Subsection (6) concerns section 114.

[Order No.4, article 5(a)]({TNA}/{FOURTH}/article/5/made) appoints the English start subject to
earlier commencement and articles 9 and 10. Article 9 introduces the transitional rules. Article 10
preserves decisions on discretionary relief under s.47 of the Local Government Finance Act 1988,
as amended by Localism Act s.69. No such restriction was found for the petition repeal.
The later [revocation in SI 2012/2029 art.4]({TNA}/{SEVENTH}/article/4/made) concerned article 12
on planning referendums only. The later revocation of article 5 of that seventh order was distinct.

* [No.1 art.2]({TNA}/{FIRST}/article/2/made) started s.69(8), among other provisions.
* [No.2 arts.2–5]({TNA}/{SECOND}/made) started part of s.69 for a specified purpose.
  Its range 40–53 in art.4(1)(c) refers to **paragraphs of Schedule 3**. Chapter 4 of Part 1
  covers sections 15–20. Neither route reaches section 46.
* [No.3 art.2]({TNA}/{THIRD}/article/2/made) covers earlier sections and related repeals.
  [No.4 arts.2–4]({TNA}/{FOURTH}/made) appoint March dates for other provisions.
  None of these instruments brought s.46 into force earlier.
* [No.5]({TNA}/{FIFTH}/made), made 3 April, starts other provisions. Its prior-commencement table
  independently attributes the English start of s.46 to No.4 on 1 April.

The English exception for prior starts matters, as s.69 demonstrates. The [Lean proof](Checked.lean)
uses twelve conservative sets of possible section numbers from the reviewed earlier clauses. It
proves exclusion of 46 assuming those sets cover every earlier start, retains a bound for 69 and
checks the ordinary status. Reading the legal text, deciding coverage and interpreting the savings
remain external to Lean.

## Cross-checks and limits

[Section 239(5)]({TNA}/{ACT}/section/239/enacted) follows the extent of the repealed provisions.
[Section 147(1) of the 2009 Act]({TNA}/{TARGET}/section/147/enacted) and the publisher's extent
confirm England and Wales for [Part 1 Chapter 2]({TNA}/{TARGET}/part/1/chapter/2/{REVIEW}).
The [parallel Welsh appointment]({TNA}/{WALES2}/article/3/made) independently specifies 1 April.
Both orders also name Schedule 25 Part 7. The target annotation records the repeal in both territories.

The review replays {record['effects']['effects']:,} changes-feed entries for the 2011 Act, including
{record['effects']['starts']:,} commencement entries from 15 orders, and {record['target']['effects']}
entries for the 2009 Act. The target feed retains an undated prospective entry alongside both
territorial dates. Its combined reference to articles 5(a)(c) is checked as separate limbs (a) and
(c) in the order. The operative words and earlier scopes support the date. This review does not
determine particular petition rights or the present legal effect of the repeal.

[Receipt](coverage.json) · [Reader](../../../../audit/localism_start_2011.py)

Replay offline with `python -m audit.localism_start_2011 --expect {OUTPUT}`.
"""


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        (work / "Checked.lean").write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(data))
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected is not None:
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
    print(run(args.output, args.expect)["decisions"])
