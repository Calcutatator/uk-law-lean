"""Reconcile the 2009 published changes and check every reported timing stage in Lean."""

import argparse
import hashlib
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed
from .editions_2009 import AS_OF, INTAKE, ROOT, ROSTER, WORK, read
from .primary_cohort_sources import appointment_items, feed_for, manifest_write
from .provision_assessment import json_lines
from .provision_commencement import prove_stages
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, TNA, OfficialSources

OUTPUT = ROOT / "effects"
INPUT = WORK / "2009/incoming-effects.json"
DATED = ROOT / "editions/dated-sources.json"
FILES = (INTAKE, ROSTER, DATED, *map(Path, ("audit/effects_2009.py", "audit/collect_effects.py",
    "audit/editions_2009.py", "audit/provision_commencement.py", "audit/provision_assessment.py",
    "audit/primary_cohort_sources.py", "audit/remote_gambling_2014.py", "audit/sources.py",
    "UKLaw/Interpretation/ProvisionCommencement.lean")))
START = "coming into force"


def collect():
    sources = OfficialSources(CACHE / "official", timeout=80)
    INPUT.parent.mkdir(exist_ok=True, parents=True)
    data = read(INPUT) if INPUT.is_file() else {}
    owners = read(ROSTER)["acts"]
    for owner in sorted(owners, key=lambda k: owners[k]["address_count"]):
        if data.get(owner, {}).get("complete"):
            continue
        path = f"/changes/affected/{owner}/data.feed"
        tag = hashlib.sha256(f"{TNA}{path}?results-count=100".encode()).hexdigest()
        if (sources.directory / (tag + ".xml")).exists():
            feed = feed_for(sources, owner)
        else:
            feed = collect_feed(sources, path, 500, atom_and_effect_identity=True)
            if not (feed["complete"] or feed["access_blocked"]):
                feed = feed_for(sources, owner)
        require(not feed["access_blocked"], "Publisher declined access")
        require(feed["complete"], f"Incomplete feed for {owner}")
        data[owner] = feed
        manifest_write(INPUT, data)


def stage_counts(rows):
    return dict(sorted(Counter(stage["result"] for row in rows for stage in row["stages"]).items()))


def classification(row, candidates):
    if row["type"] != START:
        if "earlier commencing" in row["type"]:
            return "changeToEarlierAppointment"
        return "otherEffect"
    source = row["affecting_act"]
    if source == row["affected_act"]:
        return "sameAct"
    if source in candidates:
        return "secondaryCandidate"
    if source.startswith("ukci/"):
        return "churchInstrument"
    require(source.startswith("ukpga/"), f"Unclassified external authority {source}")
    return "anotherAct"


def check_rows(rows, n):
    require(len(rows) == n and all(r["id"] and r["affecting_act"] and r["attributes"]["URI"] for r in rows),
            "Incomplete changes ledger")
    require(len({r["attributes"]["URI"] for r in rows}) == len({r["id"] for r in rows}) == n,
            "Repeated official change identity")


def inventory(feeds, work):
    owners = set(read(ROSTER)["acts"])
    require(owners == set(feeds) == set(read(DATED)["by_act"]) == set(read(INTAKE)["originals"])
            and len(owners) == 56, "Changed 2009 roster")
    sources = OfficialSources(CACHE / "official", offline=True)
    rows, counts = [], {}
    for owner, feed in sorted(feeds.items()):
        require(feed.get("entry_identity") == "atom_id_and_official_effect_uri", "Weakened entry identity")
        group = changes(sources, feed, owner)
        require(len(group) == feed["unique_entries"] == feed["total_reported"], f"Check changes for {owner}")
        counts[owner] = {"effects": len(group), "commencement": sum(r["type"] == START for r in group),
                         "stages": stage_counts(group)}
        rows.extend(group)
    check_rows(rows, 13115)
    candidates = appointment_items(sources, {"acts": {k: {"effects": v} for k, v in feeds.items()}})
    kinds, other, orders = Counter(), Counter(), Counter()
    revisions, undated, future = [], [], []
    with json_lines(work / "changes.jsonl.gz") as emit:
        for record in rows:
            kind = classification(record, candidates)
            kinds[kind] += 1
            if kind in {"churchInstrument", "anotherAct"}:
                other[record["affecting_act"]] += 1
            if kind == "secondaryCandidate":
                orders[record["affecting_act"]] += 1
            if kind == "changeToEarlierAppointment":
                revisions.append(record)
            if not record["stages"]:
                undated.append(record)
            if any(s["result"] == "futureDatedStage" for s in record["stages"]):
                future.append(record)
            emit({"classification": kind, "record": record})
    starts = [r for r in rows if r["type"] == START]
    require(len(starts) == 4892 and len(candidates) == 181 and set(orders) == candidates
            and len(revisions) == 12 and len(undated) == 3, "Changed commencement inventory")
    return rows, {"total": len(rows), "by_act": counts, "types": dict(sorted(Counter(r["type"] for r in rows).items())),
                  "pages": sum(len(f["pages"]) for f in feeds.values()), "classes": dict(sorted(kinds.items())),
                  "stages": stage_counts(rows), "commencement_stages": stage_counts(starts),
                  "commencement": len(starts), "candidate_instruments": sorted(candidates),
                  "candidate_effect_counts": dict(sorted(orders.items())),
                  "other_cited_authorities": dict(sorted(other.items())), "earlier_appointment_changes": revisions,
                  "effects_without_stages": undated, "effects_with_future_stages": future,
                  "sources": dict(sorted(sources.used.items()))}


