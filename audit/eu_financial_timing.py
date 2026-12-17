"""Verify the transition-day timing of the named financial EU regulations."""

import argparse
import csv
import gzip
import json
import re
import subprocess
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path

from .bulk import json_file
from .eu_cellar import CDM, ENDPOINT, WORK, celex_candidate, read_batches, request_batch
from .eu_transition import OUTPUT, TRANSITION_DAY, cellared
from .exit_day_audit import paired_date
from .financial_repeal_proofs import lean_date
from .instrument_dates import DAY, calendar_day
from .reul_audit import AS_OF, RESULT, plate_text
from .sources import CACHE, LEG, META, OfficialSources

SOURCE_DIR = WORK / "financial"
FINANCIAL_STATUS = RESULT / "financial-status" / "status-ledger.jsonl.gz"
RECEIPT = "financial-timing.json"
FINAL_ARTICLES = {
    "eur/2009/924": 17, "eur/2009/1060": 41, "eur/2012/260": 18, "eur/2012/648": 91,
    "eur/2013/345": 28, "eur/2013/346": 29, "eur/2014/596": 39, "eur/2014/909": 76,
    "eur/2015/751": 18, "eur/2015/2365": 33, "eur/2016/1011": 59, "eur/2016/1033": 4,
    "eur/2017/1131": 47, "eur/2017/2401": 3, "eur/2019/113": 2, "eur/2019/2088": 20,
}
SUPPORT = ("eur/2018/1229", "eur/2019/356", "eur/2020/852", "eur/2020/1212", "eur/2021/70",
           "eur/2021/1230", "eur/2009/903", "eur/1971/1182")
FORCE = re.compile(r"This Regulation shall enter into force on the (?P<offset>(?:20th|twentieth|third) day|day) "
                   r"following (?:that of )?its publication in the Official Journal of the European Union", re.IGNORECASE)
GENERAL = re.compile(rf"(?:It|This Regulation) shall apply from (?P<day>{DAY})\b", re.IGNORECASE)
OFFSETS = {"day": 1, "20th day": 20, "twentieth day": 20, "third day": 3}


def publication_query(items=(*FINAL_ARTICLES, *SUPPORT)):
    identifiers = sorted({celex_candidate(item) for item in items})
    values = " ".join(f'"{item}"^^xsd:string' for item in identifiers)
    return f"""PREFIX cdm: <{CDM}>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
SELECT DISTINCT ?id ?issue ?day WHERE {{
  VALUES ?id {{ {values} }}
  ?work cdm:resource_legal_id_celex ?id ; cdm:resource_legal_published_in_official-journal ?issue .
  ?issue cdm:work_date_document ?day .
}}
ORDER BY ?id ?day
"""


def publications(work, collect):
    source = work / "publication-dates.csv"
    query = publication_query()
    if collect and not source.is_file():
        work.mkdir(parents=True, exist_ok=True)
        source.write_bytes(request_batch(query))
    data = source.read_bytes()
    rows = list(csv.DictReader(data.decode().splitlines()))
    answers = {row["id"]: {"issue": row["issue"], "day": date.fromisoformat(row["day"]).isoformat()} for row in rows}
    if set(answers) != {celex_candidate(item) for item in (*FINAL_ARTICLES, *SUPPORT)} or len(answers) != len(rows):
        raise ValueError("The Official Journal publication dates are incomplete or have competing issues")
    return answers, {"query": query, "endpoint": ENDPOINT, "sha256": sha256(data).hexdigest()}


def expected_words(text, *pieces):
    if any(fragment not in text for fragment in pieces):
        raise ValueError(f"Reviewed application wording differs: {text[:400]}")


def source_passage(sources, item, version, path):
    capture = sources.document(item, version)
    return {"url": capture.url, "sha256": capture.digest, "provision": path, "wording": plate_text(capture, path)}


def published_start(text, publication):
    match = FORCE.search(text)
    if match is None:
        raise ValueError(f"Expected a relative publication formula in {text}")
    offset = OFFSETS[match["offset"].casefold()]
    day = (date.fromisoformat(publication["day"]) + timedelta(days=offset)).isoformat()
    return {"publication": publication, "offset": offset, "day": day}


