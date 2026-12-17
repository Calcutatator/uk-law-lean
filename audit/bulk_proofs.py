"""Generate and run Lean kernel checks for every classified bulk target."""

import argparse
import csv
import gzip
import io
import json
import os
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from hashlib import sha256
from itertools import batched
from pathlib import Path
from tempfile import TemporaryDirectory

import duckdb

from .bulk import json_file
from .bulk_inputs import digest
from .sources import CACHE, SNAPSHOT

VERSION = "+leanprover/lean4:v4.33.1"
CHUNK = 300
BATCHES_PER_FILE = 12
OUTCOMES = {
    "indexed": "indexed",
    "placeholder": "placeholder",
    "nested_unchecked": "nestedUnchecked",
    "absent_in_index": "absentInIndex",
    "no_index_for_kind": "noIndexForKind",
}
LEAN_ROOT = Path(__file__).resolve().parent


def tree(entries: list[tuple[int, int]]) -> str:
    if not entries:
        return ".empty"
    middle = len(entries) // 2
    key, value = entries[middle]
    return f".entry ({tree(entries[:middle])}) {key} {value} ({tree(entries[middle + 1:])})"


def lean_list(items) -> str:
    return "[\n" + ",\n".join(f"  {item}" for item in items) + "\n]"


def render_tree(rows, inventory: dict[str, int], scopes: set[tuple[str, str]], ledger, batch: int) -> str:
    scope_keys = {(act, kind): f"!{act}/{kind}" for _, act, _, kind, _, _ in rows if act and kind}
    names = {path for target, _, parent, _, _, _ in rows for path in (target, parent) if path}
    names.update(scope_keys.values())
    indices = {name: key for key, name in enumerate(sorted(names), 1)}
    by_id = [(key, inventory[name]) for name, key in indices.items() if name in inventory]
    by_id.extend((indices[name], 1) for scope, name in scope_keys.items() if scope in scopes)
    queries, expected = [], []
    weighted: Counter[str] = Counter()
    for target, act, parent, kind, count, outcome in rows:
        target_key = indices[target]
        top_key = indices[parent] if parent and parent != target else 0
        # A top-level miss still uses its own URI as the checked top-level position.
        if parent == target:
            top_key = target_key
        scope_key = indices.get(scope_keys.get((act, kind), ""), 0)
        queries.append(f"⟨{target_key}, {top_key}, {scope_key}, {count}⟩")
        weighted[outcome] += count
        if outcome != "indexed":
            expected.append(f"({target_key}, .{OUTCOMES[outcome]})")
    values = dict(by_id)
    ledger.writerows((batch, key, name, values.get(key, 0)) for name, key in indices.items())
    totals = "(" + ", ".join(str(weighted[outcome]) for outcome in OUTCOMES) + ")"
    return (
        f"namespace Batch{batch}\n"
        f"def inventory : Inventory := {tree(sorted(by_id))}\n\n"
        f"def queries : List Query := {lean_list(queries)}\n\n"
        f"theorem ordered : inventory.ordered 0 {len(indices) + 1} = true := by decide +kernel\n"
        f"theorem exactIssues : issues inventory queries = {lean_list(expected)} := by decide +kernel\n"
        f"theorem counts : weightedCounts inventory queries = {totals} := by decide +kernel\n"
        f"end Batch{batch}\n\n"
    )


def render_packed(rows, inventory: dict[str, int], scopes: set[tuple[str, str]], ledger, batch: int) -> str:
    observations = [0] * 5
    expected: Counter[str] = Counter()
    masks: Counter[str] = Counter()
    weights = []
    for position, (target, act, top, kind, count, outcome) in enumerate(rows):
        exact = inventory.get(target, 0)
        ancestor = inventory.get(top, 0) if top != target else 0
        covered = bool(top and (act, kind) in scopes)
        bit = 1 << position
        for field, yes in enumerate((exact == 1, exact == 2, ancestor == 1, ancestor == 2, covered)):
            if yes:
                observations[field] |= bit
        masks[outcome] |= bit
        expected[outcome] += count
        weights.append(str(count))
        ledger.writerow((batch, position, target, top, act, kind, count, exact, ancestor, int(covered)))
    facts = ", ".join(map(str, observations))
    disposition = ", ".join(str(masks[outcome]) for outcome in OUTCOMES)
    totals = ", ".join(str(expected[outcome]) for outcome in OUTCOMES)
    size = len(rows)
    return (
        f"namespace Batch{batch}\n"
        f"def facts : Observations := ⟨{facts}⟩\n"
        f"def weights : List Nat := {lean_list(weights)}\n"
        f"def expected : Dispositions := ⟨{disposition}⟩\n"
        f"theorem bounded : facts.inRange {size} = true := by decide +kernel\n"
        f"theorem exactSets : classify facts {size} = expected := by decide +kernel\n"
        f"theorem counts : weightedCounts expected weights = ({totals}) := by decide +kernel\n"
        f"end Batch{batch}\n\n"
    )


