"""Verify the wards, Assembly resolutions and applicable rating-year cutoff."""

import argparse
import json
import re
import subprocess
from collections import Counter
from datetime import datetime, timedelta
from pathlib import Path

from .bulk_inputs import digest
from .clml import HTML
from .commencement_catalogue import source_words
from .judgment_sources import VisibleHTML, plain
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import CACHE, LEG, TNA, OfficialSources

CACHE_INPUT = CACHE / "ni-rural-atm"
OUTPUT = Path("results/2026-12-11/ni-rural-atm")
MODEL = Path("UKLaw/Legislation/RuralATMRates.lean")
RATES = "nisi/1977/2157"
DESIGNATION = "nisr/2020/160"
AMENDMENT = "nisr/2006/464"
INTERPRETATION = "apni/1954/33"
ORDERS = {2022: "nisr/2022/76", 2024: "nisr/2024/88", 2025: "nisr/2025/28", 2026: "nisr/2026/22"}
MOTION_TITLE = "the rates (exemption for automatic telling machines in rural areas) order (northern ireland)"
APPROVAL = "the question being put, the motion was carried."


def minutes(year, assembly):
    item = assembly[str(year)]
    path = CACHE_INPUT / f"minutes-{year}.html"
    require(digest(path) == item["sha256"] and item["url"].startswith("https://www.niassembly.gov.uk/"),
            f"The Assembly minutes differ for {year}")
    visible = VisibleHTML()
    visible.feed(path.read_text(encoding="utf-8"))
    content = plain("".join(visible.content)).casefold()
    date_match = re.search(r"\b\d{1,2} [a-z]+ 20\d{2}\b", content[:90])
    require(date_match is not None, f"The date of the Assembly sitting is missing in {year}")
    date = datetime.strptime(date_match[0], "%d %B %Y").date()
    require(date.year == year and f"that {MOTION_TITLE} {year} be affirmed." in content,
            f"Missing Assembly motion for {year}")
    heading = f"motion: {MOTION_TITLE} {year}"
    conclusion = content.rsplit(heading, 1)[-1]
    outcome = re.split(r"\s\d+\.\d+\s", conclusion, maxsplit=1)[0].strip()
    require(heading in content and APPROVAL in outcome, f"Affirmation is not recorded for {year}")
    return {**item, "resolution_day": date.isoformat(), "takes_effect": (date + timedelta(days=1)).isoformat(),
            "motion_title": heading, "conclusion": outcome[:outcome.index(APPROVAL) + len(APPROVAL)]}


def effect_evidence(sources, item):
    feed = feed_for(sources, item)
    return feed, [effect_record(element, AS_OF) for *_, element in raw_effects(sources, feed)]


def designation(sources):
    original = sources.document(DESIGNATION, "made")
    words = checked(original, DESIGNATION, {
        "article/1": ("24th August 2020",),
        "article/2": ("Wards as set out in the Schedule", "Article 42 (1F)"),
        "article/3": ("2016 is revoked",),
    })
    table, = original.root.iter(HTML + "table")
    rows = [list(row) for row in table.iter(HTML + "tr")]
    require([text(c) for c in rows[0]] == ["District", "Wards"], "Unexpected rural ward table header")
    wards = []
    for district, names in rows[1:]:
        require(all(p.tag == LEG + "Para" and text(p) for p in names), "A ward has unsupported table markup")
        wards.extend((text(district), text(p)) for p in names)
    require(len(wards) == len(set(wards)) and len({district for district, _ in wards}) == len(rows) - 1,
            "The original schedule repeats a district or ward")
    feed, recorded = effect_evidence(sources, DESIGNATION)
    require(all(row["affecting_act"] == DESIGNATION and row["type"] == "coming into force" for row in recorded),
            "The rural ward schedule has later recorded effects")
    return {"source": reference(original), "provisions": words, "wards": wards, "later_effects": feed}


