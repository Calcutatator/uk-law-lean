"""Reproduce the two 2012 NI Budget Acts and supplemental NI commencement readings."""

import argparse
import json
import re
import subprocess
from dataclasses import asdict
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort import appointment_sources
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

ROOT = Path("results/2026-12-11/primary-2012")
OUTPUT = ROOT / "ni-budget"
MODEL = Path("UKLaw/Legislation/NorthernIrelandBudget2012.lean")
FIRST, SECOND, REVISION, REPEAL = "nia/2012/2", "nia/2012/4", "nia/2013/4", "nia/2015/7"
INTERPRETATION = "apni/1954/33"
ACTS = {FIRST: ("march", "2012-03-20"), SECOND: ("july", "2012-07-20"),
        REVISION: ("revision", "2013-03-14"), REPEAL: ("repeal", "2015-07-24")}
PENSIONS, DUTY = "nia/2012/3", "nia/2012/5"
ORDERS = {
    "nisr/2012/233": (PENSIONS, "2012-06-06", "881b107391113dc9b2146af373827b94c6612e253ca5eea0968930caed1efe67"),
    "nisr/2012/265": (PENSIONS, "2012-06-29", "ed1b91f8efdf8ed18d4e5faf465f48ec0eb7d3eea67ab50e534174f216f42416"),
    "nisr/2013/83": (PENSIONS, "2013-03-26", "78b8f6be2470d247109501f0b9a4ab19c52117e2a9bef57072752c3902e7c165"),
    "nisr/2014/203": (PENSIONS, "2014-07-03", "fa1c0a1fab60be3a20a6cef34973c25eb7f7747387cdbe2447970767c07a3760"),
    "nisr/2015/206": (PENSIONS, "2015-03-30", "1b9b39cd8945902d79e0042362c32a9dbb94d9c3267d32781a1703f1ec01eb2a"),
    "nisr/2012/445": (DUTY, "2012-12-12", "b9eae120aaffa7347eaa74c95216d273a3ff0af0fcd43b704e6eefc449f15158"),
}


def subjects(item):
    """Date, article limb, quality and targets as read in the six pinned made texts."""
    def sections(*numbers):
        return tuple(f"section/{n}" for n in numbers)

    def schedule(*numbers):
        return tuple(f"schedule/4/paragraph/{n}" for n in numbers)

    if item == "nisr/2012/233":
        for letter, n in zip("abc", (10, 13, 14), strict=True):
            yield "2012-06-07", "2/1/" + letter, "remainder", sections(n)
        for letter, targets in {
            "a": sections(2), "b": sections("3/1", "3/2", "3/3", "3/4", "3/9", "3/10"),
            "c": sections("3/5", "3/7"), "d": sections(9), "e": sections(20), "f": sections(21),
            "g": sections(24), "h": sections(32), "i": sections("33/2"), "j": sections("3/6", "3/8"),
            "j/i": ("schedule/2/paragraph/1",), "j/ii": ("schedule/2/paragraph/3/1",),
            "j/iii": ("schedule/2/paragraph/3/7", "schedule/2/paragraph/3/8"),
            "j/iv": ("schedule/2/paragraph/4/a", "schedule/2/paragraph/4/d"),
            "k": sections(22), "k/i": schedule(1), "k/ii": schedule(17), "k/iii": schedule(18),
            "k/iv": schedule(19, 20), "k/v": schedule(37),
        }.items():
            limited = letter in {"c", "j", "j/i", "j/ii", "k", "k/i"}
            yield "2012-06-07", "2/2/" + letter, "qualified" if limited else "whole", targets
    elif item == "nisr/2012/265":
        for letter, n in zip("abcdef", (5, 7, 12, 15, 16, 33), strict=True):
            yield "2012-06-30", "2/1/" + letter, "remainder", sections(n)
        for letter, n in zip("abc", (6, 17, 18), strict=True):
            yield "2012-06-30", "2/2/" + letter, "whole", sections(n)
        for day, quality in (("2012-07-02", "qualified"), ("2012-07-23", "remainder")):
            yield day, "2/3/a/ii", quality, schedule(5, 6, 9)
            yield day, "2/3/a/iii", quality, schedule(14)
            yield day, "2/3/a/i", "qualified", schedule(1)
            yield day, "2/3/b", "qualified", sections(22)
        yield "2012-07-23", "2/4/a/i", "qualified", schedule(1)
        yield "2012-07-23", "2/4/a/ii", "whole", schedule(2, 3, 4, 7, 8, 10, 11, 12, 13)
        yield "2012-07-23", "2/4/a/iii", "whole", schedule(15, 16)
        yield "2012-07-23", "2/4/b", "qualified", sections(22)
    elif item == "nisr/2013/83":
        yield "2013-03-27", "2", "remainder", sections(22)
        yield "2013-03-27", "2/b/i", "remainder", schedule(1)
        yield "2013-03-27", "2/b/ii", "whole", schedule(*range(21, 29))
        yield "2013-03-27", "2/b/iii", "whole", schedule(*range(29, 37))
    elif item == "nisr/2014/203":
        yield "2014-07-24", "2", "whole", sections(27)
    elif item == "nisr/2015/206":
        yield "2015-04-01", "2", "remainder", sections(8)
    elif item == "nisr/2012/445":
        yield "2013-01-01", "2", "remainder", sections(1, 2)


