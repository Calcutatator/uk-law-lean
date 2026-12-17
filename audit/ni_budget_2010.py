"""Reconcile the 2010 Northern Ireland Budget Acts, including a devolution gate and print discrepancy."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import ni_budget_2011 as prior
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .ni_budget_2012 import pennies, table
from .primary_2024_events import complete_changes
from .primary_cohort import authority_passages, enabling_sources
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2010/ni-budget")
MODEL = Path("UKLaw/Legislation/NorthernIrelandBudget2010.lean")
FIRST, SECOND, THIRD = BUDGETS = ("nia/2010/6", "nia/2010/8", "nia/2010/11")
REVISION, REPEAL = prior.FIRST, "nia/2013/9"
INTERPRETATION = prior.INTERPRETATION
ORDER, BASE = "uksi/2010/977", "ukpga/1998/47"
TRANSFER = "2010-04-12"
PRINT = CACHE / "ni-budget-2010" / "nia_20100006_en.pdf"
ACTS = {
    FIRST: ("march", "2010-03-12", "11da5ae9f24f0e7473b9c92fece270131a69f5dc129efef32ea173b65066a496"),
    SECOND: ("justice", "2010-03-26", "715bfdfa1d3dcb64bb53e8fb732fa608714c2876425577dbecc3d6f1463edca6"),
    THIRD: ("june", "2010-06-28", "74df79fee6949805598ccc667dd3d3793ff85d9274188205a2f4384766fec3f4"),
    REVISION: ("revision", *prior.ACTS[REVISION][1:]),
    REPEAL: ("repeal", "2013-07-18", "f12a23243118e7019f9b293090a93886f4c570f1cc9bc8bbe99855f0e7714124"),
}
REPLACED = {FIRST: (4, 6), SECOND: (2, 3, 4), THIRD: (1, 3, 4)}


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
        "section/14/2": ("ascertained in any other manner", "expiration of the day before"),
        "section/28/1": ("shall not be deemed",), "section/28/2": ("instituted, continued or enforced",),
        "section/28/2/a": ("revive",), "section/28/2/b": ("previous operation", "duly done"),
        "section/28/2/c": ("acquired, accrued or incurred",), "section/28/2/d": ("penalty",),
        "section/28/2/e": ("investigation, legal proceeding or remedy",),
        "section/28/3": ("continuance in force",), "section/28/4": ("expires, lapses",),
        "section/28/5": ("express saving",), "section/39/4": ("Sunday or a public holiday",),
        "section/39/6/e": ("ending at midnight",), "section/39/8": ("bank holiday",),
    }
    editions, common = {}, None
    for day in sorted({v[1] for v in ACTS.values()} | {"2011-03-31"}):
        doc = sources.document(INTERPRETATION, day)
        clauses = checked(doc, INTERPRETATION, tests)
        require(common is None or clauses == common, "Interpretation clauses changed")
        editions[day], common = reference(doc), clauses
    return {"editions": editions, "terms": common}


def devolution(sources):
    conditions = checked(budget(sources, SECOND), SECOND, {
        "section/1/1": ("if (and only if)", "Order in Council", "section 4 of the Northern Ireland Act 1998",
                        "policing and justice matters to cease to be reserved matters",
                        "falls within the year ending on 31st March 2011"),
        "section/1/2": ("has effect only on and after the date of devolution",),
        "section/1/2/a": ("a power conferred",), "section/1/2/b": ("appropriation made or authority granted",),
        "section/1/2/c": ("limit set",), "section/5": ("same meanings as in section 4",),
    })
    order = sources.document(ORDER, "made")
    preamble, acts = enabling_sources(order)
    require(order.digest == "c3cdd54e9dfada36acf955472b27f00e1d7d0d2b7fcc31b8b29be57362c8b640"
            and BASE in acts and "section 4(4) of the Northern Ireland Act 1998" in preamble
            and "approved by resolution of each House of Parliament" in preamble
            and order.root.find(".//" + META + "Made").get("Date") == "2010-03-31", "Review transfer authority")
    clauses = checked(order, ORDER, {
        "article/1/2": ("come into force on 12th April 2010",),
        "article/2": ("Schedule 3 to the Northern Ireland Act 1998 (reserved matters) is amended",),
        "article/5": ("For paragraph 11 substitute",),
        "article/6": ("Omit paragraph 11A",),
    })
    observed = {}
    for d in (ACTS[SECOND][1], TRANSFER):
        doc = sources.document(BASE, d)
        words = authority_passages(doc, BASE)[0]
        require("draft of an Order in Council amending Schedule 3" in words["section/4/2"]
                and "policing and justice matter ceases to be a reserved matter" in words["section/4/2A"]
                and "Her Majesty in Council may make the Order" in words["section/4/4"]
                and "policing and justice matter" in words["section/4/6"]
                and "paragraphs 9 to 12, 14A to 15A and 17 of Schedule 3" in words["section/4/6/a"],
                "Review 1998 Act powers and definition")
        para = words["schedule/3/paragraph/11"]
        require(("operation of the temporary provisions" if d == TRANSFER else
                 "establishment, organisation and control of the Police Service") in para,
                "Check the change to paragraph 11")
        observed[d] = {**reference(doc), "paragraph_11": para}
    feed = feed_for(sources, ORDER)
    require(not complete_changes(sources, feed), "Review changes to the devolution order")
    return {"day": TRANSFER, "made": "2010-03-31", "order": ORDER, "authority": reference(order), "clause": ORDER + "/article/1/2",
            "conditions": conditions, "terms": clauses, "base": observed, "feed": feed}


def repeal_table(doc):
    rows = table(doc, 3)
    expected = ("The statutory provisions mentioned in Schedule 3 are hereby repealed to the extent "
                "specified in the second column of that Schedule.")
    require(source_words(doc, REPEAL)["section/5"] == (expected,)
        and rows == [["Short Title", "Extent of repeal"],
                     ["The Budget Act (Northern Ireland) 2010 (c. 6).", "The whole Act."],
                     ["The Budget (No. 2) Act (Northern Ireland) 2010 (c. 8).", "The whole Act."],
                     ["The Budget (No. 3) Act (Northern Ireland) 2010 (c. 11).", "The whole Act."]],
        "Check the exact titles, chapters and completeness of the repeals")
    return rows


def revision(sources, owner):
    titles = {FIRST: "Budget Act (Northern Ireland) 2010 (c. 6)",
              SECOND: "Budget (No. 2) Act (Northern Ireland) 2010 (c. 8)",
              THIRD: "Budget (No. 3) Act (Northern Ireland) 2010 (c. 11)"}
    mapping = {f"{owner}/section/{n}": f"{REVISION}/section/{path}"
               for n, path in zip(REPLACED[owner], ("1/3", "2/4", "3/3"))}
    words = source_words(budget(sources, REVISION), REVISION)
    for root, clause in mapping.items():
        term, = words[clause.removeprefix(REVISION + "/")]
        require("supersede" in term and f"section {root.split('/')[-1]} of the {titles[owner]}" in term,
                "Review authority for revision")
    return mapping


def verified_repeal(sources, owner):
    require(owner in BUDGETS, "Unknown 2010 Budget Act")
    original, later = budget(sources, owner), budget(sources, REPEAL)
    repeal_table(later)
    mapping = revision(sources, owner)
    day = ACTS[REPEAL][1]
    feed = feed_for(sources, owner)
    records = complete_changes(sources, feed)
    change, = [e for e in records if e["type"] == "repealed"]
    links = [e for e in records if e["type"] == "referred to"]
    require(len(records) == 1 + len(links) == 1 + len(mapping)
            and {e["affected_path"]: e["affecting_path"] for e in links} == mapping
            and all(e["affecting_act"] == REVISION and e["affected_act"] == owner
                    and [(s["day"], s["qualification"]) for s in e["stages"]] == [(ACTS[REVISION][1], "whole")]
                    for e in links), "Review superseded provisions or other changes")
    stage, = change["stages"]
    clauses = [f"{REPEAL}/section/5", f"{REPEAL}/schedule/3"]
    require(change["affected_act"] == owner and change["affected_label"] == "Act"
            and change["affecting_act"] == REPEAL and [r["path"] for r in change["affecting_refs"]] == clauses
            and not change["savings"] and not stage["commencing_savings"] and stage["qualification"] == "whole"
            and stage["day"] == day and not stage["additional_scope"], f"Check recorded repeal at {owner}")
    before = sources.document(owner, "2013-07-17")
    after = sources.document(owner, day)
    snapshot = sources.document(owner, str(AS_OF))
    check_editions(owner, original, before, (after, snapshot), change)
    return {"day": day, "authority": reference(later), "clause": clauses[0], "clauses": clauses,
            "effect_id": change["id"], "uri": change["attributes"]["URI"], "before": reference(before),
            "on_day": reference(after), "audit_date": reference(snapshot), "feed": feed,
            "revision_day": ACTS[REVISION][1], "revision_authorities": mapping}


def check_editions(owner, original, before, after, change):
    def sections(doc):
        return {k: v for k, v in source_words(doc, owner).items() if k.startswith("section/")}

    body = before.root.find(".//" + LEG + "Body")
    require(body.get("RestrictStartDate") == ACTS[owner][1] and body.get("RestrictEndDate") == ACTS[REPEAL][1]
            and sections(before) == sections(original), "Review text or dates before repeal")
    for n in range(1, 3 if owner == SECOND else 5):
        old = prior.schedule_text(original, n)
        if owner == FIRST and n == 4:
            require(old.count("9,092,000") == 1 and table(original, 4)[9][-1] == "9,092,000"
                    and [r[-1] for r in table(before, 4) if "on the youth service" in r[0]] == ["19,092,000"],
                    "Recheck the Education B discrepancy")
            old = old.replace("9,092,000", "19,092,000")
        require(old == prior.schedule_text(before, n), f"Check later version of Schedule {n} in {owner}")
    for doc in after:
        note, = doc.root.iter(LEG + "Commentary")
        require(note.get("id") == change["id"] and "Act repealed (18.7.2013)" in text(note)
                and doc.root.find(".//" + LEG + "Body").get("RestrictStartDate") == ACTS[REPEAL][1]
                and not source_words(doc, owner), f"Unexpected repeal annotation for {owner}")


def print_amounts(doc, sources):
    url = f"{TNA}/{FIRST}/pdfs/{PRINT.name}"
    require([a.get("URI").replace("http:", "https:") for a in doc.root.iter(META + "Alternative")
             if a.get("Title") == "Print Version"] == [url], "Review statutory print link")
    if not sources.offline:
        download_pdf(url, PRINT, sources)
    require(digest(PRINT) == "83d995554d8fd24b5ecc31b0868aeeeda3628cf6ca246c7c1f3f710e21af3aa3",
            "Review changed print edition")
    pages = subprocess.check_output(["pdftotext", "-layout", "-f", "27", "-l", "34", str(PRINT), "-"], text=True)
    education = pages.split("\f")[1]
    require("DEPARTMENT OF EDUCATION" in education and "General" in education and education.strip().endswith("27")
            and re.search(r"B\. For use by the Department of Education on the youth service,\s+19,092,000", education),
            "Check printed page 27, PDF page 28")
    schedule = pages.split("SCHEDULE 4", 1)[1]
    cells = [pennies(s.strip()) for s in re.findall(r"(?m)\b[0-9]{1,3}(?:,[0-9]{3})+ *$", schedule)]
    require(len(cells) == 26 and sum(cells[:-1]) == cells[-1], "Printed Schedule 4 totals differ")
    return {"url": url, "sha256": digest(PRINT), "printed_page": 27, "pdf_page": 28, "pdf_schedule_pages": [27, 34],
            "pence": cells[:-1], "total": cells[-1]}


def reconcile_print(lines, total, printed):
    raw = [r["pence"] for r in lines]
    expected = printed["pence"]
    different = [i for i, (a, b) in enumerate(zip(raw, expected, strict=True)) if a != b]
    require(different == [3] and lines[3]["office"] == "DEPARTMENT OF EDUCATION" and lines[3]["label"] == "B"
            and raw[3] == 909200000 and expected[3] == 1909200000 and printed["total"] == total
            and sum(expected) == total and total - sum(raw) == 1000000000, "Review the publication discrepancy")
    lines[3] = {**lines[3], "enacted_xml_pence": raw[3], "pence": expected[3], "value_source": "officialPrint"}
    return {"location": FIRST + "/schedule/4", "entry": "Education, General B", "xml_sum": sum(raw),
            "xml_value": raw[3], "printed_value": expected[3], "difference": total - sum(raw),
            "statutory_total": total, "print": printed}


def amount(cell, revised):
    return prior.amount(cell.removeprefix("£").replace("—", "-"), revised)


def column(doc, n, col, heading, revised, printed=None):
    rows = table(doc, n)
    require(rows[0][col - 1] == heading and rows[1] == ["(£)"] * (len(rows[0]) - 1)
            and rows[-1][0] == "TOTAL", "Unexpected financial column")
    lines, office, seen = [], None, Counter()
    for i, row in enumerate(rows[2:-1], 3):
        if not any(row[1:]):
            if row[0].isupper():
                office = row[0]
            continue
        require(office and len(row) == len(rows[0]), "Check budget columns and department heading")
        if "Sums Granted" in heading:
            require(row[0].startswith("For expenditure by"), "Unexpected appropriation purpose")
            label = ""
        else:
            match = re.match(r"^(?:([A-C])\. )?For use by", row[0])
            require(match is not None, "Unexpected resource purpose")
            label = match[1] or "A"
        seen[office, label] += 1
        value, change = amount(row[col - 1], revised)
        lines.append({"row": i, "office": office, "label": label, "occurrence": seen[office, label],
                      "cell": row[col - 1], "pence": value, "change": change})
    total, delta = amount(rows[-1][col - 1], revised)
    discrepancy = reconcile_print(lines, total, printed) if printed else None
    require(sum(line["pence"] for line in lines) == total and
            (not revised or sum(line["change"] for line in lines) == delta), "Budget column does not add up")
    return {"heading": heading, "lines": lines, "total": total, "change": delta, "discrepancy": discrepancy}


def revised_lines(columns, earlier, target):
    """Match officers and letters, distinguishing repeated General and superannuation entries in order."""
    def key(line):
        return line["office"], line["label"], line["occurrence"]

    old = defaultdict(list)
    for name in earlier:
        for line in columns[name]["lines"]:
            old[key(line)].append({"column": name, "row": line["row"], "pence": line["pence"]})
    comparisons = []
    for line in columns[target]["lines"]:
        items = old.pop(key(line), [])
        require(items and sum(x["pence"] for x in items) + line["change"] == line["pence"],
                f"Check revision at {line['office']} {line['label']}")
        comparisons.append({"identity": list(key(line)), "prior": items,
                            "delta": line["change"], "revised": line["pence"]})
    require(not old, "Unmatched earlier budget lines")
    return {"earlier": earlier, "revision": target, "comparisons": comparisons}


def finance(sources):
    docs = {owner: budget(sources, owner) for owner in ACTS}
    inputs = {owner: {**reference(doc), "assent": read_assent(doc)["day"], "terms": {}}
              for owner, doc in docs.items()}
    for owner in BUDGETS:
        inputs[owner]["revision_authorities"] = revision(sources, owner)
    inputs[FIRST]["terms"] = checked(docs[FIRST], FIRST, {
        "section/1/3": ("supersede those in section 4", "2009 (c. 5)", "2009 (c. 7)"),
        "section/2/4": ("supersede those in section 6", "2009 (c. 5)", "2009 (c. 7)"),
        "section/3/3": ("supersede those set by section 4", "2009 (c. 7)"),
        "section/2/5": ("does not include accruing resources",),
        "section/6/4": ("does not include accruing resources",),
    })
    inputs[SECOND]["terms"] = checked(docs[SECOND], SECOND, {
        "section/3/2/a": ("Department of Justice",),
        "section/3/2/b": ("Office of the First Minister and deputy First Minister",),
        "section/3/2/c": ("Public Prosecution Service for Northern Ireland",),
        "section/5": ("does not include accruing resources",),
    })
    inputs[THIRD]["terms"] = checked(docs[THIRD], THIRD, {
        "section/6": ("Schedule 4", "hereby repealed to the extent specified"),
        "section/7": ("does not include accruing resources",),
    })
    inputs[THIRD]["repeals"] = table(docs[THIRD], 4)
    require(inputs[THIRD]["repeals"] == [["Short Title", "Extent of repeal"],
            ["The Budget (Northern Ireland) Order 2007 (NI 8).", "The whole Order."],
            ["The Budget Act (Northern Ireland) 2007 (c. 1).", "The whole Act."]], "Review the 2007 repeals")
    inputs[REPEAL]["repeals"] = repeal_table(docs[REPEAL])
    printed = print_amounts(docs[FIRST], sources)
    figures, columns = [], {}
    heads = {"supply": "Sums Granted", "resources": "Resources authorised for use", "accruing": "Total Accruing Resources"}
    revised = [(1, "supply", 1), (2, "resources", 2), (3, "accruing", 2)]
    parts = {
        FIRST: [(s, k, n, 2010) for s, k, n in revised] +
               [(4, "supply", 3, 2011), (5, "borrowing", None, 2011), (6, "resources", 4, 2011)],
        SECOND: [(2, "supply", 1, 2011), (3, "resources", 2, 2011), (4, "accruing", 2, 2011)],
        THIRD: [(1, "supply", 1, 2011), (2, "borrowing", None, 2011), (3, "resources", 2, 2011),
                (4, "accruing", 2, 2011), (5, "supply", 3, 2009)],
        REVISION: [(s, k, n, 2011) for s, k, n in revised],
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
                        and "out of the Consolidated Fund not later than 31st March 2011" in body, "Check borrowing")
            else:
                require(f"year ending 31st March {year}" in body and f"Schedule {n}" in body, "Check appropriation year")
                if kind == "supply":
                    require("Consolidated Fund" in body and "appropriated" in body, "Check supply")
                elif kind == "resources":
                    require("up to the amounts" in body and "resources" in body, "Check authorisation")
                else:
                    require("column 3" in body and "may be directed" in body and not amounts, "Check accruing limits")
                col = 3 if kind == "accruing" else 2
                heading = "Excess Sums Granted" if key == THIRD and n == 3 else heads[kind]
                data = column(docs[key], n, col, heading, key in (FIRST, REVISION) and n <= 2,
                              printed if key == FIRST and n == 4 else None)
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
        earlier = ([f"{FIRST}/{n + 2}/{col}"] if col == 2 else []) + [f"{owner}/{n}/{col}" for owner in (SECOND, THIRD)]
        changes.append(revised_lines(columns, earlier, f"{REVISION}/{n}/{col}"))
    return {"acts": inputs, "columns": columns, "figures": figures, "revisions": changes}


def evidence(download=False):
    sources = OfficialSources(CACHE / "official", offline=not download)
    data = {"as_of": str(AS_OF), "finance": finance(sources), "devolution": devolution(sources),
            "repeals": {item: verified_repeal(sources, item) for item in BUDGETS},
            "interpretation": interpretation(sources), "official_source_hashes": dict(sorted(sources.used.items()))}
    data["input_hashes"] = {str(p): digest(p) for p in (MODEL, *map(Path, (
        "audit/ni_budget_2010.py", "audit/ni_budget_2011.py", "audit/ni_budget_2012.py",
        "audit/primary_cohort.py", "audit/primary_cohort_sources.py", "audit/commencement_catalogue.py",
        "audit/primary_cohort_events.py", "audit/primary_2024_events.py", "audit/primary_lifecycle.py",
        "audit/local_act_prints.py", "audit/primary_commencement.py", "audit/provision_commencement.py",
        "audit/recovered_appointments.py", "audit/sources.py", "UKLaw/Interpretation/NorthernIrelandPeriods.lean",
        "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/Periods.lean", "UKLaw/Core.lean")))}
    return data


def proof(result):
    lines = ["import UKLaw.Legislation.NorthernIrelandBudget2010", "",
             "open Std.Time UKLaw.Legislation.NorthernIrelandBudget2010",
             "open UKLaw.Interpretation.PrimaryCommencement", "", "set_option maxHeartbeats 1000000", ""]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    data = result["finance"]
    for owner, (name, _, _) in ACTS.items():
        day = day_term(data["acts"][owner]["assent"])
        check(f"assent .{name} = {day} ∧ readTiming .northernIrelandAct (assent .{name}) .commencement "
              f".statutoryDefault = .dated .commencement {day}")
    for owner, b in ((FIRST, "first"), (SECOND, "second"), (THIRD, "third")):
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
            prior = " + ".join(str(v["pence"]) for v in line["prior"])
            comparisons.append(f"({prior}, {line['delta']}, {line['revised']})")
        check("([" + ", ".join(comparisons) + "] : List (Int × Int × Int)).all "
              "(fun (old, delta, revised) => old + delta == revised)")
    check(f"actual.day = {day_term(result['devolution']['day'])} ∧ actual.made = {day_term(result['devolution']['made'])}")
    check("condition actual = .established ∧ justiceAuthority actual (assent .justice) = .ruledOut")
    check("justiceAuthority actual actual.made = .ruledOut")
    check("justiceAuthority actual (actual.day.addDays (-1)) = .ruledOut")
    check("justiceAuthority actual actual.day = .established")
    check("justiceAuthority actual ((assent .revision).addDays (-1)) = .established")
    check("justiceAuthority actual (assent .revision) = .ruledOut")
    for date, result_tag in (("yearStart.addDays (-1)", "ruledOut"), ("yearStart", "established"),
                             ("yearEnd", "established"), ("yearEnd.addDays 1", "ruledOut")):
        check(f"condition {{actual with day := {date}}} = .{result_tag}")
    check("justiceAuthority {actual with underSectionFour := .unverified} actual.day = .unverified")
    check("justiceAuthority {actual with removesReservation := .ruledOut} actual.day = .ruledOut")
    for kind, original in (("supply", "[.march, .justice, .june]"), ("resources", "[.march, .justice, .june]"),
                           ("accruing", "[.justice, .june]"), ("borrowing", "[.march, .june]")):
        final = original if kind == "borrowing" else "[.revision]"
        check(f"(forYear ((assent .revision).addDays (-1)) 2011 .{kind}).map Figure.source = {original}")
        check(f"(forYear (assent .revision) 2011 .{kind}).map Figure.source = {final}")
    check("(forYear (assent .justice) 2011 .resources).map Figure.source = [.march]")
    check("(forYear actual.day 2011 .resources).map Figure.source = [.march, .justice]")
    check("forYear ((assent .june).addDays (-1)) 2009 .supply = []")
    check("(forYear (assent .june) 2009 .supply).map Figure.pence = [1627204974]")
    for col, flag in ((2, "false"), (3, "true")):
        entries = data["columns"][f"{SECOND}/2/{col}"]["lines"]
        offices = (("departmentOfJustice", "DEPARTMENT OF JUSTICE"),
                   ("firstAndDeputyFirstMinister", "OFFICE OF THE FIRST MINISTER AND DEPUTY FIRST MINISTER"),
                   ("prosecutionService", "PUBLIC PROSECUTION SERVICE FOR NORTHERN IRELAND"))
        for entry, (name, office) in zip(entries, offices, strict=True):
            require(entry["office"] == office, "Unbound office in the devolution budget")
            cap = entry["pence"]
            check(f"lineCap .{name} {flag} = {cap}")
            probe = f"actual.day, .{name}, .established, {flag}, .established, {cap - 1}"
            check(f"fitsCharge ⟨{probe}, 1⟩ = .established ∧ fitsCharge ⟨{probe}, 2⟩ = .ruledOut")
    check("fitsCharge ⟨actual.day, .prosecutionService, .established, true, .unverified, 0, 1⟩ = .unverified")
    check("fitsCharge ⟨actual.day, .prosecutionService, .established, false, .unverified, 0, 1⟩ = .established")
    check("fitsCharge ⟨actual.day, .prosecutionService, .unverified, false, .established, 0, 1⟩ = .unverified")
    check("fitsCharge ⟨actual.made, .departmentOfJustice, .established, false, .established, 0, 1⟩ = .ruledOut")
    raw = data["columns"][f"{FIRST}/4/2"]
    delta = raw["discrepancy"]
    xml = ", ".join(str(entry.get("enacted_xml_pence", entry["pence"])) for entry in raw["lines"])
    check(f"([{xml}] : List Nat).sum = {delta['xml_sum']}")
    check(f"{delta['xml_sum']} + {delta['difference']} = {delta['statutory_total']} ∧ "
          f"{delta['xml_value']} + {delta['difference']} = {delta['printed_value']}")
    change, = [r for r in data["revisions"][1]["comparisons"] if r["identity"] == ["DEPARTMENT OF EDUCATION", "B", 1]]
    first, third = change["prior"]
    require(first["column"] == f"{FIRST}/4/2" and third["column"] == f"{THIRD}/2/2"
            and first["pence"] == delta["printed_value"], "Check Education B line provenance")
    check(f"{delta['xml_value']} + {third['pence']} + {change['delta']} + {delta['difference']} = {change['revised']}")
    check("withinCredit .first 309898499999 1 ∧ ¬ withinCredit .first 309898499999 2")
    check("withinCredit .third 350958099999 1 ∧ ¬ withinCredit .third 350958099999 2")
    check("¬ withinCredit .second 0 1")
    check("yearEnd.weekday.toOrdinal.val = 4")
    for name in ("first", "third"):
        day = f"(assent Budget.{name}.act)"
        for draw, paid, status in ((day, "yearEnd", "established"), (f"({day}.addDays (-1))", "yearEnd", "ruledOut"),
                                   ("yearEnd", day, "ruledOut"), (day, "(yearEnd.addDays 1)", "ruledOut")):
            check(f"borrowing .{name} {draw} {paid} (some yearEnd) .established .established .established "
                  f"0 100 1 101 = .{status}")
    check("borrowing .first (assent .revision) yearEnd (some yearEnd) .established .unverified .established "
          "0 100 1 101 = .unverified")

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
    return f"""# Northern Ireland Budget Acts of 2010