def reviewed_regulations(sources, publication_dates, work):
    with gzip.open(FINANCIAL_STATUS, "rt", encoding="utf-8") as zipped:
        originals = {row["item"]: row for row in map(json.loads, zipped) if row["item"].startswith("eur/")}
    if set(originals) != set(FINAL_ARTICLES):
        raise ValueError("The reviewed financial EU cohort differs from the status audit")
    by_id, office_hashes = {}, {}
    for source, rows in read_batches(work / "batches.json", work):
        for identifier in source["identifiers"]:
            by_id[identifier] = [row for row in rows if row["id"] == identifier]
            office_hashes[identifier] = source

    results = []
    for item, article in FINAL_ARTICLES.items():
        identifier = celex_candidate(item)
        capture = sources.document(item, "adopted")
        passage = source_passage(sources, item, "adopted", f"article-{article}")
        wording = passage["wording"]
        start = published_start(wording, publication_dates[identifier])
        lex = {"item": item, "lex_document_day": capture.root.find(f".//{META}EnactmentDate").get("Date"),
               "lex_title": originals[item]["title"], "celex": identifier}
        office = cellared(lex, by_id[identifier], office_hashes[identifier])
        timing = office["timing_input"]
        if not office["linked_identity"] or timing["entry"] != [start["day"]]:
            raise ValueError(f"The Office record differs from the publication formula for {item}: {timing}")
        general = GENERAL.search(wording)
        day = calendar_day(general["day"]) if general else ""
        if day and day not in timing["application"]:
            raise ValueError(f"The general application date does not match the Office annotation for {item}")
        if not day and timing["application"]:
            # The credit-rating regulation names entry into force itself.
            expected_words(wording, "It shall apply from its date of entry into force")
            if timing["application"] != [start["day"]]:
                raise ValueError(f"Unexpected general Office application date for {item}")
        ending = timing["last_validity"]
        if ending["kind"] == "scopeOrDateUnclear" or ending.get("day", "9999-12-31") < TRANSITION_DAY.isoformat():
            raise ValueError(f"Whole EU validity at the cutoff needs review for {item}")
        expected = "established" if max(start["day"], day) <= TRANSITION_DAY.isoformat() else "ruledOut"
        results.append({"item": item, "celex": identifier, "title": originals[item]["title"], "entry": start,
                        "original_general_application": day or start["day"], "separately_dated": bool(day),
                        "temporal_finding": expected, "source": passage, "office": office, "recorded_end": ending})
    return results


def scoped_rules(sources, publication_dates, regulations):
    by_item = {r["item"]: r for r in regulations}
    authorities = []
    for item, version, loc, fragments in (
        ("ukpga/2018/16/section/3", "2020-12-31", "section-3", ("so far as operative immediately before IP completion day",
           "it is in force and applies immediately before IP completion day", "it has been notified to that person")),
        ("uksi/2020/1622", "made", "regulation-3", ("come into force on IP completion day", "section 3 (incorporation of direct EU legislation)")),
        ("eur/1971/1182", "adopted", "article-4", ("beginning of the first hour", "expiry of the last hour")),
        ("eur/2014/909", "adopted", "article-76-2", ("1 January 2023", "1 January 2025")),
        ("eur/2014/909", "adopted", "article-76-4", ("from the date of entry into force of the delegated act", "Article 6(5)")),
        ("eur/2014/909", "adopted", "article-76-5", ("Article 7(1) to (13)", "Article 72", "Article 7(15)")),
        ("eur/2018/1229", "adopted", "article-42", ("24 months following the day of its publication",)),
        ("eur/2020/1212", "adopted", "article-1", ("Article 42 of Delegated Regulation (EU) 2018/1229 is replaced", "1 February 2021")),
        ("eur/2019/2088", "adopted", "article-20", ("Article 4(6) and (7)", "Article 13(2) shall apply from 29 December 2019",
                                                   "Article 11(1) to (3) shall apply from 1 January 2022")),
        ("eur/2020/852", "adopted", "article-25", ("the following Article is inserted", "standards referred to in paragraph 1 to the Commission by 30 December 2020",
                                                 "Articles 8(2a) and 9(4a) shall apply", "from 1 January 2022", "from 1 January 2023")),
    ):
        passage = source_passage(sources, item, version, loc)
        expected_words(passage["wording"], *fragments)
        authorities.append(passage)

    scopes = []
    def add(item, description, day):
        scopes.append({"item": item, "provision_or_purpose": description, "application_day": day,
                       "temporal_finding": "established" if day <= TRANSITION_DAY.isoformat() else "ruledOut"})

    add("eur/2019/2088", "Original early provisions in Article 20(3)", "2019-12-29")
    add("eur/2019/2088", "Article 2a standards powers after the 2020 Taxonomy Regulation", "2020-07-12")
    add("eur/2019/2088", "Regular Article 11 disclosures", "2022-01-01")
    add("eur/2019/2088", "Articles 8(2a) and 9(4a) for the first two environmental objectives", "2022-01-01")
    add("eur/2019/2088", "Articles 8(2a) and 9(4a) for the remaining environmental objectives", "2023-01-01")
    add("eur/2014/909", "Article 3(1) for securities issued after the first specified date", "2023-01-01")
    add("eur/2014/909", "Article 3(1) for all transferable securities", "2025-01-01")
    add("eur/2014/909", "Articles 6(1)–(4) and 7(1)–(13) settlement measures and Article 72 amendment, schedule at transition", "2021-02-01")

    reporting = source_passage(sources, "eur/2019/356", "adopted", "article-5")
    authorities.append(reporting)
    reference = published_start(reporting["wording"], publication_dates["32019R0356"])
    sftr = by_item["eur/2015/2365"]["source"]["wording"]
    expected_words(sftr, "Article 4(1), which shall apply:", "21 months after the date of entry into force",
                   "for non-financial counterparties")
    reporting_starts = []
    for months, day in ((12, "2020-04-11"), (15, "2020-07-11"), (18, "2020-10-11"), (21, "2021-01-11")):
        expected_words(sftr, f"{months} months after the date of entry into force")
        purpose = ("Article 4(1), non-financial counterparties" if months == 21 else
                   f"Article 4(1), the {months}-month reporting class")
        add("eur/2015/2365", purpose, day)
        reporting_starts.append({"after_months": months, "day": day})
    amendments = {}
    for item, loc, code in (("eur/2020/1212", "article-2", "32020R1212"), ("eur/2020/852", "article-27", "32020R0852")):
        passage = source_passage(sources, item, "adopted", loc)
        amendments[item] = published_start(passage["wording"], publication_dates[code])
        authorities.append(passage)
    return {"scopes": scopes, "authorities": authorities, "reporting_reference": reference,
            "reporting_starts": reporting_starts, "amending_regulation_starts": amendments}


