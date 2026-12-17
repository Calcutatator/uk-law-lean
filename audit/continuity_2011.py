"""Revisit every 2011 result for which the first pass located no applicable ending."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import assessment_2011 as annual
from . import primary_span as span
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = annual.ROOT / "continuity"
MODEL = Path("UKLaw/Interpretation/Continuity.lean")
SELECT = "startedWithNoApplicableEndingLocated"


def text_at(owner, source, paths, dated):
    material = audit.publication(source, owner, dated)
    passages = source_words(source, owner)
    result = {}
    for path in paths:
        variants = material.get(path, [])
        blocks = passages.get(path.removeprefix(owner + "/"), ())
        unique = len(variants) == 1 and not variants[0]["alternate"]
        result[path] = (variants[0]["uri"] if unique else None, blocks)
    return result


def compare(before, after):
    if not before[1] or not after[1]:
        return "absent"
    if not before[0] or before[0] != after[0]:
        return "ambiguous"
    return "matching" if before[1] == after[1] else "different"


def classify(displayed, changes, passage):
    if changes:
        return "changeNeedsReview"
    if not displayed:
        return "displayNeedsReview"
    return {"ambiguous": "passageNeedsReview", "absent": "passageNeedsReview",
            "different": "changedPassage", "matching": "matchingPassages"}[passage]


def select(directory, summary):
    acts = {r["act"]: r for r in summary["acts"]}
    span.check_artifacts(directory, summary)
    selected, counts = defaultdict(list), Counter()

    def timeline(before, after):
        for pub, life in zip(map(json.loads, before), map(json.loads, after), strict=True):
            counts[life["ordinary"][0]] += 1
            if life["ordinary"] == [SELECT]:
                require(pub["in_original"] and life["start"][0] in ("wholeStarted", "fullyStartedBy")
                        and not life["reported_later_effects"] and not pub["later_effects"]
                        and not pub["unresolved_targets_in_act"] and pub["edition_reading"] == life["edition_reading"],
                        "Inconsistent first-pass evidence")
                selected[life["act"]].append((life["path"], life["territory"], pub["dated_wording"],
                                              pub["edition_reading"] == "displayed"))
            yield life

    with (gzip.open(directory / "provisions.jsonl.gz") as pub, gzip.open(directory / "provisions.jsonl.gz") as second,
          gzip.open(directory / "lifecycle.jsonl.gz") as life):
        n, dates = span.check_ledgers(map(json.loads, pub), timeline(second, life), acts, AS_OF)
    require(n == summary["counts"]["distinct_provisions"] and dates == summary["lifecycle_counts"]
            and counts == summary["ordinary_counts"] and sum(map(len, selected.values())) == counts[SELECT],
            "Unreconciled annual ledger")
    return selected


def unfiltered(directory, summary):
    changes = defaultdict(list)
    with gzip.open(directory / "changes.jsonl.gz") as file:
        total = 0
        for row in map(json.loads, file):
            total += 1
            if row["review_at_snapshot"]:
                act = row["record"]["affected_act"]
                changes[act].append((row["record"]["id"], row["targets"]))
    require(total == summary["counts"]["later_effects"], "Missing change entries")
    return changes


def overlaps(path, effects):
    return sorted({key for key, roots in effects if not roots or any(audit.overlapping(path, root) for root in roots)})


def passage_digest(text):
    return sha256(json.dumps(text, ensure_ascii=False).encode()).hexdigest() if text else None


def inspect(directory, work):
    summary = span.read(directory / "coverage.json")
    roster = span.read(directory / "sources.json")["acts"]
    require(summary["year"] == 2011 and summary["as_of"] == str(AS_OF)
            and digest(directory / "sources.json") == summary["capture_hashes"]["sources.json"], "Wrong source set")
    selected, changes = select(directory, summary), unfiltered(directory, summary)
    sources = OfficialSources(CACHE / "official", offline=True)
    cases, totals, visibility = Counter(), Counter(), Counter()
    with audit.json_lines(work / "pairs.jsonl.gz") as write:
        for owner, rows in selected.items():
            paths = {r[0] for r in rows}
            old, new = (text_at(owner, audit.pinned(sources, roster[owner][k]), paths, k == "dated")
                        for k in ("original", "dated"))
            for path, territory, readings, displayed in rows:
                related = overlaps(path, changes[owner])
                result = compare(old[path], new[path])
                finding = classify(displayed, related, result)
                write({"act": owner, "path": path, "territory": territory, "dated_wording": readings,
                       "changes_without_territorial_filter": related, "comparison": result,
                       "original_blocks_sha256": passage_digest(old[path][1]),
                       "dated_blocks_sha256": passage_digest(new[path][1]), "finding": finding})
                cases[displayed, bool(related), result, finding] += 1
                totals[finding] += 1
                visibility["+".join(readings) or "absent"] += 1
    require(sum(cases.values()) == summary["ordinary_counts"][SELECT], "Incomplete second pass")
    return cases, {"year": 2011, "as_of": str(AS_OF), "selected": sum(cases.values()), "counts": dict(totals),
                   "display": dict(visibility), "annual_sha256": digest(directory / "coverage.json"),
                   "official_source_hashes": dict(sorted(sources.used.items())), "in_force_denominator": None,
                   "dependencies": {str(p): digest(p) for p in (MODEL, Path("audit/continuity_2011.py"),
                       Path("audit/commencement_catalogue.py"), Path("audit/primary_span.py"),
                       Path("audit/provision_assessment.py"), Path("audit/clml.py"))}}


def proof(cases):
    lines = ["import UKLaw.Interpretation.Continuity", "open UKLaw.Interpretation.Continuity",
             "private def cases : List (Evidence × Reading × Nat) := ["]
    lines.append(",\n".join(f"  (⟨{str(d).lower()}, {str(c).lower()}, .{p}⟩, .{r}, {n})"
                            for (d, c, p, r), n in sorted(cases.items())))
    lines += ["]", "example : cases.all (fun (e, r, _) =>",
              "    compareEvidence .startedWithNoApplicableEndingLocated e == r) = true := by decide +kernel",
              f"example : (cases.map (·.2.2)).sum = {sum(cases.values())} := by decide +kernel"]
    counts = Counter()
    for (_, _, _, r), n in cases.items():
        counts[r] += n
    for r, n in sorted(counts.items()):
        lines.append(f"example : ((cases.filter (·.2.1 == .{r})).map (·.2.2)).sum = {n} := by decide +kernel")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        cases, data = inspect(annual.OUTPUT, work)
        checks = work / "Checked.lean"
        checks.write_text(proof(cases))
        subprocess.run(["lake", "build", "UKLaw.Interpretation.Continuity"], check=True)
        subprocess.run(["lake", "env", "lean", str(checks)], check=True)
        data.update(proof_sha256=digest(checks), pairs_sha256=digest(work / "pairs.jsonl.gz"))
        json_file(work / "coverage.json", data)
        if expected:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        output.mkdir(exist_ok=True)
        for file in work.iterdir():
            file.replace(output / file.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.output, args.expect)
    print(result["counts"], result["display"])
