"""Reconstruct missing historical extent from express provisions or matched official editions."""

import argparse
import json
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_timing_2012 as timing
from . import provision_versions as versions
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication, within
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = timing.ROOT / "historical-extent"
MODEL = Path("UKLaw/Interpretation/HistoricalExtent.lean")
ALL = versions.TERRITORIES
EXPLICIT = {
    "ukpga/2012/6": ("section/12/6", ("Apart from the provisions listed in subsection (7), this Act extends "
                     "to England and Wales, Scotland and Northern Ireland."), ALL),
    "ukpga/2012/12": ("section/3/4", "This Act extends to England and Wales only.", ALL[:2]),
    "ukpga/2012/15": ("section/2/1", "This Act extends to the whole of the United Kingdom.", ALL),
    "ukpga/2012/21": ("section/121", "This Act extends to England and Wales, Scotland and Northern Ireland.", ALL),
    "ukpga/2012/23": ("section/20", "This Act extends to—", ALL),
}
DATES = {
    "2012-12-31": ("anaw/2012/2", "asp/2012/2", "asp/2012/5", "asp/2012/8", "nia/2012/3",
                   *(f"ukpga/2012/{n}" for n in (5, 7, 9, 10, 11, 14, 17, 19))),
    "2013-04-08": ("ukpga/2012/7", "ukpga/2012/10"),
    "2014-12-31": ("asp/2012/8", "nia/2012/3", *(f"ukpga/2012/{n}" for n in (5, 9, 11, 14, 19))),
    "2015-07-23": ("nia/2012/2", "nia/2012/4"),
    "2018-04-19": ("asp/2012/1",),
}


def explicit(owner, words, path):
    clause, expected, extent = EXPLICIT[owner]
    require(words[clause] == expected, f"Check extent at {owner}/{clause}")
    if owner == "ukpga/2012/6":
        require([words[p] for p in ("section/12/7", "section/12/7/a", "section/12/7/b")] ==
                ["In section 11—", "subsection (3) extends to England and Wales and Scotland only;",
                 "subsection (4) extends to Northern Ireland only."], "Check consumer insurance exceptions")
        if within("section/11/3", path):
            return ALL[:3]
        if within("section/11/4", path):
            return ALL[3:]
        if path == "section/11":
            return None
    if owner == "ukpga/2012/23":
        require([words["section/20/" + ltr] for ltr in "abc"] == ["England and Wales,", "Scotland, and",
                 "Northern Ireland."], "Review charitable donations extent")
    return extent


def observed(day, variant, same):
    if not same:
        return None
    readings = {t: versions.read_in(variant, day, t) for t in ALL}
    if set(readings.values()) <= {"outsideExtent", "displayedWording"}:
        return tuple(t for t in ALL if readings[t] == "displayedWording") or None
    return None


def recover(has_current, observations):
    candidates = {extent for row in observations if (extent := observed(*row))}
    return next(iter(candidates)) if not has_current and len(candidates) == 1 else None


def history(sources, owner, dates):
    for day in dates:
        doc = sources.document(owner, day)
        meta = versions.edition(doc.root)
        require(meta and meta["act"] == owner and meta["edition_selector"] == day
                and meta["scope"] == "whole" and meta["language"] == "en" and not meta["extent_selector"],
                f"Check historical edition at {doc.url}")
        groups = defaultdict(list)
        for path, uri, branch, variant, _ in versions.index_variants(doc.root, owner, "")[0]:
            groups[path].append((uri, branch, variant))
        yield day, groups, authority_passages(doc, owner)[0]


