"""Express, historical extent for addresses missing from the dated English editions."""

import argparse
import hashlib
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import editions_2009 as editions
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_assessment import TERRITORIES, publication
from .recovered_appointments import require, text
from .sources import CACHE, LEG, TNA, OfficialSources

OUTPUT = editions.ROOT / "historical-extent"
DATES = editions.OUTPUT / "dated-sources.json"
PINS = {
    DATES: "e1bb0ad7a7ed5d71102feaa39e37d1960646a3ce73a63d883bbc40a0f077db48",
    editions.ROSTER: "0c55a18e98c4dd16f2362a46131d62dbae120c8ce65db9d3b5371f7a0c82b556",
}
FILES = (*PINS, *map(Path, (
    "audit/historical_extent_2009.py", "audit/recovered_appointments.py",
    "UKLaw/Interpretation/ProvisionVersions.lean", "UKLaw/Interpretation/AppointedCommencement.lean",
)))
UK = TERRITORIES
EW, GB, NI = UK[:2], UK[:3], UK[3:]
EWN = EW + NI
# The full section, including exceptions, must match the reviewed enacted wording.
CLAUSES = {
    1: (264, '5af1fe4559ff802e3e140e18aa74d4e7d2f815a98850a470badb061e26769b3e'),
    4: (1328, '71fc3026ec9c5b8622f174403059b72c76575e330ee2ba1527fe783d1dba7b1b'),
    7: (32, '150792a57d14c458465b1b57c21073a81c43b5bc78ccfd7ea4b34f3c8e26e23a'),
    8: (32, 'e2a617421f7b3ea88e73dd0bfef6f1ab7876f23c2702ba00ba1dd4b55819f4fd'),
    11: (57, '128e3b72d378131900b00080d5ccea3602aae34ba65335bc814d24959fc7c4c5'),
    12: (42, '0e8903cb1fc3e77fbad61f58acd9bb0882a19364b7fd10948658e2cf97c968d5'),
    18: (23, '4af00b5c1c331306afb0971c7bb4898498c40a26133cfe7f98ee8e2bd7b5f126'),
    20: (147, '2047a455de0916ec1786c7c8a8999a34cef8725530539eb735c57fad493d5c02'),
    21: (39, 'bf07f9bef1f5f8013c2c6619f921b6b04f7dff7bf25779d22fd3177bf98aa2fd'),
    22: (268, 'be25214215db7ebd4e9a4214d922fde6566c3db63891e1236d9e9289f3dd98e1'),
    24: (60, 'b62ee9775f2ed7952502baadee83419cfd1fc15b0d2f70c6ee2c576673354f95'),
    25: (181, '856bdfcc19b42922a6c1ba4d3e35f78eec3d5e20be33558e8e929b76c79afaf2'),
    26: (115, '80a90a4e5fbc0b28d28ece37d2e710a46be34466586b01cb87e0beedbdad8ac4'),
}
# Positive lists of non-amending sections reviewed in this finite difference.
BANK = {5, 6, 7, 8, 22, 29, 31, 38, 44, 46, 64, 67, 72, 83, 182, 186, 187, 191, 213, 251, 255, 256}
LOCAL = {1, 2, 3, 4, 5, 6, 8, *range(10, 23), 36, 37, 38, 50, *range(70, 82), 84, 86,
         100, 106, *range(108, 114), *range(121, 137)}
EDUCATION = {1, 3, 4, 5, 11, *range(13, 18), *range(23, 28), *range(60, 88), *range(91, 100),
             101, 104, 105, *range(108, 116), 118, 119, 120, 129, 151, 175, *range(177, 190),
             191, *range(206, 221), 222, 224, *range(227, 237), 238, 239, 240, 248}


