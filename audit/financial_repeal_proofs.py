"""Replay scope, timing and repeal exceptions for the financial appointments."""

import json
import subprocess
from concurrent.futures import ThreadPoolExecutor
from datetime import date, timedelta
from hashlib import sha256
from itertools import batched
from pathlib import Path

from .reul_audit import AS_OF


def lean_date(day):
    day = date.fromisoformat(day) if isinstance(day, str) else day
    return f"⟨{day.year}, {day.month}, {day.day}, by decide +kernel⟩"


def scope_term(row):
    if row["scope"] == "whole":
        return ".whole"
    paths = json.dumps(row["paths"])
    if row["scope"] == "except":
        return f".except {paths}"
    if row["scope"] == "only":
        fragments = json.dumps([f["path"] for f in row["fragments"]])
        return f".only {paths} {fragments}"
    raise ValueError(f"No formal scope for {row['order']} {row['address']}")


def before_after(row):
    day = date.fromisoformat(row["day"])
    if row["prior_omission_day"]:
        omitted = date.fromisoformat(row["prior_omission_day"])
        return omitted - timedelta(days=1), ".withdrawnBeforeAppointment"
    if row["qualifier"] == "remaining":
        return day - timedelta(days=1), ".needsEarlierScope"
    return day - timedelta(days=1), ".revokesUnit" if row["scope"] == "whole" else ".revokesPartOfUnit"


def remainder_proofs(name, row, by_address):
    earlier = [by_address[(ref["order"], ref["address"])] for ref in row["preceding_appointments"]]
    terms = [f"({scope_term(previous)})" for previous in earlier]
    prior = f"([{', '.join(terms)}] : List RevocationScope)"
    first_earlier_path = next(path for previous in earlier for path in previous["paths"])
    return [
        (
            f"example : {name}.effectAt {name}.startDay wholeInstrument "
            f"(combinePriorCoverage ({prior}.map (·.select wholeInstrument))) = .revokesPartOfUnit := by decide +kernel"
        ),
        (
            f"example : let unit : UnitQuery := ⟨{json.dumps(first_earlier_path)}, [], true⟩; "
            f"{name}.effectAt {name}.startDay unit (combinePriorCoverage ({prior}.map (·.select unit))) = "
            ".alreadyRevoked := by decide +kernel"
        ),
    ]


def verify_appointments(rows, work: Path, jobs: int):
    work.mkdir(parents=True, exist_ok=True)
    by_address = {(row["order"], row["address"]): row for row in rows}
    batches = []
    for batch_no, batch in enumerate(batched(rows, 16), 1):
        definitions, proofs = [], []
        for n, row in enumerate(batch, 1):
            name = f"entry{n}"
            before, after = before_after(row)
            omitted = row["prior_omission_day"]
            removed = f"some {lean_date(omitted)}" if omitted else "none"
            definitions.append(
                f"private def {name} : Appointment := "
                f"⟨{lean_date(row['day'])}, {scope_term(row)}, "
                f"{str(row['qualifier'] == 'remaining').lower()}, {removed}⟩"
            )
            after_as_of = ".beforeAppointment" if date.fromisoformat(row["day"]) > AS_OF else after
            proofs.extend([
                f"example : {name}.effectAt {lean_date(before)} wholeInstrument = .beforeAppointment := by decide +kernel",
                f"example : {name}.effectAt {name}.startDay wholeInstrument = {after} := by decide +kernel",
                f"example : {name}.effectAt currentReview wholeInstrument = {after_as_of} := by decide +kernel",
            ])
            if row["paths"]:
                local = "outsideAppointment" if row["scope"] == "except" else "revokesUnit"
                if row["qualifier"] == "remaining":
                    local = "needsEarlierScope"
                proofs.append(
                    f"example : ({json.dumps(row['paths'])} : List Location).all (fun unit => "
                    f"{name}.effectAt {name}.startDay ⟨unit, [], true⟩ == .{local}) = true := by decide +kernel"
                )
            for fragment in row["fragments"]:
                local = json.dumps(fragment["path"])
                proofs.append(
                    f"example : {name}.effectAt {name}.startDay ⟨{local}, [], true⟩ = "
                    ".revokesPartOfUnit := by decide +kernel"
                )
            if row["qualifier"] == "remaining":
                proofs.extend(remainder_proofs(name, row, by_address))
        path = work / f"Revocations{batch_no:02d}.lean"
        path.write_text(
            "import UKLaw.Legislation.FinancialServicesRevocations\n"
            "open UKLaw.AssimilatedLaw UKLaw.FinancialServicesRevocations\n\n"
            + "\n\n".join(definitions + proofs) + "\n",
            encoding="utf-8",
        )
        batches.append((path, len(batch), len(proofs)))

    def check(info):
        path, count, proofs = info
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "records": count, "proofs": proofs, "sha256": sha256(path.read_bytes()).hexdigest()}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(check, batches))
