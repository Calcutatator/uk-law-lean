"""Offline primary-source and Lean checks for the two NI Budget Acts of 2011."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .ni_budget_2012 import pennies, table
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2011/ni-budget")
MODEL = Path("UKLaw/Legislation/NorthernIrelandBudget2011.lean")
FIRST, SECOND, REVISION, REPEAL = "nia/2011/14", "nia/2011/29", "nia/2012/2", "nia/2014/10"
INTERPRETATION = "apni/1954/33"
ACTS = {
    FIRST: ("march", "2011-03-22", "f7beedb52f13bcf82715c31dd0241d27fbecb24fc61061908ec5b5f75158c7a4"),
    SECOND: ("july", "2011-07-25", "c5e12b67caeff82d68d31a9799d537561a760421b72751fad3f39cc2809f713c"),
    REVISION: ("revision", "2012-03-20", "f17c74e589226dc6dda2d40b6e97ff0e56cc7f56a4b6bb9870ab6a2fa0fd5acd"),
    REPEAL: ("repeal", "2014-07-16", "23bfe6dce7f6f9ee965ab37705b9b22b474bee34b58a89131b5cfac5479400f6"),
}


def budget(sources, owner):
    doc = sources.document(owner, "enacted")
    _, day, expected = ACTS[owner]
    require(doc.digest == expected and read_assent(doc)["day"] == day, f"Check source or assent for {owner}")
    timing = re.compile(r"\b(?:commencement|commences?|into force|into operation|expires?)\b", re.IGNORECASE)
    require(not any(timing.search(t) for path, parts in source_words(doc, owner).items()
                    if path.startswith("section/") for t in parts), f"Check default timing for {owner}")
    return doc


def interpretation(sources):
    tests = {
        "section/1/a": ("Act of the Assembly",), "section/1/b": ("any provision",),
        "section/1/f": ("statutory provision", "in force in Northern Ireland"),
        "section/2/1": ("unless a contrary intention",), "section/2/2": ("contrary intention",),
        "section/13/1": ("receives the Royal Assent",), "section/14/1": ("immediately on the expiration",),
        "section/28/1": ("shall not be deemed",), "section/28/2": ("instituted, continued or enforced",),
        "section/28/2/a": ("revive",), "section/28/2/b": ("previous operation", "duly done"),
        "section/28/2/c": ("acquired, accrued or incurred",), "section/28/2/d": ("penalty",),
        "section/28/2/e": ("investigation, legal proceeding or remedy",),
        "section/28/3": ("continuance in force",), "section/28/4": ("expires, lapses",),
        "section/28/5": ("express saving",), "section/39/4": ("Sunday or a public holiday",),
        "section/39/6/e": ("ending at midnight",), "section/39/8": ("bank holiday",),
    }
    editions, common = {}, None
    for day in sorted({v[1] for v in ACTS.values()} | {"2012-03-31"}):
        doc = sources.document(INTERPRETATION, day)
        clauses = checked(doc, INTERPRETATION, tests)
        require(common is None or clauses == common, "Interpretation clauses changed")
        editions[day], common = reference(doc), clauses
    return {"editions": editions, "terms": common}


def repeal_table(doc, original_year, chapters, section, schedule):
    clause, = source_words(doc, SECOND if original_year == 2008 else REPEAL)[f"section/{section}"]
    require(clause.replace("Schedule ", "Schedule") ==
            f"The statutory provisions mentioned in Schedule{schedule} are hereby repealed to the extent "
            "specified in the second column of that Schedule.", "Check the operative repeal clause")
    rows = table(doc, schedule)
    require([c.lower() for c in rows[0]] == ["short title", "extent of repeal"]
            and rows[1:] == [[f"The Budget{name} Act (Northern Ireland) {original_year} (c. {chapter}).",
                              "The whole Act."] for name, chapter in zip(("", " (No. 2)"), chapters, strict=True)],
            "Check both whole-Act repeals")
    return rows


def schedule_text(doc, number):
    # Revised XML moves the currency marker to each column header and
    # merges headings. July nil entries can appear as empty cells.
    rows = table(doc, number)
    return re.sub(r"\s+|\(£\)|—", "", "".join(c for r in rows for c in r)).replace("’", "'")


def verified_repeal(sources, owner):
    require(owner in (FIRST, SECOND), "Check the 2011 Act identifier")
    original, later = budget(sources, owner), budget(sources, REPEAL)
    repeal_table(later, 2011, (14, 29), 5, 3)
    day = ACTS[REPEAL][1]
    feed = feed_for(sources, owner)
    change, = complete_changes(sources, feed)
    stage, = change["stages"]
    require(change["type"] == "repealed" and change["affected_act"] == owner and change["affected_label"] == "Act"
            and change["affecting_act"] == REPEAL and change["affecting_path"] == f"{REPEAL}/schedule/3"
            and not change["savings"] and not stage["commencing_savings"] and stage["qualification"] == "whole"
            and stage["day"] == day and not stage["additional_scope"], f"Check recorded repeal at {owner}")
    before = sources.document(owner, "2014-07-15")

    def sections(doc):
        return {k: v for k, v in source_words(doc, owner).items() if k.startswith("section/")}

    require(before.root.find(".//" + LEG + "Body").get("RestrictStartDate") == ACTS[owner][1]
            and sections(before) == sections(original)
            and all(schedule_text(original, n) == schedule_text(before, n) for n in range(1, 5 + int(owner == SECOND))),
            f"Review intervening text at {owner}")
    after = sources.document(owner, day)
    snapshot = sources.document(owner, str(AS_OF))
    for doc in (after, snapshot):
        note, = doc.root.iter(LEG + "Commentary")
        require(note.get("id") == change["id"] and "Act repealed (16.7.2014)" in text(note)
                and doc.root.find(".//" + LEG + "Body").get("RestrictStartDate") == day
                and not source_words(doc, owner), f"Unexpected repeal annotation for {owner}")
    return {"day": day, "authority": reference(later), "clause": change["affecting_path"],
            "effect_id": change["id"], "before": reference(before), "on_day": reference(after),
            "audit_date": reference(snapshot), "feed": feed}


def amount(cell, revised):
    """Treat a bare dash as nil, including the two separate dashes in Sch 2."""
    if revised and cell in ("-", "- -"):
        return 0, 0
    if not revised:
        return pennies(cell), None
    match = re.fullmatch(r"(\S+) \(([+-][0-9,]*|-)\)", cell)
    require(match is not None, f"Unexpected revised amount {cell!r}")
    return pennies(match[1]), pennies(match[2])


def column(doc, n, col, heading, revised):
    rows = table(doc, n)
    require(rows[0][col - 1] == heading and rows[1] == ["(£)"] * (len(rows[0]) - 1)
            and rows[-1][0] in ("TOTAL", "TOTAL£"), "Unexpected table headers or units")
    lines, office = [], None
    for i, row in enumerate(rows[2:-1], 3):
        if not any(row[1:]):
            if row[0].isupper():
                office = row[0]
            continue
        require(office and len(row) == len(rows[0]), "Check budget columns and department heading")
        entry = row[0]
        if heading == "Sums Granted" or heading == "Excess Sums Granted":
            require(entry.startswith("For expenditure by"), "Unexpected appropriation purpose")
            label = ""
        else:
            require(re.match(r"^[A-C]\. For use by", entry), "Unexpected resource purpose")
            label = entry[0]
        value, change = amount(row[col - 1], revised)
        lines.append({"row": i, "office": office, "label": label, "cell": row[col - 1],
                      "pence": value, "change": change})
    total, delta = amount(rows[-1][col - 1], revised)
    require(sum(line["pence"] for line in lines) == total and
            (not revised or sum(line["change"] for line in lines) == delta), "Budget column does not add up")
    return {"heading": heading, "lines": lines, "total": total, "change": delta}


def historical_caps(doc, columns):
    schedule = table(doc, 4)
    agr = "DEPARTMENT OF AGRICULTURE AND RURAL DEVELOPMENT"
    edu = "DEPARTMENT OF EDUCATION"
    require(schedule[2] == [agr, ""] and schedule[3][0].startswith("A. For use by the Department of Agriculture")
            and schedule[4:6] == [[edu, ""], ["Teachers’ superannuation", ""]]
            and schedule[6][0].startswith("A. For use by the Department of Education on pensions, allowances")
            and table(doc, 3)[2] == [agr, ""], "Check retrospective excess purposes")
    lines = columns[f"{SECOND}/4/2"]["lines"]
    require([(r["office"], r["row"]) for r in lines] == [(agr, 4), (edu, 7)], "Review departmental caps")
    return {"agricultureAndRuralDevelopment": lines[0]["pence"], "education": lines[1]["pence"]}


def revised_lines(columns, earlier, target):
    result = []
    for revised, *old in zip(columns[target]["lines"], *(columns[p]["lines"] for p in earlier), strict=True):
        require(all((r["office"], r["label"]) == (revised["office"], revised["label"]) for r in old),
                "A revised line changed department or letter")
        prior = [r["pence"] for r in old]
        require(sum(prior) + revised["change"] == revised["pence"], "Budget revision does not reconcile")
        result.append({"prior": prior, "delta": revised["change"], "revised": revised["pence"]})
    return {"earlier": earlier, "revision": target, "comparisons": result}


def finance(sources):
    docs = {owner: budget(sources, owner) for owner in ACTS}
    inputs = {owner: {**reference(doc), "assent": read_assent(doc)["day"]} for owner, doc in docs.items()}
    for key in (FIRST, REVISION):
        previous = int(key.split("/")[1]) - 1
        inputs[key]["terms"] = checked(docs[key], key, {
            "section/1/3": (f"supersede those in section 4 of the Budget Act (Northern Ireland) {previous}",
                            f"section {2 if key == FIRST else 1} of the Budget (No. 2) Act (Northern Ireland) {previous}"),
            "section/2/4": (f"supersede those in section 6 of the Budget Act (Northern Ireland) {previous}",
                            f"section 3 of the Budget (No. 2) Act (Northern Ireland) {previous}"),
            "section/3/3": (f"supersede those set by section 4 of the Budget (No. 2) Act (Northern Ireland) {previous}",),
            "section/2/5": ("does not include accruing resources",),
        })
    inputs[FIRST]["terms"].update(checked(docs[FIRST], FIRST, {
        **{f"section/{p}": (f"section {n} of the Budget (No. 3) Act (Northern Ireland) 2010",)
           for p, n in (("1/3", 1), ("2/4", 3), ("3/3", 4))},
        "section/6/4": ("does not include accruing resources",),
    }))
    inputs[SECOND]["terms"] = checked(docs[SECOND], SECOND, {
        "section/6/1": ("Department of Agriculture and Rural Development and the Department of Education",),
        "section/6/2": ("department mentioned in subsection (1)", "up to the amounts", "corresponding entries"),
        "section/6/3": ("additional to any resources or accruing resources",),
        "section/7": ("repealed to the extent specified",),
        "section/8": ("does not include accruing resources",),
    })
    inputs[SECOND]["repeals"] = repeal_table(docs[SECOND], 2008, (3, 11), 7, 5)
    inputs[REPEAL]["repeals"] = repeal_table(docs[REPEAL], 2011, (14, 29), 5, 3)
    inputs[REPEAL]["terms"] = checked(docs[REPEAL], REPEAL, {"section/5": ("repealed",)})
    figures, columns = [], {}
    heads = {"supply": "Sums Granted", "resources": "Resources authorised for use", "accruing": "Total Accruing Resources"}
    revised = [(1, "supply", 1), (2, "resources", 2), (3, "accruing", 2)]
    parts = {
        FIRST: [(s, k, n, 2011) for s, k, n in revised] +
               [(4, "supply", 3, 2012), (5, "borrowing", None, 2012), (6, "resources", 4, 2012)],
        SECOND: [(1, "supply", 1, 2012), (2, "borrowing", None, 2012), (3, "resources", 2, 2012),
                 (4, "accruing", 2, 2012), (5, "supply", 3, 2010), (6, "resources", 4, 2010)],
        REVISION: [(s, k, n, 2012) for s, k, n in revised],
    }
    for key, items in parts.items():
        words = source_words(docs[key], key)
        for sec, kind, n, year in items:
            lines = {k: " ".join(v) for k, v in words.items() if k.startswith(f"section/{sec}/") and k.count("/") == 2}
            body = " ".join(lines.values())
            amounts = re.findall(r"£([0-9,]+(?:\.[0-9]{2})?)", body)
            if kind == "borrowing":
                require("Department of Finance and Personnel may borrow" in body
                        and f"on the credit of the sum specified in section {sec - 1}" in body
                        and "not exceeding in the whole" in body and "shall be repaid, with any interest due" in body
                        and "out of the Consolidated Fund not later than 31st March 2012" in body, "Check borrowing")
            else:
                require(f"year ending 31st March {year}" in body and f"Schedule {n}" in body, "Check appropriation year")
                if kind == "supply":
                    require("Consolidated Fund" in body and "appropriated" in body, "Check supply")
                elif kind == "resources":
                    require("up to the amounts" in body and "resources" in body, "Check authorisation")
                else:
                    require("column 3" in body and "may be directed" in body and not amounts, "Check accruing limits")
                col = 3 if kind == "accruing" else 2
                heading = "Excess Sums Granted" if key == SECOND and n == 3 else heads[kind]
                data = column(docs[key], n, col, heading, key != SECOND and n <= 2)
                columns[f"{key}/{n}/{col}"] = data
            if kind == "accruing":
                pence = data["total"]
            else:
                pounds, = amounts
                pence = pennies(pounds)
            if n:
                require(pence == data["total"], f"Cap differs from schedule at {key} section {sec}")
            inputs[key]["terms"].update(lines)
            figures.append({"source": ACTS[key][0], "section": sec, "year": year, "head": kind, "pence": pence})
    changes = []
    for n, col in ((1, 2), (2, 2), (2, 3)):
        earlier = ([f"{FIRST}/{n + 2}/{col}"] if col == 2 else []) + [f"{SECOND}/{n}/{col}"]
        changes.append(revised_lines(columns, earlier, f"{REVISION}/{n}/{col}"))
    return {"acts": inputs, "columns": columns, "figures": figures, "revisions": changes,
            "historical_line_caps": historical_caps(docs[SECOND], columns)}


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    data = {"as_of": str(AS_OF), "finance": finance(sources), "interpretation": interpretation(sources),
            "repeals": {item: verified_repeal(sources, item) for item in (FIRST, SECOND)}}
    data["input_hashes"] = {str(p): digest(p) for p in (
        Path("audit/ni_budget_2011.py"), Path("audit/ni_budget_2012.py"), MODEL,
        Path("UKLaw/Interpretation/NorthernIrelandPeriods.lean"), Path("UKLaw/Interpretation/PrimaryCommencement.lean"))}
    return data


def proof(result):
    lines = ["import UKLaw.Legislation.NorthernIrelandBudget2011", "",
             "open Std.Time UKLaw.Legislation.NorthernIrelandBudget2011",
             "open UKLaw.Interpretation.PrimaryCommencement", "", "set_option maxHeartbeats 1000000", ""]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    data = result["finance"]
    for owner, (name, _, _) in ACTS.items():
        day = day_term(data["acts"][owner]["assent"])
        check(f"assent .{name} = {day} ∧ readTiming .northernIrelandAct (assent .{name}) .commencement "
              f".statutoryDefault = .dated .commencement {day}")
    for owner, b in ((FIRST, "first"), (SECOND, "second")):
        end = day_term(result["repeals"][owner]["day"])
        start = ACTS[owner][0]
        check(f"status .{b} ((assent .{start}).addDays (-1)) = .beforeAssent ∧ "
              f"status .{b} (assent .{start}) = .commenced")
        check(f"status .{b} ((assent .repeal).addDays (-1)) = .commenced ∧ status .{b} {end} = .repealed")
    figures = [f"⟨.{g['source']}, {g['section']}, {g['year']}, .{g['head']}, {g['pence']}⟩" for g in data["figures"]]
    check("figures = [\n  " + ",\n  ".join(figures) + "]")
    for key, col in data["columns"].items():
        lines.append(f"-- {key} in pence")
        for field in ("pence", "change"):
            total = col["total" if field == "pence" else "change"]
            if total is None:
                continue
            body = ", ".join(str(entry[field]) for entry in col["lines"])
            check(f"([{body}] : List Int).sum = {total}")
    for row in data["revisions"]:
        lines.append("-- Revised entries in department and line order for " + row["revision"])
        comparisons = []
        for line in row["comparisons"]:
            prior = " + ".join(str(v) for v in line["prior"])
            comparisons.append(f"({prior}, {line['delta']}, {line['revised']})")
        check("([" + ", ".join(comparisons) + "] : List (Int × Int × Int)).all "
              "(fun (old, delta, revised) => old + delta == revised)")
    for kind in ("supply", "resources", "accruing", "borrowing"):
        original = "[.july]" if kind == "accruing" else "[.march, .july]"
        final = original if kind == "borrowing" else "[.revision]"
        check(f"(forYear ((assent .revision).addDays (-1)) 2012 .{kind}).map Figure.source = {original}")
        check(f"(forYear (assent .revision) 2012 .{kind}).map Figure.source = {final}")
    check("forYear ((assent .july).addDays (-1)) 2010 .resources = []")
    check("(forYear (assent .july) 2010 .resources).map Figure.pence = [1783699470]")
    for dept, cap in data["historical_line_caps"].items():
        check(f"lineCap .{dept} = some {cap}")
        check(f"fitsSectionSix ⟨.{dept}, 2010, .established, false, {cap - 1}, 1⟩ = .established")
        check(f"fitsSectionSix ⟨.{dept}, 2010, .established, false, {cap - 1}, 2⟩ = .ruledOut")
    check("369685214 < 1783699470 ∧ fitsSectionSix ⟨.education, 2010, .established, false, 0, 369685214⟩ = .ruledOut")
    check("fitsSectionSix ⟨.education, 2010, .unverified, false, 0, 1⟩ = .unverified")
    check("fitsSectionSix ⟨.education, 2010, .ruledOut, false, 0, 1⟩ = .ruledOut")
    check("fitsSectionSix ⟨.education, 2010, .established, true, 0, 1⟩ = .ruledOut")
    check("fitsSectionSix ⟨.education, 2011, .established, false, 0, 1⟩ = .ruledOut")
    check("fitsSectionSix ⟨.other, 2010, .established, false, 0, 1⟩ = .ruledOut")
    check("withinCredit .first 332733099999 1 ∧ ¬ withinCredit .first 332733099999 2")
    check("withinCredit .second 407084699999 1 ∧ ¬ withinCredit .second 407084699999 2")
    check("yearEnd.weekday.toOrdinal.val = 6")
    check("repaymentDeadline .established (fun _ => .ruledOut) = some yearEnd")
    check("repaymentDeadline .established (fun _ => .unverified) = none")
    check("repayment (some yearEnd) yearEnd .established 100 1 101 = .established")
    check("repayment (some yearEnd) yearEnd .established 100 1 100 = .ruledOut")
    check("repayment (some yearEnd) yearEnd .ruledOut 100 1 101 = .ruledOut")
    check("repayment (some yearEnd) (yearEnd.addDays 1) .established 100 1 101 = .ruledOut")
    check("repayment none (yearEnd.addDays 1) .established 100 1 101 = .unverified")
    for matter in ("previousOperation", "dulyDone", "accruedRight", "incurredObligation", "penalty", "relatedRemedy"):
        check(f"saved (assent .repeal) .{matter} .established .ruledOut = .established")
    check("saved (assent .repeal) .incurredObligation .unverified .ruledOut = .unverified")
    check("saved (assent .repeal) .relatedRemedy .established .established = .ruledOut")
    for matter in ("reviveEarlierAct", "newGrant", "continuingInstrument"):
        check(f"saved (assent .repeal) .{matter} .established .ruledOut = .ruledOut")
    return "\n".join(lines) + "\n"


def report(data):
    finance_data = data["finance"]
    count = sum(len(c["lines"]) for c in finance_data["columns"].values())
    revisions = sum(len(c["comparisons"]) for c in finance_data["revisions"])
    return f"""# Northern Ireland Budget Acts of 2011