def reading(chapter, relative):
    """Return original scope and a checkable route. Apply only to pinned original-only paths."""
    tag, *bits = relative.split("/")
    n = int(bits[0]) if bits and bits[0].isdigit() else 0
    s = n if tag == "section" else 0
    sch = n if tag == "schedule" else 0
    limb = int(bits[1]) if s and len(bits) > 1 and bits[1].isdigit() else 0
    para = int(bits[2]) if sch and len(bits) > 2 and bits[1] == "paragraph" else 0
    if chapter == 4 and (s or sch == 2):
        return "corporation", UK
    if chapter in (7, 18):
        return "wholeEW", EW
    if chapter in (8, 12):
        return "wholeUK", UK
    if chapter == 1 and s in BANK:
        return "banking", UK
    if chapter == 11:
        if s == 22:
            return "pace", EWN
        if s == 31:
            return "prosecution", UK
    if chapter == 20:
        if s == 148 or (s == 85 and limb == 5):
            return "localWider", UK
        if s in LOCAL or (s == 52 and limb in (1, 2)) or (s == 82 and limb == 3):
            return "local", EW
    if chapter == 21 and s in (3, 8):
        return "health", EW
    if chapter == 22:
        if s == 68:
            return "skillsBoth", UK
        if s in (69, 108):
            return "skillsScotland", GB
        if s in (70, 109, 129, 151):
            return "skillsNI", EWN
        if s in EDUCATION or (s == 237 and 1 <= limb <= 6):
            return "skills", EW
        if (sch == 3 and 1 <= para <= 19) or (sch in (4, 11) and para) or (sch == 15 and para in (1, 2, 3, 5, 6, 8)):
            return "skills", EW
    if chapter == 24:
        if s == 36:
            return "council", UK
        if s in (8, 11):
            return "welfare", GB
    if chapter == 25:
        if s == 49:
            return "coronersNI", NI
        if s == 71 or sch in (12, 13):
            return "coronersWider", EWN
        if sch == 22 and para in (34, 35):
            return "coronersGB", GB
        if s in (19, 39, 40, 125, 126) or (sch == 10 and para == 4):
            return "coroners", EW
    if chapter == 26 and s == 34:
        return "injunctions", EW
    return "held", None


def check_section(doc, chapter):
    number, sha = CLAUSES[chapter]
    clause, = [e for e in doc.root.iter(LEG + "P1") if e.get("id") == f"section-{number}"]
    words = text(clause)
    require(hashlib.sha256(words.encode()).hexdigest() == sha, f"Review extent in c.{chapter}")
    for part, sections in {
            20: {5: (85,), 8: range(138, 146), 9: range(146, 151)},
            22: {7: range(127, 175), 13: range(262, 271)}, 26: {4: (34,)}}.get(chapter, {}).items():
        element, = [e for e in doc.root.iter(LEG + "Part") if e.get("id") == f"part-{part}"]
        require({f"section-{s}" for s in sections} <= {e.get("id") for e in element.iter(LEG + "P1")},
                "Part membership changed")
    return words


def comparison(k, relative):
    """Selected shared addresses with an express wider extent, excluding inherited amendments."""
    tag, num, *tail = relative.split("/") if "/" in relative else (relative, "0")
    if tag != "section" or not num.isdigit():
        return None
    s = int(num)
    if k == 20:
        if s in (67, 85) and tail and tail[0] in ("2", "3", "4", "5", "6"):
            return UK
        if s in (114, 116, 117) or 146 <= s <= 150:
            return UK
        if 138 <= s <= 145:
            return GB
    if k == 22:
        if s in (68, 107) or 262 <= s <= 270:
            return UK
        if s in (70, 109) or (127 <= s <= 173 and s not in (159, 160)):
            return EWN
        if s in (69, 108):
            return GB
    return None


def conflicts(old, new, owner, k, result):
    for path in sorted(old.keys() & new.keys()):
        areas = comparison(k, path.removeprefix(owner + "/"))
        if not areas:
            continue
        branches = {row["extent"] for row in new[path]}
        require(len(branches) == 1 and None not in branches, f"Complex comparison at {path}")
        displayed, = branches
        difference = [t for t in UK if (t in areas) != (t in displayed)]
        if difference:
            result["extent_conflicts"][path] = difference
            result["comparison_basis"][path] = {"enacted": list(areas), "dated": list(displayed),
                                                "clause": owner + "/section/" + str(CLAUSES[k][0])}


def decision(old, new, owner, counts, result):
    k = int(owner.split("/")[-1]) if owner.startswith("ukpga/") else 0
    if k in (20, 22):
        conflicts(old, new, owner, k, result)
    missing = old.keys() - new.keys()
    held = []
    for path in sorted(missing):
        variant, = old[path]
        require(variant["uri"] and variant["extent"] is None, f"Unexpected enacted metadata at {path}")
        route, areas = reading(k, path.removeprefix(owner + "/"))
        counts[route, areas] += 1
        if not areas:
            held.append(path)
            continue
        result["recovered"][path] = list(areas)
        result["basis"][path] = {"clause": owner + "/section/" + str(CLAUSES[k][0]), "route": route}
        # A dated parent is a diagnostic only, never a replacement for the enacted text.
        parent = path.rsplit("/", 1)[0]
        while parent != owner and parent not in new:
            parent = parent.rsplit("/", 1)[0]
        if parent in new:
            labels = {row["extent"] for row in new[parent]}
            if labels != {areas}:
                row = result["parent_differences"].setdefault(parent, {
                    "dated_labels": [list(x) if x else None for x in sorted(labels, key=str)], "children": 0})
                row["children"] += 1
    return {"original_only": len(missing), "resolved": len(missing) - len(held), "held": held}


