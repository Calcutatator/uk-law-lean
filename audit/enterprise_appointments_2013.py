"""Reconcile 2013 c.24 s.15(10) with SI 2013/1648 and the two inserted subsections."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .social_housing_2013 import making_day
from .sources import CACHE, LEG, OfficialSources, identifier

ACT, ORDER, TARGET = "ukpga/2013/24", "uksi/2013/1648", "ukpga/1999/26"
AS_OF = "2026-12-11"
OUTPUT = Path("results/2026-12-11/primary-2013/enterprise-appointments")
PRIMARY = OUTPUT.parent / "primary-sources.json"
MODULE = "UKLaw.Legislation.EnterpriseAppointments2013"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
PERIODS = Path("UKLaw/Interpretation/Periods.lean")
PINS = {
    (ACT, AS_OF): "54c8de1708281362bae23b6c2a35c28bc45fa981881d2674c12d12146c27cf21",
    (ORDER, "made"): "6bb51ee19d82f6cdb59ca71ef4b3ac215705f9c534de2df9dfd1b8059e09dbd1",
    (TARGET, "2013-06-25"): "a6cb4d65b06e3c44a4f5aa5f6972eeb8572150e07d288eea4685c1e6520f851c",
    (TARGET, AS_OF): "9ec2f3cae42508d0fcdb2596dbf4b05a5dc7bc419fb243bcd647ca8144087bfc",
}
TITLE = "Enterprise and Regulatory Reform Act 2013"
REMAINDER = "The following provisions (so far as not already in force by virtue of subsection (1)(i)) " \
            "come into force at the end of the period of 2 months beginning with the day on which this Act is passed—"
INTRO = "The Secretary of State makes the following Order in exercise of the powers conferred by section 103(3) " \
        f"of the {TITLE}."
CITATIONS = [ACT + "/" + p for p in ("section/15/10", "section/103/1/i", "section/103/2")]


def normalized(text):
    return plain(text).replace("’", "'").replace("section 15 (", "section 15(")


def act_passages(doc):
    return {path: normalized(" ".join(parts)) for path, parts in source_words(doc, ACT).items()
            if path.startswith(("section/15/", "section/102/2", "section/103/"))}


def act_terms(words):
    c = "section/103/"
    require({path[len(c):] for path in words if path.startswith(c)} ==
            {"1", "2", "3", "4", *("1/" + k for k in "abcdefghi"), *("2/" + k for k in "abcdefg")}
            and [words[c + "1/" + k] for k in "abcdefgh"] == [
                "section 10;", "section 24;", "section 28;", "sections 52 and 53;", "section 59;",
                "sections 75 to 78 and Schedule 22;", "sections 92 to 96;", "sections 98 to 104;",
            ] and [words[c + "2/" + k] for k in "acdefg"] == [
                "Part 1;", "section 62;", "section 64;", "section 97;",
                "paragraphs 7 and 8 of Schedule 17 (and section 63 so far as it relates to them);",
                "Parts 1 and 2 of Schedule 21 (and section 73 so far as it relates to them).",
            ], "Review other direct commencement provisions")
    require(words[c + "1"] == "The following provisions come into force on the day on which this Act is passed—"
            and words[c + "1/i"] == "any other provision so far as is necessary for enabling the exercise on or "
            "after the day on which this Act is passed of any power (arising under or by virtue of that provision) "
            "to make provision by regulations, rules or order made by statutory instrument."
            and words[c + "2"] == REMAINDER
            and words[c + "2/b"] == "sections 12, 13, 15, 17, 18, 20, 21 and 22;"
            and words[c + "3"] == "Except as provided by subsections (1) and (2), the provisions of this Act "
            "come into force on such day as the Secretary of State may by order made by statutory instrument appoint."
            and words[c + "4"] == "An order under subsection (3) may appoint different days for different purposes.",
            "Review the allocation of commencement powers")
    require(words["section/102/2"] == "Part 2 extends only to England and Wales and Scotland, except that "
            "the following provisions of that Part extend also to Northern Ireland—"
            and [words["section/102/2/" + k] for k in "abc"] ==
            ["section 23(3);", "paragraph 11 of Schedule 1;", "paragraphs 36 to 39 of Schedule 2."],
            "Review s.15 extent")
    require("may by order made by statutory instrument amend section 124 of the Employment Rights Act 1996"
            in words["section/15/1"] and "unless a draft of the instrument has been laid before each House of "
            "Parliament and approved by a resolution of each House." in words["section/15/8"]
            and words["section/15/10"] == "In section 34 of the Employment Relations Act 1999 (indexation of "
            "amounts etc), after subsection (4) insert—", "Review the variation power and recipient")
    require(words["section/15/2/b"] == "the lower of—"
            and words["section/15/4/a"] == "may not be less than median annual earnings;"
            and words["section/15/4/b"] == "may not be more than three times median annual earnings."
            and words["section/15/5"] == "A number specified by virtue of subsection (2)(b)(ii) may not be less than 52.",
            "Review numerical limits")
    return [int(n) for n in re.findall(r"\d+", words[c + "2/b"])]


def order_terms(preamble, clauses):
    require(preamble == INTRO and clauses["article/2"] ==
            f"The following provisions of the {TITLE} come into force on 29th July 2013—"
            and clauses["article/2/a"] == "section 14 (confidentiality of negotiations before termination of employment);"
            and clauses["article/2/c"] == "section 23 (renaming of “compromise agreements”, “compromise contracts” and “compromises”)."
            and clauses["article/2/b"] == "section 15(10) (amendment to section 34 of the Employment Relations Act 1999); and",
            "Review the order's maker, enabling power, subject and day")
    entries = [re.match(r"section (\d+)(?:\((\d+)\))? ", clauses["article/2/" + letter]) for letter in "abc"]
    require(all(entries) and [m.groups() for m in entries] == [("14", None), ("15", "10"), ("23", None)],
            "Review the other appointments")
    day, = printed_date(clauses["article/2"])
    return {"appointed": day, "sections": [int(m[1]) for m in entries], "subsection": int(entries[1][2])}


def recipient(doc, inserted):
    rows = {}
    refs = set()
    for part in ("4A", "4B"):
        node, = doc.root.findall(f".//{LEG}P2[@id='section-34-{part}']")
        rows[part] = normalized(" ".join(node.itertext()))
        refs.update(a.get("CommentaryRef") for a in node.iter(LEG + "Addition"))
        require(node.get("RestrictStartDate") == "2013-06-25" and rows[part] == inserted[part]
                and list(node.iter(LEG + "Addition")), "Different recipient wording, date or annotation")
    ref, = refs
    note, = [c for c in doc.root.iter(LEG + "Commentary") if c.get("id") == ref and c.get("Type") == "F"]
    links = [identifier(t.get("URI", "")) for t in note.iter(LEG + "CitationSubRef")]
    text = plain(" ".join(note.itertext()))
    require(links == CITATIONS and text.startswith("S. 34(4A)(4B) inserted (25.4.2013 for specified purposes, "
            "25.6.2013 in so far as not already in force) by "), "Review the recipient's amendment annotation")
    return {"insertions": rows, "annotation": text, "citations": links, "remainder": "2013-06-25"}


def evidence(offline=True):
    sources = OfficialSources(CACHE / "official", offline=offline)
    enacted = sources.document(ACT, "enacted")
    require(reference(enacted) == json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"], "Act receipt changed")
    docs = {key: sources.document(*key) for key in PINS}
    require({k: d.digest for k, d in docs.items()} == PINS, "A reviewed edition changed")
    words = act_passages(enacted)
    require(words == act_passages(docs[ACT, AS_OF]), "Review later Act changes")
    part, = enacted.root.findall(f".//{LEG}Part[@id='part-2']")
    require({f"section-{n}" for n in (14, 15, 23)} <= {n.get("id") for n in part.iter(LEG + "P1")},
            "Appointment subjects changed Part")
    assent = read_assent(enacted)
    require(assent["printed_dates"] == (assent["day"],), "Review Royal Assent")
    block, = part.findall(f".//{LEG}P2[@id='section-15-10']//{LEG}BlockAmendment")
    inserted = {p.findtext(LEG + "Pnumber"): normalized(" ".join(p.itertext())) for p in block.iter(LEG + "P2")}
    require(set(inserted) == {"4A", "4B"} and "does not include anything specified by virtue of section 15(2)(b)(ii)"
            in inserted["4A"] and "within 12 months before that date has been made under section 15(1)" in inserted["4B"],
            "Review inserted indexation rules")
    target = recipient(docs[TARGET, "2013-06-25"], inserted)
    require(target == recipient(docs[TARGET, AS_OF], inserted), "Review the later target edition")
    order = docs[ORDER, "made"]
    preamble, acts = enabling_sources(order)
    clauses = {k: plain(" ".join(v)) for k, v in source_words(order, ORDER).items()}
    require(acts == [ACT] and set(clauses) == {"article/1", "article/2", "article/2/a", "article/2/b", "article/2/c"},
            "Order structure or cited parent differs")
    note, = order.root.iter(LEG + "ExplanatoryNotes")
    note = plain(" ".join(note.itertext()))
    paragraph = note[note.index("Article 2(b)"):note.index("Article 2(c)")].strip()
    require("the remaining subsections of section 15 came into force on the passing of the Act." in paragraph,
            "Review the non-operative explanation")
    feed = feed_for(sources, ORDER)
    require(feed["complete"] and feed["unique_entries"] == feed["total_reported"] == 0,
            "Review potential later changes to the order")
    terms = {**order_terms(preamble, clauses), "assent": assent["day"], "made": str(making_day(order.root)),
             "twoMonthList": act_terms(words), "remainder": target["remainder"]}
    return {"terms": terms, "sources": [reference(d) for d in (enacted, *docs.values())], "order_changes": feed,
            "act": words, "recipient": target, "preamble": preamble, "articles": clauses, "explanatory_note": paragraph,
            "finding": "Article 2(b) names a later date for a provision already covered by s.103(1) and (2). "
                       "On this reading the residual power in s.103(3) cannot supply a fresh commencement.",
            "limits": "Historical scope comparison. The recipient annotation corroborates the reading. No ruling on "
                      "validity, no confirmation of exhaustive amendment coverage, and no assessment of individual claims.",
            "model_sha256": digest(MODEL), "periods_sha256": digest(PERIODS), "reader_sha256": digest(Path(__file__))}


def proof_source(result):
    t = result["terms"]
    return f"""import {MODULE}