def reviewed(owner, order, index, sources):
    item = order["item"]
    parent, made, expected = ORDERS[item]
    source = order["appointment_edition"]
    require(order["parent"] == parent == owner and order["made"] == made
            and order["order_xml"] == source == {"url": xml_url(item, "made"), "sha256": expected}
            and order["order_change_feed"]["path"] == f"/changes/affected/{item}/data.feed",
            f"Order or control changed at {item}")
    capture = pinned(sources, source)
    preamble, parents = enabling_sources(capture)
    require(parents == order["enabling_acts"] == [owner] and
            ("section 34(3) of the Pensions Act" if owner == PENSIONS else
             "section 3 of the Air Passenger Duty (Setting of Rates) Act") in preamble and
            capture.root.find(f".//{META}Made").get("Date") == made, f"Check order authority at {item}")
    words = source_words(capture, item)
    for day, limb, quality, paths in subjects(item):
        clause = "article/" + limb
        head = "/".join(clause.split("/")[:3]) if item in ("nisr/2012/233", "nisr/2012/265") else "article/2"
        literal = date.fromisoformat(day).strftime("%d %B %Y").lstrip("0")
        require(clause in words and made <= day and literal in re.sub(r"(?<=\d)(?:st|nd|rd|th) ", " ", " ".join(words[head]))
                and set(paths) <= set(index.paths), f"Check article {item}/{limb} or its targets")
        yield Authority(f"{item}/{clause}", day, tuple(f"{owner}/{p}" for p in paths),
                        (), ("northernIreland",), quality), source


