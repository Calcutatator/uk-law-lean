"""Verify Northern Ireland financial assistance scheme-making conditions and their statutory limits."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2009/ni-financial-assistance")
REVIEW = OUTPUT / "sources.json"
MODULE = "UKLaw.Legislation.NorthernIrelandFinancialAssistance2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT, INTERP, PLAN, DEPS = "nia/2009/2", "apni/1954/33", "nia/2011/25", "nia/2016/5"
FIRST, SECOND, RENAME, EXAMPLE = "nisr/2015/49", "nisr/2016/159", "nisr/2016/89", "nisr/2025/23"
UPDATE, EVE, CHANGE = "nisr/2025/45", "2025-03-17", "2025-03-18"
LIMITED, GENERAL, CHANGED = "2015-02-13", "2015-04-01", "2016-05-08"
DAY = str(AS_OF)
OLD = "the Planning (Northern Ireland) Order 1991 (NI 11)"
NEW = "the Planning Act (Northern Ireland) 2011"
DOCS = {
    (ACT, "enacted"): "2ed10c96c4275c22c1e5c2ebedc600035c17b31ec0c3188752381f4ffe9d64aa",
    (ACT, DAY): "7963106ef2d149e45583ea88792825174fd9b2f5977b24db7cbbc2f49f2267f2",
    (INTERP, DAY): "939aec1ef305c2bb8a515fb44e216c2ac64361f9dd684ed582536fc79d5197ca",
    (PLAN, "enacted"): "e242fab56a4df91468318bdbc2da0e37599f8f2f190dbbc66d6a5cf1b2980706",
    (DEPS, "enacted"): "24593510869b47cff3171a198e61f9832b01969e92d6f18642ccd103595078bd",
    (FIRST, "made"): "563f7586f325d4527ea7976d2ee7fc8699087da7ba385b6e4b95a1a4be26ee33",
    (SECOND, "made"): "fe9c08316f31474f09537bbd83154c8830477f9b9adf86805d3462a47aeacf59",
    (RENAME, "made"): "0dc7c6391ac746b30d2402d825d232683646900c01773da0b7ecb257dc0a788a",
    (EXAMPLE, "made"): "742d0811577d72bbbf6c67f527b6c60f30c9a30c60d6d25c334942164f7037ac",
    (UPDATE, "made"): "6944bfb40c94b0ee43cccd24702551a712bd5a6daec2b6f79ad824d78d7197b6",
    (UPDATE, DAY): "ee32661adf28eeee4a5b77d2a9dbca7c07747829388392f2707c1ac4970e3e00",
    (EXAMPLE, EVE): "684d80ca1e52f39b922a4edff3041f30cb8d4526d52e3bc1912847955c165450",
    (EXAMPLE, CHANGE): "e1f2dd8ab7e42817a5a334b75732c30818aa372605eb24b0f906b26cf9b5885e",
    (EXAMPLE, DAY): "11a4346847f7315587b485c756852f1a7e42959f3c4c46bb6347f24ad46b2c59",
}
FEEDS = {
    ACT: (2, "b8eeae19f57fee1743388846880b2504d97b7c22be5793ef7c14509b25449d7d"),
    PLAN: (910, "4cbe5f17670dec615e717373e77836c059633ba04cc68559775245da9e770a80"),
    DEPS: (4, "76f357c4bf8e8f8194a5e7a8ab6152561097564fcb65163e56a00de01849d2c2"),
    FIRST: (1, "7bd9f7c8fee52a18763a71931f0af8c92a25f39b5d3f52609c6911e43bf518c6"),
    RENAME: (0, "335390bc6f1b6cfbd15cb406c8d259e894439a06e4a056dfcc85e977ffc12abb"),
    SECOND: (0, "1c130768d571e995e135fb9573e265388d8e1eeb200565c128ebd43c81e55154"),
    EXAMPLE: (16, "e50c66b87a030453a4ca1b1bf22c472270ab0203f70694f9a0ba7739263d50a2"),
    UPDATE: (2, "37c764e0888961c71033b041375f331092977c6ceb4cdd62c1d895825aecebd4"),
}


def words(doc):
    return {k: " ".join(" ".join(parts).split()).replace(" ;", ";")
            for k, parts in source_words(doc, ACT).items()}


def passage(doc, key, *phrases):
    node, = doc.root.findall(f".//*[@id='{key}']")
    value = re.sub(r"(\d) (st|nd|rd|th)\b", r"\1\2", " ".join(" ".join(node.itertext()).split()))
    require(all(p in value for p in phrases), f"Review {key} in {doc.url}")
    return value


def revised(original):
    out = dict(original)
    require(out["section/5"].count(OLD) == 1, "Unclear Planning Act substitution")
    out["section/5"] = out["section/5"].replace(OLD, NEW)
    return out


def routes(w):
    result = {}
    for n, name, months, purpose in [(1, "exceptional", 3, "b"), (2, "objectiveNeed", 6, "a")]:
        def clause(suffix, section=n):
            return w[f"section/{section}/" + suffix]

        match = re.fullmatch(r"The relevant department may, at any time within (\d+) months from the date of the "
                             r"determination under subsection \(1\), by regulations make a scheme for the provision "
                             r"of financial assistance for any purpose mentioned in subsection \(1\)\(([ab])\)\.", clause("2"))
        require(match and int(match[1]) == months and match[2] == purpose, "Review period or purpose")
        for key, fragment in [
                ("1", "First Minister and deputy First Minister, acting jointly, determine"),
                ("1/c", "ought to be provided in accordance with a scheme"),
                ("3/a", "Northern Ireland department designated by the First Minister and deputy First Minister, acting jointly"),
                ("3/b", "if no such designation is made in relation to any such regulations, OFMDFM"),
                ("4", "require the approval of OFMDFM"), ("6", "public body other than the department"),
                ("6", "must consult the public body concerned before making the regulations"),
                ("7", "must be in writing and may be contained in the same instrument")]:
            require(fragment in clause(key), f"Review section {n}({key})")
        result[name] = {"section": n, "months": int(match[1]), "purpose": match[2], "scrutiny": clause("5")}
    for address, phrase in [
            ("1/1/a", "exceptional circumstances exist"), ("1/1/b", "prevent, control or mitigate"),
            ("1/5", "subject to negative resolution"), ("2/1/a", "patterns of deprivation based on objective need"),
            ("2/1/b", "are, or are likely to be, ineffective, inadequate or for any other reason unsatisfactory"),
            ("2/5", "a draft of the regulations has been laid before, and approved by a resolution of, the Assembly"),
            ("3/1/f", "imposing functions on public bodies"), ("3/2", "period from the date on which the regulations are made"),
            ("3/2", "without prejudice to the operation of section 28"),
            ("3/2", "outstanding at the time the scheme ceases to have effect"),
            ("4/5", "even though other powers to provide financial assistance exist"),
            ("5", "wholly or mainly of a public nature and is prescribed by regulations"),
            ("5", "Office of the First Minister and deputy First Minister"),
            ("6/2", "the day after that on which it receives Royal Assent")]:
        require(phrase in w["section/" + address], f"Review section {address}")
    return result


def interpretation(doc):
    readings = {
        "1-a": "or an Act of the Assembly", "1-b": "or any provision of an Act or statutory instrument",
        "2-1": "unless a contrary intention appears", "14-2": "immediately on the expiration of the day before",
        "28-2-c": "acquired, accrued or incurred", "28-2-e": "investigation, legal proceeding or remedy",
        "28-3": "continuance in force", "28-4": "expires, lapses or otherwise ceases to have effect",
        "39-2": "that day shall not be included", "39-4": "first following day that is not a Sunday or a public holiday",
        "39-6-c": "a reference to a calendar month", "39-8": "Good Friday",
        "41-2-a": "ten days on which the Assembly has sat", "41-2-c": "thirty days",
        "41-2": "whichever period is the longest", "41-6": "void as from the date of the resolution",
    }
    return {key: sha256(passage(doc, "section-" + key, phrase).encode()).hexdigest()
            for key, phrase in readings.items()}


def later_law(docs):
    plan, deps = docs[PLAN, "enacted"], docs[DEPS, "enacted"]
    first, second, rename = [docs[k, "made"] for k in (FIRST, SECOND, RENAME)]
    passage(plan, "section-254-1", "as the Department may by order appoint")
    passage(plan, "section-254-2", "in respect of Part 3")
    passage(plan, "schedule-6-paragraph-103", "In section 5", "public body", OLD, NEW)
    passage(first, "article-1-2", "transfer date", "1st April 2015")
    passage(first, "article-2", "13th February 2015", "enabling orders, rules and regulations to be made")
    passage(first, "article-3", "for all other purposes on the transfer date")
    passage(first, "schedule-1", "Schedule 6 (minor and consequential amendments)")
    passage(second, "article-2", "In Schedule 2", "for paragraphs 10 and 11 substitute")
    passage(deps, "section-1-1", "Office of the First Minister and deputy First Minister is renamed the Executive Office")
    passage(deps, "section-1-11", "departments set out in Schedule 1")
    passage(deps, "schedule-1", "The Executive Office", "The Department for Communities")
    passage(deps, "section-3-2", "First Minister and deputy First Minister, acting jointly")
    passage(rename, "article-2", "sections 1 and 2", "8th May 2016")
    for doc, parent, power in [(first, PLAN, "254(1)"), (second, PLAN, "254(1)"), (rename, DEPS, "3(2)")]:
        preamble, parents = enabling_sources(doc)
        require(parents == [parent] and power in preamble, "Check enabling recital")
    return {"limited": LIMITED, "general": GENERAL, "renamed": CHANGED}


def controls(sources):
    feeds, records = {}, {}
    for item, (count, pin) in FEEDS.items():
        feed = feed_for(sources, item)
        rows = changes(sources, feed, item)
        require(len(rows) == count and sha256(json.dumps(feed, sort_keys=True).encode()).hexdigest() == pin,
                f"Check later changes to {item}")
        feeds[item], records[item] = feed, rows

    def select(owner, target, instrument, clause, kind, expected):
        item, = (r for r in records[owner] if r["affected_label"] == target and r["affecting_label"] == clause)
        require(item["affecting_act"] == instrument and item["type"] == kind and
                [(s["day"], s["qualification"]) for s in item["stages"] if s["day"]] == expected,
                f"Check effect {item['id']}")
        return item["id"]

    ids = [select(ACT, "s. 5", PLAN, "Sch. 6 para. 103", "words substituted",
                  [(LIMITED, "qualified"), (GENERAL, "remainder")]),
           select(ACT, "specified amended provision(s)", FIRST, "art. 2 3 Sch. 1", "Commencement Order", []),
           select(PLAN, "Sch. 6 para. 103", FIRST, "art. 2 Sch. 1", "coming into force", [(LIMITED, "qualified")]),
           select(PLAN, "Sch. 6 para. 103", FIRST, "art. 3 Sch. 1", "coming into force", [(GENERAL, "remainder")]),
           select(FIRST, "Sch. 2 para. 10 11", SECOND, "art. 2", "substituted", [("2016-03-16", "whole")]),
           select(DEPS, "s. 1", RENAME, "art. 2", "coming into force", [(CHANGED, "whole")])]
    starts = {}
    for owner, day, total in [(EXAMPLE, "2025-03-03", 12), (UPDATE, CHANGE, 2)]:
        starts[owner] = [select(owner, r["affected_label"], owner, "reg. 1", "coming into force", [(day, "whole")])
                         for r in records[owner] if r["type"] == "coming into force"]
        require(len(set(starts[owner])) == total, "Review payment dates")
    effects = {}
    for i, (part, kind) in enumerate([("2(2)(b)", "words added"), ("2(3)(b)(iv)", "word omitted"),
                                       ("2(3)(c)", "words substituted"), ("2(3)(d)", "added")], 2):
        effects[part] = select(EXAMPLE, "Sch. 1 para. " + part, UPDATE, f"reg. 2({i})", kind, [(CHANGE, "whole")])
    require(len(records[EXAMPLE]) == len(starts[EXAMPLE]) + len(effects)
            and not records[SECOND] and not records[RENAME], "Review remaining changes")
    return {"feeds": feeds, "selected_controls": ids, "regulation_starts": starts, "payment_changes": effects}


def print_check(sources, docs, owner):
    is_base = owner == EXAMPLE
    name = f"nisr_202500{owner.split('/')[-1]}_en.pdf"
    url = f"{TNA}/{owner}/pdfs/{name}"
    path = CACHE / "ni-financial-assistance-2009" / name
    pin = ("93a67d431d649fe33cbf2644be836c3f20149a19fcd0b966e01b963939f70de2" if is_base else
           "491f30fb3d34a432dacaaa7c5b6756aa7c6ed6efa26078b5a0168a15ff5c4671")
    for v in ("made", DAY):
        alts = list(docs[owner, v].root.iter(META + "Alternative"))
        links = [q.get("URI").replace("http:", "https:") for q in alts if q.get("Print") == "true"]
        require(links == [url] and not any("correction" in q.get("Title", "").lower() for q in alts),
                "Check print locator or correction slip")
    if not sources.offline and not path.exists():
        download_pdf(url, path, sources)
    require(digest(path) == pin, "Changed print")
    raw = subprocess.check_output(["pdftotext", "-layout", "-enc", "UTF-8", str(path), "-"], text=True)
    pages = [" ".join(x.split()) for x in raw.split("\f") if x.strip()]
    if is_base:
        require(len(pages) == 7 and "a genuine and sufficient link to the United Kingdom." in pages[3]
                and "on or before 11th April following the qualifying week" in pages[3]
                and "has not received it by 11th April 2025, may apply" in pages[3]
                and "be received by the Department by 30th June 2025" in pages[4]
                and "receive it by 11th April 2025 may apply" in pages[5] and "30th June 2025" in pages[5],
                "Check printed scheme and explanatory note")
    else:
        require(len(pages) == 4 and "for “United Kingdom” substitute “Northern Ireland, with" in pages[0]
                and "postal address as determined by official government pension records; and”" in pages[0],
                "Check printed amendment")
    return {"url": url, "sha256": pin, "pdf_page": 4 if is_base else 1, "printed_page": 4 if is_base else 1}


def reconstruct(before, direction):
    match = re.fullmatch(r'4 In paragraph 2\(3\)\(c\) of Schedule 1, for “([^”]+)” substitute “([^”]+)” ?\.', direction)
    require(match and before.count(match[1]) == 1 and match[1] == "United Kingdom", "Unclear replacement")
    return match[1], match[2], before.replace(match[1], match[2])


def wording(sources, docs):
    key = "schedule-1-paragraph-2-3-c"
    base = docs[EXAMPLE, "made"]
    before = passage(base, key, "a genuine and sufficient link to the United Kingdom.")
    amendment = passage(docs[UPDATE, "made"], "regulation-2-4")
    replaced, replacement, expected = reconstruct(before, amendment)
    require(passage(docs[EXAMPLE, EVE], key) == before and
            passage(docs[UPDATE, DAY], "regulation-2-4") == amendment, "Check amendment boundary")
    for version in (CHANGE, DAY):
        doc = docs[EXAMPLE, version]
        actual = passage(doc, key, "a genuine and sufficient link to the Northern Ireland,")
        require(actual.replace("and .", "and.") == expected, "Revision differs from literal substitution")
        require(any("Sch. 1 para. 2(3)(c) substituted (18.3.2025)" in text(q) for q in doc.root.iter(LEG + "Commentary")),
                "Missing target annotation")
    timing = {}
    for version in ("made", DAY):
        doc = docs[EXAMPLE, version]
        timing[version] = [
            passage(doc, "schedule-1-paragraph-1", "16th to 22nd September 2024"),
            passage(doc, "schedule-1-paragraph-2-1", "Subject to paragraph 4"),
            passage(doc, "schedule-1-paragraph-4-1-c", "on or before 11th April following the qualifying week"),
            passage(doc, "schedule-1-paragraph-6-1", "has not received it by 11th April 2025"),
            passage(doc, "schedule-1-paragraph-6-2-b", "be received by the Department by 30th June 2025"),
            passage(doc, "schedule-1-paragraph-6-3", "the Department shall make that payment"),
        ]
        require(not any(re.search(r"cease to have effect|expir|sunset|revok|repeal", " ".join(v), re.IGNORECASE)
                        for v in source_words(doc, EXAMPLE).values()), "Check any explicit sunset")
    require(timing["made"][2:] == timing[DAY][2:], "Check payment deadlines")
    for owner in [EXAMPLE, UPDATE]:
        doc = docs[owner, DAY]
        require(doc.root.get("RestrictExtent") == "N.I." and not doc.root.get("RestrictEndDate")
                and not list(doc.root.iter(META + "UnappliedEffect")), "Check extent or end markers")
    return {"address": EXAMPLE + "/schedule/1/paragraph/2/3/c", "before": before, "after": actual,
            "replaced": replaced, "replacement": replacement, "literal": expected, "direction": amendment,
            "print": print_check(sources, docs, EXAMPLE), "amending_print": print_check(sources, docs, UPDATE),
            "day": CHANGE, "dated_day": DAY, "revocations": [], "explicit_sunset": False,
            "qualification": "historicalPaymentWindow", "application_cutoff": "2025-04-11",
            "last_receipt": "2025-06-30", "timing_passages": timing[DAY][2:],
            "timing_status": "reservedInterpretation"}


def instruments(docs):
    data = {}
    for owner, made, operation, phrase in [
            (EXAMPLE, "2025-02-10", "2025-03-03", "3rd March 2025"), (UPDATE, "2025-03-07", CHANGE, "18th March 2025")]:
        d = docs[owner, "made"]
        preamble, parents = enabling_sources(d)
        require(parents == [ACT, DEPS] and "acting jointly, made on 17th December 2024 a determination" in preamble
                and "designated the Department for Communities" in preamble and "section 1(3)(a)" in preamble
                and "sections 1(2), 3 and 4" in preamble and "the Executive Office approves" in preamble,
                "Review scheme preamble")
        require([q.get("Date") for q in d.root.iter(META + "Made")] == [made] and
                [q.get("Date") for q in d.root.iter(META + "DateTime")] == [operation], "Check scheme dates")
        passage(d, "regulation-1", "come into operation on " + phrase)
        signed, = d.root.iter(LEG + "SignedSection")
        require("The Executive Office approves these Regulations" in text(signed), "Verify office approval")
        data[owner] = {"made": made, "operation": operation, "determination": "2024-12-17", "preamble": preamble}
    return data


def verify(sources):
    docs = {key: sources.document(*key) for key in DOCS}
    require({k: d.digest for k, d in docs.items()} == DOCS, "Review changed legislation")
    original, current = words(docs[ACT, "enacted"]), words(docs[ACT, DAY])
    require(len(original) == 48 and revised(original) == current, "Unexplained change in financial assistance text")
    require(docs[ACT, DAY].root.get("RestrictExtent") == "N.I.", "Review extent")
    assent = date.fromisoformat(read_assent(docs[ACT, "enacted"])["day"])
    require(assent.isoformat() == "2009-02-04", "Check Royal Assent")
    return {"as_of": DAY, "assent": str(assent), "operation": str(assent + timedelta(days=1)),
            "xml": {d.url: d.digest for d in docs.values()}, "routes": routes(original),
            "changed_addresses": [k for k in original if original[k] != current[k]],
            "clause_hashes": {k: sha256(v.encode()).hexdigest() for k, v in current.items()},
            "later": later_law(docs), "interpretation": interpretation(docs[INTERP, DAY]),
            "controls": controls(sources), "instruments": instruments(docs), "wording": wording(sources, docs)}


def proof(data):
    lines = [f"import {MODULE}", "", f"open {MODULE}", "open UKLaw", "open Std.Time", "",
             "private def yes := Finding.established", "private def no := Finding.ruledOut",
             "private def unknown := Finding.unverified",
             "private def ordinary (_ : PlainDate) := no",
             "private def office : Authority := ⟨.absent, yes, unknown⟩",
             "private def named : Authority := ⟨.designated yes yes yes, no, yes⟩",
             "private def factual : Determination := ⟨yes, yes, yes, yes, yes, yes, no, no, yes⟩",
             "private def tests : Proposal := ⟨.exceptional, factual, named, yes, yes, no, no, yes, [], unknown⟩",
             "private def needs : Proposal := { tests with route := .objectiveNeed }",
             "private def publicDept : Body := ⟨yes, no, ⟨no, no, unknown⟩, no, no⟩",
             "private def skipped : FunctionAssignment := ⟨publicDept, yes, no⟩",
             "private def turnover : Undertaker := ⟨no, yes, unknown⟩",
             ("private def proposal (p : Proposal) := mayMake p ⟨2024, 12, 17, by decide⟩ "
             "⟨2025, 2, 10, by decide⟩ yes ordinary 5"), ""]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    for key in ["assent", "operation"]:
        check(f"{key} = " + day_term(data[key]))
    for key, name in [("limited", "limitedPlanning"), ("general", "generalPlanning"), ("renamed", "renamed")]:
        check(name + " = " + day_term(data["later"][key]))
    check("inScope assent = false ∧ inScope operation = true")
    check("nameOn operation = some .firstAndDeputy ∧ nameOn renamed = some .executiveOffice")
    check("undertaker operation turnover = no ∧ undertaker limitedPlanning turnover = unknown")
    check("undertaker limitedPlanning { turnover with limitedPurposeApplies := yes } = yes")
    check("undertaker generalPlanning turnover = yes")
    check("publicBody reviewed { publicDept with niDepartment := no, whollyOrMainlyPublic := yes } = no")
    check("publicBody reviewed { publicDept with niDepartment := no, whollyOrMainlyPublic := yes, "
          "prescribedByOffice := yes } = yes")
    for route, rule in sorted(data["routes"].items()):
        check(f"months .{route} = {rule['months']}")
    check("proposal tests = yes ∧ proposal needs = no")
    check("proposal { needs with draftLaid := yes, draftApproved := yes } = yes")
    check("proposal { needs with draftApproved := yes } = no")
    check("proposal { needs with draftLaid := yes, draftApproved := unknown } = unknown")
    for field in ("joint", "written", "schemeAppropriate", "exceptionalCircumstances",
                  "desirableToPreventControlOrMitigate"):
        check(f"proposal {{ tests with findings := {{ factual with {field} := no }} }} = no")
    check("determined .objectiveNeed { factual with likelyToBeUnsatisfactory := no } = no")
    check("determined .objectiveNeed { factual with likelyToBeUnsatisfactory := no, noArrangements := yes } = yes")
    check("proposal { tests with authority := office } = yes")
    check("proposal { tests with authority := { office with makerIsOffice := no } } = no")
    check("proposal { tests with authority := { named with approvalByOffice := no } } = no")
    check("proposal { tests with authority := ⟨.unresolved, yes, yes⟩ } = unknown")
    check("proposal { tests with authority := ⟨.designated yes unknown yes, no, yes⟩ } = unknown")
    check("proposal { tests with assignments := [skipped] } = no")
    check("proposal { tests with assignments := [{ skipped with differentFromMaker := no }] } = yes")
    check("proposal { tests with assignmentsComplete := no } = unknown")
    check("proposal { tests with forStatutoryPurpose := no } = no")
    check("proposal { tests with byRegulations := no } = no")
    check("proposal { tests with anotherPowerExists := yes } = yes")
    check("annulment .exceptional yes reviewed operation = .priorActsProtected")
    check("annulment .exceptional yes operation reviewed = .voidFromResolution")
    check("annulment .objectiveNeed yes operation reviewed = .otherRoute")
    check("annulment .exceptional yes reviewed reviewed = .unverified")
    check("savedBasis ⟨yes, yes, no, yes⟩ = yes ∧ savedBasis ⟨yes, no, no, yes⟩ = no")
    check("savedBasis ⟨no, no, yes, yes⟩ = yes ∧ savedBasis ⟨no, no, yes, unknown⟩ = unknown")
    check("expiry operation none yes = none")
    check("expiry ⟨2023, 11, 30, by decide⟩ (some 3) yes = some ⟨2024, 3, 1, by decide⟩")
    for owner, inst in sorted(data["instruments"].items()):
        lines.append(f"-- {owner} tests the date of making, independently of commencement.")
        check(f"inTime {day_term(inst['determination'])} {day_term(inst['made'])} .exceptional "
              "yes (fun _ => unknown) 0 = yes")
        check(f"nameOn {day_term(inst['made'])} = some .executiveOffice")
    for trigger, date_, route, calendar, bound, result in [
            ("2024-12-17", "2024-12-17", "exceptional", "ordinary", 4, "no"),
            ("2024-12-17", "2024-12-18", "exceptional", "ordinary", 4, "yes"),
            ("2024-12-17", "2025-03-17", "exceptional", "ordinary", 4, "yes"),
            ("2024-12-19", "2025-03-20", "exceptional", "ordinary", 4, "no"),
            ("2024-12-17", "2025-03-18", "exceptional", "(fun _ => unknown)", 4, "unknown"),
            ("2024-12-17", "2025-03-18", "exceptional", "(fun d => if d.day.val = 17 then yes else no)", 4, "yes"),
            ("2024-12-17", "2025-06-17", "objectiveNeed", "ordinary", 4, "yes"),
            ("2024-12-17", "2025-06-18", "objectiveNeed", "ordinary", 4, "no"),
            ("2023-11-30", "2024-02-29", "exceptional", "ordinary", 4, "yes"),
            ("2023-11-30", "2024-03-01", "exceptional", "ordinary", 4, "no"),
            ("2024-12-16", "2025-03-17", "exceptional", "ordinary", 4, "yes"),
            ("2024-12-16", "2025-03-17", "exceptional", "ordinary", 1, "unknown"),
            ("2009-02-04", "2009-02-06", "exceptional", "ordinary", 4, "unknown")]:
        check(f"inTime {day_term(trigger)} {day_term(date_)} .{route} yes {calendar} {bound} = {result}")
    w = data["wording"]
    check("april = " + day_term(w["application_cutoff"]))
    check("june = " + day_term(w["last_receipt"]))
    check("delayed juneClaim .enforceAprilApplication = no ∧ delayed juneClaim .paragraphSixAlone = yes")
    check("delayed { juneClaim with received := june.addDays 1 } .paragraphSixAlone = no")
    check("delayed { juneClaim with firstApplication := april } .paragraphSixAlone = unknown")
    check("delayed { juneClaim with otherwiseEligible := unknown } .paragraphSixAlone = unknown")
    parts = [re.findall(r"\w+|[^\w\s]", w[k]) for k in ("before", "replaced", "replacement", "literal")]
    offset = parts[0].index(parts[1][0])
    strings = [json.dumps(part, ensure_ascii=False) for part in parts]
    check(f"replacePlace {strings[0]} {strings[1]} {strings[2]} {offset} = some {strings[3]}")
    return "\n".join(lines) + "\n"


def report(data):
    w = data["wording"]
    return f"""# Northern Ireland's financial assistance powers and the 2025 emergency fuel scheme

