"""Reconcile both subparagraphs numbered (9) in the 2009 Northern Ireland health reforms."""

import argparse
import json
import re
import subprocess
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2009/ni-numbering")
REVIEW = OUTPUT / "sources.json"
MODULE = "UKLaw.Legislation.NorthernIrelandNumbering2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT, ORDER, TARGET = "nia/2009/1", "nisr/2009/114", "nisi/1972/1265"
LATER, SECOND, CARE = "nia/2022/3", "nisr/2022/102", "ukpga/2014/23"
ADDRESS = ACT + "/schedule/6/paragraph/3"
BEFORE, START = "2009-03-31", "2009-04-01"
EVE, TRANSFER, DAY = "2022-03-31", "2022-04-01", str(AS_OF)
ART18 = TARGET + "/article/18"
DOCS = {
    (ACT, "enacted"): "caabc7a0d9a04c8465c14fd3d206d7958caee8b9502060ad8a7b976f605eba16",
    (ACT, START): "c8c5a25b25ce7189669ab988e0664eec1574c7af9242e9f761e1589e9eec4357",
    (ACT, DAY): "437976a8bbf915db2ffaaff0a5175b4f44805b2810270b187dd2697ce58e15d7",
    (ORDER, "made"): "416e71eb4bfdada0a5f9c5f1001d0c556003d280fc8e5e61c38d2e869fcc72c1",
    (TARGET, BEFORE): "e8c607c176031a00942da46e5f34619e6292998fb6e0e98e099f318a5c4981ef",
    (TARGET, START): "a79d0f45ffe32d4d201f6bfea04bd0157ff6c97f3131a49a778169220553919b",
    (TARGET, DAY): "4c6754cd3f0310d62fa60bff929da67d661ebd1d58eabc3cfe6791efc9118e13",
    (ART18, EVE): "6c2cbbc1331e9fe0b0b2d352084c5edcdfe4f68ce6b9e58e10b6275739a11fb8",
    (ART18, TRANSFER): "96ff3d2db857fd99d4925044557d19a9fb1af37316f186814876520d50ddef74",
    (LATER, "enacted"): "c8962e4819c24cd706d29ab57bf586067edc922a429c98cc8fb5227d018237a4",
    (SECOND, "made"): "a22145e354c0fa244d1125f51a637cef2cac989be18e77c462a1a702ce4acd94",
    (CARE, "enacted"): "7e7bafc7904494617de1037035a663392ee2387894394554abfeaf432897c6d9",
}
FEEDS = {
    ACT: (201, "cbf9606a875a75f464e47d5ad70b254884014a07eb662cc3c0d4db5698e7f3c6"),
    TARGET: (469, "f9ba000515ea3b1ef46e946de4d2ca8f514ef307f1c97af25513423ea9a9342f"),
    LATER: (280, "0a6c415c169d460df9089731b6aeda48cd9ab5f0c324416833ba6d467879501d"),
    ORDER: (0, "3a653219f0ceb59ca681cfb6e6806ccd168888314c1abbb5b939365d1e092808"),
    SECOND: (0, "7aee6023d7822b98e947e3941b9d9ef4870c436ad33cf61e8404be7e45e8a08a"),
}
PRINT = CACHE / "primary-cohorts/2009/originals/nia_20090001_en.pdf"
PRINT_PIN = "b475dd02c8b03dbaab8bebab9667eded846964f77cb0d76e56cf1ca0060eb03f"
WINDOW = [[8, 17], [9, 18], [9, 19], [10, 21]]
OLD = "Health and Social Services Board"
NEW = "body to which this Article applies"
LIST = ["the Regional Board;", "a Local Commissioning Group;", "the Regional Agency."]
TITLE = "Health and Personal Social Services (Northern Ireland) Order 1972"


def one(doc, key):
    node, = doc.root.findall(f".//*[@id='{key}']")
    return node


def normalized(node):
    words = " ".join(" ".join(node.itertext()).split())
    return words.replace("“ ", "“").replace(" ”", "”").replace("” ;", "”;").replace("” .", "”.")


def phrase(doc, key, expected):
    value = normalized(one(doc, key))
    require(expected in value, f"Review {key} for {expected}")
    return value