def supplemental(owner, orders, index, sources):
    """Emit only missing appointments of orders cleared by the cohort's later change checks."""
    result = {}
    for order in orders:
        item = order["item"]
        if item not in ORDERS or ORDERS[item][0] != owner or order.get("appointments"):
            continue
        if (order.get("status") != "read" or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") or not order.get("order_change_feed", {}).get("complete")):
            continue
        for rule, source in reviewed(owner, order, index, sources):
            result[rule] = source
    return tuple(result.items())


def enactment(sources, owner):
    year = owner.split("/")[1]
    ref = json.loads((ROOT.parent / f"primary-{year}/primary-sources.json").read_bytes())["acts"][owner]["original"]
    require(ref["url"] == xml_url(owner, "enacted"), f"Wrong enacted edition at {owner}")
    return pinned(sources, ref)


def budget(sources, owner):
    original = enactment(sources, owner)
    require(read_assent(original)["day"] == ACTS[owner][1] and
            not any(re.search(r"\b(?:commencement|commences?|into force|into operation|expires?)\b", block, re.IGNORECASE)
                    for path, blocks in source_words(original, owner).items() if path.startswith("section/")
                    for block in blocks), f"Review default commencement or expiry of {owner}")
    return original


def table(document, number):
    schedule, = (n for n in document.root.iter(LEG + "Schedule") if n.get("id") == f"schedule-{number}")
    return [[text(c) for c in r] for r in schedule.iter() if r.tag.endswith("}tr")]


def verified_repeal(sources, owner):
    require(owner in (FIRST, SECOND), "Expected one of the two NI Budget Acts")
    original, later = budget(sources, owner), budget(sources, REPEAL)
    day = ACTS[REPEAL][1]
    require(source_words(later, REPEAL)["section/6"] ==
            ("The statutory provisions mentioned in Schedule4 are hereby repealed to the extent specified in the second column of that Schedule.",)
            and table(later, 4) == [["Short Title", "Extent of Repeal"],
                                    ["Budget Act (Northern Ireland) 2012 (c. 2)", "The whole Act."],
                                    ["Budget (No. 2) Act (Northern Ireland) 2012 (c. 4)", "The whole Act."]],
            "Recheck the 2015 repeal")
    feed = feed_for(sources, owner)
    change, = complete_changes(sources, feed)
    stage, = change["stages"]
    require(change["type"] == "repealed" and change["affected_act"] == owner and change["affected_label"] == "Act"
            and change["affecting_act"] == REPEAL and change["affecting_path"] == f"{REPEAL}/schedule/4"
            and not change["savings"] and not stage["commencing_savings"] and stage["qualification"] == "whole"
            and stage["day"] == day and not stage["additional_scope"], f"Check recorded repeal at {owner}")
    before = sources.document(owner, "2015-07-23")

    def sections(doc):
        return {k: v for k, v in source_words(doc, owner).items() if k.startswith("section/")}

    require(before.root.find(".//" + LEG + "Body").get("RestrictStartDate") == ACTS[owner][1]
            and sections(before) == sections(original), f"Unexpected intervening amendment at {owner}")
    after = sources.document(owner, day)
    snapshot = sources.document(owner, str(AS_OF))
    registered = json.loads((ROOT / "dated-sources.json").read_bytes())["by_act"][owner]
    require(snapshot.digest == registered["sha256"] and snapshot.url == registered["url"], "Wrong dated text")
    for doc in (after, snapshot):
        note, = doc.root.iter(LEG + "Commentary")
        require(note.get("id") == change["id"] and "Act repealed (24.7.2015)" in text(note)
                and doc.root.find(".//" + LEG + "Body").get("RestrictStartDate") == day
                and not source_words(doc, owner), f"Unexpected repeal annotation for {owner}")
    return {"day": day, "authority": reference(later), "clause": change["affecting_path"],
            "effect_id": change["id"], "before": reference(before), "on_day": reference(after),
            "audit_date": reference(snapshot), "feed": feed}


def pennies(s):
    if s in ("-", "—"):
        return 0
    require(re.fullmatch(r"[+-]?[0-9]{1,3}(?:,[0-9]{3})*(?:\.[0-9]{2})?", s), f"Check pounds at {s}")
    pounds, _, fraction = s.lstrip("+-").replace(",", "").partition(".")
    return (-1 if s.startswith("-") else 1) * (int(pounds) * 100 + int(fraction or "0"))


def column(document, n, col):
    rows = table(document, n)
    heading = rows[0][col - 1]
    require(heading in ("Sums Granted", "Resources authorised for use", "Total Accruing Resources")
            and rows[-1][0] in ("TOTAL", "TOTAL£"), "Unexpected table headers")
    entries = []
    for number, row in enumerate(rows[2:], 3):
        if not any(row[1:]):
            continue
        require(len(row) == len(rows[0]), "Unexpected budget column count")
        parts = row[col - 1].split()
        require(len(parts) == 1 or (len(parts) == 2 and parts[1][0] == "(" and parts[1][-1] == ")"),
                "Malformed schedule amount")
        entries.append({"row": number, "pence": pennies(parts[0]),
                        "change": pennies(parts[1][1:-1]) if len(parts) == 2 else None})
    *lines, total = entries
    for key in ("pence", "change"):
        if total[key] is None:
            require(all(r[key] is None for r in lines), "Unexpected change amount")
        else:
            require(sum(r[key] for r in lines) == total[key], f"Column total differs at {document.url}, Sch {n}")
    return {"schedule": n, "column": col, "heading": heading, "lines": lines, "total": total}


def finance(sources):
    documents = {a: budget(sources, a) for a in ACTS}
    inputs = {a: {**reference(doc), "assent": read_assent(doc)["day"]} for a, doc in documents.items()}
    for key in ("nia/2011/14", "nia/2011/29"):
        documents[key] = sources.document(key, "enacted")
        inputs[key] = reference(documents[key])
    for key in (FIRST, REVISION):
        previous = int(key.split("/")[1]) - 1
        inputs[key]["terms"] = checked(documents[key], key, {
            "section/1/3": (f"supersede those in section 4 of the Budget Act (Northern Ireland) {previous}",
                            f"section 1 of the Budget (No. 2) Act (Northern Ireland) {previous}"),
            "section/2/4": (f"supersede those in section 6 of the Budget Act (Northern Ireland) {previous}",
                            f"section 3 of the Budget (No. 2) Act (Northern Ireland) {previous}"),
            "section/3/3": (f"supersede those set by section 4 of the Budget (No. 2) Act (Northern Ireland) {previous}",),
            "section/2/5": ("does not include accruing resources",),
        })
    inputs[SECOND]["terms"] = checked(documents[SECOND], SECOND, {
        "section/5/1": ("Department of Culture, Arts and Leisure", "Department for Social Development"),
        "section/5/2": ("Schedule 3", "up to the amounts"),
        "section/5/3": ("additional to any resources or accruing resources",),
        "section/6": ("Schedule 4", "repealed to the extent specified"),
        "section/7": ("does not include accruing resources",),
    })
    inputs[SECOND]["repeals"] = table(documents[SECOND], 4)
    require(inputs[SECOND]["repeals"][1:] == [
        ["The Budget Act (Northern Ireland) 2009 (c. 5).", "The whole Act."],
        ["The Budget (No. 2) Act (Northern Ireland) 2009 (c. 7).", "The whole Act."],
    ], "Check the 2009 repeals")
    inputs[REPEAL]["repeals"] = table(documents[REPEAL], 4)
    inputs[REPEAL]["terms"] = checked(documents[REPEAL], REPEAL, {"section/6": ("repealed",)})
    grants, columns = [], {}
    for key, document in documents.items():
        words = source_words(document, key)
        if key == REPEAL:
            continue
        def add(sec, kind, year, n=None, col=2, *, words=words, key=key, document=document):
            path = f"section/{sec}"
            lines = {k: " ".join(v) for k, v in words.items() if k.startswith(path + "/") and k.count("/") == 2}
            body = " ".join(lines.values())
            amounts = re.findall(r"£([0-9,]+(?:\.[0-9]{2})?)", body)
            if kind == "borrowing":
                require("not exceeding in the whole" in body and "with any interest due" in body
                        and "not later than 31st March 2013" in body
                        and f"on the credit of the sum specified in section {sec - 1}" in body, "Check borrowing")
            else:
                require(f"year ending 31st March {year}" in body and f"Schedule {n}" in body, "Check service year")
                if kind == "accruing":
                    require("column 3" in body and "may be directed" in body and not amounts, "Check accruing limits")
                if kind == "supply":
                    require("Consolidated Fund" in body and "appropriated" in body, "Check appropriation")
                if kind == "resources":
                    require("up to the amounts" in body and "resources" in body, "Check resource limits")
                data = column(document, n, col)
                columns[f"{key}/{n}/{col}"] = data
            if kind == "accruing":
                amount = data["total"]["pence"]
            else:
                pounds, = amounts
                amount = pennies(pounds)
            if n:
                require(amount == data["total"]["pence"], f"Wrong cap at {key}/{path}")
            inputs[key].setdefault("terms", {}).update(lines)
            if key in ACTS:
                grants.append({"source": ACTS[key][0], "section": sec, "year": year, "head": kind, "pence": amount})

        if key in (FIRST, REVISION):
            end = int(key.split("/")[1])
            add(1, "supply", end, 1)
            add(2, "resources", end, 2)
            add(3, "accruing", end, 2, 3)
        if key in (FIRST, "nia/2011/14"):
            end = int(key.split("/")[1]) + 1
            add(4, "supply", end, 3)
            if key == FIRST:
                add(5, "borrowing", end)
            add(6, "resources", end, 4)
        if key in (SECOND, "nia/2011/29"):
            end = int(key.split("/")[1]) + 1
            add(1, "supply", end, 1)
            if key == SECOND:
                add(2, "borrowing", end)
            add(3, "resources", end, 2)
            add(4, "accruing", end, 2, 3)
            if key == SECOND:
                add(5, "resources", 2011, 3)
    comparisons = []
    for first, later, revision in (("nia/2011/14", "nia/2011/29", FIRST), (FIRST, SECOND, REVISION)):
        for n, col in ((1, 2), (2, 2), (2, 3)):
            prior = ([f"{first}/{n + 2}/{col}"] if col == 2 else []) + [f"{later}/{n}/{col}"]
            target = f"{revision}/{n}/{col}"
            for line, *old in zip(columns[target]["lines"], *(columns[p]["lines"] for p in prior), strict=True):
                require(sum(c["pence"] for c in old) + line["change"] == line["pence"], "Revised line differs")
            comparisons.append({"earlier": prior, "revision": target})
    return {"acts": inputs, "columns": columns, "grants": grants, "revisions": comparisons}


def interpretation(sources):
    terms = {
        "section/1/a": ("Act of the Assembly",), "section/1/b": ("any provision",),
        "section/1/f": ("statutory provision", "in force in Northern Ireland"),
        "section/2/1": ("unless a contrary intention",), "section/2/2": ("contrary intention",),
        "section/13/1": ("receives the Royal Assent",), "section/14/1": ("immediately on the expiration",),
        "section/14/2": ("immediately on the expiration",),
        "section/28/1": ("shall not be deemed",), "section/28/2": ("instituted, continued or enforced",),
        "section/28/2/a": ("revive",), "section/28/2/b": ("previous operation", "duly done"),
        "section/28/2/c": ("acquired, accrued or incurred",), "section/28/2/d": ("penalty",),
        "section/28/2/e": ("investigation, legal proceeding or remedy",),
        "section/28/3": ("continuance in force",), "section/28/4": ("expires, lapses",),
        "section/28/5": ("express saving",), "section/39/4": ("Sunday or a public holiday",),
        "section/39/6/e": ("ending at midnight",), "section/39/8": ("bank holiday",),
    }
    dates = {}
    common = None
    for _, day in ACTS.values():
        capture = sources.document(INTERPRETATION, day)
        clauses = checked(capture, INTERPRETATION, terms)
        require(common is None or common == clauses, "NI interpretation changed")
        dates[day], common = reference(capture), clauses
    bank = sources.document("ukpga/1971/80", "2013-04-01")
    bank_terms = checked(bank, "ukpga/1971/80", {"section/1/1": ("shall be bank holidays",),
                         "schedule/1/paragraph/3": ("Northern Ireland", "Easter Monday")})
    return {"editions": dates, "terms": common, "bank_holidays": {**reference(bank), "terms": bank_terms}}


def prints(sources):
    result = {}
    for item, name, expected in (
        (DUTY, "nia_20120005_en.pdf", "effde7f088d24e99c509c011c36d062272b769a2b10ca72215c347e44d1f340b"),
        ("nisr/2012/445", "nisr_20120445_en.pdf", "83f686518758164a037c62c6edcdeb5742ffdb35330bb05719310257756c3308"),
    ):
        src = sources.document(item, "enacted" if item == DUTY else "made")
        path = CACHE / "ni-budget-2012" / name
        url = f"{TNA}/{item}/pdfs/{name}"
        require(digest(path) == expected and any(n.get("title") == "Original PDF" and
                n.get("href", "").replace("http:", "https:") == url for n in src.root.iter()), "Print changed")
        pages = [plain(p) for p in subprocess.check_output(["pdftotext", "-layout", path, "-"], text=True).split("\f")]
        if item == DUTY:
            page, = [i for i, p in enumerate(pages, 1) if "4. This Act may be cited as the Air Passenger Duty (Setting of Rate) Act" in p]
        else:
            page = 1
            require(pages[0].count("Setting of Rates") == 2 and "2012 c.5 (N.I.)" in pages[0]
                    and "insofar as it is not already in operation" in pages[0], "Order citation changed")
        result[item] = {"url": url, "sha256": expected, "pdf_page": page}
    return result


def appointments(sources):
    results = {}
    timing = json.loads((ROOT / "primary-timing/coverage.json").read_bytes())
    for owner in (PENSIONS, DUTY):
        original = enactment(sources, owner)
        index = provisions(original)
        terms = ({"section/34/3": ("Department for Social Development may by order appoint",),
                  "section/34/1": ("for the purposes of the exercise of the power",)}
                 if owner == PENSIONS else
                 {"section/3": ("except this section and section 4", "Department of Finance and Personnel may by order appoint"),
                  "section/4": ("Setting of Rate",), "section/1/11": ("beginning on or after the relevant day",)})
        powers = checked(original, owner, terms)
        current = sources.document(owner, str(AS_OF))
        require(powers == checked(current, owner, terms), "Check the continued text of the delegations")
        feed = feed_for(sources, owner)
        effects = complete_changes(sources, feed)
        starts = [row for row in effects if row["type"] == "coming into force"]
        items = {e["affecting_act"] for e in starts}
        require(len(effects) == timing["effect_inventory"]["by_act"][owner]
                and items == {item for item, spec in ORDERS.items() if spec[0] == owner}, "Check NI orders")
        captures = {i: reference(sources.document(i, "made")) for i in sorted(items)}
        controls = {i: feed_for(sources, i) for i in sorted(items)}
        orders = appointment_sources(owner, original, items, captures, controls, sources, index, {})
        rules = [a for o in orders for a, _ in reviewed(owner, o, index, sources)]
        supplemental_rules = [a for a, _ in supplemental(owner, orders, index, sources)]
        require(all(o["authority_status"] == "noLaterOrderEffectRecorded" for o in orders)
                and {o["item"] for o in orders if o["appointments"]} == ({"nisr/2014/203"} if owner == PENSIONS else set())
                and len(supplemental_rules) == len(rules) - int(owner == PENSIONS), "Recheck supplemental coverage")
        links = []
        matched = set()
        for row in starts:
            paths = [r["path"] for r in row["affected_refs"] if r["path"]]
            clauses = [r["path"] for r in row["affecting_refs"]]
            if row["id"] == "key-4ea5c91c0363021cde44ccfc3483b9fc":
                # The feed nests (d) under (a). The order says "(a) and (d)".
                base = PENSIONS + "/schedule/2/paragraph/4/"
                require(paths[-1] == base + "a/d" and "schedule/2/paragraph/4/a/d" not in index.paths
                        and row["affected_label"] == "Sch. 2 para. 4(a)(d)", "Recheck the composite citation")
                paths = [base + "a", base + "d"]
            for stage in row["stages"]:
                matches = [i for i, a in enumerate(rules) if a.day == stage["day"] and a.clause in clauses and
                           any(p in a.included or (p == PENSIONS + "/section/33/1"
                               and PENSIONS + "/section/33" in a.included) for p in paths)]
                require(matches, f"Unmatched appointment at {row['id']}")
                matched.update(matches)
                links.append({"id": row["id"], "target": row["affected_label"], "day": stage["day"],
                              "published_quality": stage["qualification"], "rule_indexes": matches,
                              "paths_used": paths})
        require(matched == set(range(len(rules))), "Unmatched order limb")
        results[owner] = {"original": reference(original), "dated": reference(current), "powers": powers,
                          "assent": read_assent(original)["day"], "changes": feed, "orders": captures,
                          "controls": controls, "rules": [asdict(r) for r in rules],
                          "supplemental_count": len(supplemental_rules), "published_stages": links}
    return results


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    data = {"as_of": str(AS_OF), "finance": finance(sources), "interpretation": interpretation(sources),
            "repeals": {a: verified_repeal(sources, a) for a in (FIRST, SECOND)},
            "appointments": appointments(sources), "prints": prints(sources)}
    data["input_hashes"] = {str(p): digest(p) for p in (
        Path("audit/ni_budget_2012.py"), MODEL, Path("UKLaw/Interpretation/NorthernIrelandPeriods.lean"),
        Path("UKLaw/Interpretation/PrimaryCommencement.lean"), ROOT / "primary-timing/coverage.json",
        ROOT / "primary-sources.json", ROOT / "dated-sources.json")}
    return data


def proof(result):
    lines = ["import UKLaw.Legislation.NorthernIrelandBudget2012", "",
             "open Std.Time UKLaw.Legislation.NorthernIrelandBudget2012",
             "open UKLaw.Interpretation.PrimaryCommencement", "", "set_option maxHeartbeats 1000000", ""]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    data = result["finance"]
    for owner, (name, _) in ACTS.items():
        day = day_term(data["acts"][owner]["assent"])
        check(f"assent .{name} = {day} ∧ readTiming .northernIrelandAct (assent .{name}) .commencement "
              f".statutoryDefault = .dated .commencement {day}")
    for owner, b in ((FIRST, "first"), (SECOND, "second")):
        end = day_term(result["repeals"][owner]["day"])
        start = ACTS[owner][0]
        check(f"status .{b} ((assent .{start}).addDays (-1)) = .beforeAssent ∧ "
              f"status .{b} (assent .{start}) = .commenced")
        check(f"status .{b} ((assent .repeal).addDays (-1)) = .commenced ∧ status .{b} {end} = .repealed")
    check("earlierRepealOccurred (assent .repeal) 5 ∧ earlierRepealOccurred (assent .repeal) 7")
    grants = [f"⟨.{g['source']}, {g['section']}, {g['year']}, .{g['head']}, {g['pence']}⟩" for g in data["grants"]]
    check("grants = [\n  " + ",\n  ".join(grants) + "]")
    for key, col in data["columns"].items():
        lines.append(f"-- {key} in pence")
        for field in ("pence", "change"):
            total = col["total"][field]
            if total is None:
                continue
            body = ", ".join(str(entry[field]) for entry in col["lines"])
            check(f"([{body}] : List Int).sum = {total}")
    for row in data["revisions"]:
        target = data["columns"][row["revision"]]
        earlier = [data["columns"][p] for p in row["earlier"]]
        lines.append("-- Revised entries compared in printed order for " + row["revision"])
        comparisons = []
        for new, *old in zip(target["lines"], *(c["lines"] for c in earlier), strict=True):
            earlier_amounts = " + ".join(str(entry["pence"]) for entry in old)
            comparisons.append(f"({earlier_amounts}, {new['change']}, {new['pence']})")
        check("([" + ", ".join(comparisons) + "] : List (Int × Int × Int)).all "
              "(fun (old, delta, revised) => old + delta == revised)")
    for kind in ("supply", "resources", "accruing", "borrowing"):
        original = "[.july]" if kind == "accruing" else "[.march, .july]"
        final = original if kind == "borrowing" else "[.revision]"
        check(f"(forService ((assent .revision).addDays (-1)) 2013 .{kind}).map Grant.source = {original}")
        check(f"(forService (assent .revision) 2013 .{kind}).map Grant.source = {final}")
    check("(forService (assent .july) 2011 .resources).map Grant.pence = [1300491826]")
    check("withinBorrowingCap .first 349373399999 1 ∧ ¬ withinBorrowingCap .first 349373399999 2")
    check("withinBorrowingCap .second 410189299999 1 ∧ ¬ withinBorrowingCap .second 410189299999 2")
    lines.extend(["", "-- Conditional calendar, assuming Tuesday is not a public holiday.",
                  "private def holiday (d : PlainDate) : UKLaw.Finding :=",
                  "  if d == yearEnd.addDays 1 then .established else .ruledOut"])
    check("yearEnd.weekday.toOrdinal.val = 7")
    check("repaymentDeadline .ruledOut holiday = some yearEnd")
    check("repaymentDeadline .established holiday = some ⟨2013, 4, 2, by decide +kernel⟩")
    check("repaymentDeadline .unverified holiday = none")
    check("repaidInTime (some yearEnd) yearEnd 100 1 100 = .ruledOut")
    check("repaidInTime (some yearEnd) yearEnd 100 1 101 = .established")
    check("protectedBySaving (assent .repeal) .accrued .established .ruledOut = .established")
    check("protectedBySaving (assent .repeal) .accrued .unverified .ruledOut = .unverified")
    check("protectedBySaving (assent .repeal) .relatedRemedy .established .ruledOut = .established")
    check("protectedBySaving (assent .repeal) .continuingInstrument .established .ruledOut = .ruledOut")
    for record in result["appointments"].values():
        for rule in record["rules"]:
            lines.append(f"-- {rule['clause']} for " + ", ".join(rule["included"]))
            d = day_term(rule["day"])
            scope = rule["quality"]
            value = {"whole": f".firstOn {d}", "remainder": f".byDay {d}", "qualified": ".partialOnly"}[scope]
            check(f"orderEvidence {day_term(result['as_of'])} {d} .{scope} = {value}")
    return "\n".join(lines) + "\n"


def report(data):
    finance_data = data["finance"]
    count = sum(len(c["lines"]) for c in finance_data["columns"].values())
    changes = sum(len(finance_data["columns"][r["revision"]]["lines"]) for r in finance_data["revisions"])
    rows = sum(len(a["published_stages"]) for a in data["appointments"].values())
    return f"""# Northern Ireland Budget Acts of 2012

Both Acts were repealed in full at the **beginning of 24 July 2015**. [Section 6 of the 2015 second Budget Act](https://www.legislation.gov.uk/nia/2015/7/section/6/enacted) gives effect to [Schedule 4](https://www.legislation.gov.uk/nia/2015/7/schedule/4/enacted). The [reader](../../../../audit/ni_budget_2012.py) verifies both whole-Act changes against the previous day's text, the repeal-day text and the {data['as_of']} text. It checks [the default commencement rule](https://www.legislation.gov.uk/apni/1954/33/section/14/2015-07-24) in the four relevant editions of the Interpretation Act.

| Act | First day | Last day before repeal | Distinct effects |
| --- | --- | --- | --- |
| [Budget Act 2012](https://www.legislation.gov.uk/nia/2012/2/enacted) | 20 March 2012 | 23 July 2015 | Revised 2011–12 amounts and initial 2012–13 amounts |
| [Budget (No. 2) Act 2012](https://www.legislation.gov.uk/nia/2012/4/enacted) | 20 July 2012 | 23 July 2015 | Further 2012–13 amounts, additional 2010–11 resources and repeal of both 2009 Acts |

## Financial limits

The table shows pounds. Resources exclude accruing resources. The last column sums per-purpose limits on directions. Each appropriation and limit remains tied to its statutory purposes.

| Service year and instrument | Supply | Resources | Accruing limits |
| --- | ---: | ---: | ---: |
| 2010–11, July 2012 additional amount | — | 13,004,918.26 | — |
| 2011–12, March 2012 revision | 15,244,040,000 | 16,220,944,000 | 2,221,321,000 |
| 2012–13, March 2012 | 6,987,469,000 | 7,451,346,000 | — |
| 2012–13, July 2012 | 8,203,787,000 | 8,424,156,000 | 2,160,054,000 |
| 2012–13, March 2013 revision | 15,459,758,000 | 16,572,965,000 | 2,270,977,000 |

The March 2012 Act replaced the corresponding authorisations in the [first](https://www.legislation.gov.uk/nia/2011/14/enacted) and [second](https://www.legislation.gov.uk/nia/2011/29/enacted) 2011 Acts. On **14 March 2013**, [sections 1(3), 2(4) and 3(3) of the Budget Act 2013](https://www.legislation.gov.uk/nia/2013/4/enacted) replaced the corresponding 2012–13 authorisations. The revision is the new amount for the service year. Adding it to the earlier amounts would double count. The [Lean checks](Checked.lean) cover column sums for {count} financial entries in the selected schedules and {changes} adjustments against earlier amounts in printed row order. These comparisons check arithmetic. They leave individual purpose descriptions, transactions, compliance and actual expenditure open.

[March section 5](https://www.legislation.gov.uk/nia/2012/2/section/5/enacted) and [July section 2](https://www.legislation.gov.uk/nia/2012/4/section/2/enacted) set separate borrowing ceilings of £3,493,734,000 and £4,101,893,000. The repayment clauses name **31 March 2013** for principal and interest. The replacement clauses leave borrowing outside their scope.

31 March fell on a Sunday. [Section 39(4) and (8)](https://www.legislation.gov.uk/apni/1954/33/section/39/2013-03-14) can extend the time to do an act. [Easter Monday](https://www.niassembly.gov.uk/assembly-business/official-report/committee-minutes-of-evidence/session-2013-2014/october-2013/carrier-bags-bill-informal-clause-by-clause-consideration/) fell on 1 April and appears in [the Northern Ireland bank holiday list](https://www.legislation.gov.uk/ukpga/1971/80/schedule/1/2013-04-01). If the extension applies, Monday remained a holiday and Tuesday was ordinary, the result is 2 April. The model leaves any contrary intention or special holiday designation open. The service year still ends on 31 March.

## What survives repeal

[Section 28](https://www.legislation.gov.uk/apni/1954/33/section/28/2015-07-24), subject to [section 2](https://www.legislation.gov.uk/apni/1954/33/section/2/2015-07-24), preserves previous operation, things duly done, accrued rights and incurred obligations, and related remedies. Its default also covers expiry or lapse. A remedy can be pursued later if the underlying matter qualifies. The absence of a special saving in the changes feed leaves those general rules in place. The [model](../../../../UKLaw/Legislation/NorthernIrelandBudget2012.lean) requires evidence of that basis. Repeal alone neither revives the 2009 Acts nor supplies new spending authority or continued operation of instruments.

## Supplemental 2012 commencement evidence

The [receipt](sources.json) records all six Northern Ireland orders and complete changes searches for each. The reviewer links {rows} published stages to 51 readings. The annual reader already recognises one. The supplement contributes 50, retaining every purpose limit and remainder qualification.

* [Pensions Act 2012, section 34](https://www.legislation.gov.uk/nia/2012/3/section/34/enacted) distinguishes initial powers from later orders. [S.R. 2012/265 article 2(3)](https://www.legislation.gov.uk/nisr/2012/265/article/2/made) limits 2 July to making regulations. The other purposes begin on 23 July. The [first order](https://www.legislation.gov.uk/nisr/2012/233/article/2/made) at article 2(2)(j)(iv) specifies separate limbs (a) and (d) of Schedule 2 paragraph 4. The changes feed combines them into a nested address. The reader records its correction. It treats the 30 June remainder for section 33 conservatively even though the publisher dates subsection (1) as a whole.
* The [Air Passenger Duty Act, PDF page 6](https://www.legislation.gov.uk/nia/2012/5/pdfs/nia_20120005_en.pdf#page=6) says “Setting of Rate” in section 4. The [order, PDF page 1](https://www.legislation.gov.uk/nisr/2012/445/pdfs/nisr_20120445_en.pdf#page=1) says “Setting of Rates” in the preamble and article 2. Its footnote identifies chapter 5 correctly. This is a printed title discrepancy. It does not by itself establish invalidity. The order covers the remainder by 1 January 2013. Sections 3 and 4 are excluded from the power, and section 1(11) separately qualifies application.

## Offline replay

The proof checks typed amounts, lifecycle boundaries, savings examples and the distinction between whole, remaining and qualified commencement. The Python reader supplies the interpretation of clauses and the link to each printed address. Replay requires the official XML cache and the two PDFs under `.audit-cache/ni-budget-2012`.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_budget_2012 --expect {OUTPUT}/sources.json --output .audit-cache/ni-budget-2012/replay
```
"""


def run(output, expect=None):
    data = evidence()
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandBudget2012"], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="budget-", dir=output.parent) as temp:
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
        output.mkdir(exist_ok=True, parents=True)
        for file in (receipt, lean, summary):
            file.replace(output / file.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    run(args.output, args.expect)
    print("Verified both Budget Acts and all six Northern Ireland commencement orders.")


if __name__ == "__main__":
    main()