def verify():
    dates = editions.read(DATES)
    acts = editions.read(editions.ROSTER)["acts"]
    require(all(digest(p) == sha for p, sha in (PINS | {
        Path(k): v for k, v in dates["dependencies"].items()}).items()), "Upstream edition changed")
    require(dates["as_of"] == str(AS_OF) and len(acts) == 56 and dates["address_counts"].keys() == acts.keys(),
            "Different cohort")
    sources = OfficialSources(CACHE / "official", offline=True)
    counts = Counter()
    result = {"as_of": str(AS_OF), "recovered": {}, "basis": {}, "clauses": {}, "acts": {},
              "parent_differences": {}, "extent_conflicts": {}, "comparison_basis": {},
              "inputs": {str(p): digest(p) for p in FILES}}
    for owner, act in sorted(acts.items()):
        status = dates["address_counts"][owner]
        if not status["only_original"]:
            continue
        doc = sources.document(owner, "enacted")
        require({"sha256": doc.digest, "url": doc.url} == act["original"], "Original changed")
        old = publication(doc, owner, False)
        _, new = editions.checked_edition(sources, owner, dates["editions"][owner]["dated"], "en")
        for index, key in [(old, "original"), (new, "dated")]:
            require(editions.index_summary(owner, index) == dates["details"][owner][key], "Edition changed")
        if owner.startswith("ukpga/") and (chapter := int(owner.split("/")[-1])) in CLAUSES:
            result["clauses"][owner + "/section/" + str(CLAUSES[chapter][0])] = check_section(doc, chapter)
        row = decision(old, new, owner, counts, result)
        require(row["original_only"] == status["only_original"], f"Different partition in {owner}")
        result["acts"][owner] = row
    require(counts.total() == dates["totals"]["only_original"] == 7883 and
            len(result["recovered"]) == counts.total() - counts["held", None] and
            result["recovered"].keys() == result["basis"].keys(), "Different address set")
    result["counts"] = {"original_only": counts.total(), "resolved": len(result["recovered"]),
                        "held": counts["held", None], "inside": sum(len(a) for a in result["recovered"].values())}
    result["groups"] = [{"route": r, "extent": list(t) if t else None, "count": n}
                        for (r, t), n in sorted(counts.items())]
    result["sources"] = dict(sorted(sources.used.items()))
    return result


def proof(result):
    def term(areas):
        return "[" + ", ".join("." + t for t in areas) + "]"

    groups = []
    for row in result["groups"]:
        scope = "some " + term(row["extent"]) if row["extent"] else "none"
        groups.append(f'  (.{row["route"]}, {scope}, {row["count"]})')
    conflicts_by_extent = Counter((tuple(e["enacted"]), tuple(e["dated"]), tuple(result["extent_conflicts"][p]))
                                  for p, e in result["comparison_basis"].items())
    pairs = [f"  ({term(a)}, {term(b)}, {term(d)}, {n})" for (a, b, d), n in sorted(conflicts_by_extent.items())]
    return """import UKLaw.Interpretation.ProvisionVersions
open UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionVersions
namespace UKLaw.EnactedExtent2009

-- Input is a reviewed subject. Inherited amendments outside the reviewed groups stay held.
inductive Subject
  | banking | corporation | local | localWider | wholeEW | wholeUK | held
  | prosecution | pace | health | skills | skillsBoth | skillsNI | skillsScotland
  | council | welfare | coroners | coronersWider | coronersGB | coronersNI | injunctions

def scope : Subject → Option (List Territory)
  | .held => none
  | .banking | .corporation | .localWider | .wholeUK | .prosecution | .skillsBoth | .council =>
    some territories
  | .local | .wholeEW | .health | .skills | .coroners | .injunctions => some [.england, .wales]
  | .pace | .skillsNI | .coronersWider => some [.england, .wales, .northernIreland]
  | .skillsScotland | .welfare | .coronersGB => some [.england, .wales, .scotland]
  | .coronersNI => some [.northernIreland]

def groups : List (Subject × Option (List Territory) × Nat) := [
""" + ",\n".join(groups) + """
]
example : groups.all (fun (s, t, n) => decide (scope s = t ∧ n > 0)) = true := by decide +kernel
example : (groups.map (fun x => x.2.2)).sum = 7883 := by decide +kernel
example : (groups.map (fun (_, a, n) => if a.isSome then n else 0)).sum = 4405 := by decide +kernel
example : (groups.map (fun (_, a, n) => (a.getD []).length * n)).sum = 13301 := by decide +kernel

def contrasts : List (List Territory × List Territory × List Territory × Nat) := [
""" + ",\n".join(pairs) + """
]
example : contrasts.all (fun (a, b, d, _) =>
  territories.filter (fun t => a.contains t != b.contains t) == d) = true := by decide +kernel
example : (contrasts.map (fun (_, _, _, n) => n)).sum = 686 := by decide +kernel
example : (contrasts.map (fun (_, _, d, n) => d.length * n)).sum = 767 := by decide +kernel
end UKLaw.EnactedExtent2009
"""


