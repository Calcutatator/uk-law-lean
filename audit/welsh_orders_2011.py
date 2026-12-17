"""Reconcile order dates in the seven 2011 Welsh Measures' incoming effects."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .annual_timing_2011 import ROOT, WELSH, read
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import WORK, feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, META, OfficialSources, xml_url

OUTPUT = ROOT / "welsh-orders"
CACHE_DIR = WORK / "2011/supplement"
INVENTORY = ROOT / "published-effects/coverage.json"
CLOCK = "wsi/2015/985"
TERRITORY = "wsi/2015/1413"
EDUCATION = {
    "wsi/2012/2656": ("1 to 9", list(range(1, 10))),
    "wsi/2013/2090": ("22 to 25", list(range(22, 26))),
    "wsi/2014/1066": ("10 to 15 and 17 to 21", [*range(10, 16), *range(17, 22)]),
}
POWERS = {"1": "156(2)", "3": "9(3)", "4": "178(3)", "5": "90(2)", "7": "section 33"}


def inputs(source):
    if source.is_file():
        return read(source)
    raw, controls = [read(source / f"{n}.json") for n in ("original", "changes")]
    require(raw["as_of"] == controls["as_of"] == str(AS_OF), "Source dates changed")
    return {k: {"original": v, "changes": controls["orders"][k]} for k, v in raw["orders"].items()
            if k.startswith("wsi/")}


def appointments(item, words):
    paths = {
        "wsi/2011/2475": ["article/1/2"], "wsi/2012/2091": ["article/1/2"],
        "wsi/2012/1187": ["article/2/1"], "wsi/2013/2727": ["article/2/2/a", "article/2/2/b"],
        TERRITORY: ["article/2", "article/3"],
    }.get(item, ["article/2"])
    clauses = [(p, w) for p in paths for w in words[p] if printed_date(w)]
    days = [d for _, line in clauses for d in printed_date(line)]
    require(len(days) == len(clauses) == (2 if item in {"wsi/2011/2475", "wsi/2013/2727", TERRITORY} else 1)
            and days == sorted(set(days)), f"Review dates at {item}")
    if item == "wsi/2011/2475":
        for i, word in enumerate(("first", "second")):
            phrase = f"{word} commencement date"
            require(phrase in clauses[i][1] and phrase in words[f"article/{i+2}"][0], "Unmatched housing date")
    elif item == "wsi/2012/2091":
        require("commencement date" in words["article/2"][0] and "commencement date" in clauses[0][1],
                "Check defined housing date")
    elif item == "wsi/2013/2727":
        require("appointed day subject to paragraph (3)" in words["article/2/1"][0]
                and "does not commence" in words["article/2/3"][0], "Check building exceptions")
    else:
        require(all("into force" in line for _, line in clauses), f"Check source of dates at {item}")
    if item == TERRITORY:
        require("Scotland and Northern Ireland" in clauses[0][1], "Different territorial qualification")
    if item == CLOCK:
        require("Section 108" in clauses[0][1] and "at 16:00 on 25 March 2015" in clauses[0][1],
                "Changed time of commencement")
    if item in EDUCATION:
        label, _ = EDUCATION[item]
        require(clauses[0][1].startswith(f"Sections {label} of the Education (Wales) Measure 2011 come into force on"),
                "Check the educational provisions")
    return days, clauses


def analyze(sources, state):
    inv = read(INVENTORY)
    require(set(state) == {k for k in inv["supplement"] if k.startswith("wsi/")} and len(state) == 19,
            "Incomplete Welsh orders")
    results = {}
    for item, capture in state.items():
        doc = pinned(sources, capture["original"])
        require(doc.url == xml_url(item, "made"), "Wrong order edition")
        power, _ = enabling_sources(doc)
        made, = [m.get("Date") for m in doc.root.iter(META + "Made")]
        words = source_words(doc, item)
        days, clauses = appointments(item, words)
        require(made <= days[0] and "Welsh Ministers" in power, f"Check making at {item}")
        control = changes(sources, capture["changes"], item)
        if item == "wsi/2012/969":
            require(len(control) == 2 and all(r["type"] == "coming into force" and r["affecting_act"] == item
                    and [s["day"] for s in r["stages"]] == [made] for r in control),
                    "Check order's own commencement")
        else:
            require(not control, f"Check later changes to {item}")
        results[item] = {"made": made, "power": power, "days": days, "clauses": clauses, "stages": [],
                         "effects_on_order": len(control)}
    for owner, parent in read(WELSH / "sources.json")["measures"].items():
        rows = changes(sources, feed_for(sources, owner), owner)
        if owner == "mwa/2011/7":
            words = authority_passages(pinned(sources, parent["original"]), owner)[0]
            require("exercisable by statutory instrument" in words["section/32/1"] and
                    "provision made by the Welsh Ministers by order" in words["section/33/2"],
                    "Check enabling provisions")
        for row in rows:
            item = row["affecting_act"]
            if row["type"] != "coming into force" or item == owner:
                continue
            r = results[item]
            require(r.setdefault("owner", owner) == owner, "More than one Measure needs review")
            cited = "section 32" if item in {"wsi/2012/2656", "wsi/2013/2090"} else POWERS[owner[-1]]
            require(cited in r["power"], f"Different enabling clause for {item}")
            for stage in row["stages"]:
                day = stage["day"]
                require(day in r["days"], f"Unmatched date at {item}")
                if item == CLOCK:
                    require(row["affected_path"] == "mwa/2011/1/section/108" and
                            stage["attributes"]["OtherQualification"] == "at 16:00 hours", "Check time in feed")
                if item in {TERRITORY, "wsi/2011/2475"}:
                    prefix = "art. " if item == TERRITORY else "art. 1(2) "
                    require(row["affecting_label"].startswith(prefix + str(2 + r["days"].index(day))),
                            f"Unmatched article at {item}")
                r["stages"].append({"id": row["id"], "target": row["affected_label"], "article": row["affecting_label"],
                                    "day": day, "qualifications": stage["attributes"]})
    for item, r in results.items():
        require({x["day"] for x in r["stages"]} == set(r["days"]) and
                len({x["id"] for x in r["stages"]}) == inv["starts_by_authority"][item],
                f"Check effect inventory at {item}")
        if item in EDUCATION:
            require(Counter(x["target"] for x in r["stages"]) == Counter(f"s. {n}" for n in EDUCATION[item][1]),
                    f"Education scope disagreement at {item}")
    return results


def prove(orders, path):
    clock, = orders[CLOCK]["days"]
    lines = ["""import UKLaw.Core
