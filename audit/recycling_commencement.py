"""Recheck the statutory date and the archived Finance Act 2026 feed discrepancy."""

import argparse
import gzip
import json
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .entry_and_tribunal import checked
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_assessment import OUTPUT as ASSESSMENT
from .provision_assessment import REVIEW_DAY, future_annotations
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT = "ukpga/2026/11"
OLD_ACT = "ukpga/2021/26"
SOURCE = Path("UKLaw/Legislation/RecyclingCommencement.lean")
OUTPUT = ASSESSMENT / "recycling-source-receipt.json"


def replay() -> dict:
    sources = OfficialSources(CACHE / "official", offline=True)
    clauses = {
        "section/106": ("In section 49 of FA 2021",),
        "section/106/a": ("in subsection (4), in the opening words, omit “pre-consumer plastic or”",),
        "section/106/b": ("omit subsection (5)",),
        "section/107/1": ("come into force on the day on which this Act is passed",),
        "section/107/1/b": ("section 105 so far as it confers a power to make regulations",
                            "or relates to the exercise of such a power"),
        "section/107/2": ("The following come into force on",),
        "section/107/2/a": ("section 105, so far as not brought into force by subsection (1)(b)",),
        "section/107/2/b": ("section 106.",),
    }
    original, enacted = checked(sources, ACT, ACT, "enacted", clauses)
    dated, revised = checked(sources, ACT, ACT, REVIEW_DAY, clauses)
    require(all(enacted[path] == revised[path] for path in clauses), "The Finance Act commencement wording changed")
    _, receiving = checked(sources, f"{OLD_ACT}/section/49", OLD_ACT, REVIEW_DAY, {
        "section/49/4": ("is pre-consumer plastic or post-consumer plastic",),
        "section/49/4/a": ("collected and recovered as a material input, in lieu of new primary material",),
        "section/49/4/b": ("otherwise have been disposed of as waste or used for energy recovery",),
        "section/49/5": ("does not include plastic that is reused in the same process",
                        "generated as scrap and from which it was recovered"),
        "section/49/5/a": ("recovered from waste generated in a manufacturing process",),
        "section/49/5/b": ("processed by a reprocessing facility",),
        "section/49/6": ("includes returns of plastic from the distribution chain",),
        "section/49/6/a": ("in their role as end-users of the product",),
        "section/49/6/b": ("can no longer be used for its intended purpose",),
    })
    assent = read_assent(original)["day"]
    appointed, = printed_date(enacted["section/107/2"])
    section = f"{ACT}/section/106"
    authority = f"{ACT}/section/107/2/b"
    annotation, = [n for n in future_annotations(dated, ACT)[section] if n["authority"] == authority]
    with gzip.open(ASSESSMENT / "commencement-stages.jsonl.gz", "rt", encoding="utf-8") as stream:
        effect, = [row for line in stream if (row := json.loads(line)).get("claim", {}).get("path") == section
                   and row["claim"]["clause"] == authority]
    require(effect["agreement"] == "dateDisagreement" and effect["claim"]["day"] == assent
            and effect["reviewed_whole_dates"] == [appointed] and annotation["day"] == appointed,
            "The Finance Act feed discrepancy differs from the checked evidence")
    source = SOURCE.read_text(encoding="utf-8")
    for name, day in (("financeActAssent", assent), ("ordinaryChangeDay", appointed)):
        require(f"def {name} : PlainDate := {day_term(day)}" in source, f"Lean constant differs for {name}")
    return {"as_of": REVIEW_DAY, "official_xml": sources.used, "assent": assent,
            "statutory_day": appointed, "published_annotation": annotation, "effect_record": effect,
            "statutory_words": {path: enacted[path] for path in clauses},
            "receiving_words": {path: text for path, text in receiving.items()
                                if path.startswith(("section/49/4", "section/49/5", "section/49/6"))},
            "commencement_stage_ledger_sha256": digest(ASSESSMENT / "commencement-stages.jsonl.gz"),
            "lean_sha256": digest(SOURCE)}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = replay()
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "Finance commencement source receipt differs")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    json_file(args.output, result)
    print("Checked Finance Act section 106, its receiving wording, and the contradictory feed record")


if __name__ == "__main__":
    main()
