"""Reviewed Pensions Act 2011 commencement orders and limited Part 2 powers."""

import argparse
import json
import subprocess
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort import appointment_sources
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for
from .primary_lifecycle import read_assent
from .primary_scope import printed_date
from .provision_assessment import Authority, index_variants, within
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2011/pensions-orders")
ACT, PREVIOUS, EARLIER = "ukpga/2011/19", "ukpga/2008/30", "ukpga/2004/35"
ONE, TWO, THREE = "uksi/2011/3034", "uksi/2012/682", "uksi/2012/1681"
FOUR, FIVE, SIX, TRANSITION = "uksi/2013/585", "uksi/2014/1683", "uksi/2015/676", "uksi/2014/1711"
PINS = {
    ONE: ("2011-12-17", "188a63b441c4523aa13b82fe9979e1705e2933ac6a327f78a5677088203acd01"),
    TWO: ("2012-03-03", "5277502bb197ec285459159cbc40a25a6e065ecf86691f76d8f3eadac76629b5"),
    THREE: ("2012-06-28", "4daebbfac240703f29b09df139cfa42a57a906a33195438c187f3594c616484c"),
    FOUR: ("2013-03-12", "5a38911f95be5899232fcda2ca0f9a11f788031f996ff9ca2a482f1060723b46"),
    FIVE: ("2014-06-30", "db6e0a33297c85ce40e1f75ceff7bf81048be95669e40017b2271795d57d0b0b"),
    SIX: ("2015-03-12", "e6601097454ac62b56404ee80b4468fad3c202f6936ab68eb0a4df370aaac9f3"),
}
DATES = {
    ONE: {"2": "2012-01-01", "3": "2012-01-03", "4": "2012-04-06"},
    TWO: {"2": "2012-03-06"}, THREE: {"2/1": "2012-06-30", "2/2": "2012-06-30", "3": "2012-07-23"},
    FOUR: {"2": "2013-03-13"}, FIVE: {"2": "2014-07-24"}, SIX: {"2": "2015-04-01"},
}


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def paras(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


def groups(item):
    """The keys are the lowest operative limbs. Each appointment inherits its own lead-in."""
    if item == ONE:
        yield "2", sections(20), "whole"
        yield "3/a", sections(8), "remainder"
        for letter, nums in (("b", (19,)), ("c", (21,)), ("e", (23, 24)), ("f", (26,)), ("g", (34,)), ("h", (35,))):
            yield f"3/{letter}", sections(*nums), "whole"
        yield "3/d", sections(22), "qualified"
        yield "3/i/i", paras(4, 1), "qualified"
        for numeral, nums in (("ii", (17,)), ("iii", (18,)), ("iv", (19, 20)), ("v", (37,))):
            yield f"3/i/{numeral}", paras(4, *nums), "whole"
        yield "3/j", ("schedule/5",), "whole"
        yield "4/a", sections("2/1", "2/2", "2/3", "2/4", "2/9", "2/10"), "whole"
        # Article 4(b)(i)–(iv) refers to the 1992 Act's Schedule 5.
        for letter, sub in zip("bcde", range(5, 9), strict=True):
            yield f"4/{letter}", sections(f"2/{sub}"), "qualified"
        yield "4/f/i", paras(2, 1), "qualified"
        yield "4/f/ii", paras(2, "3/1"), "qualified"
        yield "4/f/iii", paras(2, "3/7", "3/8"), "whole"
        yield "4/f/iv", paras(2, "4/a", "4/d"), "whole"
    elif item == TWO:
        for letter, n in zip("abc", (9, 12, 13), strict=True):
            yield f"2/{letter}", sections(n), "remainder"
    elif item == THREE:
        for letter, n in zip("abcde", (4, 6, 11, 14, 15), strict=True):
            yield f"2/1/{letter}", sections(n), "remainder"
        for letter, n in zip("abcd", (5, 16, 17, 36), strict=True):
            yield f"2/2/{letter}", sections(n), "whole"
        yield "3/a", sections(22), "qualified"
        yield "3/b/i", paras(4, 1), "qualified"
        yield "3/b/ii", paras(4, *range(2, 14)), "whole"
        yield "3/b/iii", paras(4, *range(14, 17)), "whole"
    elif item == FOUR:
        yield "2/a", sections(22), "remainder"
        yield "2/b/i", paras(4, 1), "remainder"
        yield "2/b/ii", paras(4, *range(21, 29)), "whole"
        yield "2/b/iii", paras(4, *range(29, 37)), "whole"
    elif item == FIVE:
        yield "2", sections(29), "whole"
    elif item == SIX:
        yield "2", sections(7), "remainder"


def parent(sources, index):
    doc = sources.document(ACT, "enacted")
    require(doc.digest == "2e4a902ba3aa5da2e854e5f5536d5b7b2224060726dd29f5354a19a088e49986"
            and read_assent(doc)["day"] == "2011-11-03" and index.parts["part/2"] == sections(*range(4, 19)),
            "Check the Pensions Act 2011, date and Part 2 scope")
    checked(doc, ACT, {
        "section/2/5": ("Social Security Contributions and Benefits Act 1992", "omit paragraphs"),
        "section/2/7": ("do not affect the application",), "section/2/8": ("apart from the amendments",),
        "section/22": ("Schedule 4",), "section/29/7": ("subsections (1) and (2)", "1 January 1997"),
        "section/29/8": ("subsections (3) and (4)", "same time as section 99 of the Pensions Act 2008"),
        "section/30/1": ("transitional provision",), "section/37": ("same extent",),
        "section/38/1": ("Part 2", "for the purposes of the exercise of the power", "day on which this Act is passed"),
        "section/38/1/a": ("modify a power to make an order or regulations",),
        "section/38/1/b": ("confer any such power",),
        "section/38/4": ("by order by the Secretary of State",),
        "section/38/5": ("different days for different purposes",), "section/38/7": ("by statutory instrument",),
    })
    return doc


def part_two(sources, doc):
    """Review orders and regulations separately from schemes modified by resolution."""
    old, older = (sources.document(k, "enacted") for k in (PREVIOUS, EARLIER))
    require(old.digest == "58cae440c35a3ec0a1d9d09306c9ec49b14161e5ba5f73281da8ea630805f96f"
            and older.digest == "de36e024a2816dfb2f0b9c4f49b53f6a7787c2c7b1add32fd359663104359cab",
            "Review powers and amendments in the earlier Pensions Acts")
    checked(old, PREVIOUS, {
        "section/99": ("“prescribed” means prescribed by regulations",),
        "section/5/8": ("in accordance with regulations",), "section/6/1": ("Regulations under section 5(8)",),
        "section/6/1/b": ("three years",), "section/6/2": ("regulations may make",),
        "section/28/6": ("Regulations may",), "section/32/1": ("by resolution modify",),
    })
    checked(older, EARLIER, {"section/256/1": ("No amount may be paid out", "reimbursing")})
    checked(doc, ACT, {"section/16": ("power of trustees to modify by resolution",),
                       "section/17": ("no indemnification",), "section/7": ("2 years and 9 months",)})
    sec5 = text(doc.root.find('.//*[@id="section-5"]'))
    require(sec5.count("£7,475") == 2 and "regulations" not in sec5 and "order" not in sec5,
            "Review section 5")
    return [reference(old), reference(older)]


# Positive, limited examples. No negative inference about omitted powers.
POWER_TEXT = {
    "4/1": "prescribed period", "4/3": "Regulations may provide", "4/4": "In subsection (8)",
    "4/5": "in subsection (4)", "4/6/a": "prescribed period", "4/6/b": "prescribed period",
    "6/2": "prescribed requirements", "6/4/a": "omit subsections (3) and (6)",
    "7": "2 years and 9 months", "8/1": "may make an order", "9": "may by order",
    "10/2": "prescribed amount", "11/2": "regulations must prescribe",
    "12/5/c": "prescribed alternative requirement", "12/6": "when regulations under subsection (2)(b) are first made",
    "12/7": "In subsection (6)", "13/2": "to the extent prescribed", "13/3": "a prescribed requirement",
    "13/4": "subsection (6)", "14/2": "prescribed period", "14/4": "may by regulations",
    "15/2": "personal pension scheme", "18": "Regulations may provide",
}


def power_rule(sources, index):
    """Illustrate s. 38(1) separately from the six orders. This is purpose-only evidence."""
    doc = parent(sources, index)
    part_two(sources, doc)
    for key, wording in POWER_TEXT.items():
        element = doc.root.find(f'.//*[@id="section-{key.replace("/", "-")}"]')
        require(f"section/{key}" in index.paths and element is not None and wording in text(element),
                f"Review limited power in s. {key}")
    paths = tuple(f"{ACT}/section/{key}" for key in POWER_TEXT)
    return Authority(f"{ACT}/section/38/1", read_assent(doc)["day"], paths, (), None, "qualified"), reference(doc)


def order_text(sources, item):
    made, sha = PINS[item]
    doc = sources.document(item, "made")
    preamble, parents = enabling_sources(doc)
    power = "section 38(4)" + (" and (5)" if item in (ONE, THREE) else "") + " of the Pensions Act 2011"
    require(doc.digest == sha and parents == [ACT] and power in preamble and
            [e.get("Date") for e in doc.root.iter(META + "Made")] ==
            [e.get("Date") for e in doc.root.iter(LEG + "DateSigned")] == [made], f"Verify making and power of {item}")
    words = {p.removeprefix("article/"): " ".join(v) for p, v in source_words(doc, item).items()}
    return doc, words


def checked_day(item, limb, quality, words):
    lead, = [p for p in DATES[item] if limb == p or limb.startswith(p + "/")]
    day, = printed_date(words[lead])
    require(day == DATES[item][lead] and day >= PINS[item][0] and "into force" in words[lead],
            f"Review the date for {item}/{limb}")
    clause = words[lead] + " " + words[limb]
    if "already in force" in clause:
        expected = "remainder"
    elif "in so far as" in clause:
        expected = "qualified"
    else:
        expected = "whole"
    require(quality == expected, f"Review scope at {item}/{limb}")
    return day


def supplemental(owner, orders, index, sources):
    """Replace this Act's automatic readings only when the caller supplied complete order controls."""
    if owner != ACT:
        return ()
    result = {}
    original = None
    for order in orders:
        item = order["item"]
        feed = order.get("order_change_feed") or {}
        if (item not in PINS or order.get("status") != "read" or not feed.get("complete")
                or not feed.get("pages") or feed.get("unique_entries") != 0
                or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") != []):
            continue
        if original is None:
            original = parent(sources, index)
        doc, words = order_text(sources, item)
        ref = reference(doc)
        require(order["parent"] == ACT and order["enabling_acts"] == [ACT] and order["made"] == PINS[item][0]
                and order["order_xml"] == order["appointment_edition"] == ref
                and feed["path"] == f"/changes/affected/{item}/data.feed" and feed == feed_for(sources, item),
                f"Review order and controls at {item}")
        if item == THREE:
            part_two(sources, original)
        for limb, roots, quality in groups(item):
            day = checked_day(item, limb, quality, words)
            require(set(roots) <= set(index.paths), f"Invalid provision in {item}/{limb}")
            authority = Authority(f"{item}/article/{limb}", day, tuple(f"{ACT}/{p}" for p in roots), (), None, quality)
            result[authority] = ref
    return tuple(result.items())


def transition(sources):
    doc = sources.document(TRANSITION, "made")
    require(doc.digest == "05d0a70a9eb94dcfda90f8f1247ee973f474f30e2a3dae07b6d3482504aba134",
            "Review the original transitional provisions")
    terms = checked(doc, TRANSITION, {
        "regulation/1/1": ("immediately after section 29",), "regulation/6": ("Imperial Home Decor Scheme",),
        "regulation/41/2": ("validity of scheme accounts",), "regulation/44/1": ("affects the validity",),
        "regulation/47/1": ("pension protection levies",), "regulation/69/2": ("regulation 64(2)", "section 29"),
        "regulation/72/1": ("no provision of Part 4",), "regulation/76/1": ("pension sharing",),
    })
    return {**reference(doc), "terms": terms}


def compare_record(record, rule, index):
    stage, = record["stages"]
    authority = record["affecting_path"]
    require(rule.clause == authority and rule.day == stage["day"], "Appointment date differs from the feed")
    refs = record["affected_refs"]
    paths = [r["path"] for r in refs]
    if authority == f"{ONE}/article/4/f/iv":
        prefix = f"{ACT}/schedule/2/paragraph/4"
        require(paths == [f"{ACT}/schedule/2", f"{prefix}/a/d"]
                and "schedule/2/paragraph/4/a/d" not in index.paths
                and rule.included == (f"{prefix}/a", f"{prefix}/d"), "Review the combined sibling reference")
        targets = list(rule.included)
    elif authority == f"{ONE}/article/4/a":
        targets = [f"{ACT}/section/2/{n}" for n in (1, 2, 3, 4, 9, 10)]
        require(refs[0]["tag"] == "SectionRange" and refs[0]["up_to"] == targets[3]
                and paths == [targets[n] for n in (0, 0, 3, 4, 5)], "Review the range and two extra subsections")
    elif authority == f"{ONE}/article/4/f/iii":
        targets = paths[1:]
        require(targets == list(rule.included), "Check the linked Schedule 2 siblings")
    else:
        targets = [paths[-1]]
    require(all(any(within(root, target) for root in rule.included)
                and target.removeprefix(ACT + "/") in index.paths for target in targets), "Unverified effect address")
    difference = authority in {f"{THREE}/article/2/2/{letter}" for letter in "abc"}
    require((stage["qualification"], rule.quality) == ("remainder", "whole") if difference
            else stage["qualification"] == rule.quality, "Unexpected qualification in the record")
    return {"effect_id": record["id"], "uri": record["attributes"]["URI"], "label": record["affected_label"],
            "clause": authority, "recorded": stage["qualification"], "targets": targets,
            "linked_paths": paths, "reviewed": rule.quality}


def coverages(rules, doc):
    addresses = {p for p, *_ in index_variants(doc.root, ACT, "")[0]}
    counts = Counter()
    for path in addresses:
        hits = [a for a in rules if any(within(root, path) for root in a.included)]
        require(len({a.day for a in hits if a.quality == "whole"}) <= 1, "Conflicting whole appointments")
        counts[next((q for q in ("whole", "remainder", "qualified") if any(a.quality == q for a in hits)),
                    "outside_orders")] += 1
    return dict(sorted(counts.items()))


def verify(sources):
    doc = sources.document(ACT, "enacted")
    index = provisions(doc)
    feed = feed_for(sources, ACT)
    effects = complete_changes(sources, feed)
    starts = [r for r in effects if r["type"] == "coming into force"]
    require(len(starts) == 79 and {r["affecting_act"] for r in starts} == set(PINS), "Review recorded orders")
    originals = {k: reference(sources.document(k, "made")) for k in PINS}
    controls = {k: feed_for(sources, k) for k in PINS}
    orders = appointment_sources(ACT, doc, set(PINS), originals, controls, sources, index, {})
    pairs = supplemental(ACT, orders, index, sources)
    rules = {a.clause: a for a, _ in pairs}
    require(len(rules) == len(pairs) and set(rules) == {r["affecting_path"] for r in starts},
            "Unaccounted-for appointment clause")
    matches = [compare_record(r, rules[r["affecting_path"]], index) for r in starts]
    six, _ = order_text(sources, SIX)
    table = [[text(c) for c in r] for r in six.root.iter() if r.tag.endswith("}tr")]
    expected = [[f"Section {n}" + (" (for all remaining purposes)" if n in (4, 6, 11, 14, 15) else ""),
                 "30th June 2012", "2012/1681"] for n in (4, 5, 6, 11, 14, 15, 16, 17, 36)]
    require([r for r in table if r[-1] == "2012/1681" and r[1] == "30th June 2012"] == expected,
            "Review the later table of appointments")
    power, _ = power_rule(sources, index)
    return {"act": reference(doc), "earlier": part_two(sources, doc), "power_only": asdict(power),
            "orders": originals, "later_changes": controls, "transition_as_made": transition(sources),
            "bindings": [asdict(a) for a, _ in pairs], "counts": dict(Counter(a.quality for a in rules.values())),
            "addresses_before_extent": coverages(rules.values(), doc),
            "later_commencement_table": expected, "act_changes": feed, "comparisons": matches}


def proof(data):
    rules = {a["clause"]: a for a in data["bindings"]}
    dates = {}
    for a in rules.values():
        for path in a["included"]:
            if path.startswith(f"{ACT}/schedule/4/paragraph/") and a["quality"] == "whole":
                paragraph = int(path.rsplit("/", 1)[1])
                require(paragraph not in dates, "Duplicate appointment for Schedule 4")
                dates[paragraph] = a["day"]
    require(set(dates) == set(range(2, 38)), "Missing appointment in Schedule 4")
    actual = ",\n  ".join(f"({n}, {day_term(dates[n])})" for n in sorted(dates))
    return f"""import UKLaw.Interpretation.PurposeCommencement

namespace UKLaw.PensionsOrders2011
open Std.Time Interpretation.PurposeCommencement

private def assent : PlainDate := {day_term(data['power_only']['day'])}
private def seven : PlainDate := {day_term(rules[SIX + '/article/2']['day'])}

/-- Section 38(1) only concerns amendments conferring or modifying an order
    or regulation power, and only its exercise. The later date is the
    appointment for the remainder of section 7. -/
def startSeven (modifiesPower exercise : Finding) : Assessment PlainDate :=
  firstApplicableDay [(assent, modifiesPower.and exercise), (seven, .established)]

example : startSeven .established .established = .established assent ∧
    startSeven .established .ruledOut = .established seven ∧
    startSeven .unverified .established = .needsEvidence .earlierCommencement := by decide +kernel

private def january : PlainDate := {day_term(rules[ONE + '/article/3/d']['day'])}
private def july : PlainDate := {day_term(rules[THREE + '/article/3/a']['day'])}
private def march : PlainDate := {day_term(rules[FOUR + '/article/2/a']['day'])}

/-- Section 22 and Schedule 4 paragraph 1 by the paragraph they introduce. -/
def bridge (n : Nat) : Option PlainDate :=
  if (17 ≤ n && n ≤ 20) || n == 37 then some january
  else if 2 ≤ n && n ≤ 16 then some july
  else if 21 ≤ n && n ≤ 36 then some march
  else none

private def starts : List (Nat × PlainDate) := [
  {actual}]

example : starts.map Prod.fst = List.range' 2 36 ∧
    starts.all (fun r => bridge r.1 == some r.2) = true ∧
    bridge 1 = none ∧ bridge 38 = none := by decide +kernel

example : firstApplicableDay [(january, .unverified), (july, .ruledOut),
    (march, .established)] = .needsEvidence .earlierCommencement := by decide +kernel

end UKLaw.PensionsOrders2011
"""


def report(data):
    counts = data["addresses_before_extent"]
    return f"""# Pensions Act 2011 commencement orders

The [reader](../../../../audit/pensions_orders_2011.py) checks six made orders, their signatures, powers and later changes. All six changes feeds were complete with no recorded later effects. The [receipt](sources.json) links {len(data['bindings'])} appointing clauses to all {len(data['comparisons'])} recorded starts. Before checking territorial extent or subsequent changes, {counts['whole']} original addresses have a whole appointment, {counts['remainder']} have an upper bound and {counts['qualified']} have only limited evidence. Another {counts['outside_orders']} addresses fall outside these orders, including provisions with direct statutory starts.

## Appointment dates

| Order | Whole appointments | Other scope |
| --- | --- | --- |
| [No. 1](https://www.legislation.gov.uk/uksi/2011/3034/made) | 1 January 2012, s. 20. 3 January 2012, ss. 19, 21, 23–24, 26, 34–35, Sch. 4 paras. 17–20 and 37, Sch. 5. 6 April 2012, s. 2(1)–(4), (9), (10) and Sch. 2 paras. 3(7)–(8), 4(a), (d). | 3 January, remainder of s. 8 and limited s. 22 and Sch. 4 para. 1. 6 April, limited s. 2(5)–(8) and Sch. 2 paras. 1 and 3(1). |
| [No. 2](https://www.legislation.gov.uk/uksi/2012/682/made) | — | 6 March 2012, remainder of ss. 9, 12 and 13. |
| [No. 3](https://www.legislation.gov.uk/uksi/2012/1681/made) | 30 June 2012, ss. 5, 16, 17 and 36. 23 July 2012, Sch. 4 paras. 2–16. | 30 June, remainder of ss. 4, 6, 11, 14 and 15. 23 July, limited s. 22 and Sch. 4 para. 1. |
| [No. 4](https://www.legislation.gov.uk/uksi/2013/585/made) | 13 March 2013, Sch. 4 paras. 21–36. | Same day, remainder of s. 22 and Sch. 4 para. 1. |
| [No. 5](https://www.legislation.gov.uk/uksi/2014/1683/made) | 24 July 2014, s. 29. | Retrospective amendments and restrictions discussed below. |
| [No. 6](https://www.legislation.gov.uk/uksi/2015/676/made) | — | 1 April 2015, remainder of s. 7. |

## Purpose and reference checks

[Section 38(1)](https://www.legislation.gov.uk/ukpga/2011/19/section/38/enacted) applies on **3 November 2011** only to exercise of a power to make orders or regulations that a Part 2 amendment confers or modifies. The reader separately checks selected power provisions, including sections 10(2) and 18. No order here gives either section a whole start. The [Lean checks](Checked.lean) separate the section 7 regulation-making purpose from its later commencement and verify paragraph coverage for all three Schedule 4 stages.

The register marks sections 5, 16 and 17 as remainders. No. 3 article 2(2) omits the qualification in article 2(1). These amendments address earnings thresholds, a power to modify schemes by resolution, and reimbursement of penalties. The separate table in No. 6 corroborates the unqualified appointments. This reading preserves the register's original classifications in the receipt.

No. 1 article 4(f)(iv) specifies **separate paragraphs 4(a) and 4(d)** of Schedule 2. [The official feed](https://www.legislation.gov.uk/changes/affected/ukpga/2011/19/data.feed) links effect `key-b747287e07ca2e06719b081867780389` to a nonexistent nested paragraph 4(a)(d). This is a metadata discrepancy. Article 4(b) concerns Schedule 5 of the **1992 Act**. The 2011 Act's own Schedule 5 is appointed under article 3(j).

[Section 29(7)–(8)](https://www.legislation.gov.uk/ukpga/2011/19/section/29/enacted) backdates particular amendments to 1 January 1997 or, for the relevant definition, [5 July 2010](../pensions/coverage.json). [SI 2014/1711](https://www.legislation.gov.uk/uksi/2014/1711/made) takes effect immediately after section 29. Regulation 6 excludes the Imperial Home Decor Scheme. Regulations 41, 44, 47, 69, 72 and 76 protect specified earlier matters on conditions. This review checks those provisions as made and leaves scheme-specific application and later legal survival open.

## Offline replay

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.pensions_orders_2011 --expect {OUTPUT}/sources.json
~~~
"""


def run(output, expect=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    subprocess.run(["lake", "build", "UKLaw.Interpretation.PurposeCommencement"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="pensions-", dir=output) as temp:
        path = Path(temp)
        lean = path / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        summary = path / "REPORT.md"
        summary.write_text(report(data), encoding="utf-8")
        data["proof_sha256"], data["report_sha256"] = digest(lean), digest(summary)
        receipt = path / "sources.json"
        receipt.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        if expect is not None:
            require(receipt.read_bytes() == expect.read_bytes(), "Evidence changed")
            for file in (lean, summary):
                require(file.read_bytes() == (expect.parent / file.name).read_bytes(), f"Review {file.name}")
            if output.resolve() == expect.parent.resolve():
                return
        for file in (receipt, lean, summary):
            file.replace(output / file.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    run(args.output, args.expect)
    print("Verified 6 Pensions Act orders against 79 records.")


if __name__ == "__main__":
    main()