def authority(sources):
    day = str(AS_OF)
    financial_year = sources.document(f"{INTERPRETATION}/section/39", day)
    definition = sources.document(f"{RATES}/article/2", day)
    rule = sources.document(f"{RATES}/article/42", day)
    first = sources.document(AMENDMENT, "made")
    clauses = {
        "interpretation_act": checked(financial_year, INTERPRETATION, {
            "section/39/6/e": ("a period of twelve months ending at midnight on the thirty-first day of March",),
        }),
        "rates_definitions": checked(definition, RATES, {"article/2": ("“year” means a financial year",)}),
        "operative_rule": checked(rule, RATES, {
            "article/42/1F": ("wholly exempt from rates", "situated in a rural area during the relevant year"),
            "article/42": ("hereditament which is used only for the purposes of a machine",
                           "bank or building society", "beginning on or after the commencement of Article 25",
                           "ending before", "Department may by order made subject to affirmative resolution",
                           "a ward designated", "subject to negative resolution"),
        }),
    }
    april = checked(first, AMENDMENT, {"article/2/4": ("Except for Article 4",
                                                    "not been brought into operation before 1st April 2007")})
    words = source_words(first, AMENDMENT)
    earlier = {p: list(words[p]) for p in ("schedule/1", "schedule/2", "schedule/3")}
    require(not any(re.search(r"\bArticle 25\b", line) for table in earlier.values() for line in table),
            "The original commencement of Article 25 needs review")
    return {"source_dates": [reference(c) for c in (financial_year, definition, rule, first)],
            "provisions": clauses, "remainder_appointment": april, "earlier_scopes_checked": list(earlier)}


def extension_chain(sources, assembly):
    prior = sources.document(ORDERS[2022], "made")
    depends = ("definition of “relevant year”", "Article 42(1G)", "Department of Finance specifies")
    prior_words = checked(prior, ORDERS[2022], {"article/2": (*depends, "1st April 2023")})
    chain = []
    years = sorted(ORDERS)
    for previous, year in zip(years, years[1:]):
        item = ORDERS[year]
        current = sources.document(item, "made")
        evidence = minutes(year, assembly)
        governing = checked(current, item, {
            "article/1": ("on the day after the day on which it is affirmed by resolution of the Assembly",),
            "article/2": (*depends, f"1st April {year + 1}"),
            "article/3": (f"Order (Northern Ireland) {previous} is revoked",),
        })
        y, num = ORDERS[previous].split("/")[1:]
        require(any(text(note) == f"S.R. {y} No. {num}" for note in current.root.iter(LEG + "Footnote")),
                f"The revocation footnote in {item} names a different instrument")
        versions, recorded = effect_evidence(sources, ORDERS[previous])
        endings = [r for r in recorded if r["type"] == "revoked" and r["affecting_act"] == item
                   and r["affecting_label"] == "art. 3" and r["affected_label"].casefold() == "order"]
        end_on = evidence["takes_effect"]
        require(len(endings) == 1 and [stage["day"] for stage in endings[0]["stages"]] == [end_on],
                f"The effects feed disagrees with the Assembly event for {item}")
        chain.append({"item": item, "replaced": ORDERS[previous], "source": reference(current),
                      "provisions": governing, "assembly": evidence, "date_limit": f"{year + 1}-04-01",
                      "revoked_item_feed": versions, "revocation_record": endings[0]})
    current_feed, current_effects = effect_evidence(sources, ORDERS[2026])
    require(all(r["affecting_act"] == ORDERS[2026] and r["type"] == "coming into force" for r in current_effects),
            "The 2026 expiry extension has a subsequent recorded effect")
    return {"prior_order": reference(prior), "prior_limit_wording": prior_words,
            "extensions": chain, "current_authority_effects": current_feed}


def memorandum_discrepancy():
    path = CACHE_INPUT / "2024-memorandum.pdf"
    if not path.is_file():
        return None
    content = plain(subprocess.check_output(
        ["pdftotext", "-f", "1", "-l", "1", str(path), "-"], text=True
    ))
    require("article 3 revokes the rates (exemption for automatic telling machines in rural areas) order (northern ireland) 2023"
            in content.casefold(),
            "The original memorandum gives different replacement wording")
    return {"url": f"{TNA}/nisr/2024/88/pdfs/nisrem_20240088_en_001.pdf", "sha256": digest(path),
            "page": 1, "year_in_memo": 2023, "year_in_signed_order": 2022}


