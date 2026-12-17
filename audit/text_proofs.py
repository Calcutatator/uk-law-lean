"""Check every bulk text-rule match in Lean, retaining the exact extraction ledger."""

import argparse
import csv
import gzip
import io
import os
import re
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from itertools import batched
from pathlib import Path
from tempfile import TemporaryDirectory

import duckdb

from .bulk import json_file
from .bulk_inputs import digest
from .bulk_proofs import LEAN_ROOT, VERSION, check, lean_list
from .bulk_text import DATE, MONTHS
from .certificates import lean_value


def encoded_check(kind: str, token: str, detail: str, other: str) -> str:
    if kind in {"repeated_word", "repeated_pair"}:
        words = re.findall(r"[A-Za-z]+", token.casefold())
        if not words or detail != words[0] or (kind == "repeated_pair" and (len(words) != 4 or other != words[1])):
            raise ValueError(f"Word extraction differs for {token!r}")
        return (".repeatedWord " if kind == "repeated_word" else ".repeatedPair ") + lean_value(words)
    match = DATE.fullmatch(token)
    if match is None:
        raise ValueError(f"Unrecognised date token {token!r}")
    day, month, year = int(match["day"]), MONTHS[match["month"].casefold()], match["year"]
    encoded = f"{year or '2000'}-{month:02}-{day:02}"
    if encoded != detail:
        raise ValueError(f"Date extraction differs for {token!r}: {encoded} != {detail}")
    if kind == "impossible_date":
        return f".calendar {day} {month} " + (f"(some {int(year)})" if year else "none")
    if kind == "deadline_before_recorded_date" and year:
        recorded = date.fromisoformat(other)
        return f".beforeRecordedDate ⟨{int(year)}, {month}, {day}⟩ ⟨{recorded.year}, {recorded.month}, {recorded.day}⟩"
    raise ValueError(f"Unrecognised text rule {kind}")


def run(database: Path, output: Path, jobs: int):
    output.mkdir(parents=True, exist_ok=True)
    rules = LEAN_ROOT / "ReviewedRules.lean"
    receipt = output / "coverage.json"
    receipt.unlink(missing_ok=True)
    with TemporaryDirectory(prefix="text-proofs-", dir=output) as temp:
        folder = Path(temp).resolve()
        env = os.environ | {"LEAN_PATH": str(folder), "LEAN_NUM_THREADS": "1"}
        subprocess.run(["lean", VERSION, "-o", str(folder / "ReviewedRules.olean"), str(rules)], env=env, check=True)
        counts: Counter[str] = Counter()
        ledger = folder / "all-text-leads.csv.gz"
        modules = []
        with (duckdb.connect(str(database), read_only=True, config={"threads": 2}) as con,
              ledger.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as zipped,
              io.TextIOWrapper(zipped, encoding="utf-8", newline="") as handle):
            writer = csv.writer(handle)
            fields = ("source", "act", "origin", "kind", "context", "token", "detail", "other", "excerpt")
            writer.writerow(("batch", "position", *fields))
            rows = con.execute(f"select {', '.join(fields)} from anomalies order by all").fetchall()
            for idx, batch in enumerate(batched(rows, 300)):
                path = folder / f"TextBatch{idx:04}.lean"
                checks = []
                for position, row in enumerate(batch):
                    source, act, origin, kind, context, token, detail, other, snippet = row
                    writer.writerow((idx, position, *row))
                    checks.append(encoded_check(kind, token, detail, other))
                    counts[kind] += 1
                path.write_text("import ReviewedRules\nopen UKAudit\nset_option maxRecDepth 8192\n"
                                "set_option maxHeartbeats 0\n\n"
                                f"def observations : List TextCheck := {lean_list(checks)}\n"
                                f"theorem allMatches : (observations.map TextCheck.isLead) = "
                                f"List.replicate {len(batch)} true := by decide +kernel\n", encoding="utf-8")
                modules.append(path)
        if sum(counts.values()) != len(rows):
            raise ValueError("The text proof ledger did not cover all recorded matches")
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            list(pool.map(lambda p: check(p, env), modules))
        out_lean = output / "lean"
        out_lean.mkdir(exist_ok=True)
        for stale in out_lean.glob("TextBatch*.lean"):
            stale.unlink()
        for path in modules:
            path.replace(out_lean / path.name)
        ledger.replace(output / ledger.name)
        summary = {"lean": VERSION.removeprefix("+"), "occurrences_checked": sum(counts.values()),
                   "counts": dict(counts), "theorems_checked": len(modules), "rules_sha256": digest(rules),
                   "ledger_sha256": digest(output / ledger.name),
                   "proof_modules_sha256": {path.name: digest(out_lean / path.name) for path in modules}}
        json_file(receipt, summary)
        print(f"Lean checked {sum(counts.values()):,} text-rule matches", flush=True)
        return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", required=True, type=Path)
    parser.add_argument("--jobs", type=int, default=3)
    args = parser.parse_args()
    run(args.run / "corpus.duckdb", args.run / "text-check", args.jobs)


if __name__ == "__main__":
    main()