def omitted(node):
    value = normalized(node)
    label = text(node.find(LEG + "Pnumber"))
    return bool(re.fullmatch(re.escape(label) + r"(?:\s*\.){3,}", value))


def sibling_entries(doc, version):
    parent = one(doc, "schedule-6-paragraph-3")
    require(parent.get("IdURI") == f"http://www.legislation.gov.uk/id/{ADDRESS}", "Wrong source paragraph")
    children = parent.findall(f"{LEG}P1para/{LEG}P2")
    labels = [int(text(x.find(LEG + "Pnumber"))) for x in children]
    require(labels == [*range(1, 10), *range(9, 51)], "Review numbered siblings")
    rows, window = [], []
    for pos in range(7, 11):
        child = children[pos]
        opening = text(child.find(f"{LEG}P2para/{LEG}Text"))
        target = int(re.match(r"^(?:In|Omit) Article (\d+)", opening)[1])
        window.append([labels[pos], target])
        if labels[pos] != 9:
            continue
        path = f"{ACT}/schedule/6/crossheading/the-order-of-1972/paragraph/3/9n{pos-7}"
        require(child.get("IdURI") == f"http://www.legislation.gov.uk/id/{path}"
                and child.get("DocumentURI") == f"http://www.legislation.gov.uk/{path}/{version}"
                and child.get("shortId") == "schedule-6-paragraph-3-9", "Review duplicated identifier")
        rows.append({"position": pos+1, "uri": child.get("IdURI"), "opening": opening,
                     "words": normalized(child), "target": target})
    require(window == WINDOW and rows[0]["opening"] == "In Article 18 (schemes)—"
            and rows[1]["opening"] == "Omit Article 19 (joint committees).", "Wrong statutory targets")
    require(len({x["uri"] for x in rows}) == 2, "Two subparagraphs need separate identifiers")
    return {"labels": [labels[8], labels[9]], "window": window, "entries": rows, "siblings": labels}


def print_window(page):
    line = " ".join(page.split()).replace("Northern-Ireland", "Northern Ireland")
    require("Health and Social Care (Reform) Act (Northern Ireland) 2009" in line
            and "SCH. 6" in line and line.endswith(" 46"), "Unexpected printed page")
    window = [[int(a), int(b)] for a, b in re.findall(
        r"^\s*\((\d+)\) (?:In|Omit) Article (\d+)", page, re.MULTILINE)][-4:]
    require(window == WINDOW and line.count("(9) In Article 18 (schemes)") == 1
            and line.count("(9) Omit Article 19 (joint committees).") == 1, "Check print sequence")
    return window


def printed(sources, docs):
    url = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
    for v in ("enacted", DAY):
        alts = list(docs[ACT, v].root.iter(META + "Alternative"))
        links = [(e.get("Title"), e.get("URI", "").replace("http:", "https:")) for e in alts]
        require(("Print Version", url) in links and {title for title, _ in links} ==
                {"Print Version", "Explanatory Note"}, "Check original print and correction slips")
    if not sources.offline and not PRINT.exists():
        download_pdf(url, PRINT, sources)
    require(digest(PRINT) == PRINT_PIN, "Different official print")
    raw = subprocess.check_output(["pdftotext", "-layout", "-f", "48", "-l", "48", str(PRINT), "-"], text=True)
    return {"url": url, "sha256": PRINT_PIN, "printed_page": 46, "pdf_page": 48,
            "window": print_window(raw), "correction_slip_listed": False}