def domestic_edits(sources):
    csd_order = "uksi/2018/1320"
    csd_clause = source_passage(sources, csd_order, "made", "regulation-22-8")
    csd_start = source_passage(sources, csd_order, "made", "regulation-1-3")
    csd_text = source_passage(sources, "eur/2014/909", AS_OF, "article-76")
    made_day, _ = paired_date(sources.document(csd_order, "made"), "Made", "MadeDate")
    if not made_day or made_day >= "2020-01-31":
        raise ValueError(f"{csd_order}: invalid evidence of making before exit")
    expected_words(csd_clause["wording"], "In Article 76", "omit paragraphs 2, 4 and 5")
    expected_words(csd_start["wording"], "other provisions in these Regulations come into force on exit day")
    for number in (2, 4, 5):
        stub = source_passage(sources, "eur/2014/909", AS_OF, f"article-76-{number}")
        if stub["wording"].strip(" .…"):
            raise ValueError(f"Unexpected retained wording in Article 76({number})")
    expected_words(csd_text["wording"], "Article 5(2) shall apply from 1 January 2015")

    sfdr = "eur/2019/2088"
    omission_authorities = []
    for item, provision, part, entry, edit in (
        ("uksi/2020/628", "regulation-22", "part-3",
         "Regulations 4, 15 and Part 3 come into force on IP completion day",
         "Articles 4(6) and (7), 8(3), 9(5), 10(2), 11(4) and 13(2) of Regulation (EU) 2019/2088"),
        ("uksi/2020/1385", "regulation-78-18-b", "part-6", "Part 6 come into force on IP completion day",
         "Article 20 of Regulation (EU) 2019/2088 omit subparagraphs (a) and (b)"),
    ):
        capture = sources.document(item, "made")
        holdings = [node for node in capture.root.iter(LEG + "Part") if node.get("id") == part]
        if len(holdings) != 1 or not any(node.get("id") == provision for node in holdings[0].iter()):
            raise ValueError(f"{item}: {provision} is outside the expected commencement Part")
        opening = source_passage(sources, item, "made", "regulation-1")
        passage = source_passage(sources, item, "made", provision)
        expected_words(opening["wording"], entry)
        expected_words(passage["wording"], edit)
        omission_authorities.extend([opening, passage])
    dated = source_passage(sources, sfdr, AS_OF, "article-20")
    expected_words(dated["wording"], "shall apply from 10 March 2021", "Articles 8(2a) and 9(4a) shall apply")
    if "29 December 2019" in dated["wording"] or "12 July 2020" in dated["wording"]:
        raise ValueError("The dated SFDR edition still displays the earlier timetable clauses")
    return {
        "csd": {"original_order": csd_clause, "opening": csd_start, "made_day": made_day,
                "dated": csd_text, "omit_paragraphs": [2, 4, 5],
                "continues_to_display": [3], "applies_on": "implementation_period_completion"},
        "disclosure": {"authorities": omission_authorities, "dated": dated, "applies_on": "implementation_period_completion"},
    }


def force_term(entry):
    return f".daysAfterPublication {lean_date(entry['publication']['day'])} {entry['offset']}"


