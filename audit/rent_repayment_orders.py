"""Replay sources and Lean checks for England's rent repayment order transitions."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .instrument_dates import DAY_PARSE, calendar_day
from .judgment_sources import caselaw_paragraphs
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2016/rent-repayment-orders")
CASES = CACHE / "rent-repayment-orders"
MODEL = Path("UKLaw/Legislation/RentRepaymentOrders.lean")
HPA = "ukpga/2016/22"
RRA = "ukpga/2025/26"
AS_OF = "2026-12-11"
OLD_ROWS = ["1", "2", "3", "4", "5", "6", "7"]
MAY_ROWS = ["1", "2", "2A", "2B", "2C", "3", "4", "5", "6", "7"]
XHTML = "{http://www.w3.org/1999/xhtml}"


def words(node):
    return " ".join(" ".join(node.itertext()).split())


def table_rows(capture):
    table, = (element for element in capture.root.iter() if element.get("id") == "section-40-3")
    return [[words(cell) for cell in row] for row in table.iter(XHTML + "tr")
            if row[0].tag == XHTML + "td" and words(row[0])]


def appointed_day(passage):
    match, = DAY_PARSE.finditer(passage)
    day = calendar_day(match[0])
    require(bool(day), "Unrecognised date in the commencement clause")
    return day


def legislation(sources):
    documents = {}

    def review(item, version, tests):
        capture = sources.document(item, version)
        passages = checked(capture, item.split("/section/")[0], tests)
        documents[f"{item}/{version}"] = {**reference(capture), "passages": passages}
        return passages

    original = review("uksi/2017/281", "made", {
        "regulation/4": ("come into force on",),
        "regulation/4/a": ("sections 40 to 46", "purpose only", "rows 1 to 6"),
        "regulation/5/1": ("only apply", "on or after 6th April 2017"),
        "regulation/5/2": ("amendments made by section 50", "section 72(1) or 95(1) of the Housing Act 2004"),
        "regulation/5/2/a": ("wholly committed before 6th April 2017",),
        "regulation/5/2/b": ("started before 6th April 2017", "ended no later than 5th April 2018"),
    })
    remainder = review("uksi/2018/393", "made", {
        "regulation/2": ("In so far as", "come into force on"),
        "regulation/2/a": ("sections 13 to 48",),
    })
    appointments = review("uksi/2026/421", "made", {
        "regulation/3": ("come into force on",),
        "regulation/3/h/i": ("subsection (2)(d)", "sections 67 and 92"),
        "regulation/3/h/ii": ("so far as they insert references to offences", "section 67", "section 92"),
        "regulation/3/j": ("section 103", "superior landlords"),
        "regulation/3/k": ("section 104", "but not paragraph (e)"),
        "regulation/11": ("sections 98, 103 and 104", "have no effect"),
        "regulation/11/a": ("offence committed before 1st May 2026",),
        "regulation/11/b": ("row 3, 4, 5, 6 or 7", "continuous period", "period falling before 1st May 2026"),
    })
    database = review("uksi/2026/1231", "made", {
        "regulation/3": ("come into force on",),
        "regulation/3/n": ("section 92", "offences"),
        "regulation/3/q/i": ("in so far as it inserts rows 9 and 10",),
        "regulation/3/q/iii": ("in so far as it inserts a reference to row 10",),
        "regulation/3/q/v": ("in so far as it inserts a reference to row 10",),
    })
    review(RRA, AS_OF, {
        "section/98/2/b": ("offences relating to unlicensed HMOs",),
        "section/98/2/d": ("at the end of the table",),
        "section/98/3/a": ("“12 months” substitute “2 years”",),
        "section/98/4": ("in subsection (5)", "“12 months” substitute “2 years”"),
        "section/103/2": ("for subsections (1) and (2) substitute",),
        "section/104": ("after section 51 insert",),
    })
    review("ukpga/2004/34/section/72", AS_OF, {
        "section/72/1": ("not so licensed", "an offence is committed by"),
        "section/72/1/b": ("as landlord under a tenancy", "is superior"),
        "section/72/1A/a": ("having control of or managing the HMO",),
        "section/72/1A/b": ("landlord or licensor", "occupying the HMO"),
        "section/72/4/b": ("an application for a licence had been duly made",),
    })
    review(HPA, "2026-04-30", {
        "section/40/2": ("the landlord under a tenancy of housing in England",),
        "section/41/2/b": ("12 months ending with the day",),
        "section/42/5": ("12 months beginning with the day",),
        "section/44/2": ("rent paid during", "not exceeding 12 months"),
        "section/45/3": ("universal credit that the landlord received",),
        "section/46/1": ("both of the following conditions are met",),
        "section/46/3/a": ("row 1, 2, 3, 4 or 7",),
    })
    tests = {
        "section/40/1/b": ("any superior landlord",),
        "section/40/2/a": ("whether the rent was paid to", "or to another person"),
        "section/40/2A/b": ("treated for the purposes of this Chapter as let by that person",),
        "section/40/4": ("hazard on the premises let by the landlord",),
        "section/41/2/b": ("2 years ending with the day",),
        "section/41/2A": ("section 16J(1) or (2)",),
        "section/42/2/c": ("not less than 28 days",),
        "section/42/3": ("consider any representations made during the notice period",),
        "section/42/4": ("wait until the notice period has ended",),
        "section/42/5": ("2 years beginning with the day",),
        "section/43/1": ("beyond reasonable doubt", "whether or not the landlord has been convicted"),
        "section/44/2": ("in respect of the period", "not exceeding 2 years", "if the tenancy ends before that date"),
        "section/44/3/b": ("any relevant award of universal credit",),
        "section/45/3": ("received (directly or indirectly)",),
        "section/46/1": ("either of the following conditions are met",),
        "section/46/3": ("whether or not in relation to the same tenancy or housing",),
        "section/46/4A": ("section 72(1)", "same offence", "section 95(1)"),
        "section/46/5": ("by reason of exceptional circumstances",),
        "section/46A/1": ("jointly and severally liable",),
        "section/46A/2": ("rent under the same tenancy", "may not require payment"),
        "section/51A/1/b/i": ("consent or connivance", "purporting to act"),
        "section/51A/1/b/ii": ("specified offence", "attributable to any neglect"),
        "section/51A/4": ("section 1 (2)", "section 16J (2) or (3)"),
        "section/52/2": ("offset against rent",),
    }
    may = review(HPA, "2026-05-01", tests)
    require(may == review(HPA, AS_OF, tests), "The assessed text changed after 1 May")
    for version, expected in (("2026-04-30", OLD_ROWS), ("2026-05-01", MAY_ROWS), (AS_OF, MAY_ROWS)):
        rows = table_rows(sources.document(HPA, version))
        require([row[0] for row in rows] == expected, f"The table of published offence rows changed in {version}")
        documents[f"{HPA}/{version}"]["offence_rows"] = rows
    dates = {
        "originalStart": appointed_day(original["regulation/4"]),
        "banningOrderStart": appointed_day(remainder["regulation/2"]),
        "reformStart": appointed_day(appointments["regulation/3"]),
        "snapshotDay": AS_OF,
        "databaseOffenceStart": appointed_day(database["regulation/3"]),
    }
    return documents, dates


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    documents, dates = legislation(sources)
    judgments = {
        "Rakusen [2023] UKSC 9": caselaw_paragraphs(CASES, "rakusen", "uksc/2023/9", "2023-03-01", {
            "6": ("superior landlord", "assumed facts"),
            "10": ("On 27 September 2019", "control or management of an unlicensed HMO"),
            "30": ("cannot be made against a superior landlord", "immediate landlord"),
        }, args.download),
        "Moh [2024] UKUT 324 (LC)": caselaw_paragraphs(CASES, "moh", "ukut/lc/2024/324", "2024-10-18", {
            "9": ("applied for an HMO licence at 13:44",),
            "10": ("On 4 May 2023", "at 15:36"),
            "40": ("started on 5 May 2022", "4 May 2023"),
            "69": ("section 72(1) offence was 3 May 2022", "15 November 2022"),
        }, args.download),
    }
    args.output.mkdir(parents=True, exist_ok=True)
    anchor = args.output / "SourceDates.lean"
    date_claims = " ∧\n    ".join(f"{term} = {day_term(day)}" for term, day in dates.items())
    anchor.write_text("import UKLaw.Legislation.RentRepaymentOrders\n\n"
                      "open UKLaw.Legislation.RentRepaymentOrders Std.Time\n\n"
                      f"example : {date_claims} := by decide +kernel\n", encoding="utf-8")
    cases = OUTPUT / "Cases.lean"
    subprocess.run(["lake", "build", "UKLaw.Legislation.RentRepaymentOrders"], check=True)
    for proof in (anchor, cases):
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": AS_OF, "legislation": documents, "judgments": judgments, "dates": dates,
               "model_sha256": digest(MODEL), "lean_proofs": {p.name: digest(p) for p in (anchor, cases)}}
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The replay differs from the accepted sources")
    manifest_write(args.output / "sources.json", receipt)


if __name__ == "__main__":
    main()