Both Acts were repealed in full at the **beginning of 16 July 2014**. [Section 5](https://www.legislation.gov.uk/nia/2014/10/section/5/enacted) of the second 2014 Budget Act gives effect to [Schedule 3](https://www.legislation.gov.uk/nia/2014/10/schedule/3/enacted). The repeal applies to both named Acts. The Assembly Acts contain no separate commencement day. [Sections 13 and 14 of the Interpretation Act](https://www.legislation.gov.uk/apni/1954/33/section/14/2014-07-16) put commencement at the start of the Royal Assent day.

| Act | First day | Last day before repeal |
| --- | --- | --- |
| [Budget Act 2011](https://www.legislation.gov.uk/nia/2011/14/body/enacted) | 22 March 2011 | 15 July 2014 |
| [Budget (No. 2) Act 2011](https://www.legislation.gov.uk/nia/2011/29/body/enacted) | 25 July 2011 | 15 July 2014 |

The [reader](../../../../audit/ni_budget_2011.py) checks the operative clause and table, the two complete changes feeds with one repeal apiece, and the texts before repeal, on repeal day and on {data['as_of']}. It checks the pre-repeal sections and compares the continuous schedule text after normalising typography, currency markers and nil em dashes. The [receipt](sources.json) records the source editions and SHA-256 digests.

## A limit the overall total cannot show

[July section 6](https://www.legislation.gov.uk/nia/2011/29/section/6/enacted) authorises additional resources for the year ending **31 March 2010**. The July 2011 date of that authority and the earlier year it covers are separate. [Schedule 4](https://www.legislation.gov.uk/nia/2011/29/schedule/4/enacted) sets the limit for each department and purpose.

| Department and entry | Additional limit |
| --- | ---: |
| Agriculture and Rural Development, entry A | £14,140,142.57 |
| Education, teachers’ superannuation, entry A | £3,696,852.13 |
| Total | £17,836,994.70 |

The [Lean model](../../../../UKLaw/Legislation/NorthernIrelandBudget2011.lean) proves that the two line limits imply the aggregate limit. A hypothetical £3,696,852.14 charged solely to the Education entry fits the overall amount but exceeds the line by a penny. The check rejects it. Only amounts charged to this additional authority count against its limits. Accruing resources fall outside section 6 under section 8. Where purpose evidence is missing, a claim inside the ceiling stays unverified. Section 5 separately appropriates £23,278,781.13 of supply for Agriculture and Rural Development under Schedule 3.

## Other amounts and revisions

The figures below are in pounds. The accruing column sums the limits on directions for specific purposes. It does not create an unrestricted fund.

| Financial year and enactment | Supply | Resources | Accruing limits |
| --- | ---: | ---: | ---: |
| 2010–11, March 2011 revision | 15,345,417,000 | 16,233,236,000 | 2,356,226,000 |
| 2011–12, March 2011 | 6,654,663,000 | 7,336,432,000 | — |
| 2011–12, July 2011 | 8,141,695,000 | 8,656,468,000 | 2,116,272,000 |
| 2011–12, March 2012 revision | 15,244,040,000 | 16,220,944,000 | 2,221,321,000 |

On **20 March 2012** [sections 1(3), 2(4) and 3(3) of the next Budget Act](https://www.legislation.gov.uk/nia/2012/2/body/enacted) superseded the corresponding 2011–12 authorisations. The revised totals replace the earlier figures. The [kernel checks](Checked.lean) verify sums over {count} financial entries in 13 columns and reconcile {revisions} adjusted lines against the earlier figures. The reader matches row order, department and line letter. It treats printed dashes as nil. These tests do not equate every word of each purpose or reconstruct the three Acts of 2010.

## Borrowing and repeal

[March section 5](https://www.legislation.gov.uk/nia/2011/14/section/5/enacted) caps aggregate borrowing against March section 4 at £3,327,331,000. [July section 2](https://www.legislation.gov.uk/nia/2011/29/section/2/enacted) caps borrowing against July section 1 at £4,070,847,000. The March 2012 replacement clauses omit both powers. Both clauses require repayment of principal with interest due from the Consolidated Fund by **31 March 2012**. This was a Saturday. [Interpretation Act section 39(4)](https://www.legislation.gov.uk/apni/1954/33/section/39/2012-03-31) extends deadlines falling on Sundays or public holidays. Saturday alone gives no extension. The model leaves any special holiday or contrary intention open.

[Section 28](https://www.legislation.gov.uk/apni/1954/33/section/28/2014-07-16), subject to [section 2](https://www.legislation.gov.uk/apni/1954/33/section/2/2014-07-16), preserves prior operation, qualifying transactions, accrued rights, incurred obligations and related remedies. A remedy can be pursued later if the underlying basis qualifies. Those defaults alone give no fresh spending authority, continuation of an instrument or revival of the two 2008 Acts repealed by [July 2011 section 7 and Schedule 5](https://www.legislation.gov.uk/nia/2011/29/schedule/5/enacted).

This is a historical reading of the named enactments. The checks leave actual transactions, debt, legal compliance, all individual purpose classifications and other possible authorities open. Python supplies the mapping from the official text to the formal inputs. Lean checks the encoded rules and amounts.

## Offline replay

The replay requires the cached official XML documents and feeds. It rechecks Lean before comparing the receipt, report and generated proof byte for byte.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_budget_2011 --expect {OUTPUT}/sources.json
~~~
"""


def run(output, expect=None):
    data = evidence()
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandBudget2011"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="budget-", dir=output) as temp:
        path = Path(temp)
        lean = path / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        summary = path / "REPORT.md"
        summary.write_text(report(data), encoding="utf-8")
        data["proof_sha256"] = digest(lean)
        data["report_sha256"] = digest(summary)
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
    print("Verified both 2011 Northern Ireland Budget Acts and their whole-Act repeal.")


if __name__ == "__main__":
    main()
