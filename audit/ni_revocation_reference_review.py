"""Verify the published revocation reference for the 2009 licence order."""

import argparse
import gzip
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .instrument_dates import DAY_PARSE, calendar_day
from .ni_annual_register import OUTPUT as REGISTER
from .ni_chronological_tables import quoted
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

OUTPUT = REGISTER / "licence-order"
OLD = "nisr/2009/302"
REVOKER = "nisr/2022/239"
AS_OF = "2026-12-11"


def register_rows():
    coverage = json.loads((REGISTER / "coverage.json").read_bytes())
    ledger = REGISTER / "rows.jsonl.gz"
    require(digest(ledger) == coverage["ledger_sha256"][ledger.name], "Wrong archive row ledger")
    keys, source = [], None
    with gzip.open(ledger, "rt", encoding="utf-8") as file:
        for r in map(json.loads, file):
            year, number = r["year"], r["number"]
            if year == 2009 and number == "302":
                source = r
            if year == 2022 and "239" <= number <= "329":
                keys.append(number)
    require(source and source["cited_revoking_rules"] == [{"year": 2022, "number": "329"}],
            "The annual table has changed its stated revoking number")
    require("239" in keys and "329" not in keys, "The target-year keys differ from the review")
    return source, keys


def legislation(sources):
    results = {}
    tests = {
        "article/1": ("Motor Vehicles (Exchangeable Licences) Order (Northern Ireland) 2022",
                      "shall come into operation"),
        "article/7": ("The Motor Vehicles (Exchangeable Licences) Order (Northern Ireland) 2009 is revoked",),
    }
    for version in ("made", AS_OF):
        order = sources.document(REVOKER, version)
        wording = checked(order, REVOKER, tests)
        provision, = (element for element in order.root.iter() if element.get("id") == "article-7")
        notes = {n.get("Ref") for n in provision.iter(LEG + "FootnoteRef")}
        footnote, = (n for n in order.root.iter(LEG + "Footnote") if n.get("id") in notes)
        citation = " ".join(" ".join(footnote.itertext()).split())
        require(re.fullmatch(r"S\.R\. 2009 No\.\s*302", citation) is not None, "Article 7 cites a different order")
        results[version] = {**reference(order), "clauses": wording, "revocation_footnote": citation}
    require(results["made"]["clauses"] == results[AS_OF]["clauses"], "The controlling wording changed")
    date_text, = DAY_PARSE.finditer(results["made"]["clauses"]["article/1"])
    return results, calendar_day(date_text[0])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    row, keys = register_rows()
    sources, date = legislation(OfficialSources(CACHE / "official", offline=True))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "RevokingSource.lean"
    expected_date = day_term(date)
    numbers = ", ".join(map(quoted, sorted(keys)))
    proof.write_text(f"""import UKLaw.Interpretation.HistoricalRuleRegister
import UKLaw.Interpretation.ProvisionLifecycle

open Std.Time UKLaw UKLaw.Interpretation.HistoricalRuleRegister
open UKLaw.Interpretation.ProvisionLifecycle

private def revocation : DayBoundary := .beginsDay {expected_date}

example : annualMembership [{numbers}] ["239", "329"] = [true, false] := by
  decide +kernel

example : revocation.hasEndedBy (({expected_date} : PlainDate).addDays (-1)) = .ruledOut ∧
    revocation.hasEndedBy {expected_date} = .established := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Interpretation.HistoricalRuleRegister"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"subject": OLD, "revoker": REVOKER, "date": date, "table_row": row, "legislation": sources,
               "lean_proof_sha256": digest(proof)}
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The revocation review differs")
    manifest_write(args.output / "sources.json", receipt)


if __name__ == "__main__":
    main()