def appointments(docs):
    act, order = docs[ACT, "enacted"], docs[ORDER, "made"]
    require(read_assent(act)["day"] == "2009-01-21", "Check assent")
    phrase(act, "section-31-1", f"“the Order of 1972” means the {TITLE}")
    phrase(act, "section-31-1", "“the Department” means the Department of Health, Social Services and Public Safety")
    phrase(act, "section-32", "Schedule 6 have effect subject to the minor and consequential amendments")
    phrase(act, "section-33", "are repealed to the extent specified in the second column")
    phrase(act, "section-34-1-e", "this section")
    phrase(act, "section-34-3", "The other provisions of this Act come into operation on such day or days")
    phrase(act, "section-34-3", "as the Department may by order appoint")
    require(not any(re.search(r"sections? 3[23]|Schedule [67]", normalized(one(act, f"section-34-{i}")))
                    for i in [1, 2]), "Check exclusions from appointment")
    recital, parents = enabling_sources(order)
    require(parents == [ACT] and "section 34(3)" in recital and
            "Department of Health, Social Services and Public Safety" in recital, "Wrong 2009 order power")
    phrase(order, "article-2", "In so far as not already in operation, the day appointed for the coming into "
           "operation of the Act is 1st April 2009.")
    later, second = docs[LATER, "enacted"], docs[SECOND, "made"]
    require(read_assent(later)["day"] == "2022-02-02", "Check later assent")
    phrase(later, "section-7", f"“the 1972 Order” means the {TITLE}")
    phrase(later, "section-7", "“the Department” means the Department of Health")
    phrase(later, "section-8-1-b", "section 2 and Schedule 1")
    phrase(later, "section-8-2", "Royal Assent")
    phrase(later, "schedule-1-paragraph-4", "The 1972 Order is amended as follows")
    phrase(later, "schedule-1-paragraph-11", "In Article 18(6), omit sub-paragraphs (a) and (b).")
    phrase(later, "schedule-1-paragraph-228", "Health and Social Care (Reform) Act (Northern Ireland) 2009")
    phrase(later, "schedule-1-paragraph-242", "In Schedule 6 omit—")
    phrase(later, "schedule-1-paragraph-242-a", "paragraph 3(49) and (50)(b)")
    recital2, parents2 = enabling_sources(second)
    require(parents2 == [LATER] and "section 8(1)" in recital2 and "Department of Health" in recital2,
            "Wrong 2022 order power")
    phrase(second, "article-2", "1st April 2022 is the appointed day")
    phrase(second, "article-2-b", "section 2 and Schedule 1")
    for doc, day in [(order, "2009-03-16"), (second, "2022-03-11")]:
        made, = doc.root.iter(META + "Made")
        require(made.get("Date") == day, "Check making date")
    return {"item": ORDER, "made": "2009-03-16", "power": "s.34(3)", "clause": "art. 2",
            "day": START, "territory": "N.I.", "scope": "remainder", "recital": recital,
            "later": {"item": SECOND, "made": "2022-03-11", "power": "s.8(1)(b)", "clause": "art. 2(b)",
                      "day": TRANSFER, "recital": recital2}}


def schedule_seven(docs):
    rows = [r for r in one(docs[ACT, "enacted"], "schedule-7").iter() if r.tag.endswith("}tr")]
    first, = [i for i, row in enumerate(rows) if len(row) == 2 and TITLE in text(row[0])]
    start = rows[first][0]
    cite, = start.iter(LEG + "Citation")
    require(cite.get("URI") == f"http://www.legislation.gov.uk/id/{TARGET}", "Wrong repeal subject")
    group = rows[first:first+int(start.get("rowspan"))]
    require(sum(text(row[-1]) == "Article 19." for row in group) == 1, "Check parallel repeal")
    for version in [START, DAY]:
        table = one(docs[ACT, version], "schedule-7")
        matching, = [r for r in table.iter() if r.tag.endswith("}tr") and TITLE in text(r[0])]
        require("Article 19." in normalized(matching[-1]), "Different revised repeal")
    return {"provision": "s.33 Sch.7", "owner": TARGET, "repeal": "Article 19."}


def substitutions(instruction):
    changes = {}
    for location, source, replacement in re.findall(
            r'in paragraphs? (\(\d\)(?: and \(\d\))?) for “([^”]+)” substitute “([^”]+)”', instruction):
        for number in re.findall(r"\d", location):
            require(int(number) not in changes, "Overlapping substitutions")
            changes[int(number)] = (source, replacement)
    require(changes == {1: (OLD, NEW), 3: (OLD, "body"), 4: (OLD, NEW), 5: (OLD, NEW)},
            "Unexpected substitutions")
    require("d at the end add— 6 This Article applies to— " +
            " ".join(f"{letter} {name}" for letter, name in zip("abc", LIST, strict=True)) in instruction,
            "Check Article 18(6) addition")
    return changes