open Std.Time UKLaw

-- Dates are civil dates in the original order text. Attaching a date
-- to the right provision and establishing all qualifications are separate.
private def reached (start atTime : CivilInstant) : Bool := compare atTime start != .lt
""", f"private def start : CivilInstant := ⟨{day_term(clock)}, 16 * 3600⟩",
             f"example : reached start ⟨{day_term(clock)}, 57599⟩ = false ∧",
             f"    reached start ⟨{day_term(clock)}, 57600⟩ = true := by decide +kernel"]
    for k, r in orders.items():
        lines.append(f"\n-- {k}")
        terms = ", ".join(day_term(d) for d in r["days"])
        lines.append(f"example : ([{terms}] : List PlainDate).all (fun d => compare d {day_term(r['made'])} != .lt)"
                     " = true := by decide +kernel")
        for day, size in sorted(Counter(v["day"] for v in r["stages"]).items()):
            lines.append(f"-- {size} published stages")
            lines.append(f"example : ([{terms}] : List PlainDate).contains {day_term(day)} = true := by decide +kernel")
    lines += ["", """-- Only the sections in the three original Education orders.
private def educationDay (n : Nat) : Option PlainDate :=
  if 1 ≤ n && n ≤ 9 then some ⟨2012, 11, 16, by decide⟩
  else if 22 ≤ n && n ≤ 25 then some ⟨2013, 8, 22, by decide⟩
  else if (10 ≤ n && n ≤ 15) || (17 ≤ n && n ≤ 21) then some ⟨2014, 4, 28, by decide⟩
  else none

example : educationDay 16 = none := by decide +kernel"""]
    for k, (_, members) in EDUCATION.items():
        lines.append(f"example : ({members} : List Nat).all (fun n => educationDay n == some "
                     f"{day_term(orders[k]['days'][0])}) = true := by decide +kernel")
    path.write_text("\n".join(lines) + "\n")
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)


def run(output, source, expected=None):
    state = inputs(source)
    sources = OfficialSources(CACHE / "official", offline=True)
    records = analyze(sources, state)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        json_file(work / "sources.json", state)
        path = work / "Checked.lean"
        prove(records, path)
        counts = {"orders": len(records), "dates": sum(len(r["days"]) for r in records.values()),
                  "entries": sum(len({x["id"] for x in r["stages"]}) for r in records.values()),
                  "stages": sum(len(r["stages"]) for r in records.values())}
        data = {"as_of": str(AS_OF), "counts": counts, "orders": records,
                "source_hashes": dict(sorted(sources.used.items())), "in_force_denominator": None,
                "proof_sha256": digest(path), "capture_sha256": digest(work / "sources.json"),
                "dependencies": {str(p): digest(p) for p in (INVENTORY, WELSH / "sources.json",
                                 Path("audit/welsh_orders_2011.py"), Path("audit/primary_cohort.py"),
                                 Path("audit/remote_gambling_2014.py"), Path("audit/primary_scope.py"),
                                 Path("audit/commencement_catalogue.py"), Path("UKLaw/Core.lean"))}}
        json_file(work / "coverage.json", data)
        if expected:
            require(all(f.read_bytes() == (expected / f.name).read_bytes() for f in work.iterdir()),
                    "Welsh orders changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=CACHE_DIR)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.source, args.expect)["counts"])