def render_indexed(rows, inventory: dict[str, int], scopes: set[tuple[str, str]], ledger, batch: int) -> str:
    """Use a URI-keyed inventory and proof of the actual lookup for every target."""
    names = {path for target, _, parent, _, _, _ in rows for path in (target, parent) if path}
    scope_keys = {(act, kind): f"!{act}/{kind}" for _, act, top, kind, _, _ in rows if top and act and kind}
    names.update(scope_keys.values())
    indices = {name: key for key, name in enumerate(sorted(names), 1)}
    present = placeholders = indexed_scopes = 0
    records = {name: inventory.get(name, 0) for name in names}
    for pair, name in scope_keys.items():
        if pair in scopes:
            records[name] = 3
    for name, key in indices.items():
        value = records[name]
        if value == 1:
            present |= 1 << key
        elif value == 2:
            placeholders |= 1 << key
        elif value == 3:
            indexed_scopes |= 1 << key
        ledger.writerow((batch, "key", key, name, value, "", "", ""))
    totals: Counter[str] = Counter()
    masks: Counter[str] = Counter()
    queries = []
    for position, (target, act, top, kind, count, outcome) in enumerate(rows):
        target_key = indices[target]
        parent_key = indices.get(top, 0) if top != target else 0
        scope_key = indices.get(scope_keys.get((act, kind), ""), 0) if top else 0
        queries.append(f"⟨{target_key}, {parent_key}, {scope_key}, {count}⟩")
        masks[outcome] |= 1 << position
        totals[outcome] += count
        ledger.writerow((batch, "query", position, target_key, parent_key, scope_key, count, outcome))
    dispositions = ", ".join(str(masks[outcome]) for outcome in OUTCOMES)
    counts = ", ".join(str(totals[outcome]) for outcome in OUTCOMES)
    return (
        f"namespace Batch{batch}\n"
        f"def inventory : InventoryBits := ⟨{present}, {placeholders}, {indexed_scopes}⟩\n"
        f"def queries : List Lookup := {lean_list(queries)}\n"
        f"def expected : Dispositions := ⟨{dispositions}⟩\n"
        f"theorem validInventory : inventory.valid {len(indices) + 1} = true := by decide +kernel\n"
        f"theorem validQueries : Lookup.validList {len(indices) + 1} queries 0 = true := by decide +kernel\n"
        f"theorem exactSets : classify (observe inventory queries) {len(rows)} = expected := by decide +kernel\n"
        f"theorem counts : weightedCounts expected (queries.map Lookup.weight) = ({counts}) := by decide +kernel\n"
        f"end Batch{batch}\n\n"
    )


def generate(run: Path, destination: Path, packed: bool, indexed: bool = False) -> tuple[list[Path], int, int]:
    module = "PackedRules" if packed else "CorpusRules"
    render = render_indexed if indexed else (render_packed if packed else render_tree)
    with duckdb.connect(str(run / "corpus.duckdb"), read_only=True, config={"threads": 2}) as con:
        inventory = dict(con.execute("""
            select path, status from inventory union all select act, 1 from catalogue
        """).fetchall())
        scopes = set(con.execute("select act, kind from scopes").fetchall())
        cursor = con.execute("select target, act, ancestor, kind, occurrences, outcome from outcomes order by target")
        files = []
        obligations = target_count = occurrence_count = 0
        with (
            (destination / "keys.csv.gz").open("wb") as raw,
            gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as zipped,
            io.TextIOWrapper(zipped, encoding="utf-8", newline="") as handle,
        ):
            ledger = csv.writer(handle)
            if indexed:
                ledger.writerow(("batch", "row_type", "index", "uri_or_target_rank",
                                 "inventory_value_or_ancestor_rank", "scope_rank", "occurrences", "outcome"))
            elif packed:
                ledger.writerow(("batch", "position", "target", "top_level", "act", "division", "occurrences",
                                 "exact_inventory_value", "ancestor_inventory_value", "has_scope"))
            else:
                ledger.writerow(("batch", "key", "uri_or_scope", "inventory_value"))
            for batches in batched(iter(lambda: cursor.fetchmany(CHUNK), []), BATCHES_PER_FILE):
                group = []
                for rows in batches:
                    group.append(render(rows, inventory, scopes, ledger, obligations))
                    target_count += len(rows)
                    occurrence_count += sum(row[4] for row in rows)
                    obligations += 1
                path = destination / f"Check{len(files):05}.lean"
                path.write_text(
                    f"import {module}\n\nopen UKAudit\nset_option maxRecDepth 8192\n"
                    "set_option maxHeartbeats 0\n\n" + "".join(group), encoding="utf-8",
                )
                files.append(path)
    return files, target_count, occurrence_count