def target_history(docs, instruction):
    edits = substitutions(instruction)
    before = docs[TARGET, BEFORE]
    require(not omitted(one(before, "article-19")) and "a joint committee" in normalized(one(before, "article-19"))
            and before.root.find(".//*[@id='article-18-6']") is None, "Check pre-reform scheme")
    required = {}
    for para in range(1, 6):
        old = normalized(one(before, f"article-18-{para}"))
        if para in edits:
            source, replacement = edits[para]
            require(old.count(source) == 1, "Ambiguous substitution")
            old = old.replace(source, replacement)
        required[para] = old
    require("shall, within such period" in required[1] and "submit to the Ministry a scheme" in required[1]
            and "may at any time, and if directed by the Ministry shall" in required[4]
            and "fails to submit" in required[5] and "the Ministry may make a scheme" in required[5],
            "Scheme duties differ")
    journal = {BEFORE: {"article18": ["servicesBoard"], "article19": True}}
    for day in [START, EVE, TRANSFER, DAY]:
        item = ART18 if day in (EVE, TRANSFER) else TARGET
        d = docs[item, day]
        article = one(d, "article-18")
        require(article.get("DocumentURI") == f"http://www.legislation.gov.uk/{ART18}/{day}",
                "Wrong target edition")
        require(all(normalized(one(d, f"article-18-{n}")) == words for n, words in required.items()),
                f"Substitutions differ on {day}")
        current = []
        for letter, words, body in zip("abc", LIST, ["regionalBoard", "localCommissioningGroup", "regionalAgency"],
                                       strict=True):
            limb = one(d, f"article-18-6-{letter}")
            if day >= TRANSFER and letter in "ab":
                require(omitted(limb), "Review transfer omissions")
            else:
                require(normalized(limb) == f"{letter} {words}", "Unexpected listed body")
                current.append(body)
        journal[day] = {"article18": current}
        if item == TARGET:
            require(omitted(one(d, "article-19")), "Review Article 19 repeal")
            journal[day]["article19"] = False
    return {"snapshots": journal, "substituted_text": {str(n): t for n, t in required.items()},
            "parallel_repeal": schedule_seven(docs)}


def checked_effect(row, item, clause, kind, day):
    stages = [(s["day"], s["qualification"]) for s in row["stages"] if s["day"]]
    require((row["affecting_act"], row["affecting_label"], row["type"], stages) ==
            (item, clause, kind, [(day, "whole")]), f"Check effect {row['id']}")
    return {"id": row["id"], "item": item, "clause": clause, "kind": kind, "day": day,
            "source_paths": [ref["path"] for ref in row["affecting_refs"]]}