open Std.Time UKLaw {MODULE}

example : assent = {day_term(t['assent'])} ∧ months = 2 ∧
    remainderDay = {day_term(t['remainder'])} ∧ orderMade = {day_term(t['made'])} ∧
    orderDay = {day_term(t['appointed'])} := by decide +kernel

example : twoMonthList = {t['twoMonthList']} ∧
    [.a, .b, .c].map sectionNumber = {t['sections']} ∧
    subsection .b = some {t['subsection']} ∧
    compare remainderDay orderMade = .lt ∧ compare orderMade orderDay = .lt := by decide +kernel

example : withinResidualPower .a .ruledOut = .established ∧
    withinResidualPower .b .unverified = .ruledOut ∧
    withinResidualPower .c .ruledOut = .established ∧
    withinResidualPower .a .unverified = .unverified := by decide +kernel

example : started15 (assent.addDays (-1)) (some .england) .established = .ruledOut ∧
    started15 assent (some .england) .established = .established ∧
    started15 assent (some .england) .unverified = .unverified ∧
    started15 (remainderDay.addDays (-1)) (some .wales) .ruledOut = .ruledOut ∧
    started15 remainderDay (some .scotland) .unverified = .established ∧
    started15 orderDay (some .northernIreland) .established = .ruledOut ∧
    started15 orderDay none .established = .unverified := by decide +kernel

example : variationProcedure .appointDay .established .established = .ruledOut ∧
    variationProcedure .varyLimit .established .unverified = .unverified ∧
    indexation (some .weeklyPayMultiple) .established = .excludedFromSum ∧
    indexation (some .specifiedAmount) .established = .dutyDisapplied ∧
    indexation (some .specifiedAmount) .unverified = .unresolved := by decide +kernel

example : numericalConditions (some 100) (.amount 99) = .ruledOut ∧
    numericalConditions (some 100) (.amount 100) = .established ∧
    numericalConditions (some 100) (.lowerOf 300 52) = .established ∧
    numericalConditions (some 100) (.lowerOf 301 52) = .ruledOut ∧
    numericalConditions none (.lowerOf 300 51) = .ruledOut ∧
    numericalConditions none (.lowerOf 300 52) = .unverified := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--online", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = evidence(not args.online)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", MODULE], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or json.loads(args.expect.read_bytes()) == result, "The Enterprise review differs")
    manifest_write(args.output / "sources.json", result)
    print(result["finding"])


if __name__ == "__main__":
    main()