def lean_proof(data):
    wards = data["designation"]["wards"]
    pairs = ",\n".join(f"  ⟨{json.dumps(d, ensure_ascii=False)}, {json.dumps(w, ensure_ascii=False)}⟩"
                        for d, w in wards)
    lines = ",\n".join(f"  ⟨{day_term(row['assembly']['resolution_day'])}, {day_term(row['date_limit'])}⟩"
                        for row in data["cutoffs"]["extensions"])
    starts = ", ".join(day_term(row["assembly"]["takes_effect"]) for row in data["cutoffs"]["extensions"])
    return f"""import UKLaw.Legislation.RuralATMRates

open Std.Time UKLaw UKLaw.Legislation.RuralATMRates
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def designatedWards : List Ward := [
{pairs}
]

def affirmations : List AffirmedOrder := [
{lines}
]

def verifiedTimeline : ReviewedTimeline :=
  ⟨{day_term("2024-05-14")}, {day_term(str(AS_OF))}, {day_term("2023-04-01")}, affirmations⟩

example : (designatedWards.eraseDups.length = {len(wards)}) ∧
    (designatedWards.map Ward.district).eraseDups.length = {len({d for d, _ in wards})} := by decide +kernel

example : affirmations.map AffirmedOrder.starts = [{starts}] := by decide +kernel

example : verifiedTimeline.dateLimitAt {day_term("2024-05-14")} = .established {day_term("2023-04-01")} ∧
    verifiedTimeline.dateLimitAt {day_term("2024-05-15")} = .established {day_term("2025-04-01")} ∧
    verifiedTimeline.dateLimitAt {day_term("2025-03-11")} = .established {day_term("2026-04-01")} ∧
    verifiedTimeline.dateLimitAt {day_term("2026-03-11")} = .established {day_term("2027-04-01")} :=
  by decide +kernel

def verifiedRuralMachine : MachineFacts :=
  ⟨.established, .established, .established, some ⟨"Antrim and Newtownabbey", "Aldergrove"⟩⟩

example : currentYearListing verifiedTimeline designatedWards {day_term("2024-05-14")} verifiedRuralMachine =
    .outsideRule ∧
    currentYearListing verifiedTimeline designatedWards {day_term("2024-05-15")} verifiedRuralMachine =
      .established .distinguishedInNAVListAsWhollyExempt ∧
    currentYearListing verifiedTimeline designatedWards {day_term(str(AS_OF))} verifiedRuralMachine =
      .established .distinguishedInNAVListAsWhollyExempt ∧
    currentYearListing verifiedTimeline designatedWards {day_term(str(AS_OF))}
      {{ verifiedRuralMachine with separatelyRatedHereditament := .ruledOut }} = .outsideRule ∧
    currentYearListing verifiedTimeline designatedWards {day_term(str(AS_OF))}
      {{ verifiedRuralMachine with ward := some ⟨"Belfast", "Aldergrove"⟩ }} = .outsideRule := by decide +kernel

example : yearCovered 2026 {day_term("2027-04-01")} = true ∧
    yearCovered 2027 {day_term("2027-04-01")} = false := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--assembly", type=Path, default=OUTPUT / "assembly.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    src = OfficialSources(CACHE / "official", offline=True)
    assembly = json.loads(args.assembly.read_bytes())
    record = {"audit_day": str(AS_OF), "designations_current_from": "2020-08-24",
              "designation": designation(src), "enabling_law": authority(src),
              "cutoffs": extension_chain(src, assembly), "2024_memorandum_discrepancy": memorandum_discrepancy(),
              "assembly_receipt_sha256": digest(args.assembly), "model_sha256": digest(MODEL)}
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(lean_proof(record), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.RuralATMRates"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    record["designation"]["wards_by_district"] = dict(Counter(district for district, _ in record["designation"]["wards"]))
    record["proof_sha256"] = digest(proof)
    if args.expect:
        require(json.loads(json.dumps(record)) == json.loads(args.expect.read_bytes()), "The rural ATM recheck differs")
    manifest_write(args.output / "sources.json", record)
    print(f"Verified the three Assembly dates and all {len(record['designation']['wards'])} listed rural wards.",
          flush=True)


if __name__ == "__main__":
    main()