def review(sources, owner, original, dated, counts, cases):
    require(original["url"].endswith(f"/{owner}/enacted/data.xml"), "Wrong owner of enacted text")
    enacted = pinned(sources, original)
    old = publication(enacted, owner, False)
    now = publication(pinned(sources, dated), owner, True)
    words = authority_passages(enacted, owner)[0]
    dates = [day for day, acts in DATES.items() if owner in acts]
    snapshots = list(history(sources, owner, dates))
    absent = sorted(old.keys() - now.keys())
    decisions = {}
    for full in absent:
        path = full.removeprefix(owner + "/")
        if len(old[full]) != 1 or old[full][0]["extent"] is not None:
            counts["originalRequiresReview"] += 1
            continue
        if owner in EXPLICIT:
            extent = explicit(owner, words, path)
            basis = "expressClause"
        else:
            trials = []
            for day, groups, previous in snapshots:
                if len(groups.get(full, ())) != 1:
                    continue
                uri, branch, variant = groups[full][0]
                same = bool(words.get(path)) and words[path] == previous.get(path)
                trials.append((day, variant, same and not branch and bool(uri) and uri == old[full][0]["uri"]))
            extent = recover(full in now, trials)
            cases[tuple(trials), extent] += 1
            basis = "displayedEarlier"
        if extent:
            decisions[full] = extent
            counts[basis] += 1
        else:
            counts["unresolved"] += 1
    return {"absent_addresses": len(absent), "clause": EXPLICIT[owner][0] if owner in EXPLICIT else None,
            "editions": dates, "recovered": decisions}


def render(observations, outcome, weight):
    values = ", ".join(f"⟨{day_term(day)}, {versions.lean_variant(v)}, {str(same).lower()}⟩"
                       for day, v, same in observations)
    expected = f"some {versions.lean_list(outcome)}" if outcome else "none"
    return f"  ([{values}], {expected}, {weight})"


def theorem(cases):
    lines = ["import UKLaw.Interpretation.HistoricalExtent", "open Std.Time",
             "open UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.HistoricalExtent",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]
    rows = list(cases.items())
    for i in range(0, len(rows), 32):
        group = rows[i:i + 32]
        name = f"batch{i // 32}"
        lines += [f"private def {name} : List (List Observation × Option (List Territory) × Nat) := [",
                  ",\n".join(render(*key, n) for key, n in group), "]",
                  f"example : {name}.all (fun (xs, expected, _) => recover false xs == expected) = true ∧",
                  f"    ({name}.map (fun (_, _, n) => n)).sum = {sum(n for _, n in group)} := by decide +kernel", ""]
    return "\n".join(lines)


def derive(sources):
    original = json.loads(timing.ORIGINALS.read_bytes())
    dates = timing.ROOT / "dated-sources.json"
    inventory = json.loads(dates.read_bytes())
    require(digest(timing.ORIGINALS) == timing.CAPTURE == inventory["original_capture_sha256"]
            and inventory["as_of"] == str(AS_OF), "Wrong parent capture")
    counts, cases, acts = Counter(), Counter(), {}
    for owner, record in inventory["address_counts"].items():
        if not record["only_original"]:
            continue
        require((owner in EXPLICIT) != any(owner in group for group in DATES.values()), "Missing or mixed sources")
        entry = review(sources, owner, original["acts"][owner]["original"], inventory["by_act"][owner], counts, cases)
        require(entry["absent_addresses"] == record["only_original"], f"Check missing addresses at {owner}")
        acts[owner] = entry
    require(sum(counts.values()) == inventory["totals"]["only_original"], "Incomplete historical extent review")
    paths = (Path("audit/annual_extent.py"), MODEL, Path("audit/provision_versions.py"),
             Path("audit/primary_cohort.py"), Path("audit/commencement_catalogue.py"),
             Path("audit/provision_assessment.py"), Path("UKLaw/Interpretation/ProvisionVersions.lean"))
    return {"year": 2012, "as_of": str(AS_OF), "source_hashes": sources.used, "originals": timing.CAPTURE,
            "dated_inventory": digest(dates), "counts": dict(counts), "acts": acts, "proof_rows": sum(cases.values()),
            "proof_cases": len(cases), "models": {str(p): digest(p) for p in paths}}, cases


def verify(work, download=False):
    result, cases = derive(OfficialSources(CACHE / "official", offline=not download, timeout=40))
    proof = work / "Checked.lean"
    proof.write_text(theorem(cases))
    subprocess.run(["lake", "build", "UKLaw.Interpretation.HistoricalExtent"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as tmp:
        work = Path(tmp)
        result = verify(work, args.download)
        json_file(work / "coverage.json", result)
        require(not args.expect or args.expect.read_bytes() == (work / "coverage.json").read_bytes(),
                "Changed historical extent receipt")
        for path in work.iterdir():
            path.replace(args.output / path.name)
        print(result["counts"], flush=True)


if __name__ == "__main__":
    main()
