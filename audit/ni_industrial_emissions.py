"""Verify a Northern Ireland registration with an empty catalogue title."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import HTML
from .instrument_dates import title_key
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .secondary_effects import json_gzip
from .sources import CACHE, LEG, OfficialSources

COHORT = Path("results/2026-12-11/published-inventory/secondary-archive/2005-2009")
OUTPUT = COHORT / "ni-industrial-emissions"
FORMER = "nisr/2007/245"
FIRST = "nisr/2012/453"
REPLACEMENT = "nisr/2013/160"
MODEL = Path("UKLaw/Interpretation/EventCommencement.lean")
CITATION = re.compile(r"^These Regulations may be cited as (.+?) and come into operation on (.+)\.$")


def revocation_rows(source):
    schedule, = (element for element in source.root.iter(LEG + "Schedule") if element.get("id") == "schedule-17")
    table, = schedule.iter(HTML + "table")
    rows = [tuple(text(c) for c in row) for row in table.iter(HTML + "tr")]
    require(rows[0] == ("Regulations revoked", "References", "Extent of revocation"),
            "The columns in the original statutory table differ")
    return {row[1]: row for row in rows[1:]}


def later_effects(sources, item):
    feed = feed_for(sources, item)
    return {"feed": feed, "rows": [effect_record(element, AS_OF) for *_, element in raw_effects(sources, feed)]}


def verify(sources):
    ledger = COHORT / "registrations.jsonl.gz"
    registration, = (r for r in json_gzip(ledger) if r["act"] == FORMER)
    require(registration["title"] == "", "The captured catalogue has a different title field")
    former = sources.document(FORMER, "made")
    first = sources.document(FIRST, "made")
    replacement = sources.document(REPLACEMENT, "made")
    title_clause = checked(former, FORMER, {"regulation/1": ("may be cited as", "come into operation on")})
    match = CITATION.fullmatch(title_clause["regulation/1"])
    require(match is not None, "The original citation and commencement clause differs")
    title, started_wording = match.groups()
    began, = printed_date(started_wording)
    dates = checked(replacement, REPLACEMENT, {
        "regulation/1": ("subject to Schedules 3 and 17", "come into operation on"),
        "regulation/44": ("Schedule 17 shall have effect",),
    })
    replaced, = printed_date(dates["regulation/1"])
    table1, table2 = revocation_rows(first), revocation_rows(replacement)
    table1_row, table2_row = (table["S.R.2007 No.245"] for table in (table1, table2))
    require(all(title_key(row[0]) == title_key(title) and row[2].startswith("The whole Regulations from ")
                for row in (table1_row, table2_row)),
            "The original tables identify a different title or a limited revocation")
    require(table2["S.R.2012 No.453"][2] == "The whole Regulations.", "The 2012 rule's revocation differs")
    original_plan, = printed_date(table1_row[2])
    new_ending, = printed_date(table2_row[2])
    effects = {item: later_effects(sources, item) for item in (FORMER, FIRST)}
    ended = [(item, r["affecting_act"], stage["day"]) for item, result in effects.items() for r in result["rows"]
             if r["type"] == "revoked" and r["affecting_label"] == "Sch. 17" for stage in r["stages"]]
    require(sorted(ended) == sorted([(FORMER, FIRST, original_plan), (FORMER, REPLACEMENT, new_ending),
                                    (FIRST, REPLACEMENT, replaced)]), "The recorded revocation sequence differs")
    return {"audit_day": str(AS_OF), "catalogue_registration": registration, "catalogue_ledger_sha256": digest(ledger),
            "originals": {item: reference(source) for item, source in ((FORMER, former), (FIRST, first),
                                                                       (REPLACEMENT, replacement))},
            "citation": title_clause, "replacement_clauses": dates, "recovered_title": table2_row[0],
            "table_rows": {FIRST: [table1_row], REPLACEMENT: [table2_row, table2["S.R.2012 No.453"]]},
            "start": began, "original_planned_end": original_plan, "original_authority_revoked": replaced,
            "replacement_end": new_ending, "effects": effects, "model_sha256": digest(MODEL)}


def proof_source(result):
    start = day_term(result["start"])
    plan = day_term(result["original_planned_end"])
    replaced = day_term(result["original_authority_revoked"])
    ended = day_term(result["replacement_end"])
    observed = day_term(result["audit_day"])
    return f"""import UKLaw.Interpretation.EventCommencement

open Std.Time UKLaw.Interpretation

theorem firstRevokingRuleEndedBeforeItsScheduledRevocation :
    EventCommencement.activation {plan} (some {replaced}) {observed} = .revokedBeforeStart ∧
    ({plan} : PlainDate) = {ended} ∧
    (compare ({start} : PlainDate) {replaced}).isLE = true ∧
    (compare ({replaced} : PlainDate) {ended}).isLE = true := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=True))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Interpretation.EventCommencement"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    result = json.loads(json.dumps(result))
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The industrial emissions replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Verified the missing 2007 title and the two authorities in its revocation history.")


if __name__ == "__main__":
    main()