def report(result):
    rows = []
    for owner, row in result["acts"].items():
        n = row["resolved"]
        if n:
            ref = f'{owner}/section/{CLAUSES[int(owner.split("/")[-1])][0]}'
            rows.append(f'| [{ref}]({TNA}/{ref}/enacted) | {n:,} | {len(row["held"]):,} |')
    return """# Enacted extent for 2009 addresses missing from the dated editions

**4,405 of 7,883 original-only addresses have an express territorial reading.** The 3,478 remaining
addresses stay open. The comparison uses the [English edition inventory](../editions/dated-sources.json)
on 11 December 2026. A parent and its separately numbered children count separately.

The four UK territories yield 13,301 inside and 4,319 outside observations on the resolved addresses.
Extent describes where a provision forms part of the law. This exercise cannot decide its
commencement, application, later territorial changes or survival.
The ledger ignores extension beyond the four UK territories, including Gibraltar in c.12.

| Enacted authority | Resolved | Held in this Act |
| --- | ---: | ---: |
""" + "\n".join(rows) + """

The [reader](../../../../audit/historical_extent_2009.py) checks the enacted and dated sources for all
33 registrations with missing paths and verifies the differences against the edition receipt.
[Coverage](coverage.json) gives each resolved path, its authority and route, each original section
used as an authority, plus the outstanding paths by registration. Selection is a human review of
the frozen addresses. [Lean](Checked.lean) checks scope for each selected class, the partition,
territory counts and the differences between the two sets of labels.

* Corporation Tax Act s.1328 gives the UK rule for the body and Schedule 2. The 668 missing
  Schedule 1 addresses stay open under the exception for inherited extent. Extent also applies
  to a provision which never commenced. The Finance Act lacks a general enacted extent clause.
  Its 1,217 missing addresses remain open.
* For Acts with inherited amendments the reader uses selected independent provisions or express
  exceptions. For instance, c.22 s.237(1)–(6) concerns powers and limits on orders.
  Subsection (7) inserts text into another Act and is held. Schedule 10 is also held given
  the question of its relationship to Part 7. A power to amend by a future order does not itself
  make that amendment.
* The address comparison makes no assumption from an Act's title, the country of its legislature,
  an absent XML flag or the extent of a surviving parent.

## Separate check of shared paths

For c.20 and c.22, 686 selected shared addresses have a dated label differing from the original
express rule in 767 territory readings. The separate `extent_conflicts` field identifies only
the affected territories. None of these addresses enters the 4,405. These are review flags.
An intervening amendment, changed wording, repealed text or a publisher label can matter.

* [Local Democracy Act s.147](https://www.legislation.gov.uk/ukpga/2009/20/section/147/enacted)
  originally includes Scotland and Northern Ireland for specified powers and Part 9, and Scotland
  for Part 8. The comparison finds 81 shared addresses differing in both territories and 34 in
  Scotland only. The [dated section](https://www.legislation.gov.uk/ukpga/2009/20/section/147/2026-12-11)
  no longer lists section 85(2)–(6) in subsection (1)(b).
* [Apprenticeships Act s.268](https://www.legislation.gov.uk/ukpga/2009/22/section/268/enacted)
  includes Northern Ireland for named sections, Part 7 and Part 13. The selected shared
  addresses show 571 Northern Ireland differences. The check omits amending sections 159 and 160.
  The original s.68 includes Scotland too. The power to provide services has a separate application test.

Run offline with `python -m audit.historical_extent_2009 --expect results/2026-12-11/primary-2009/historical-extent`.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = verify()
        (work / "Checked.lean").write_text(proof(result))
        subprocess.run(["lake", "env", "lean", "-j1", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(result))
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
