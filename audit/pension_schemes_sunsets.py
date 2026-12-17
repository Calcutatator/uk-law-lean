"""Verify the timing and report requirements in the Pension Schemes Act 2026."""

import argparse
import json
import re
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain, render
from .entry_and_tribunal import checked
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

ACT = "ukpga/2026/22"
RECEIVING = "ukpga/2008/30"
MODEL = Path("UKLaw/Legislation/PensionSchemesSunsets.lean")
OUTPUT = Path("results/2026-12-11/primary-lifecycle/pension-schemes-sources.json")


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    amendment = {
        "section/40/12": ("After section 28 insert",),
        "section/40/16": ("repealed at the end of the period of 5 years", "paragraphs (a) and (b) come into force"),
        "section/40/16/a": ("paragraph (d) of Condition 1 in section 20(1A)",),
        "section/40/16/b": ("section 26(7C)(b)",),
        "section/40/17": ("repealed at the end of 2035",),
        "section/40/19": ("In consequence of the repeals under subsection (17), at the end of 2035",),
        "section/40/20": ("make transitional or saving provision in connection with any repeal or amendment",),
        "section/40/21": ("repealed under section 133(6)", "may by regulations amend"),
        "section/133/4/c/i": ("in respect of the insertion of section 28K", "the day on which this Act is passed"),
        "section/133/4/c/ii": ("remaining provisions of Chapter 3", "Secretary of State may by regulations appoint"),
        "section/133/5": ("may not provide for the following to come into force before", "other provision related"),
        "section/133/5/a": ("insertion of Condition 1 in section 20(1A)",),
        "section/133/5/b": ("insertion of section 26(7A)",),
        "section/133/6": ("has not been brought into force before the end of 2032", "in respect of the insertion"),
        "section/133/6/a": ("Condition 2 in section 20(1A)",),
        "section/133/6/b": ("subsection (7B) in section 26",),
    }
    original, enacted = checked(sources, ACT, ACT, "enacted", amendment)
    _, dated = checked(sources, ACT, ACT, str(AS_OF), amendment)
    require(all(enacted[clause] == dated[clause] for clause in amendment), "A pension timing clause changed")
    _, report = checked(sources, RECEIVING + "/section/28K", RECEIVING, str(AS_OF), {
        "section/28K/1": ("The Secretary of State must prepare and publish a report", "effects of consolidation on innovation",
                          "relevant Master Trusts and group personal pension schemes"),
        "section/28K/3": ("The Pensions Regulator and the FCA must provide such information and assistance",
                          "as the Secretary of State may require for the purposes of the report"),
        "section/28K/4": ("before the end of the period of", "beginning with the day on which this section comes into force"),
        "section/28K/5": ("with one or more other schemes",),
    })
    section40, = [node for node in original.root.iter(LEG + "P1")
                  if node.get("IdURI", "").endswith(f"{ACT}/section/40")]
    inserted, = [p for quote in section40.iter(LEG + "BlockAmendment") for p in quote.iter(LEG + "P1")
                 if p.findtext(LEG + "Pnumber") == "28K"]
    require([plain(render(node)[0]) for node in inserted.iter(LEG + "Text")] == list(report.values()),
            "The inserted reporting rule differs from the dated receiving text")
    start = read_assent(original)["day"]
    earliest, = printed_date(enacted["section/133/5"])
    months = re.search(r"period of (\d+) months", report["section/28K/4"])
    asset_cutoff = re.search(r"end of (\d{4})", enacted["section/133/6"])
    later_repeal = re.search(r"end of (\d{4})", enacted["section/40/17"])
    require(months is not None and asset_cutoff is not None and later_repeal is not None, "A timing expression changed")
    days = {"assent": start, "earliestScaleAppointment": earliest, "assetAppointmentLastDay": f"{asset_cutoff[1]}-12-31",
            "assetRepealLastDay": f"{later_repeal[1]}-12-31"}
    lean = MODEL.read_text(encoding="utf-8")
    require(all(f"def {name} : PlainDate := {day_term(day)}" in lean for name, day in days.items())
            and f"def reportMonths : Nat := {months[1]}" in lean, "The Lean date constants differ")
    return {"as_of": str(AS_OF), "amending_clauses": {p: enacted[p] for p in amendment},
            "receiving_section_28K": report, "dates": days, "report_period_months": int(months[1]),
            "official_xml": sources.used, "lean_sha256": digest(MODEL)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = evidence()
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The pension timing receipt differs")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    json_file(args.output, result)
    print("Checked the pension reporting obligation and four separate timing rules")


if __name__ == "__main__":
    main()
