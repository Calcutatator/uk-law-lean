"""Reconcile enacted and statutory default dates against every 2010 original English address."""

import argparse
import hashlib
import itertools
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .originals_2010 import AS_OF, ROOT, read
from .provision_assessment import pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = ROOT / "original-scope"
MODEL = Path("UKLaw/Interpretation/OriginalScope.lean")
INPUTS = ("westminster-timing", "ni-timing", "welsh-timing", "finance-timing", "tax-rewrites")
ROUTES = ("enactedClause", "statutoryDefault", "instantUnknown", "unresolved")


def receipts():
    """Load each scope once and require the associated proof files and source dependencies."""
    inputs = {}
    files = {MODEL, Path(__file__).relative_to(Path.cwd()), Path("audit/provision_assessment.py"),
             Path("audit/originals_2010.py"), Path("audit/provision_commencement.py")}
    for name in (*INPUTS, "originals", "primary-timing", "scottish-timing", "ni-budget"):
        file = ROOT / name / ("sources.json" if name in ("scottish-timing", "ni-budget") else "coverage.json")
        data = read(file)
        require(data.get("as_of", str(AS_OF)) == str(AS_OF) and data.get("year", 2010) == 2010,
                f"Wrong source cohort for {name}")
        files.add(file)
        for key in ("dependencies", "model_and_parser_hashes", "input_hashes"):
            for path, sha in data.get(key, {}).items():
                require(digest(Path(path)) == sha, f"Source changed at {path}")
        proofs = data.get("proofs") or [{"file": "Checked.lean", "sha256": data["proof_sha256"]}]
        for ref in proofs:
            path = file.parent / ref["file"]
            require(digest(path) == ref["sha256"], f"Different proof at {path}")
            files.add(path)
        inputs[name] = data
    return inputs, {str(p): digest(p) for p in sorted(files)}


def scottish(owner, row):
    body = row["body"]
    groups = defaultdict(list)
    for first, sub, length, ref in body["bands"]:
        key = body["references"][str(ref)]
        for n in range(length):
            groups[key].append(f"section/{first}/{sub + n}" if sub else f"section/{first+n}")
    require(sum(map(len, groups.values())) == body["units"], "Different Scottish partition")
    for key, source in {"default": row["default"], **row["clauses"]}.items():
        if not source["day"]:
            continue
        targets = groups[key]
        if source["scope"] == ["whole"]:
            targets = ["whole"]
        elif owner == "asp/2010/11" and key == "section/31/4":
            require(source["scope"] == ["schedule/3/paragraph/20"], "Different schedule appointment")
            targets = source["scope"]
        elif owner == "asp/2010/11" and key == "section/31/3":
            # Limited to the insertion of 10C. No whole paragraph day follows.
            require(not targets and source["scope"] == ["schedule/2/paragraph/14"], "Review 10C")
            continue
        require(targets, f"Empty Scottish scope {owner} {key}")
        yield {"basis": "statutoryDefault" if key == "default" else "enactedClause", "day": source["day"],
               "roots": targets, "clause": source["authority"] if key == "default" else owner + "/" + key}


def direct(owner, timing, inputs):
    matches = [k for k in INPUTS if owner in inputs[k]["acts"]]
    if matches:
        name, = matches
        row = inputs[name]["acts"][owner]
        expected = row.get("addresses_bound")
        if expected is None:
            expected = sum(n for k, n in row["counts"].items() if k not in ("byOrder", "mixed", "instant", "split"))
        return name, row["bindings"], expected
    if owner.startswith("asp/"):
        return "scottish-timing", list(scottish(owner, inputs["scottish-timing"]["acts"][owner])), None
    if owner.startswith("ukcm/"):
        require([r["outcome"] for r in timing["readings"]] == [["delegatedAppointment"]], "Review Church route")
        return "primary-timing", [], 0
    budget = owner in ("nia/2010/6", "nia/2010/8", "nia/2010/11")
    require((owner.startswith("ukla/") or budget) and timing["default_scope"] == ["whole"],
            f"No reviewed direct rules for {owner}")
    return ("ni-budget" if budget else "primary-timing"), [
        {"clause": timing["default_source"][0], "day": timing["day"], "basis": "statutoryDefault", "roots": ["whole"]}
    ], None


def check_day(owner, timing, rule, detail):
    basis = rule["basis"]
    require(basis in ROUTES[:2] and rule["roots"], "Not an initial calendar day")
    if basis == "statutoryDefault":
        require(not rule["clause"].startswith(owner + "/"), "Self-referential default")
        key = None
    else:
        require(rule["clause"].startswith(owner + "/"), "Wrong Act for express provision")
        key = rule["clause"][len(owner)+1:]
    if any(r["clause"] == key and r["outcome"] == ["dated", "commencement", rule["day"]]
           for r in timing["readings"]):
        if key is None:
            require(rule["clause"] == timing["default_source"][0], "Incorrect default authority")
        return
    # Some Acts delegate only part, leaving section-specific statutory defaults
    # in the more detailed scope review rather than the Act-level review.
    partial = detail.get("default") or {}
    require(key is None and partial.get("scope") == rule["roots"] and partial["day"] == rule["day"]
            and partial["authority"] == rule["clause"], f"Day has no reviewed authority: {owner} {rule['clause']}")