def controls(sources, docs):
    feeds, records = {}, {}
    for owner, (total, pin) in FEEDS.items():
        feed = feed_for(sources, owner)
        rows = changes(sources, feed, owner)
        require(len(rows) == total and sha256(json.dumps(feed, sort_keys=True).encode()).hexdigest() == pin,
                f"Check effects for {owner}")
        feeds[owner], records[owner] = feed, rows
    require(not records[ORDER] and not records[SECOND], "Check alterations to commencement orders")
    starts = {}
    for owner, labels, order, clause, day in [
            (ACT, ["s. 32", "s. 33", "Sch. 6 para. 3", "Sch. 7"], ORDER, "art. 2", START),
            (LATER, ["s. 2", "Sch. 1 para. 11", "Sch. 1 para. 242"], SECOND, "art. 2(b)", TRANSFER)]:
        for label in labels:
            row, = [r for r in records[owner] if r["affected_label"] == label]
            starts[label] = checked_effect(row, order, clause, "coming into force", day)
    omitted_labels = ["Sch. 6 para. 3(49)", "Sch. 6 para. 3(50)(b)"]
    latest = {r["affected_label"]: checked_effect(r, LATER, "Sch. 1 para. 242(a)", "omitted", TRANSFER)
              for r in records[ACT] if re.match(r"^Sch\. 6 para\. 3\(", r["affected_label"])}
    require(sorted(latest) == omitted_labels, "Review changes to the duplicate's parent")
    for key in ["schedule-6-paragraph-3-49", "schedule-6-paragraph-3-50-b"]:
        require(not omitted(one(docs[ACT, START], key)) and omitted(one(docs[ACT, DAY], key)),
                f"Review later omission at {key}")
    expected = {
        "art. 18(1)": ("Sch. 6 para. 3(9)(a)", "words substituted"),
        "art. 18(3)": ("Sch. 6 para. 3(9)(b)", "word substituted"),
        "art. 18(4)": ("Sch. 6 para. 3(9)(c)", "words substituted"),
        "art. 18(5)": ("Sch. 6 para. 3(9)(c)", "words substituted"),
        "art. 18(6)": ("Sch. 6 para. 3(9)(d)", "added"),
        "art. 19": ("Sch. 6 para. 3(9) Sch. 7", "repealed"),
        "art. 18(6)(a)": ("Sch. 1 para. 11", "omitted"),
        "art. 18(6)(b)": ("Sch. 1 para. 11", "omitted"),
    }
    target_effects = {}
    for row in records[TARGET]:
        label = row["affected_label"]
        if not re.match(r"^art\. (18|19)(?!\d)", label):
            continue
        require(label in expected and label not in target_effects, f"Additional effect at {label}")
        clause, kind = expected[label]
        act, day = (LATER, TRANSFER) if kind == "omitted" else (ACT, START)
        target_effects[label] = checked_effect(row, act, clause, kind, day)
    require(target_effects.keys() == expected.keys() and ADDRESS + "/9" in target_effects["art. 19"]["source_paths"]
            and ACT + "/schedule/7" in target_effects["art. 19"]["source_paths"], "Check effect crosswalk")
    # These are conditional cross-border placements, excluded from the domestic scheme model.
    excluded = [r for owner in (ACT, TARGET) for r in records[owner]
                if r["affected_label"] in ("Act", "Order") and r["affecting_act"] == CARE]
    require(len(excluded) == 11 and {r["type"] for r in excluded} == {"excluded", "modified"},
            "Recheck cross-border conditions")
    for part in ["1-4", "2-6", "2-7-b", "3-3"]:
        phrase(docs[CARE, "enacted"], "schedule-1-paragraph-" + part, "no duty under the Health")
    for n in (1, 2, 3):
        phrase(docs[CARE, "enacted"], f"schedule-1-paragraph-4-{n}-a", "ordinarily resident")
    return {"feeds": feeds, "appointments": starts, "later_omissions": latest, "target_effects": target_effects,
            "reserved_cross_border": [r["id"] for r in excluded]}


def verify(sources):
    docs = {key: sources.document(*key) for key in DOCS}
    require({k: d.digest for k, d in docs.items()} == DOCS, "Different official XML")
    original, started, dated = (sibling_entries(docs[ACT, v], v) for v in ("enacted", START, DAY))
    record = printed(sources, docs)
    require(original == started == dated and record["window"] == dated["window"],
            "Numbering or amendment text differs")
    require(all(docs[owner, DAY].root.get("RestrictExtent") == "N.I." for owner in [ACT, TARGET]),
            "Review NI extent")
    return {"as_of": DAY, "address": ADDRESS, "include": True, "occurrences": 1, "unique_target": None,
            "classification": "duplicatePrintedSubparagraphNumberInCommencedAmendingText",
            "print": record, "original": original, "on_appointment": started, "dated": dated,
            "appointment": appointments(docs), "controls": controls(sources, docs),
            "target": target_history(docs, original["entries"][0]["words"]),
            "xml": {d.url: d.digest for d in docs.values()}}