def check(path: Path, env: dict[str, str]) -> None:
    result = subprocess.run(["lean", VERSION, "-j1", str(path)], env=env,
                            capture_output=True, text=True, check=False)
    if result.returncode or result.stdout.strip() or result.stderr.strip():
        raise RuntimeError(f"Lean verification returned {result.returncode} for {path.name}\n{result.stdout}{result.stderr}")


def run_proofs(run: Path, jobs: int, packed: bool = True, indexed: bool = False) -> None:
    if indexed and not packed:
        raise ValueError("The indexed checker uses PackedRules")
    scan_path = run / "scan-coverage.json"
    scan_data = scan_path.read_bytes()
    scan_sha = sha256(scan_data).hexdigest()
    coverage = json.loads(scan_data)
    inputs = run / "stage-sources.json"
    input_sha = digest(inputs) if inputs.exists() else None
    proof_status = run / "proof-coverage.json"
    proof_status.unlink(missing_ok=True)
    rules = "PackedRules" if packed else "CorpusRules"
    rules_path = LEAN_ROOT / f"{rules}.lean"
    with TemporaryDirectory(prefix="proofs-", dir=run) as temp:
        scratch = Path(temp).resolve()
        paths, targets, occurrences = generate(run, scratch, packed, indexed)
        if targets != sum(row["targets"] for row in coverage["classified_targets"]):
            raise ValueError("Lean input does not cover every classified target")
        if occurrences != coverage["reference_occurrences"] - coverage["unresolved_occurrences"]:
            raise ValueError("Lean input does not cover every resolved occurrence")
        env = os.environ | {"LEAN_PATH": str(scratch), "LEAN_NUM_THREADS": "1"}
        subprocess.run(["lean", VERSION, "-o", str(scratch / f"{rules}.olean"),
                        str(rules_path)], env=env, check=True)
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            for idx, future in enumerate(as_completed([pool.submit(check, path, env) for path in paths]), 1):
                future.result()
                if idx % 20 == 0 or idx == len(paths):
                    print(f"{idx}/{len(paths)} Lean modules checked", flush=True)
        by_file = {path.name: digest(path) for path in paths}
        batch_count = (targets + CHUNK - 1) // CHUNK
        if digest(scan_path) != scan_sha or (input_sha is not None and digest(inputs) != input_sha):
            raise ValueError(f"Scan or staged inputs changed during verification of {run}")
        destination = run / "lean"
        destination.mkdir(exist_ok=True)
        for path in destination.glob("Check*.lean"):
            path.unlink()
        for path in paths + [scratch / "keys.csv.gz"]:
            path.replace(destination / path.name)
        json_file(proof_status, {
            "toolchain": VERSION.removeprefix("+"),
            "scan_sha256": scan_sha,
            "inputs_sha256": input_sha,
            "targets_checked": targets,
            "occurrences_represented": occurrences,
            "batches_checked": batch_count,
            "theorems_checked": batch_count * (4 if indexed else 3),
            "input_mode": "indexed_inventory" if indexed else ("observations" if packed else "ordered_tree"),
            "rules_module": rules,
            "rules_sha256": digest(rules_path),
            "keys_sha256": digest(destination / "keys.csv.gz"),
            "modules_sha256": by_file,
        })


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", type=Path, default=CACHE / f"uk-bulk-{SNAPSHOT}")
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--indexed", action="store_true", help="Check the inventory lookups in Lean.")
    args = parser.parse_args()
    run_proofs(args.run, args.jobs, indexed=args.indexed)


if __name__ == "__main__":
    main()