**Both 2025 instruments were made within the three-month period following the recorded joint determination.** The instruments recite a designation and Executive Office approval. They do not independently establish every statutory prerequisite. This review also confirms one stray word in the amended payment scheme and reserves a separate timing question.

## Two routes for making regulations

The [Financial Assistance Act (Northern Ireland) 2009]({TNA}/{ACT}/enacted) received Royal Assent on 4 February 2009. Section 6(2) brought the Act into operation the next day. Of 48 source addresses compared with the [11 December 2026 text]({TNA}/{ACT}/{DAY}), only the public-body definition in section 5 changed.

| Question | Section 1 | Section 2 |
| --- | --- | --- |
| What must the First Minister and deputy First Minister jointly determine? | Exceptional circumstances exist. Assistance to prevent, control or mitigate an aspect or effect is desirable. A scheme is appropriate. | Objective need requires assistance to tackle poverty, social exclusion or patterns of deprivation. Existing arrangements are absent, unsatisfactory or likely to be so. A scheme is appropriate. |
| When can the relevant department make regulations? | Within three months from the determination date | Within six months from the determination date |
| What Assembly procedure applies? | Negative resolution after making | Draft laid before and approved by Assembly resolution before making |

Both determinations and designations must be written. A designation for that kind of assistance requires the designated department to obtain the Office's approval. Where no designation is made, the Office itself is the relevant department. A doubtful designation leaves that question unresolved. The maker must first consult each other public body on which the scheme imposes functions. Section 4(5) allows assistance even where another power exists.

