"""Reconcile enacted and dated provision addresses without inferring repeal from absence."""

import argparse
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import WORK, catalogue
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication
from .provision_versions import edition
from .recovered_appointments import require
from .sources import CACHE, OfficialSources, xml_url

NAMES = ("original", "dated", "shared", "only_original", "only_dated", "no_comparison", "distinct")


def compare(old, new):
    # A missing edition supplies no evidence that any individual address disappeared.
    if new is None:
        return dict(zip(NAMES, (len(old), 0, 0, 0, 0, len(old), len(old)), strict=True))
    return dict(zip(NAMES, (len(old), len(new), len(old & new), len(old - new), len(new - old),
                            0, len(old | new)), strict=True))


def proof(records, totals):
    lines = ["namespace UKLaw.AnnualEditions", "", "structure Entry where"]
    lines.extend(f"  {field} : Nat" for field in NAMES)
    lines += ["", "private def rows : List Entry := ["]
    for owner, counts in records.items():
        lines.append("  ⟨" + ", ".join(str(counts[key]) for key in NAMES) + "⟩, -- " + owner)
    lines += ["]", "", "private def coherent (r : Entry) : Bool :=",
              "  r.original == r.shared + r.only_original + r.no_comparison &&",
              "  r.dated == r.shared + r.only_dated &&",
              "  r.distinct == r.original + r.only_dated &&",
              "  (r.no_comparison == 0 || (r.no_comparison == r.original && r.dated == 0))",
              "", "theorem eachPartition : rows.all coherent = true := by decide +kernel", "",
              "theorem totalAddresses :"]
    facts = [f"rows.length = {len(records)}", *(f"(rows.map (·.{field})).sum = {totals[field]}" for field in NAMES)]
    lines.extend(["    " + " ∧\n    ".join(facts) + " := by decide +kernel", "", "end UKLaw.AnnualEditions", ""])
    return "\n".join(lines)


def verify(year, originals, dates, output):
    sources = OfficialSources(CACHE / "official", offline=True)
    inputs, counts = {}, {}
    roster = [r["act"] for r in catalogue(year)]
    require(originals.keys() == dates.keys() == set(roster), "Missing or unexpected edition record")
    for act in roster:
        original = pinned(sources, originals[act]["original"])
        old = publication(original, act, dated=False).keys()
        record = dates[act]
        require(record["url"] == xml_url(act, str(AS_OF)), f"Wrong date selector at {act}")
        new = None
        if "sha256" in record:
            version = pinned(sources, record)
            meta = edition(version.root)
            require(meta and meta["act"] == act and meta["scope"] == "whole" and meta["language"] == "en"
                    and meta["edition_selector"] == str(AS_OF), f"Invalid dated text at {act}")
            inputs[act] = {"url": record["url"], "sha256": record["sha256"], "edition": meta}
            new = publication(version, act, dated=True).keys()
        else:
            require(record.get("error", "").startswith("HTTP Error 404"), f"Unresolved capture problem at {act}")
            inputs[act] = record
        require(all(p.startswith(act + "/") for p in (old | (new or set()))), f"Wrong address owner at {act}")
        counts[act] = compare(old, new)
    total = Counter()
    for row in counts.values():
        total.update(row)
    path = output / "EditionCoverage.lean"
    path.write_text(proof(counts, total))
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return inputs, counts, dict(total), digest(path)


def run(year, source, output, expect):
    root = Path("results") / str(AS_OF) / f"primary-{year}"
    original = root / "primary-sources.json"
    frozen = json.loads(original.read_bytes())
    require(frozen["year"] == year and frozen["audit_date"] == str(AS_OF), "Wrong original manifest")
    raw = json.loads(source.read_bytes())
    dates = raw["by_act"] if "by_act" in raw else {k: v["dated"] for k, v in raw["acts"].items()}
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inputs, counts, total, sha = verify(year, frozen["acts"], dates, work)
        result = {"as_of": str(AS_OF), "original_capture_sha256": digest(original),
                  "reader_sha256": digest(Path("audit/provision_versions.py")), "by_act": inputs,
                  "comparison_sha256": digest(Path(__file__)), "proof_sha256": sha,
                  "publication_sha256": digest(Path("audit/provision_assessment.py")),
                  "address_counts": counts, "totals": total, "in_force_denominator": None}
        receipt = work / "dated-sources.json"
        json_file(receipt, result)
        require(not expect or receipt.read_bytes() == expect.read_bytes(), "The edition comparison changed")
        for file in work.iterdir():
            file.replace(output / file.name)
        print(total)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--year", type=int, default=2012)
    parser.add_argument("--source", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    run(args.year, args.source or WORK / str(args.year) / "sources.json", args.output, args.expect)
