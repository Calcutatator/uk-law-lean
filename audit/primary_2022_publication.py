"""Reconcile reviewed 2022 commencement and wording discrepancies."""

import argparse
import gzip
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ROOT = Path("results/2026-12-11")
OUTPUT = ROOT / "primary-2022"
NUCLEAR = "ukpga/2022/15"
BUILDING = "ukpga/2022/30"
ENERGY = "ukpga/2023/52"
RECEIVER = "ukpga/2004/20"


def act_terms(sources, year, act, fragments):
    rows = json.loads((ROOT / f"primary-{year}" / "source-capture.json").read_bytes())["acts"]
    original, revised = (pinned(sources, rows[act][version]) for version in ("original", "dated"))
    terms = checked(original, act, fragments)
    require(terms == checked(revised, act, fragments), f"The original and revised clauses differ at {act}")
    return {"original": reference(original), "dated": reference(revised), "terms": terms,
            "assent": read_assent(original)["day"]}


def discrepancies(directory):
    ledger = directory / "stages.jsonl.gz"
    coverage = json.loads((directory / "coverage.json").read_bytes())
    require(coverage["ledger_hashes"][ledger.name] == digest(ledger), "The commencement ledger differs from its receipt")
    expected = {
        NUCLEAR: ({"section/44/2/a", "section/44/2/b", "section/44/2/d"}, "2022-06-01", "2022-05-31"),
        BUILDING: ({"section/170/3/d"}, "2022-04-28", "2022-06-28"),
    }
    results = {act: [] for act in expected}
    with gzip.open(ledger, "rt", encoding="utf-8") as file:
        for row in map(json.loads, file):
            if row["agreement"] != "dateDisagreement":
                continue
            owner, claim = row["act"], row["claim"]
            clauses, published, from_act = expected[owner]
            require(claim["clause"].removeprefix(owner + "/") in clauses and claim["day"] == published
                    and claim["quality"] == "whole" and row["reviewed_whole_dates"] == [from_act],
                    f"Unexpected commencement comparison at {claim['path']}")
            results[owner].append({"location": row["location"], **claim, "day_from_act": from_act})
    require(len(results[NUCLEAR]) == 26 and len(results[BUILDING]) == 24,
            "Unexpected number of reviewed timing discrepancies")
    return results


def title_change(sources, findings, amendment):
    before_title = "Nuclear Energy (Financing) Act 2022"
    quoted_title = "Nuclear Energy (Finance) Act 2022"
    previous = f"or section 33 of the {before_title}"
    quoted = f"or section 33 of the {quoted_title}"
    replacement = f", section 33 of the {quoted_title} or section 44 of the Energy Act 2023"
    require(previous in findings["terms"]["section/37/2"] and before_title in findings["terms"]["section/45"],
            "The original short title differs")
    require(f'for “{quoted}” substitute “{replacement}”' in amendment["terms"]["section/47/3"],
            "The 2023 amendment has changed")
    editions = {day: sources.document(RECEIVER + "/section/170", day) for day in (
        "2023-12-25", "2023-12-26", str(AS_OF),
    )}
    texts = {day: checked(capture, RECEIVER, {"section/170/1": ()})["section/170/1"]
             for day, capture in editions.items()}
    before, after = texts["2023-12-25"], texts["2023-12-26"]
    require(previous in before and quoted not in before and before.replace(previous, replacement) == after
            and after == texts[str(AS_OF)], "The dated receiver does not follow the reviewed substitution")
    notes = [text(c) for c in editions[str(AS_OF)].root.iter(LEG + "Commentary") if c.get("Type") == "F"]
    require(any("26.12.2023" in note and "s. 47(3)" in note for note in notes), "The substitution date lacks source confirmation")
    return {"editions": {day: reference(c) for day, c in editions.items()}, "texts": texts,
            "original_title": before_title, "quoted_title": quoted_title}


def verify(directory, output):
    sources = OfficialSources(CACHE / "official", offline=True)
    nuclear = act_terms(sources, 2022, NUCLEAR, {
        "section/37/2": ("Nuclear Energy (Financing) Act 2022",),
        "section/44/1/c": ("the Insolvency Act 1986 Act",),
        "section/44/1/e": ("this section",),
        "section/44/2": ("the period of 2 months beginning with the day on which this Act is passed",),
        "section/44/2/b": ("other than section 16",),
        "section/44/2/d": ("including the Schedule",),
        "section/45": ("Nuclear Energy (Financing) Act 2022",),
    })
    building = act_terms(sources, 2022, BUILDING, {
        "section/170/2": ("Parts 2 and 4",),
        "section/170/3": ("the period of two months beginning with the day on which this Act is passed",),
        "section/170/3/d": ("section 146 and Schedule 11",),
    })
    amendment = act_terms(sources, 2023, ENERGY, {
        "section/47/3": ("Nuclear Energy (Finance) Act 2022",),
    })
    dates = discrepancies(directory)
    titles = title_change(sources, nuclear, amendment)
    path = output / "CommencementPublication.lean"
    lines = ["import UKLaw.Interpretation.PrimaryCommencement", "", "open UKLaw.Interpretation.PrimaryCommencement Std.Time", ""]
    for act, facts in ((NUCLEAR, nuclear), (BUILDING, building)):
        start = day_term(dates[act][0]["day_from_act"])
        published = day_term(dates[act][0]["day"])
        assent = day_term(facts["assent"])
        witness = (f"example : readTiming .parliamentAct {assent} .commencement (.monthsFromAssent 2) = "
                   f".dated .commencement {start} ∧ ({start} : PlainDate) ≠ {published} := by decide +kernel")
        lines += [witness, ""]
    path.write_text("\n".join(lines), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return {"as_of": str(AS_OF), "nuclear": nuclear, "building": building, "amendment": amendment,
            "title_change": titles, "commencement_discrepancies": dates,
            "stage_ledger_sha256": digest(directory / "stages.jsonl.gz"),
            "proof": {"file": path.name, "sha256": digest(path)}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cohort", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    result = verify(args.cohort, args.output)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Publication findings differ from their receipt")
    json_file(args.output / "commencement-publication.json", result)
    print("Replayed the source evidence for 50 commencement discrepancies and two wording defects")


if __name__ == "__main__":
    main()