* The [Planning Act 2011, Schedule 6 paragraph 103]({TNA}/{PLAN}/schedule/6/paragraph/103/enacted) replaced the reference to the 1991 Order. [S.R. 2015 No. 49, articles 2–3]({TNA}/{FIRST}/made) commenced a limited making-power stage on 13 February 2015 and the remainder on 1 April. [S.R. 2016 No. 159]({TNA}/{SECOND}/made) changed separate transitional provisions. The model requires a finding on the special purpose if the interim distinction matters.
* The statutory abbreviation OFMDFM remains in the Act. [Departments Act 2016, section 1]({TNA}/{DEPS}/section/1/enacted) renamed the Office, effective [8 May 2016]({TNA}/{RENAME}/article/2/made).
* The model uses [Interpretation Act (Northern Ireland) 1954]({TNA}/{INTERP}/{DAY}) sections 1, 2, 14 and 39. It excludes the trigger day, counts calendar months and models the extension for a Sunday or public holiday. Test calendars are hypothetical. Neither instrument needs an extension. Section 41(6) distinguishes possible annulment after making from a prior veto. Timeliness of a resolution is supplied, including the longer of 30 days and ten sitting days. Same-day priority is reserved.
* Section 3(2) permits a specified expiry and express savings for outstanding matters. The example of calendar-month expiry uses the making date. It does not postpone an automatic expiry for holidays. Section 28(2)–(4) independently protects accrued rights on expiry, subject to contrary intention. Neither route proves a particular person's right to payment.

