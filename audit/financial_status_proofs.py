"""Check the evidence readings for the financial instruments in Lean."""

import subprocess
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from itertools import batched

from .financial_repeal_proofs import lean_date
from .reul_audit import AS_OF


def start_term(start):
    match start["rule"]:
        case "namedDay":
            return f"some (.namedDay {lean_date(start['day'])})"
        case "daysAfterMaking":
            return f"some (.daysAfterMaking {lean_date(start['made'])} {start['offset']})"
        case "anchored":
            qualification = f"(madeBeforeExit {lean_date(start['made'])})" if start["anchor"] == "exitDay" else ".established"
            return f"some (.anchored ⟨.{start['anchor']}, .{start['relation']}⟩ {qualification} .ruledOut)"
        case "triggeredByFSMA2000":
            return f"some (.triggeredByFSMA2000 .{start['trigger']})"
        case "byRemainderDay":
            return f"some (.byRemainderDay {lean_date(start['earlier_day'])} {lean_date(start['day'])})"
        case "byRemainderIPCompletion":
            return f"some (.byRemainderIPCompletion {lean_date(start['earlier_day'])} {lean_date(start['made'])})"
        case "":
            return "none"
        case other:
            raise ValueError(f"Unverified start expression {other}")


def end_term(end):
    if end is None:
        return "none"
    return f"some (.{end['boundary']} {lean_date(end['day'])})"


def prove(rows, work, jobs):
    work.mkdir(parents=True, exist_ok=True)
    tasks = []
    for batch_no, batch in enumerate(batched(rows, 16), 1):
        examples = []
        for row in batch:
            start = row["whole_start"]
            theory_start = start_term(start)
            end = row["verified_whole_ending"]
            complete = str(row["receipt"]["effects"]["complete"]).lower()
            effects = ", ".join("." + key for key in sorted(row["effects_by_category"]))
            examples.append(f"example : reviewGeneral {lean_date(AS_OF)} ({theory_start}) ({end_term(end)}) "
                            f"{complete} [{effects}] = .{row['reading']} := by decide +kernel")
            if start["day"]:
                examples.append(f"example : ({theory_start} : Option WholeStart).bind WholeStart.day = "
                                f"some {lean_date(start['day'])} := by decide +kernel")
        path = work / f"FinancialStatus{batch_no:02d}.lean"
        path.write_text(
            "import UKLaw.Legislation.FinancialInstrumentReview\n"
            "open UKLaw.ExitDayCommencement UKLaw.FinancialInstrumentReview\n\n"
            + "\n\n".join(examples) + "\n",
            encoding="utf-8",
        )
        tasks.append((path, len(batch), len(examples)))

    def replay(task):
        path, rows, checks = task
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "records": rows, "proofs": checks, "sha256": sha256(path.read_bytes()).hexdigest()}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(replay, tasks))


def prove_gibraltar(expiry, work):
    edits = ",\n".join(
        f"  ⟨{lean_date(edit['begins'])}, {lean_date(edit['expires_at_end_of'])}⟩" for edit in expiry["amendments"]
    )
    path = work / "GibraltarExpiryHistory.lean"
    path.write_text(
        "import UKLaw.Legislation.GibraltarFinancialSavings\n"
        "open UKLaw.GibraltarFinancialSavings\n\n"
        f"private def fromOrders : List ExpiryExtension := [\n{edits}\n]\n\n"
        "example : annualExtensions = fromOrders := by decide +kernel\n",
        encoding="utf-8",
    )
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return {"file": path.name, "amendments": len(expiry["amendments"]), "sha256": sha256(path.read_bytes()).hexdigest()}
