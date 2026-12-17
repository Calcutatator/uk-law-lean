"""Verify the Scottish minimum price formula, operative dates and scope of [2017] UKSC 76."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from fractions import Fraction
from hashlib import sha256
from math import ceil
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .collect_effects import collect_feed
from .commencement_catalogue import source_words
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources
from .uksc_catalogue import RESULT as CATALOGUE
from .uksc_catalogue import SOURCE as DOCKETS
from .uksc_catalogue import read_docket
from .uksc_judgments import RESULT as COURT
from .uksc_judgments import SOURCE as JUDGMENTS
from .uksc_judgments import Publication

ACT, LICENSING, INTERPRETATION = "asp/2012/4", "asp/2005/16", "asp/2010/10"
POWER, FULL, PRICE, TRADE, CONTINUE, RAISE = ORDERS = (
    "ssi/2017/402", "ssi/2018/88", "ssi/2018/135", "ssi/2020/81", "ssi/2024/127", "ssi/2024/128")
SNAPSHOT = str(AS_OF)
OUTPUT = Path("results/2026-12-11/primary-2012/minimum-price")
MODULE = "UKLaw.Legislation.ScottishMinimumPrice2012"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
KEY, NEUTRAL = "uksc-2017-0025", "[2017] UKSC 76"


def words(node):
    return " ".join("".join(node.itertext()).split())


def compact(text):
    return "".join(text.split())


def statute(sources):
    original, dated = (sources.document(ACT, version) for version in ("enacted", SNAPSHOT))
    assent, = [e.get("Date") for e in original.root.iter(META + "EnactmentDate")]
    preliminary, = [words(e) for e in original.root.iter(LEG + "DateOfEnactment")]
    require(printed_date(preliminary.split("received Royal Assent on ")[1]) == (assent,), "Assent mismatch")
    original_words, dated_words = (source_words(doc, ACT) for doc in (original, dated))
    require({k: compact(" ".join(v)) for k, v in original_words.items()} ==
            {k: compact(" ".join(v)) for k, v in dated_words.items()}, "Act text changed")
    for clause, fragment in [
            ("1/2", "schedule 3"), ("1/3", "schedule 4"), ("2/1", "unless an order is made"),
            ("2/2", "after the end of the 5 year period but before the end of the 6 year period"),
            ("2/4", "affirmative procedure"), ("2/5", "section 1 comes fully into force"),
            ("2/5", "paragraph 6A of schedule 3"), ("2/5", "paragraph 5A of schedule 4"),
            ("5/1", "This section and section 6 come into force on the day of Royal Assent"),
            ("5/2", "Scottish Ministers may by order appoint")]:
        require(fragment in " ".join(original_words["section/" + clause]), "Review section " + clause)
    first, second = [compact(words(e)) for e in original.root.iter(LEG + "BlockAmendment")]
    require(first.startswith("6A") and second.startswith("5A") and first[2:] == second[2:]
            and "MPU×S×V×100" in first, "Check both formula insertions")
    require([first, second] == [compact(words(e)) for e in dated.root.iter(LEG + "BlockAmendment")],
            "A dated insertion changed")
    interpretation = source_words(sources.document(INTERPRETATION, SNAPSHOT), INTERPRETATION)
    require("on a particular day" in interpretation["section/3/1"][0]
            and "beginning of the day" in interpretation["section/3/2"][0], "Scottish day rule changed")
    return assent, (first, second)


def instrument(sources, item):
    doc = sources.document(item, "made")
    made, = [e.get("Date") for e in doc.root.iter(META + "Made")]
    stamp, = [e.get("Date") for e in next(doc.root.iter(META + "ComingIntoForce")).iter() if e.get("Date")]
    clauses = {k: " ".join(v) for k, v in source_words(doc, item).items()}
    effective, = printed_date(clauses["article/1/1" if item == PRICE else "article/1"])
    require(stamp == effective and made <= effective, f"Order dates changed for {item}")
    preamble, = [words(e) for e in doc.root.iter(LEG + "SecondaryPreamble")]
    if item in (POWER, FULL):
        require("section 5 of the Alcohol (Minimum Pricing) (Scotland) Act 2012" in preamble
                and printed_date(clauses["article/2"]) == (effective,), "Wrong appointment")
    else:
        require("approved by resolution of the Scottish Parliament" in preamble, "Check approval recital")
        if item == CONTINUE:
            require("section 2(2)" in preamble and "section 2(4)" in preamble, "Check continuation power")
        else:
            require(all(part in preamble for part in ("6A(4)", "5A(4)", "section 146(5)")), "Check licensing powers")
    return {"made": made, "effective": effective, "articles": clauses,
            "insertions": [words(e) for e in doc.root.iter(LEG + "BlockAmendment")]}


def amount(clause):
    price, = re.findall(r"minimum price per unit is (\d+) pence", clause)
    return int(price)


def order_chain(sources, orders):
    def article(key, number="2"):
        return orders[key]["articles"]["article/" + number]

    require("section 1" in article(POWER) and "enabling the Scottish Ministers to make orders" in article(POWER)
            and "so far as not already in force" in article(FULL), "Commencement scope changed")
    require("continue in effect after the end of the 6 year period" in article(CONTINUE), "Check continuation")
    require(all("Order 2018 is amended" in article(k, "2/1") for k in (TRADE, RAISE)), "Amending target changed")
    old, new = map(int, re.fullmatch(r"In article 2, for “(\d+) pence” substitute “(\d+) pence”\.",
                                    article(RAISE, "2/2")).groups())
    require(old == amount(article(PRICE)) and "Food Information (Scotland) Regulations 2014" in article(PRICE, "3"),
            "Original rate or labelling changed")
    definition, exception = orders[TRADE]["insertions"]
    require("for the purposes of the person’s trade" in definition and "does not apply" in exception,
            "Recheck the buyer's trade purpose")
    for boundary, rate, excluded in [(PRICE, old, False), (TRADE, old, True), (RAISE, new, True), (None, new, True)]:
        day = orders[boundary]["effective"] if boundary else SNAPSHOT
        revised = source_words(sources.document(PRICE, day), PRICE)
        require(amount(revised["article/2"][0]) == rate and compact(revised["article/3"][0]) ==
                compact(article(PRICE, "3")), "Check dated rate and label provision")
        require(("article/2A" in revised) == excluded and
                (definition in revised["article/1/2"]) == excluded, "Recheck trade date")
        if excluded:
            require(exception.endswith(revised["article/2A"][0]), "Recheck operative trade wording")
    return old, new


def licensing(sources, insertions, days):
    receipts = {}
    for version in (days["full"], days["increased"], SNAPSHOT):
        doc = sources.document(LICENSING, version)
        rows = source_words(doc, LICENSING)
        notes = [words(n) for n in doc.root.iter(LEG + "Commentary")]
        require("approved by resolution" in " ".join(rows["section/146/5"])
                and all(part in rows["section/146/5/a"][0] for part in ("6A(4)", "5A(4)")), "Check approval rule")
        receipts[version] = {}
        for (schedule, para, section, kind), text in zip(
                [(3, "6A", 27, "premises"), (4, "5A", 60, "occasional")], insertions, strict=True):
            require(f"every {kind} licence is subject" in rows[f"section/{section}/1"][0], "Check condition scope")
            key = f"schedule-{schedule}-paragraph-{para}"
            actual, = [n for n in doc.root.iter(LEG + "P1") if n.get("id") == key]
            require(compact(words(actual)) == text, f"Insertion mismatch at {key}")
            prefix = key.replace("-", "/") + "/"
            for part, fragment in [("1", "below its minimum price"), ("2", "on its own for that price"),
                                   ("3", "in litres"), ("5", "as indicated by the mark or label"),
                                   ("5/a", "other container"), ("5/b", "relevant labelling provisions")]:
                require(fragment in " ".join(rows[prefix + part]), "Check price or label condition")
            adjacent = prefix[:-2] + "B/"
            require("sum of the prices" in rows[adjacent + "1"][0]
                    and "separately" in rows[adjacent + "2/a"][0]
                    and "regardless" in rows[adjacent + "2/b"][0], "Recheck package test")
            note, = [n for n in notes if n.startswith(f"Sch. {schedule} para. {para} inserted")]
            require("2017/402" in note and "2018/88" in note and
                    (version != SNAPSHOT or "2024/127" in note), "Check the publisher's amendment note")
            receipts[version][key] = {"compact_text_sha256": sha256(text.encode()).hexdigest(),
                                      "edition_start": actual.get("RestrictStartDate"), "note": note}
    return receipts


def review_feeds(sources, days):
    receipts = {}
    for item in (ACT, *ORDERS):
        feed = collect_feed(sources, f"/changes/affected/{item}/data.feed", 100, atom_and_effect_identity=True)
        require(feed["complete"], f"Incomplete feed for {item}")
        rows = [effect_record(x, AS_OF) for *_, x in raw_effects(sources, feed)]
        require(all(e["affected_act"] == item and len(e["stages"]) == 1 for e in rows), "Effect identity changed")
        actual = sorted([e["affected_label"], e["affecting_act"], e["affecting_label"],
                         e["stages"][0]["day"], e["stages"][0]["qualification"]] for e in rows)
        expected = []
        if item == ACT:
            expected = [["s. 1", POWER, "art. 2", days["orderPowers"], "qualified"],
                        ["s. 1", FULL, "art. 2", days["full"], "remainder"]]
            expected.extend([f"s. {n}", FULL, "art. 2", days["full"], "whole"] for n in (2, 3, 4))
        elif item == PRICE:
            expected = [["art. 1(2)", TRADE, "art. 2(2)", days["tradeChange"], "whole"],
                        ["art. 2A", TRADE, "art. 2(3)", days["tradeChange"], "whole"],
                        ["art. 2", RAISE, "art. 2(2)", days["increased"], "whole"]]
        require(actual == sorted(expected), f"Review later changes for {item}")
        receipts[item] = actual
    return receipts


def judgment():
    catalogue = json.loads((CATALOGUE / "catalogue.json").read_bytes())
    indexed, = (r for r in catalogue["dockets"] if r["key"] == KEY)
    docket = read_docket(DOCKETS, "/cases/" + KEY, set(catalogue["sitemap"]["judgment_paths"]))
    require(indexed == docket and docket["neutral_citations"] == [NEUTRAL], "Court index changed")
    url, = [r["url"] for r in docket["judgment_links"] if r["label"] == "judgment-pdf"]
    row, = (r for r in map(json.loads, (COURT / "publications.jsonl").read_text().splitlines()) if r["url"] == url)
    path = Publication(url, "pdf", (KEY,)).path(JUDGMENTS)
    require(row["dockets"] == [KEY] and row["matching_uksc"] == [NEUTRAL] and
            row["sha256"] == digest(path), "Court publication differs")
    text = subprocess.check_output(["pdftotext", "-layout", "-enc", "UTF-8", str(path), "-"], text=True)
    pages = [" ".join(p.split()) for p in text.split("\f")]
    require(docket["title"] in pages[0] and NEUTRAL in pages[0] and "[2016] CSIH 77" in pages[0]
            and "JUDGMENT GIVEN ON 15 November 2017" in pages[0] and pages[2].startswith(
                "LORD MANCE: (with whom Lord Neuberger, Lady Hale, Lord Kerr, Lord Sumption, "
                "Lord Reed and Lord Hodge agree)"), "Check cover and panel")
    before, last = (pages[33].split("Conclusion 63. ")[1].removesuffix("Page 33").strip() + " " +
                    pages[34].removesuffix(" Page 34")).split(" 64. ")
    first = pages[2].split("Introduction 1. ")[1].split(" 2. ")[0]
    require("proposal is that it should be 50 pence" in first
            and "whether taxation would achieve the same objectives" in before
            and "entitled to reach" in before and "proportionate" in before
            and "review and “sunset” clause" in before and "appeal should be dismissed" in last,
            "Review the reasons or disposition")
    return {"docket": docket["url"], "docket_sha256": docket["sha256"], "citation": NEUTRAL,
            "url": url, "sha256": row["sha256"], "day": "2017-11-15", "opinion": "Lord Mance, unanimous",
            "scope": "2017 proposal", "disposition": "appeal dismissed",
            "paragraphs": {str(n): {"pdf_pages": nums, "text_sha256": sha256(p.encode()).hexdigest()}
                           for n, p, nums in [(1, first, [3]), (63, before, [34, 35]), (64, last, [35])]}}


def sunset(full):
    start = date.fromisoformat(full)
    return [str(start.replace(year=start.year + n) - timedelta(days=1)) for n in (5, 6)]


def price_test(rate, basis_points, ml):
    exact = rate * Fraction(basis_points, 10000) * Fraction(ml, 1000) * 100
    return {"rate": rate, "basis_points": basis_points, "ml": ml, "pence": str(exact), "least_pence": ceil(exact)}


def evidence(sources):
    assent, insertions = statute(sources)
    orders = {item: instrument(sources, item) for item in ORDERS}
    old, new = order_chain(sources, orders)
    days = dict(zip(("orderPowers", "full", "tradeChange", "continuationEffective", "increased"),
                    [orders[k]["effective"] for k in (POWER, FULL, TRADE, CONTINUE, RAISE)], strict=True))
    days.update(assent=assent, through=SNAPSHOT, continuationMade=orders[CONTINUE]["made"])
    days["lastFive"], days["lastSix"] = sunset(days["full"])
    require(days["orderPowers"] < orders[PRICE]["made"] < days["full"] == orders[PRICE]["effective"]
            and days["lastFive"] < days["continuationMade"] <= days["continuationEffective"] <= days["lastSix"],
            "Recheck the order-making window")
    conditions = licensing(sources, insertions, days)
    effects = review_feeds(sources, days)
    tests = [price_test(r, b, ml) for r in (old, new) for b, ml in
             [(4000, 700), (1200, 750), (1250, 750), (450, 440), (500, 330), (1234, 101)]]
    return {"dates": days, "orders": orders, "rates": [old, new], "conditions": conditions,
            "changes_affecting": effects, "judgment": judgment(), "examples": tests,
            "official_source_hashes": dict(sorted(sources.used.items()))}


def proof_source(result):
    tests = [f"{term} = {day_term(day)}" for term, day in result["dates"].items()]
    old, new = result["rates"]
    for day, expected in (("assent", ["awaiting"] * 4 + ["fullyStarted"] * 2),
                          ("orderPowers", ["orderMakingOnly"] + ["awaiting"] * 3 + ["fullyStarted"] * 2),
                          ("full", ["fullyStarted"] * 6)):
        for n, stage in enumerate(expected, 1):
            tests.append(f"commencement {n} {day} = .{stage}")
    tests.extend([
        "commencement 1 (orderPowers.addDays (-1)) = .awaiting",
        "commencement 1 (full.addDays (-1)) = .orderMakingOnly",
        "commencement 5 (assent.addDays (-1)) = .awaiting",
        "timely lastFive = false", "timely (lastFive.addDays 1) = true",
        "timely continuationMade = true", "timely lastSix = true", "timely (lastSix.addDays 1) = false",
        "continued = true", f"rateWith false lastSix .ruledOut = .pence {old}",
        "rateWith false (lastSix.addDays 1) .ruledOut = .outsidePeriod",
        "rate orderPowers .ruledOut = .outsidePeriod", "rate (full.addDays (-1)) .ruledOut = .outsidePeriod",
        f"rate full .unverified = .pence {old}", f"rate (tradeChange.addDays (-1)) .established = .pence {old}",
        "rate tradeChange .established = .excludedTrade", "rate tradeChange .unverified = .unresolved",
        f"rate (lastSix.addDays 1) .ruledOut = .pence {old}",
        f"rate (increased.addDays (-1)) .ruledOut = .pence {old}", f"rate increased .ruledOut = .pence {new}",
        f"rate through .ruledOut = .pence {new}", "rate through .established = .excludedTrade",
        "rate (through.addDays 1) .ruledOut = .unresolved"])
    for row in result["examples"]:
        rate, b, ml, least = (row[k] for k in ("rate", "basis_points", "ml", "least_pence"))
        day = "full" if rate == old else "increased"
        label = f"⟨.established, .established, some {b}, some 100⟩"
        tests.extend([f"leastPence {rate} {b} {ml} = {least}",
                      f"assess {day} .premises .ruledOut {label} {ml} (.alone {least - 1}) = .below {least}",
                      f"assess {day} .occasional .ruledOut {label} {ml} (.singlePrice {least}) = .meets {least}"])
    facts = "⟨.established, .ruledOut, some 100, some 1250⟩"
    tests.extend([
        f"assess increased .premises .ruledOut {facts} 750 (.alone 609) = .below 610",
        f"assess increased .unverified .ruledOut {facts} 750 (.alone 609) = .unresolved",
        f"assess increased .premises .established {facts} 750 (.alone 609) = .outside",
        f"assess increased .premises .ruledOut {facts} 0 (.alone 609) = .unresolved",
        "assess full .premises .ruledOut ⟨.established, .unverified, some 100, some 1250⟩ 750 (.alone 100) = .unresolved",
        "assess full .premises .ruledOut ⟨.established, .established, none, some 1250⟩ 750 (.alone 100) = .unresolved",
        "assess full .premises .ruledOut ⟨.ruledOut, .unverified, none, some 10001⟩ 750 (.alone 100) = .unresolved",
        "packageTest .established [129, 129] 257 = .below 258",
        "packageTest .established [129, 129] 258 = .meets 258",
        "packageTest .unverified [129, 129] 257 = .unresolved",
        "packageTest .ruledOut [129, 129] 257 = .outside",
        "packageTest .established [129] 100 = .outside",
        "whiskyAppeal .proposedRegime2017 = .appealDismissedProportionalityConclusionUpheld",
        "whiskyAppeal .increasedRate2024 = .notDecidedHere",
        "whiskyAppeal .continuation2024 = .notDecidedHere",
        "whiskyAppeal .individualSale = .notDecidedHere"])
    code = f"import {MODULE}\n\nopen {MODULE}\n\nnamespace UKLaw.CheckedScottishMinimumPrice2012\n\n"
    for i, test in enumerate(tests, 1):
        code += f"theorem check{i:03} : {test} := by decide +kernel\n"
    return code + "\nend UKLaw.CheckedScottishMinimumPrice2012\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true", help="Allow missing legislation XML to be fetched")
    args = parser.parse_args()
    result = evidence(OfficialSources(CACHE / "official", offline=not args.download, timeout=40))
    capture = OUTPUT / "capture.json"
    require(json.loads(capture.read_bytes()) == source_pins(result), "Official source pins differ")
    result["capture_sha256"] = digest(capture)
    paths = [MODEL, Path("UKLaw/Interpretation/Periods.lean"), Path("UKLaw/Core.lean")]
    paths.extend(Path("audit") / f"{name}.py" for name in (
        "scottish_minimum_price_2012", "commencement_catalogue", "primary_scope", "collect_effects",
        "provision_assessment", "provision_commencement", "uksc_catalogue", "uksc_judgments", "sources"))
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Price review replay differs")
        manifest_write(draft / "sources.json", result)
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, {len(result['official_source_hashes'])} legislation sources and {NEUTRAL}.")


def source_pins(result):
    case = result["judgment"]
    return {**result["official_source_hashes"], case["url"]: case["sha256"], case["docket"]: case["docket_sha256"]}


if __name__ == "__main__":
    main()

