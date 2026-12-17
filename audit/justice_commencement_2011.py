"""Reconcile a repeated appointment and the distinct section 54 transition in Northern Ireland."""

from pathlib import Path

from . import annual_timing_2011 as timing
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .recovered_appointments import require, text
from .sources import LEG

MODEL = Path("UKLaw/Legislation/JusticeCommencement2011.lean")
ACT = "nia/2011/24"
ITEM = "nisr/2011/224"
PARA = ACT + "/schedule/6/paragraph/5"
DATE = "2011-07-05"
DIRECT = "2011-05-05"


def evidence(sources, original, dated, row):
    order = sources.document(ITEM, "made")
    feed = feed_for(sources, ITEM)
    require(order.digest == "4fe84cacd6da4eb68c9183b1a5aa9d43932a15617d3d6ac82dac6b91a5161b86"
            and feed["complete"] and feed["unique_entries"] == 0
            and "section 111(3)" in enabling_sources(order)[0] and ACT in enabling_sources(order)[1],
            "Recheck the Justice appointment")
    terms = authority_passages(original, ACT)[0]
    clauses = source_words(order, ITEM)
    require(row["day"] == "2011-05-04" and row["act"] == ACT and dated.url.endswith(f"/{ACT}/{AS_OF}/data.xml")
            and terms["section/111/1/e"] == "section 109 and Schedule 6;"
            and "The other provisions of this Act" in terms["section/111/3"]
            and terms["section/111/1"].endswith("on the day after this Act receives Royal Assent—")
            and "Schedule 6" in terms["section/109"]
            and "Section 54 applies in relation to offenders released on licence under Article 26"
            in terms["schedule/6/paragraph/5"]
            and "failure to comply with a condition of a licence which occurs before that commencement"
            in terms["schedule/6/paragraph/5"], "Review the statute")
    require("5th July 2011" in clauses["article/2"][0]
            and clauses["article/2/b"][0].startswith("section 54 ")
            and "section 109" in clauses["article/2/g"][0]
            and "to the extent necessary" in clauses["article/2/g"][0]
            and clauses["article/2/i"][0] == "in Schedule 6 (transitional and saving provisions) paragraph 5;",
            "Review the two different subjects")
    notes = [text(x) for x in dated.root.iter(LEG + "Commentary") if x.get("Type") == "I"]
    evidence = []
    for label, limb in (("S. 109", "g"), ("Sch. 6 para. 5", "i")):
        note, = [v for v in notes if v.startswith(label + " wholly in operation at 5.5.2011")]
        require("s. 111(1)(e)" in note and "5.7.2011" in note and f"art. 2({limb})" in note, "Revisit dated annotation")
        evidence.append(note)
    return {"direct_clause": ACT + "/section/111/1/e", "direct_day": DIRECT,
            "order_clause": ITEM + "/article/2/i", "repeated_day": DATE, "target": PARA,
            "section_54_clause": ITEM + "/article/2/b", "section_54_day": DATE,
            "annotations": evidence, "order": {"url": order.url, "sha256": order.digest}}


def adjust(bindings):
    """Preserve the raw appointment on the order record. Remove the repeated day and its alias as start evidence."""
    for suffix in ("2/i", "2"):
        key = ITEM + "/article/" + suffix
        if key not in bindings:
            continue
        kept = []
        for a, ref in bindings[key]:
            if PARA not in a.included:
                kept.append((a, ref))
                continue
            require(a.included == (PARA,) and a.day == DATE and a.quality == "whole"
                    and ref["url"].endswith(f"/{ITEM}/made/data.xml"), "Unexpected repeated appointment")
        bindings[key] = kept


def witness(acts, proofs):
    row, = [a for a in acts if a["act"] == ACT]
    rules = [r["authority"] for r in row["direct_authorities"]]
    require(any(a["day"] == DIRECT and ACT + "/schedule/6" in a["included"] for a in rules)
            and any(a["day"] == DATE and ACT + "/section/54" in a["included"] for a in rules)
            and not any(a["day"] == DATE and PARA in a["included"] for a in rules), "Missing independent clocks")
    day = timing.day_term
    tests = [
        f"firstStart .paragraph5 (some appointedDay) = some {day(DIRECT)}",
        f"firstStart .section109 (some appointedDay) = some {day(DIRECT)}",
        f"firstStart .section54 (some appointedDay) = some {day(DATE)}",
        "firstStart .section54 none = none",
        "timing (some assent) (some (appointedDay.addDays (-1))) = .earlierFailureExcluded",
        "timing (some assent) (some appointedDay) = .priorReleaseCovered",
        "timing (some appointedDay) (some appointedDay) = .outsidePriorReleaseRule",
        "timing (some appointedDay) (some assent) = .insufficientEvidence",
        "timing none (some appointedDay) = .insufficientEvidence",
    ]
    name = "UKLaw.Legislation.JusticeCommencement2011"
    path = proofs / "JusticeTransition.lean"
    path.write_text(f"import {name}\nopen {name}\n\n" + "".join(f"example : {t} := by decide +kernel\n" for t in tests))
    return path, {"file": path.name, "sha256": digest(path), "checks": len(tests)}
