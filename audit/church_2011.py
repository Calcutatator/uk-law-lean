"""Church Measures of 2011. Compare original appointments with published dates."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .annual_timing_2011 import ORIGINALS, ROOT, read
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import WORK, feed_for
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, xml_url

OUTPUT = ROOT / "church-appointments"
CACHE_DIR = WORK / "2011/supplement"
FIRST, CATHEDRALS, REST, MISSION = ("ukci/2011/1", "ukci/2011/2", "ukci/2011/3", "ukci/2012/1")
POWERS = {FIRST: (2, "6/2"), CATHEDRALS: (1, "34/2"), REST: (2, "6/2"), MISSION: (3, "112/3")}
JULY = {"s. 1", "s. 2", "s. 4", "s. 5(2)(3)", "s. 6", "Sch. 1", *(f"Sch. 2 para. {k}" for k in range(1, 5))}
OCTOBER = {"s. 3", "s. 5(1)"}


def inputs(source):
    if source.is_file():
        return read(source)
    raw, searches = (read(source / f"{name}.json") for name in ("original", "changes"))
    require(raw["as_of"] == searches["as_of"] == str(AS_OF), "Source dates changed")
    return {k: {"original": raw["orders"][k], "changes": searches["orders"][k]} for k in POWERS}


def appointment(sources, item, original, capture, clause):
    doc = pinned(sources, capture["original"])
    require(doc.url == xml_url(item, "made"), "Wrong order edition")
    search = capture["changes"]
    require(search["path"] == f"/changes/affected/{item}/data.feed" and search["complete"] is False
            and search["total_reported"] is None and not search["pages"]
            and search["error"] == "HTTPError: HTTP Error 404: Not Found", "Check the changes search again")
    parent = original.url.split("/enacted/")[0].split(".gov.uk/")[-1]
    words = authority_passages(original, parent)[0]
    power = words["section/" + clause]
    preamble, _ = enabling_sources(doc)
    section, sub = clause.split("/")
    require("Archbishops of Canterbury and York" in power and "jointly appoint" in power
            and "The Archbishops of Canterbury and York" in preamble and f"section {section}({sub})" in preamble,
            "Check joint appointment power")
    signed = " ".join(" ".join(doc.root.find(".//" + LEG + "Body").itertext()).split())
    require("Archbishop of Canterbury" in signed and "Archbishop of York" in signed, "Check signatures")
    passages = source_words(doc, item)
    first, *listed = passages["section/2"]
    day, = printed_date(first)
    made, = [node.get("Date") for node in doc.root.iter(META + "Made")]
    assent = read_assent(original)["day"]
    require(assent <= made < day <= str(AS_OF), "Appointment chronology changed")
    if item == FIRST:
        require(listed == ["Part 1", "Section 4", "Section 5(2) and (3)", "Section 6", "Schedule 1", "Schedule 2."],
                "Check partial appointments")
        part, = original.root.findall('.//*[@id="part-1"]')
        require({n.get("id") for n in part.iter(LEG + "P1") if n.get("id")} == {"section-1", "section-2"},
                "Check first Part")
        paths = provisions(original).paths
        require({p for p in paths if p.startswith("section/5/") and p.count("/") == 2} ==
                {"section/5/1", "section/5/2", "section/5/3"}, "Check mixed section")
    if item == REST:
        require("which have not previously been brought into force" in first, "Check remainder")
    if item == CATHEDRALS:
        require("following provisions" in first and not listed and "Care of Cathedrals Measure 2011" in first,
                "Revisit missing list")
    if item == MISSION:
        require("coming into force of the Measure" in first and "Mission and Pastoral Measure 2011" in
                passages["section/1/2"][0], "Check whole-Measure appointment")
    return {"parent": parent, "power": power, "preamble": preamble, "assent": assent, "made": made,
            "day": day, "appointment": passages["section/2"], "later_changes_verified": False}


def analyze(sources, state):
    require(state.keys() == POWERS.keys(), "Different instrument set")
    parents = read(ORIGINALS)["acts"]
    readings = {}
    for item, (n, clause) in POWERS.items():
        key = f"ukcm/2011/{n}"
        result = appointment(sources, item, pinned(sources, parents[key]["original"]), state[item], clause)
        require(result["parent"] == key, "Different Church Measure")
        readings[item] = result
    groups = {item: [] for item in readings}
    for owner in sorted({r["parent"] for r in readings.values()}):
        for row in changes(sources, feed_for(sources, owner), owner):
            if row["type"] != "coming into force":
                continue
            stage, = row["stages"]
            item = row["affecting_act"]
            require(row["affecting_label"] == "art. 2" and owner == readings[item]["parent"] and
                    row["attributes"]["AffectedExtent"] == "E" and stage["qualification"] == "whole"
                    and stage["day"] == readings[item]["day"], "Appointment and record differ")
            groups[item].append({"id": row["id"], "target": row["affected_label"], "day": stage["day"],
                                 "additional_scope": stage["additional_scope"]})
    for key, labels in ((FIRST, JULY), (REST, OCTOBER)):
        require({e["target"] for e in groups[key]} == labels and len(groups[key]) == len(labels),
                "Fee appointment split differs")
    expected = read(ROOT / "published-effects/coverage.json")["starts_by_authority"]
    require(all(len(group) == expected[k] for k, group in groups.items()), "Disagreement with the annual inventory")
    return readings, groups


def proof(readings, groups):
    days = {k: day_term(v["day"]) for k, v in readings.items()}
    text = """import UKLaw.Core
