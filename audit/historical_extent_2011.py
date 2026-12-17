"""Recover territorial evidence for addresses present only in the 2011 originals."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_extent as prior
from . import annual_timing_2011 as timing
from . import editions_2011 as editions
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_cohort_events import comparable_wording
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication, within
from .recovered_appointments import require
from .sources import CACHE, OfficialSources, xml_url

OUTPUT = timing.ROOT / "historical-extent"
DATES = editions.OUTPUT / "dated-sources.json"
FILES = (Path("audit/historical_extent_2011.py"), Path("audit/annual_extent.py"), prior.MODEL,
         Path("audit/provision_versions.py"), Path("audit/primary_cohort_events.py"), Path("audit/primary_cohort.py"), Path("audit/commencement_catalogue.py"),
         Path("audit/provision_assessment.py"), Path("UKLaw/Interpretation/ProvisionVersions.lean"), editions.TIMING, DATES)


def specific(owner, path, words):
    if owner == "ukpga/2011/12":
        require(words["section/20/1"] == "This Act extends to the whole of the United Kingdom."
                and "extend also to Gibraltar" in words["section/20/2"], "Check EU Act territorial exceptions")
        return "section/20/1", prior.ALL
    if owner == "ukpga/2011/22" and any(within(f"section/{n}", path) for n in (1, 2)):
        require(words["section/10/5"] == "Sections 1, 2 and 9 extend to England and Wales and Scotland.",
                "Check extent for sections 1 and 2")
        return "section/10/5", prior.ALL[:3]
    return None, None


def matching(a, b):
    # The revised XML separates quoted insertions with spaces and often
    # renders typographic apostrophes as ASCII. Preserve all other tokens.
    return bool(a and b) and comparable_wording([a]) == comparable_wording([b])


def observations(full, old, wording, snapshots):
    path = full.split("/", 3)[3]
    for day, groups, previous in snapshots:
        if len(groups.get(full, ())) != 1:
            continue
        uri, branch, variant = groups[full][0]
        same = matching(wording.get(path), previous.get(path))
        yield day, variant, same and not branch and bool(uri) and uri == old["uri"]


def review(sources, owner, original, dated, snapshots, counts, cases):
    enacted = pinned(sources, original)
    old = publication(enacted, owner, False)
    now = publication(pinned(sources, dated), owner, True)
    words = authority_passages(enacted, owner)[0]
    dates = []
    for day, row in sorted(snapshots.items()):
        require(row["url"] == xml_url(owner, day) and "2011-01-01" <= day < str(AS_OF),
                f"Invalid historical selector for {owner}")
        if "sha256" in row:
            pinned(sources, row)
            dates.append(day)
        else:
            require(bool(row.get("error")), "Missing historical source status")
    history = list(prior.history(sources, owner, dates))
    absent = sorted(old.keys() - now.keys())
    recovered, clauses, unresolved, typographic = {}, {}, [], []
    for full in absent:
        path = full.removeprefix(owner + "/")
        if len(old[full]) != 1 or old[full][0]["extent"] is not None:
            counts["originalRequiresReview"] += 1
            unresolved.append(full)
            continue
        trials = tuple(observations(full, old[full][0], words, history))
        observed = prior.recover(False, trials)
        cases[trials, observed] += 1
        clause, express = specific(owner, path, words)
        if express:
            require(all(prior.observed(*t) in (None, express) for t in trials), f"Conflicting extent at {full}")
            clauses[full] = clause
            recovered[full] = express
            counts["expressClause"] += 1
        elif observed:
            recovered[full] = observed
            counts["displayedEarlier"] += 1
            if not any(words[path] == previous.get(path) and prior.observed(*trial) == observed
                       for day, _, previous in history for trial in trials if trial[0] == day):
                typographic.append(full)
        else:
            counts["unresolved"] += 1
            unresolved.append(full)
    require(set(recovered).isdisjoint(unresolved) and set(recovered) | set(unresolved) == set(absent),
            "Incomplete extent decisions")
    return {"absent_addresses": len(absent), "clauses": clauses, "editions": dates, "recovered": recovered,
            "unresolved": unresolved, "typographic_matches": typographic}


def sources_from(source):
    if source.is_file():
        return timing.read(source)
    result = timing.read(source / "history.json")
    for path in sorted(source.glob("alternate*.json")):
        for owner, entries in timing.read(path).items():
            for day, ref in entries.items():
                current = result.setdefault(owner, {})
                require(day not in current or current[day] == ref, "Conflicting sources for the same date")
                current[day] = ref
    return result


def derive(captures):
    sources = OfficialSources(CACHE / "official", offline=True)
    records, _, measures, _ = timing.inventory(sources)
    dates = timing.read(DATES)
    inventory = {a: r["only_original"] for a, r in dates["address_counts"].items() if r["only_original"]}
    require(captures.keys() == inventory.keys() and dates["as_of"] == str(AS_OF)
            and dates["by_act"].keys() == records.keys() | measures.keys(), "Historical roster differs")
    receipts = timing.read(editions.TIMING)["acts"]
    counts, cases, acts = Counter(), Counter(), {}
    for owner, n in inventory.items():
        ref = (records if owner in records else measures)[owner]["original"]
        require(receipts[owner]["original"] == ref and all(day >= receipts[owner]["day"] for day in captures[owner]),
                f"Wrong original or chronology for {owner}")
        acts[owner] = review(sources, owner, ref, dates["by_act"][owner], captures[owner], counts, cases)
        require(acts[owner]["absent_addresses"] == n, f"Address count differs for {owner}")
    require(sum(counts.values()) == dates["totals"]["only_original"] == 2736, "Review incomplete")
    return {"year": 2011, "as_of": str(AS_OF), "counts": dict(counts), "acts": acts, "proof_cases": len(cases),
            "source_hashes": dict(sorted(sources.used.items())), "proof_rows": sum(cases.values()),
            "dependencies": {str(p): digest(p) for p in FILES}}, cases


def verify(work, source=OUTPUT / "sources.json"):
    captures = sources_from(source)
    json_file(work / "sources.json", {a: dict(sorted(captures[a].items())) for a in sorted(captures)})
    result, cases = derive(captures)
    path = work / "Checked.lean"
    path.write_text(prior.theorem(cases))
    subprocess.run(["lake", "build", "UKLaw.Interpretation.HistoricalExtent"], check=True)
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    result.update(proof_sha256=digest(path), capture_sha256=digest(work / "sources.json"))
    json_file(work / "coverage.json", result)
    return result


def run(source, output, expected=None):
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        result = verify(work, source)
        require(not expected or all(f.read_bytes() == (expected / f.name).read_bytes() for f in work.iterdir()),
                "Historical proof or inventory changed")
        for f in work.iterdir():
            f.replace(output / f.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=editions.INPUT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.source, args.output, args.expect)["counts"])