def proof(data):
    lines = [f"import {MODULE}", "", f"open {MODULE}", ""]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    def render(entries):
        return "[" + ", ".join(f"⟨{n}, {a}⟩" for n, a in entries) + "]"

    for key in ["print", "original", "on_appointment", "dated"]:
        lines.append(f"private def {key}Rows : List Instruction := {render(data[key]['window'])}")
        check(f"{key}Rows = window")
        check(f"uniqueTarget {key}Rows 9 = none")
        check(f"candidates {key}Rows 9 = [18, 19]")
    siblings = data["dated"]["siblings"]
    lines.append(f"private def siblings : List Nat := {siblings}")
    check("siblings.length = 51 ∧ siblings.count 9 = 2")
    check("siblings.eraseDups.length = 50")
    check("uniqueTarget window 8 = some 17 ∧ uniqueTarget window 10 = some 21")
    check("appointed = " + day_term(data["appointment"]["day"]))
    check("transfer = " + day_term(data["appointment"]["later"]["day"]))
    check("reviewed = " + day_term(data["as_of"]))
    for label, change in sorted(data["controls"]["target_effects"].items()):
        day = "transfer" if change["kind"] == "omitted" else "appointed"
        lines.append(f"-- {label}, {change['clause']}")
        check(day + " = " + day_term(change["day"]))
    for day, state in data["target"]["snapshots"].items():
        term = day_term(day)
        bodies = "[" + ", ".join("." + b for b in state["article18"]) + "]"
        check(f"(atDay {term}).map TextState.schemes = some {bodies}")
        if "article19" in state:
            check(f"(atDay {term}).map TextState.jointCommitteeArticle = some {str(state['article19']).lower()}")
    for day in ("2009-03-30", "2026-12-12"):
        check(f"atDay {day_term(day)} = none")
    for day, body, result in [
            ("appointed", "regionalBoard", "established"), ("appointed", "servicesBoard", "ruledOut"),
            ("appointed", "localCommissioningGroup", "established"), ("transfer", "regionalBoard", "ruledOut"),
            ("transfer", "localCommissioningGroup", "ruledOut"), ("reviewed", "regionalAgency", "established")]:
        check(f"required {day} .{body} .initial .unverified = .{result}")
    check("required reviewed .regionalAgency .replacement .ruledOut = .ruledOut")
    check("required reviewed .regionalAgency .replacement .unverified = .unverified")
    check("required reviewed .regionalAgency .replacement .established = .established")
    check("mayMake reviewed .regionalAgency .replacement .established .established = .established")
    check("mayMake reviewed .regionalAgency .replacement .established .unverified = .unverified")
    check("mayMake reviewed .regionalAgency .replacement .ruledOut .established = .ruledOut")
    check("mayMake reviewed .localCommissioningGroup .initial .established .established = .ruledOut")
    return "\n".join(lines) + "\n"