def temporal_term(record, application=None):
    last = record["recorded_end"]
    ending = (f".throughDay {lean_date(last['day'])}" if last["kind"] == "oneLastDay" else ".verifiedThroughCutoff")
    day = application or record["original_general_application"]
    term = f".separatelyDated (.onDay {lean_date(day)})" if application or record["separately_dated"] else ".fromEntry"
    return f"operationAtTransition ({force_term(record['entry'])}) ({ending}) ({term})"


def checked_output(regulations, scoped, work):
    statements, exclusions = [], []
    for row in regulations:
        statements.append(f"({force_term(row['entry'])} : Start).instant = some ⟨{lean_date(row['entry']['day'])}, 0⟩")
        term = temporal_term(row)
        statements.append(f"({term}).finding = .{row['temporal_finding']}")
        if row["temporal_finding"] == "ruledOut":
            exclusions.append(term)
    by_item = {row["item"]: row for row in regulations}
    for phase in scoped["scopes"]:
        actual = temporal_term(by_item[phase["item"]], phase["application_day"])
        statements.append(f"({actual}).finding = .{phase['temporal_finding']}")
        if phase["temporal_finding"] == "ruledOut":
            exclusions.append(actual)
    reference = scoped["reporting_reference"]
    start = lean_date(reference["day"])
    statements.append(f"({force_term(reference)} : Start).instant = some ⟨{start}, 0⟩")
    for stage in scoped["reporting_starts"]:
        statements.append(f"({start} : Std.Time.PlainDate).addMonthsClip {stage['after_months']} = {lean_date(stage['day'])}")
    for edit in scoped["amending_regulation_starts"].values():
        statements.append(f"({force_term(edit)} : Start).before UKLaw.AssimilatedLaw.ipCompletion = .established")
        statements.append(f"({force_term(edit)} : Start).instant = some ⟨{lean_date(edit['day'])}, 0⟩")
    domestic = scoped["domestic_edits"]["csd"]
    paths = json.dumps([["article", "76", str(part)] for part in domestic["omit_paragraphs"]])
    for part in domestic["omit_paragraphs"] + domestic["continues_to_display"]:
        expected = "includes" if part in domestic["omit_paragraphs"] else "excludes"
        statements.append(f"(UKLaw.AssimilatedLaw.Scope.only {paths}).select "
                          f'⟨["article","76","{part}"], [], true⟩ = .{expected}')
    statements.append("readReference ⟨.exitDay, .on⟩ "
                      f"(madeBeforeExit {lean_date(domestic['made_day'])}) .ruledOut = "
                      ".established ⟨.ipCompletionDay, .on⟩")
    work.mkdir(parents=True, exist_ok=True)
    proof = work / "FinancialEUTransition.lean"
    proof.write_text("import UKLaw.Legislation.EUTransitionTiming\n"
                     "open UKLaw.EUTransitionTiming UKLaw.ExitDayCommencement\n\n"
                     + "\n".join(f"example : {prop} := by decide +kernel" for prop in statements) + "\n\n"
                     + "\n".join(f"example (facts : DirectEUInstrumentFacts) : directIncorporation "
                                 f"{{ facts with operativeBefore := {term} }} = .ruledOut := by\n"
                                 "  apply excludedFromSection3\n"
                                 f"  change ({term}).finding = .ruledOut\n  decide +kernel\n" for term in exclusions),
                     encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"file": proof.name, "checks": len(statements) + len(exclusions), "section3_exclusions": len(exclusions),
            "sha256": sha256(proof.read_bytes()).hexdigest()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cellar", type=Path, default=SOURCE_DIR)
    parser.add_argument("--out", type=Path, default=OUTPUT)
    parser.add_argument("--collect-publications", action="store_true")
    parser.add_argument("--replay", action="store_true")
    args = parser.parse_args()
    if args.replay:
        saved = json.loads((args.out / RECEIPT).read_text())
        proof = checked_output(saved["regulations"], saved["scoped"], args.cellar)
        if proof != saved["proof"]:
            raise ValueError("Different proof after replaying the financial transition dates")
    else:
        captured, source = publications(args.cellar, args.collect_publications)
        official = OfficialSources(CACHE / "official", offline=True)
        regulations = reviewed_regulations(official, captured, args.cellar)
        scoped = scoped_rules(official, captured, regulations)
        scoped["domestic_edits"] = domestic_edits(official)
        proof = checked_output(regulations, scoped, args.cellar)
        args.out.mkdir(parents=True, exist_ok=True)
        json_file(args.out / RECEIPT, {"audit_day": AS_OF.isoformat(), "publication_query": source,
                                      "regulations": regulations, "scoped": scoped, "proof": proof})
    print(f"{proof['checks']} proofs replayed for the named financial EU timings")


if __name__ == "__main__":
    main()