## Applied example and wording review

Both [S.R. 2025 No. 23]({TNA}/{EXAMPLE}/made) and [No. 45]({TNA}/{UPDATE}/made) recite the same determination on 17 December 2024, joint designation of the Department for Communities and approval by the Executive Office. They were **made** on 10 February and 7 March 2025 respectively. They **commenced** on 3 and 18 March. The second commencement falls after the ordinary corresponding date of 17 March, which does not change the making-date test. This review does not certify the underlying instruments in writing, consultation, factual merits, laying or absence of annulment from recitals.

**One confirmed wording issue.** The [base print, page 4]({w['print']['url']}#page=4) places the definite article before United Kingdom in Schedule 1 paragraph 2(3)(c). [Regulation 2(4) of the amending print, page 1]({w['amending_print']['url']}#page=1) replaces only the two place-name words. The resulting phrase is “link to the Northern Ireland,”. Literal substitution agrees with the change between [17 March]({TNA}/{EXAMPLE}/schedule/1/paragraph/2/{EVE}) and [18 March]({TNA}/{EXAMPLE}/schedule/1/paragraph/2/{CHANGE}). The phrase remains in the [11 December 2026 edition]({TNA}/{EXAMPLE}/schedule/1/paragraph/2/{DAY}). The reader normalises space before the final stop and makes no separate punctuation finding.

The two complete instrument feeds contain 14 self-commencements and four changes to paragraph 2. Neither feed records revocation. No express sunset was identified in the payment scheme. The application window concerned the week of 16–22 September 2024 and the following winter. It had passed by the review date. The wording observation implies no current entitlement and no finding on outstanding liabilities.

**Separate question reserved.** [Schedule 1 paragraph 4(1)(c)]({TNA}/{EXAMPLE}/schedule/1/paragraph/4/{DAY}) refers to making a delayed application by 11 April. [Paragraph 6]({TNA}/{EXAMPLE}/schedule/1/paragraph/6/{DAY}) refers to non-receipt by 11 April 2025 and requires receipt of an application by 30 June. The [explanatory note, page 6]({w['print']['url']}#page=6) describes the latter process. Making an application and the Department receiving it are distinct events. Lean checks a hypothetical first application made and received on 30 June, with the other facts satisfied. Enforcing the April condition excludes it. Applying paragraph 6 in isolation would admit it. That diagnostic comparison settles neither the proper construction nor how claims were handled.

## Verification

The [Lean model](../../../../UKLaw/Legislation/NorthernIrelandFinancialAssistance2009.lean) proves conditional results for designation, consultation, prior approval and savings. [Generated checks](Checked.lean) test {proof(data).count('example :')} examples, including date boundaries, alternative factual findings and the textual substitution. The [receipt](sources.json) records official XML and print hashes and eight change feeds. English interpretation, choice of assumptions and extraction are outside Lean. Replay from the repository root with the archived sources, Poppler and Lean available.

~~~sh
python -m audit.ni_financial_assistance_2009 --output .audit-cache/ni-financial-assistance-2009/replay --expect {REVIEW}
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
        dependencies = [MODEL, Path("audit/ni_financial_assistance_2009.py"), Path("UKLaw/Core.lean"),
                        Path("UKLaw/Interpretation/NorthernIrelandPeriods.lean"), Path("UKLaw/Interpretation/Periods.lean")]
        journal = {"as_of": DAY, "kernel_examples": proof(data).count("example :"),
                   "inputs": {str(p): digest(p) for p in dependencies},
                   "outputs": {name: digest(work / name) for name in ("sources.json", "REPORT.md", "Checked.lean")}}
        (work / "journal.json").write_text(json.dumps(journal, sort_keys=True, indent=2) + "\n")
        names = ("sources.json", "Checked.lean", "REPORT.md", "journal.json")
        if expect:
            for name in names:
                ref = expect if name == "sources.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different scheme review in {name}")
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