def report(data):
    return f"""# Northern Ireland health reforms, Schedule 6 paragraph 3

**Include one duplicate number in the register of commenced statutory wording.** The [official print, printed page 46, PDF page 48]({data['print']['url']}#page=48) and [11 December 2026 edition]({TNA}/{ACT}/schedule/6/paragraph/3/{DAY}) have consecutive subparagraphs labelled (9). The first changes Article 18 of the 1972 Order. The second omits Article 19. The number alone cannot select one instruction. Their respective targets are clear.

The review counts the pair as a single numbering defect. It does not infer a drafting intention, an invalid amendment, a live dispute or a continuing need to exercise either amending instruction.

## Evidence journal

| Day | Event and authority | Check |
| --- | --- | --- |
| 21 January 2009 | Royal Assent to the [Health and Social Care (Reform) Act (Northern Ireland) 2009]({TNA}/{ACT}/enacted). Sections 31–34 identify the 1972 Order, apply Schedules 6 and 7 and confer the appointment power. | Paragraph 3 has 51 direct numbered children and 50 distinct labels. The local sequence is (8), (9), (9), (10) for Articles 17, 18, 19 and 21. Neither the enacted nor dated XML metadata lists a correction slip. |
| 16 March 2009 | The Department made [S.R. 2009 No. 114]({TNA}/{ORDER}/made) under section 34(3). | Article 2 appoints the remainder. Neither amendment nor repeal is listed among section 34(1) and (2) starts on assent. |
| 31 March 2009 | [Prior text of the 1972 Order]({TNA}/{TARGET}/{BEFORE}). | Article 18 refers to a Health and Social Services Board. It has no paragraph (6). Article 19 contains the joint committee provision. |
| 1 April 2009 | [Schedule 6 paragraph 3]({TNA}/{ACT}/schedule/6/paragraph/3/{START}) and [Schedule 7]({TNA}/{ACT}/schedule/7/{START}) commence. | Applying the first (9) reproduces the four substitutions in Article 18(1), (3), (4) and (5), and the list in (6). The Regional Board, a Local Commissioning Group and the Regional Agency enter the list. The second (9) and the separate section 33 repeal table both remove Article 19. The [target edition]({TNA}/{TARGET}/{START}) agrees. |
| 31 March to 1 April 2022 | [2022 Act, Schedule 1 paragraphs 11 and 242(a)]({TNA}/{LATER}/schedule/1/enacted) and [S.R. 2022 No. 102, article 2(b)]({TNA}/{SECOND}/article/2/made). | The [three entries]({TNA}/{ART18}/{EVE}) become [one]({TNA}/{ART18}/{TRANSFER}) when paragraph 11 omits Article 18(6)(a) and (b). Paragraph 242(a) omits 2009 Schedule 6 paragraph 3(49) and (50)(b). Both (9)s survive. |
| 11 December 2026 | [Article 18]({TNA}/{ART18}/{DAY}) and [Article 19]({TNA}/{TARGET}/article/19/{DAY}). | Only the Regional Agency remains listed in Article 18(6). Article 19 remains repealed. Both target and amending Acts carry Northern Ireland extent in the reviewed editions. |

## Citation and effect

The [first subparagraph]({TNA}/{ACT}/schedule/6/crossheading/the-order-of-1972/paragraph/3/9n1/{DAY}) and [second subparagraph]({TNA}/{ACT}/schedule/6/crossheading/the-order-of-1972/paragraph/3/9n2/{DAY}) have distinct XML identifiers ending in 9n1 and 9n2. Both display 9 and share a short identifier. The suffixes are publisher identifiers. The Article 19 repeal record cites the unsuffixed paragraph 3(9) alongside Schedule 7. A reader can disambiguate by identifying the target article.

The [source receipt](sources.json) checks 12 XML documents, the official print and five complete effect feeds. It records the seven commencement rows and eight target effects. No later effects were returned for either commencement order. The [Lean model](../../../../UKLaw/Legislation/NorthernIrelandNumbering2009.lean) proves that the two instructions commute and that applying the overlapping repeal twice gives the same result. Keeping only the second instruction would lose the Article 18 amendments.

The model also checks the basic Article 18 duties for a body covered by its text. A new scheme is optional unless directed. For a required scheme, missing a specified period permits the Ministry to make one. A direction alone does not establish that the period was missed. The model assumes an ordinary domestic case. It reserves [Care Act 2014 Schedule 1]({TNA}/{CARE}/schedule/1/enacted) cross-border duties and residence rules, transitional or accrued cases, actual directions, the identity of successors, compliance with regulations and any real exercise of discretion. Removal from this list alone does not establish dissolution of a body.

[The generated proof](Checked.lean) checks {proof(data).count('example :')} examples. Source interpretation and extraction are outside Lean. Replay from the repository root with the archived official inputs, Lean and Poppler installed.

~~~sh
python -m audit.ni_numbering_2009 --output .audit-cache/ni-numbering-2009/replay --expect {REVIEW}
~~~
"""


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", MODULE], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        (work / "sources.json").write_text(json.dumps(data, sort_keys=True, indent=2, ensure_ascii=False) + "\n")
        journal = {"as_of": DAY, "kernel_examples": proof(data).count("example :"),
                   "inputs": {str(p): digest(p) for p in (MODEL, Path("audit/ni_numbering_2009.py"), Path("UKLaw/Core.lean"))},
                   "outputs": {name: digest(work / name) for name in ("sources.json", "REPORT.md", "Checked.lean")}}
        (work / "journal.json").write_text(json.dumps(journal, sort_keys=True, indent=2) + "\n")
        names = ("sources.json", "Checked.lean", "REPORT.md", "journal.json")
        if expect:
            for name in names:
                ref = expect if name == "sources.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different NI numbering review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return journal


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["kernel_examples"], "Lean examples")
