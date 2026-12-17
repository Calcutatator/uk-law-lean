"""Verify the impossible Biggar road-order date and its printed replacement."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .instrument_dates import DAY, calendar_day, title_key
from .primary_cohort_sources import manifest_write
from .provision_commencement import day_term
from .recovered_appointments import require
from .secondary_effects import OUTPUT as EFFECTS, json_gzip
from .sources import CACHE, TNA

OUTPUT = EFFECTS / "biggar-road-orders"
WORK = CACHE / "scottish-road-replacement"
FORMER = "ssi/2025/399"
REPLACEMENT = "ssi/2025/411"
CLAUSE = re.compile(rf"\b1\.\s+This Order may be cited as (.+?), comes into force on ({DAY}) "
                    rf"and ceases to have effect on ({DAY})\.", re.I)


def extract(pdf: Path, first: int, last: int):
    return plain(subprocess.check_output(
        ["pdftotext", "-layout", "-f", str(first), "-l", str(last), str(pdf), "-"], text=True
    ))


def printed_order(number):
    item = f"ssi/2025/{number}"
    pdf = WORK / f"scottish-2025-{number}.pdf"
    first = extract(pdf, 1, 1)
    require(f"2025 No. {number}" in first and "A702 Trunk Road (Biggar)" in first,
            f"The first page identity differs at {item}")
    clause = CLAUSE.search(first)
    require(clause is not None, f"Original article 1 is absent from {item}")
    url = f"{TNA}/{item}/pdfs/ssi_2025{number:04}_en.pdf"
    require(calendar_day(clause[2]) and calendar_day(clause[3]), f"Unsupported date at {item}")
    return {"item": item, "url": url, "sha256": digest(pdf), "article_1": clause[0], "title": clause[1],
            "commencement": calendar_day(clause[2]), "cessation": calendar_day(clause[3])}


def verify():
    former, revised = printed_order(399), printed_order(411)
    revocation = extract(WORK / "scottish-2025-411.pdf", 2, 2)
    match = re.search(r"4\.\s+The (.+?)\s*\(b\)\s+is revoked\.", revocation)
    require(match is not None and title_key(match[1]) == title_key(former["title"])
            and "(b) S.S.I. 2025/399" in revocation, "The original revocation does not identify the earlier order")
    require(former["commencement"] == revised["commencement"] == "2025-12-31"
            and former["cessation"] == "2025-01-02" and revised["cessation"] == "2026-01-02",
            "The original and replacement dates differ from the checked readings")
    ledger = EFFECTS / "incoming-effects.jsonl.gz"
    effects = [e for e in json_gzip(ledger) if e["affected_act"] in {FORMER, REPLACEMENT}]
    ended, = (e for e in effects if e["affected_act"] == FORMER and e["affecting_act"] == REPLACEMENT
              and e["type"] == "revoked" and e["affecting_label"] == "art. 4")
    require(any(s["day"] == revised["commencement"] for s in ended["stages"]),
            "The published date does not match the revoking authority")
    require(any(ref["attributes"].get("Missing") == "true" for ref in ended["affecting_refs"]),
            "The publisher no longer marks the article unavailable")
    require(not any(e["affected_act"] == REPLACEMENT and e["affecting_act"] != REPLACEMENT for e in effects),
            "The replacement has later recorded effects")
    return {"former": former, "replacement": revised, "revocation_wording": match[0],
            "revocation_page": 2, "publisher_record": ended, "effect_ledger_sha256": digest(ledger)}


def proof_source(result):
    old, new = (result[key] for key in ("former", "replacement"))
    former_start, previous_end = (day_term(old[k]) for k in ("commencement", "cessation"))
    replacement_start, revised_end = (day_term(new[k]) for k in ("commencement", "cessation"))
    return f"""import UKLaw.Interpretation.EventCommencement

open Std.Time UKLaw.Interpretation

theorem earlierOrderHasNoDayWithinBothWrittenBounds (day : PlainDate) :
    ¬ InstrumentDates.betweenWrittenDays {former_start} {previous_end} day := by
  apply InstrumentDates.reversedWrittenDaysAdmitNoCandidate
  decide +kernel

example : EventCommencement.activation {former_start} (some {replacement_start})
      {replacement_start} = .sameDaySequenceUnknown ∧
    InstrumentDates.betweenWrittenDays {replacement_start} {revised_end}
      ⟨2026, 1, 1, by decide +kernel⟩ := by
  unfold InstrumentDates.betweenWrittenDays
  decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify()
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Interpretation.EventCommencement"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The printed road order evidence differs")
    manifest_write(args.output / "sources.json", result)
    print("Verified the reversed dates in the earlier Biggar order and the printed revocation.", flush=True)


if __name__ == "__main__":
    main()