def proof(inv):
    st = inv["stages"]
    classes = inv["classes"]
    lines = ["import UKLaw.Interpretation.ProvisionCommencement", ""]
    for values, target in (
        ([r["effects"] for r in inv["by_act"].values()], inv["total"]),
        ([r["commencement"] for r in inv["by_act"].values()], inv["commencement"]),
        (list(classes.values()), inv["total"]),
        ([classes[k] for k in ("sameAct", "secondaryCandidate", "churchInstrument", "anotherAct")], inv["commencement"]),
        (list(inv["candidate_effect_counts"].values()), classes["secondaryCandidate"]),
        (list(st.values()), sum(p["stages"] for p in inv["proofs"])),
    ):
        lines.append("example : " + " + ".join(map(str, values)) + f" = {target} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    c = inv["classes"]
    stages = inv["commencement_stages"]
    rows = "\n".join(f"| {k} | {v:,} | {inv['stages'][k]:,} |" for k, v in stages.items())
    return f"""# Changes affecting the 2009 primary registrations

The [reader](../../../../audit/effects_2009.py) checked {inv['pages']} official feed pages for the same
56 registrations as the [edition comparison](../editions/dated-sources.json). It recovered
**{inv['total']:,} distinct effects**, including **{inv['commencement']:,} commencement records**.
The [ledger](changes.jsonl.gz) retains every target, source, qualification, saving and stage as reported.
The date used to classify stages is 11 December 2026. A later feed capture can include future dates.

| Reported stage | Commencement records only | All effects |
| --- | ---: | ---: |
{rows}

The source can supply multiple stages per effect. Three records have no stage. The
[receipt](coverage.json) lists these, future stages and twelve changes to earlier commencement instruments.
The latter have separate effect types and are excluded from the commencement count.

* {c['secondaryCandidate']:,} commencement records cite 181 secondary instruments in the supported series.
* {c['sameAct']:,} refer back to the same Act or Measure.
* {c['anotherAct']:,} cite other Acts and {c['churchInstrument']} cite Church instruments. These require separate readings.

The reader checks the roster, pagination, publisher totals, Act identity and two independent
identifiers for each effect. [Lean](proofs/Stages0000.lean) checks all {sum(inv['stages'].values()):,}
normalized stage observations in {len(inv['proofs'])} batches using the
[recorded-stage rules](../../../../UKLaw/Interpretation/ProvisionCommencement.lean).
[Totals](Checked.lean) reconcile the per-Act and authority counts. These are checks on published data.
A commencement entry alone cannot establish territorial application, the effect of savings, or present force.
This inventory adds no rows to the 2010–2025 commencement series.

With the cached pages and compiled library, replay all batches and compare all files using

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.effects_2009 --expect {OUTPUT} --output .audit-cache/effects-2009-replay
~~~
"""


def run(source=INPUT, output=OUTPUT, expected=None, jobs=3):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        feeds = read(expected / "coverage.json")["feeds"] if expected else read(source)
        rows, inv = inventory(feeds, work)
        inv["proofs"] = prove_stages(rows, AS_OF, work / "proofs", jobs)
        (work / "Checked.lean").write_text(proof(inv), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv), encoding="utf-8")
        result = {"as_of": str(AS_OF), "year": 2009, "in_force_denominator": None, "inventory": inv,
                  "feeds": dict(sorted(feeds.items())), "hashes": {str(p): digest(p) for p in FILES},
                  "outputs": {k: digest(work / k) for k in ("changes.jsonl.gz", "REPORT.md", "Checked.lean")}}
        json_file(work / "coverage.json", result)
        paths = sorted(p.relative_to(work) for p in work.rglob("*") if p.is_file())
        if expected:
            require(paths == sorted(p.relative_to(expected) for p in expected.rglob("*") if p.is_file()),
                    "Effects evidence set differs")
            for p in paths:
                require(digest(expected / p) == digest(work / p), f"Different {p}")
        if expected is None or expected.resolve() != output.resolve():
            for p in paths:
                (output / p).parent.mkdir(exist_ok=True, parents=True)
                (work / p).replace(output / p)
        return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--jobs", type=int, default=3)
    args = parser.parse_args()
    if args.collect:
        if args.expect:
            parser.error("Replay only reads captured sources")
        collect()
    inv = run(INPUT, args.output, args.expect, args.jobs)
    print(json.dumps(inv["classes"], indent=2))