**One £10 million discrepancy in the enacted XML.** The Department of Education's youth service entry B
in [Schedule 4](https://www.legislation.gov.uk/nia/2010/6/schedule/4/enacted/data.xml) reads £9,092,000.
The [official print, page 27, PDF page 28](https://www.legislation.gov.uk/nia/2010/6/pdfs/nia_20100006_en.pdf#page=28)
and the [dated version on 17 July 2013](https://www.legislation.gov.uk/nia/2010/6/schedule/4/2013-07-17)
both give **£19,092,000**. This affects the published representation of a repealed provision.
It establishes no spending error, loss or defect in the printed Act.

| Check | Enacted XML | Official print |
| --- | ---: | ---: |
| Sum of all 25 resource lines | £6,652,114,000 | £6,662,114,000 |
| Total in Schedule 4 and [section 6(2)](https://www.legislation.gov.uk/nia/2010/6/section/6/enacted) | £6,662,114,000 | £6,662,114,000 |
| Shortfall | £10,000,000 | £0 |

A second check uses the [June Education B amount](https://www.legislation.gov.uk/nia/2010/11/schedule/2/enacted)
and the [2011 replacement and increase](https://www.legislation.gov.uk/nia/2011/14/schedule/2/enacted).
£19,092,000 + £15,578,000 + £3,404,000 = £38,074,000. Only the printed figure reconciles.
The receipt retains the original XML cell and records the print amount used for this calculation.

## Dates and conditions

| Act | Royal Assent and framework start | What the authority covered |
| --- | --- | --- |
| [2010 c.6](https://www.legislation.gov.uk/nia/2010/6/body/enacted) | 12 March 2010 | Revised figures for the year ending 31 March 2010 and initial authority for the year ending 31 March 2011 |
| [2010 c.8](https://www.legislation.gov.uk/nia/2010/8/body/enacted) | 26 March 2010 | Financial powers, appropriation, authorities and limits effective from **12 April 2010** |
| [2010 c.11](https://www.legislation.gov.uk/nia/2010/11/body/enacted) | 28 June 2010 | Further 2010–11 authority and a £16,272,049.74 excess supply grant for the year ending 31 March 2009 |

[Interpretation Act (Northern Ireland) 1954 sections 13–14](https://www.legislation.gov.uk/apni/1954/33/section/14/2010-03-26)
place the default start at the beginning of the assent day. Section 14(2) also addresses a particular
day ascertained by another method. [2010 c.8 section 1](https://www.legislation.gov.uk/nia/2010/8/section/1/enacted)
requires an Order in Council under [section 4 of the 1998 Act](https://www.legislation.gov.uk/ukpga/1998/47/section/4/2010-03-26)
transferring policing and justice matters during the year ending 31 March 2011.
[SI 2010/977](https://www.legislation.gov.uk/uksi/2010/977/made) was made on 31 March 2010.
Article 1(2) put it into force on 12 April. Articles 2 and 5 changed the reservation
in Schedule 3 paragraph 11. The reader checks the preceding and changed texts.
The effective date satisfies the year condition even though the making date precedes April.

The model tests each office's section 3 limits separately from the section 4 limits on
accruing resources. The latter require evidence of a valid direction. A purpose or direction
that remains unverified cannot support a positive finding.

[2011 c.14 sections 1–3](https://www.legislation.gov.uk/nia/2011/14/body/enacted)
superseded eight sections' grants or limits on **22 March 2011**.
This covers c.6 sections 4 and 6, c.8 sections 2–4 and c.11 sections 1, 3 and 4.
The two borrowing provisions were outside those express replacements.
[2010 c.6 section 5](https://www.legislation.gov.uk/nia/2010/6/section/5/enacted) and
[2010 c.11 section 2](https://www.legislation.gov.uk/nia/2010/11/section/2/enacted)
set separate aggregate ceilings of £3,098,985,000 and £3,509,581,000.
Both require repayment from the Consolidated Fund including interest due by **31 March 2011**,
a Thursday. The check reserves contrary intention, special holidays under
[section 39](https://www.legislation.gov.uk/apni/1954/33/section/39/2011-03-31)
and authority to draw against a credit whose underlying supply was superseded.

## Repeal and savings

[2013 c.9 section 5 and Schedule 3](https://www.legislation.gov.uk/nia/2013/9/schedule/3/enacted)
repealed all three Acts at the beginning of **18 July 2013**. The official change records
contain the repeal for each Act and eight references to the 2011 revisions.
The checks compare each body and schedules before repeal and the repeal annotations on
18 July and {data['as_of']}. No express savings were located in the repealing Act.
Subject to contrary intention, [1954 Act section 28](https://www.legislation.gov.uk/apni/1954/33/section/28/2013-07-18)
protects previous operation, things duly done, accrued rights, incurred obligations
and associated proceedings and remedies. It supplies no new grant or automatic
continuation of an instrument. The 2007 Act and Order repealed under
[2010 c.11 section 6 and Schedule 4](https://www.legislation.gov.uk/nia/2010/11/schedule/4/enacted)
are not revived by that default.

## Scope and reproducibility

Python checks the XML, print, row labels, dates, scope and official change feeds.
It matches department, line letter and occurrence within a heading across revisions.
The checks cover {count} financial cells and {revisions} revision comparisons.
Lean verifies the encoded amount, date, devolution, limit, repayment and savings rules.
This does not determine individual transactions, the validity of every direction,
equivalence of all purpose descriptions or the effects of unreviewed authorities.

Offline replay uses the cached official documents, Poppler and Lean.

~~~sh
python -m audit.ni_budget_2010 --output .audit-cache/ni-budget-2010/replay --expect {OUTPUT}/sources.json
~~~
"""


def run(output, expect=None, download=False):
    data = evidence(download)
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandBudget2010"], check=True)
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
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    run(args.output, args.expect, args.download)
    print("Verified three 2010 Northern Ireland Budget Acts and their whole-Act repeal.")


if __name__ == "__main__":
    main()