def partition(paths, bindings, unknown="unresolved"):
    """Match complete path components. Reject conflicting or redundant coverage."""
    roots = {}
    for number, binding in enumerate(bindings):
        for root in binding["roots"]:
            key = () if root == "whole" else tuple(root.split("/"))
            require(key not in roots and "" not in key, f"Duplicate or empty root {root}")
            roots[key] = number
    keys = sorted(tuple(path.split("/")) for path in paths)
    require(len(keys) == len(set(keys)) and all("" not in k for k in keys), "Invalid address set")
    matched, used = [], set()
    for key in keys:
        choices = [key[:n] for n in range(len(key)+1) if key[:n] in roots]
        require(len(choices) <= 1, f"Competing start rules at {key}")
        used.update(choices)
        matched.append(roots[choices[0]] if choices else None)
    require(roots.keys() == used, f"Unmatched roots {roots.keys()-used}")
    start, bands, counts = 0, [], Counter()
    for number, group in itertools.groupby(matched):
        length = len(list(group))
        basis = unknown if number is None else bindings[number]["basis"]
        counts[basis] += length
        bands.append([start, start + length, number])
        start += length
    fingerprint = hashlib.sha256("\n".join("/".join(k) for k in keys).encode()).hexdigest()
    return {"addresses": len(keys), "ordered_paths_sha256": fingerprint, "counts": dict(counts),
            "bindings": bindings, "bands": bands, "unbound": unknown}


def verify():
    sources = OfficialSources(CACHE / "official", offline=True)
    inputs, dependencies = receipts()
    original, timing = (inputs[name]["acts"] for name in ("originals", "primary-timing"))
    require(len(original) == 91 and original.keys() == timing.keys(), "Different original roster")
    for name in (*INPUTS, "scottish-timing"):
        require(inputs[name]["acts"].keys() <= original.keys(), f"Unknown Act in {name}")
    acts, totals, variants = {}, Counter(), {}
    for owner, row in sorted(original.items()):
        text = pinned(sources, row["original"])
        paths = publication(text, owner, False)
        origin = timing[owner]
        require(row["original"] == origin["original"] and len(paths) == row["address_count"]
                and all(p.startswith(owner + "/") for p in paths), f"Review inputs at {owner}")
        name, bindings, expected = direct(owner, origin, inputs)
        for rule in bindings:
            check_day(owner, origin, rule, inputs[name].get("acts", {}).get(owner, {}))
        instant = origin.get("instant_unverified")
        if instant:
            require(owner == "ukpga/2010/2" and instant == ["section/3/2"] and not bindings, "Review time of passing")
        item = partition([p[len(owner)+1:] for p in paths], bindings, "instantUnknown" if instant else "unresolved")
        count = Counter(item["counts"])
        require(expected is None or sum(count[k] for k in ROUTES[:2]) == expected,
                f"Scope differs from the specific review for {owner}")
        totals.update(count)
        variants.update({p: len(v) for p, v in paths.items() if len(v) > 1})
        acts[owner] = {"reader": name, **item}
    require(totals.total() == 54033, "Missing or extra original address")
    return {"year": 2010, "as_of": str(AS_OF), "language": "en", "acts": acts, "counts": dict(totals),
            "total": totals.total(), "framework_dates": sum(totals[k] for k in ROUTES[:2]),
            "multiple_occurrences": variants, "in_force_denominator": None, "dependencies": dependencies,
            "sources": dict(sorted(sources.used.items()))}


def proof(data):
    lines = ["import UKLaw.Interpretation.OriginalScope", "open UKLaw.Interpretation.OriginalScope",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             "def weight (bs : List Band) (k : Evidence → Bool) : Nat :=",
             "  ((bs.filter (fun b => k b.evidence)).map (fun b => b.stop - b.first)).sum"]
    checks = {
        "enactedClause": "fun | .enactedClause _ => true | _ => false",
        "statutoryDefault": "fun | .statutoryDefault _ => true | _ => false",
        "instantUnknown": "fun e => e == .instantUnknown",
        "unresolved": "fun e => e == .unresolved",
    }
    for i, (owner, row) in enumerate(data["acts"].items()):
        bands = []
        for lo, hi, number in row["bands"]:
            term = "." + row["unbound"]
            if number is not None:
                rule = row["bindings"][number]
                term = f".{rule['basis']} {day_term(rule['day'])}"
            bands.append(f"⟨{lo}, {hi}, {term}⟩")
        lines.extend([f"-- {owner}", f"def act{i} : List Band := [" + ",\n  ".join(bands) + "]",
                      f"theorem coverage{i} : covers 0 {row['addresses']} act{i} = true := by decide +kernel",
                      f"example (n : Nat) (h : n < {row['addresses']}) : (hits n act{i}).length = 1 := by",
                      f"  simpa [h] using (one_hit _ _ n _ coverage{i}).1"])
        for name, check in checks.items():
            n = row["counts"].get(name, 0)
            lines.append(f"example : weight act{i} ({check}) = {n} := by decide +kernel")
    for key in ROUTES:
        numbers = [v["counts"].get(key, 0) for v in data["acts"].values()]
        lines.append(f"example : {numbers}.sum = {data['counts'][key]} := by decide +kernel")
    lines += [f"example : {list(data['counts'].values())}.sum = {data['total']} := by decide +kernel",
              (f"example : {data['counts']['enactedClause']} + {data['counts']['statutoryDefault']} = "
              f"{data['framework_dates']} := by decide +kernel")]
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    data = verify()
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data))
        subprocess.run(["lake", "build", "UKLaw.Interpretation.OriginalScope"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "coverage.json", data)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Original scope proof or receipt changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
