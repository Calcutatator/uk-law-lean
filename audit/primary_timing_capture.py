"""Verify primary timing clauses from a captured annual cohort."""

import argparse
import json
from collections import Counter
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import check_cohort_assents, primary_readings
from .primary_cohort_sources import CATALOGUE, catalogue
from .primary_commencement import AS_OF, prove
from .primary_lifecycle import legal_defaults
from .provision_assessment import pinned
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources

PRIMARY_2021 = Path("results/2026-12-11/primary-2021")
PARSER = Path("audit/primary_cohort.py")
TIMING_SOURCES = tuple(map(Path, (
    "audit/primary_commencement.py", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Interpretation/Periods.lean",
)))


def verify(capture, proof_output, event_path=None):
    manifest = json.loads(capture.read_bytes())
    owners = catalogue(manifest["year"])
    require(manifest["audit_date"] == str(AS_OF) and manifest["catalogue_sha256"] == digest(CATALOGUE)
            and {row["act"] for row in owners} == manifest["acts"].keys(), "Source cohort differs from the catalogue")
    sources = OfficialSources(CACHE / "official", offline=True)
    defaults = legal_defaults(sources)
    events = json.loads(event_path.read_bytes()) if event_path else {}
    assent_dependencies = check_cohort_assents(manifest["year"], events)
    if event_path:
        require(bool(assent_dependencies), "The timing review receipt has no assent evidence")
    cases, acts = [], {}
    is_2013 = manifest["year"] == 2013
    if is_2013:
        from . import church_appointments_2013
        from . import reviewed_timing_2013 as reviewed
        scottish = {}
        assent_dependencies = (*assent_dependencies, *reviewed.SOURCES)
    for row in owners:
        owner = row["act"]
        record = manifest["acts"][owner]
        pinned(sources, {"url": row["source_url"], "sha256": row["source_sha256"]})
        original = pinned(sources, record["original"])
        dated = pinned(sources, record["dated"]) if record.get("dated", {}).get("sha256") else None
        act_cases = []
        if is_2013 and owner in reviewed.ORIGINALS:
            timing = reviewed.readings(owner, original, sources, defaults, act_cases, scottish)
        else:
            timing, *_ = primary_readings(owner, original, dated, provisions(original), sources, defaults, act_cases,
                                          assent_review=events.get("assents", {}).get(owner))
        if is_2013 and owner in reviewed.ADDITIONAL:
            reviewed.refine(owner, original, timing, defaults, act_cases, sources)
        cases.extend(act_cases)
        acts[owner] = timing
    counts = Counter(":".join(outcome[:2]) if outcome[0] == "dated" else outcome[0] for *_, outcome in cases)
    result = {"as_of": str(AS_OF), "year": manifest["year"], "registrations": len(owners), "counts": dict(counts),
              "default_readings": sum(rule.timing == "statutoryDefault" for _, _, rule, _ in cases),
              "acts": acts, "proofs": prove(cases, proof_output), "source_capture_sha256": digest(capture),
              "source_hashes": sources.used, "parser_sha256": digest(PARSER),
              "timing_source_hashes": {str(path): digest(path) for path in (*TIMING_SOURCES, *assent_dependencies)}}
    if is_2013:
        result["effect_inventory"] = reviewed.effect_inventory(sources, acts)
        result["church_review"], church_proof = church_appointments_2013.check(sources, acts, proof_output)
        require(set(result["effect_inventory"]["other_cited_authorities"]) == set(result["church_review"]["as_made"]),
                "Additional external appointing authorities need review")
        result["proofs"].append(church_proof)
        result["boundary_review"], conditional_proof = reviewed.boundary_review(sources, acts, proof_output)
        result["proofs"].append(conditional_proof)
        result["scottish_assent_review"] = scottish
        result["proofs"].append(reviewed.scotland.prove(scottish, proof_output))
    if event_path:
        result["event_receipt_sha256"] = digest(event_path)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=PRIMARY_2021 / "primary-sources.json")
    parser.add_argument("--events", type=Path, help="reviewed assent receipt for the cohort")
    parser.add_argument("--output", type=Path, default=PRIMARY_2021 / "primary-timing")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="primary-timing-", dir=args.output.parent) as temp:
        work = Path(temp)
        receipt = verify(args.capture, work, args.events)
        receipt = json.loads(json.dumps(receipt))
        require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The primary timing replay differs")
        for proof in receipt["proofs"]:
            copy2(work / proof["file"], args.output / proof["file"])
        json_file(args.output / "coverage.json", receipt)
    print(f"Checked {sum(receipt['counts'].values())} timing readings across {receipt['registrations']} primary registrations")


if __name__ == "__main__":
    main()
