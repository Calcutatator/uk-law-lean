"""Verify the Dundee road order's printed terms and the mismatched effects identifier."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .instrument_dates import calendar_day
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require
from .scottish_road_replacement import CLAUSE, extract
from .secondary_effects import BASE, cohort_registrations, incoming
from .sources import CACHE, TNA, OfficialSources

WORK = CACHE / "secondary-cohort-effects/2026"
PARENT = BASE / "2026-effects"
OUTPUT = PARENT / "dundee-road-order"
MODEL = Path("UKLaw/Legislation/DundeeSpeedRestrictions.lean")
ORDER = "ssi/2026/339"
PUBLISHED_TARGET = "ssi/2026/3369"
PDF = f"{TNA}/{ORDER}/pdfs/ssi_20260339_en.pdf"


def verify(feed):
    catalogue = cohort_registrations("2026")
    require(ORDER in catalogue and PUBLISHED_TARGET not in catalogue, "The Scottish catalogue identities differ")
    p = WORK / "ssi-2026-339.pdf"
    first, following, schedule = (extract(p, n, n) for n in (1, 2, 3))
    clause = CLAUSE.search(first)
    require("2026 No. 339" in first and clause is not None and clause[1].casefold() == catalogue[ORDER]["title"].casefold(),
            "The original Dundee order differs from the catalogue")
    start, end = calendar_day(clause[2]), calendar_day(clause[3])
    require(start and end and start < str(AS_OF) < end, "The review day is outside the written window")
    require(all(v in first for v in ("Part 1 of the schedule", "speed exceeding 30", "diagram 670", "Part 2 of the schedule", "speed exceeding 40"))
            and "traffic sign of the type described in item 1 (diagram 670" in following
            and "No speed restriction imposed by this Order applies to" in following,
            "The signed restriction conditions differ")
    require(all(v in schedule for v in ("PART 1 1. That length", "2. That length", "PART 2 3. That length", "4. That length")),
            "The signed schedule has a different order of lengths")
    typo = re.search(r"\b1\. That length .*?(a total distance of 746 metres of thereby\.) 2\. That length", schedule)
    require(typo is not None and "614 metres or thereby" in schedule, "The printed distance wording differs")
    require(feed["complete"] and feed["path"] == "/changes/affected/ssi/2026/data.feed",
            "A complete pinned Scottish changes search is required")
    sources = OfficialSources(CACHE / "official", offline=True)
    effects = [r for r in incoming(sources, feed, catalogue, {"2026"}) if r["affected_act"] in (ORDER, PUBLISHED_TARGET)]
    record, = effects
    require(record["affected_act"] == PUBLISHED_TARGET and record["affecting_act"] == ORDER
            and record["affecting_label"] == "art. 1" and record["type"] == "ceases to have effect"
            and "S.S.I. 2026/339" in record["attributes"]["Notes"]
            and [stage["day"] for stage in record["stages"]] == [end], "The reported expiry record differs")
    return {"audit_day": str(AS_OF), "order": ORDER, "printed_source": PDF, "printed_sha256": digest(p),
            "opening_clause": clause[0], "start": start, "end": end, "schedule_wording": typo[1],
            "publisher_record": record, "scottish_changes_feed": feed, "model_sha256": digest(MODEL)}


def proof_source(result):
    as_of = day_term(result["audit_day"])
    return f"""import UKLaw.Legislation.DundeeSpeedRestrictions

open Std.Time UKLaw UKLaw.Legislation.DundeeSpeedRestrictions

private def period : WrittenPeriod := ⟨{day_term(result['start'])}, {day_term(result['end'])}⟩

theorem printedOrderAndFeedTargetDiffer :
    ({result['order'].rsplit('/', 1)[-1]} : Nat) ≠ {result['publisher_record']['affected_act'].rsplit('/', 1)[-1]} ∧
    period.ends = {day_term(result['publisher_record']['stages'][0]['day'])} := by decide +kernel

theorem statedLimitsNeedLocationSignAndExemptionEvidence :
    limitUnderOrder period {as_of} (some .greendykesAndKingsway) .established .ruledOut = .established 30 ∧
    limitUnderOrder period {as_of} (some .kingswayEastToPitkerro) .established .ruledOut = .established 40 ∧
    limitUnderOrder period {as_of} (some .kingswayEastToPitkerro) .ruledOut .ruledOut = .outsideRule ∧
    limitUnderOrder period {as_of} (some .kingswayEastToPitkerro) .established .established = .outsideRule ∧
    limitUnderOrder period {as_of} none .established .ruledOut = .needsEvidence .subjectMatter := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "scottish-effects.json")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    feed = json.loads(args.capture.read_bytes())
    if "feeds" in feed:
        feed, = (r for r in feed["feeds"] if r["path"] == "/changes/affected/ssi/2026/data.feed")
    result = verify(feed)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.DundeeSpeedRestrictions"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The Dundee order replay differs")
    manifest_write(args.output / "scottish-effects.json", feed)
    manifest_write(args.output / "sources.json", result)
    print("Verified the Dundee order's wording, conditions and incorrectly numbered effects record.")


if __name__ == "__main__":
    main()
