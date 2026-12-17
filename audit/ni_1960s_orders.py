"""Check three printed Northern Ireland rules against the annual change tables."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .instrument_dates import DAY, calendar_day
from .ni_chronological_tables import WORK as TABLES
from .ni_chronological_tables import page_rows
from .primary_cohort_sources import manifest_write
from .provision_commencement import day_term
from .recovered_appointments import require
from .secondary_effects import BASE, json_gzip
from .sources import CACHE

OUTPUT = BASE / "ni-1960-1969"
WORK = CACHE / "secondary-catalogue/ni-1960-1969"
MODEL = Path("UKLaw/Legislation/BakingWages1963.lean")
BAKING_3 = "nisro/1963/141"
BAKING_4 = "nisro/1963/142"
ROAD = "nisro/1968/107"
FOOTNOTE = re.compile(r"\b(196[1-3])[,~]?[ \t]+No\.[ \t]*(\d+)\b")
SPECIFIED_DAY = re.compile(rf'"the specified date" means (?P<day>{DAY})', re.I)


def originals(capture):
    candidates = {BAKING_3, BAKING_4, ROAD}
    registrations = {r["act"]: r for r in json_gzip(BASE / "1960-1969/registrations.jsonl.gz") if r["act"] in candidates}
    require(len(registrations) == 3 and capture.keys() == candidates, "The three printed identities differ")
    originals = {}
    for item, registration in registrations.items():
        file = WORK / (item.replace("/", "-") + ".pdf")
        source = capture[item]
        require(source["url"] in registration["publication_links"]["original_prints"] and source["sha256"] == digest(file),
                f"The official print differs for {item}")
        raw = subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "1", str(file), "-"], text=True)
        _, year, number = item.split("/")
        page = plain(raw)
        require(f"{year}. No. {number}" in page, f"The print identifies a different instrument from {item}")
        originals[item] = {"source": source, "catalogue": registration["source_url"], "page": page}
    return originals


def check_baking(print_record, expected):
    page = print_record["page"]
    folded = page.casefold()
    require(all(s in folded for s in ("operation on the specified", "the day immediately preceding", "cease to have effect",
                                      "intervals not exceeding seven days", "such period following that date")),
            "The changeover wording in the original order differs")
    date_text = SPECIFIED_DAY.search(page.replace("·of", "of"))
    require(date_text is not None and bool(day := calendar_day(date_text["day"])), "Missing the specified August date")
    citations = sorted({f"nisro/{year}/{number}" for year, number in FOOTNOTE.findall(page)})
    require(citations == sorted(expected), "The original predecessor citations differ")
    return {"specified_day": day, "previous_orders": citations}


def evidence(capture):
    prints = originals(capture)
    first = check_baking(prints[BAKING_3], ("nisro/1961/25", "nisro/1962/142", "nisro/1963/72", "nisro/1963/73"))
    second = check_baking(prints[BAKING_4], ("nisro/1961/10", "nisro/1962/145", "nisro/1963/74"))
    require(first["specified_day"] == second["specified_day"], "The orders have different ordinary dates")
    table_1963, rows_1963 = page_rows(TABLES / "41.html")
    table_1968, rows_1968 = page_rows(TABLES / "46.html")
    baking = {r["number"]: r for r in rows_1963 if r["number"] in {"72", "73", "74", "141", "142"}}
    require(baking.keys() == {"72", "73", "74", "142"}
            and all(baking[n]["cited_revoking_rules"] == [{"year": 1963, "number": by}]
                    for n, by in (("72", "141"), ("73", "142"), ("74", "142"))),
            "The annual table's baking entries differ")
    require(table_1963["years"] == [1963] and table_1968["years"] == [1968]
            and not any(r["number"] == "107" for r in rows_1968), "The 1968 table's missing number differs")
    road = prints[ROAD]["page"]
    require("DATED 1ST MAY 1968" in road and "In Article 4(2) of the Road Vehicles (Period Licensing) Order" in road
            and '"four pounds"' in road and re.search(r'"eight p[Oo][lu]{2}nds"', road),
            "The road licensing amendment differs")
    return {"prints": prints, "baking": {BAKING_3: first, BAKING_4: second}, "table_1963": table_1963,
            "table_1968": table_1968, "table_baking_rows": baking, "number_73_in_printed_revocation": BAKING_3,
            "number_73_in_table": BAKING_4, "model_sha256": digest(MODEL)}


def proof_source(result):
    day = day_term(result["baking"][BAKING_3]["specified_day"])
    previous_141 = json.dumps(result["baking"][BAKING_3]["previous_orders"])
    previous_142 = json.dumps(result["baking"][BAKING_4]["previous_orders"])
    return f"""import UKLaw.Legislation.BakingWages1963

open UKLaw Std.Time UKLaw.Legislation.BakingWages1963

private def ordinary : PlainDate := {day}

example : specifiedDay ordinary .established .established none = .established ordinary ∧
    precedingCessationDay (specifiedDay ordinary .ruledOut .unverified none) =
      .established ⟨1963, 8, 7, by decide +kernel⟩ ∧
    precedingCessationDay (specifiedDay ordinary .established .ruledOut (some (ordinary.addDays 3))) =
      .established ⟨1963, 8, 10, by decide +kernel⟩ := by decide +kernel

example : ({previous_141} : List String).contains "nisro/1963/73" = true ∧
    ({previous_142} : List String).contains "nisro/1963/73" = false := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "originals.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(json.loads(args.capture.read_bytes()))
    args.output.mkdir(exist_ok=True, parents=True)
    proof = args.output / "PrintedOrders.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.BakingWages1963"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The printed order review differs")
    manifest_write(args.output / "printed-orders.json", result)
    print("Verified the three prints and the wrong revoker in the 1963 table.")


if __name__ == "__main__":
    main()