open Std.Time

-- Original appointments only. A list introduced but absent cannot assign
-- an individual provision without taking a further interpretative position.
private inductive Scope where
  | named | remainder | whole | missingList
private def appointed (s : Scope) (day : PlainDate) (previous : Option PlainDate) : Option PlainDate :=
  match s with
  | .missingList => none
  | .named | .whole => some day
  | .remainder => previous.orElse fun _ => some day

-- Only targets in the fee Measure's verified roster enter this function.
private inductive FeeTarget where
  | section (n : Nat)
  | subsection5 (n : Nat)
  | schedule (n : Nat)

private def inJuly : FeeTarget → Bool
  | .section n => [1, 2, 4, 6].contains n
  | .subsection5 n => n == 2 || n == 3
  | .schedule n => n == 1 || n == 2

private def feeDate (target : FeeTarget) : Option PlainDate :=
"""
    text += f"""  let first := if inJuly target then appointed .named {days[FIRST]} none else none
  appointed .remainder {days[REST]} first

example : feeDate (.subsection5 1) ≠ feeDate (.subsection5 2) ∧
    feeDate (.subsection5 2) = feeDate (.subsection5 3) := by decide +kernel
"""
    for item in (FIRST, REST):
        for row in groups[item]:
            label = row["target"]
            if label == "s. 5(2)(3)":
                targets = [".subsection5 2", ".subsection5 3"]
            elif label == "s. 5(1)":
                targets = [".subsection5 1"]
            elif label.startswith("Sch. "):
                targets = [".schedule " + label.split()[1]]
            else:
                targets = [".section " + label.split()[1]]
            text += f"-- {label} · {row['id']}\n"
            for target in targets:
                text += f"example : feeDate ({target}) = some {day_term(row['day'])} := by decide +kernel\n"
    text += f"""
-- Each of these rules applies uniformly to its reported group.
theorem noIdentifiableList (day : PlainDate) :
    appointed .missingList day none = none := rfl
theorem wholeMeasure (day : PlainDate) :
    appointed .whole day none = some day := rfl

example : appointed .missingList {days[CATHEDRALS]} none = none ∧
    appointed .whole {days[MISSION]} none = some {days[MISSION]} := by decide +kernel
example : {len(groups[FIRST])} + {len(groups[REST])} + {len(groups[MISSION])} + {len(groups[CATHEDRALS])}
    = 274 := by decide +kernel
"""
    return text


def run(output, source, expected=None):
    state = inputs(source)
    sources = OfficialSources(CACHE / "official", offline=True)
    readings, groups = analyze(sources, state)
    counts = Counter({k: len(v) for k, v in groups.items()})
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        json_file(work / "sources.json", state)
        path = work / "Checked.lean"
        path.write_text(proof(readings, groups))
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data = {"as_of": str(AS_OF), "readings": readings, "groups": groups, "counts": dict(counts),
                "no_list": counts[CATHEDRALS], "changes_verified": 0, "source_hashes": dict(sorted(sources.used.items())),
                "proof_sha256": digest(path), "capture_sha256": digest(work / "sources.json"),
                "dependencies": {str(p): digest(p) for p in (ORIGINALS, ROOT / "published-effects/coverage.json",
                                 Path("audit/church_2011.py"), Path("audit/primary_cohort.py"),
                                 Path("audit/remote_gambling_2014.py"), Path("audit/primary_scope.py"),
                                 Path("audit/commencement_catalogue.py"), Path("UKLaw/Core.lean"))}}
        json_file(work / "coverage.json", data)
        if expected:
            require(all(f.read_bytes() == (expected / f.name).read_bytes() for f in work.iterdir()),
                    "Published appointment evidence or proof changed")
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
