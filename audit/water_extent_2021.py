"""Follow the Environment Act 2021 Part 5 amendments to their statutory extent rules."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, META, OfficialSources

AS_OF = "2026-12-11"
ASSENT = "2021-11-09"
ACT = "ukpga/2021/30"
WIA, WRA, LDA = ("ukpga/1991/" + n for n in ("56", "57", "59"))
WALES, GOWA = "anaw/2016/3", "ukpga/2006/32/section/108"
W03, W14, ERRA = "ukpga/2003/37", "ukpga/2014/21", "ukpga/2013/24"
ROOT = Path("results") / AS_OF / "primary-2021"
OUTPUT = ROOT / "water-extent"
LEDGER = ROOT / "lifecycle.jsonl.gz"
LEDGER_PIN = "3cfc2ff104a34090e9b9d8f57ca8521fa8e83c2f16c94ccb1216e51f8b0f245a"
DOC_PIN = "cba6ec1d39405a7b96d3eb0c7346ff902231bbee1bdc8661579a79d9e6160d95"
TERRITORIES = ("england", "wales", "scotland", "northernIreland")
PARENT = "Environment Act 2021 s.146(5)(f)"
BASIS = {
    "industry": "Water Industry Act 1991 s.223(3), outside Sch.2 scheme implementation",
    "resources": "Water Resources Act 1991 s.225(3), abstraction licence provisions",
    "water03": "Water Act 2003 s.105(12) and Water Resources Act 1991 s.225(3)",
    "water14": "Water Act 2014 ss.93(1)-(2), 61(11)(b), Sch.8 para.30(4)",
    "mixed88": "Water Resources Act 1991 s.225(3), Water Act 2003 s.105(12), Water Act 2014 s.93(1)-(2)",
    "drainage": "Land Drainage Act 1991 s.76(3)",
    "welsh": "Environment (Wales) Act 2016 s.83 and Government of Wales Act 2006 s.108(2), (6)(b) at enactment",
}
HEADS = {
    78: "Chapter 1 of Part 3 of the Water Industry Act 1991",
    79: "In the Water Industry Act 1991, after section 94",
    80: "In Part 4 of the Water Industry Act 1991",
    81: "In Chapter 4 of Part 4 of the Water Industry Act 1991",
    82: "In Chapter 4 of Part 4 of the Water Industry Act 1991",
    83: "In Chapter 4 of Part 4 of the Water Industry Act 1991",
    85: "In the Water Industry Act 1991, after section 27",
    86: "Part 2 of the Water Industry Act 1991",
    87: "In section 216 of the Water Industry Act 1991",
    88: "In the Water Resources Act 1991, after section 61",
    94: "Section 37 of the Land Drainage Act 1991",
    95: "Section 83 of the Environment (Wales) Act 2016",
    96: "The Land Drainage Act 1991 is amended as follows",
    97: "The Land Drainage Act 1991 is amended as follows",
}


def text(node):
    return " ".join("".join(node.itertext()).split())


def contains(index, key, phrase):
    require(phrase in text(index[key]), f"Check {key} for {phrase}")


def check_extent(root, index, addresses, extent="E+W"):
    parents = {child: parent for parent in root.iter() for child in parent}
    for key in addresses:
        node = index[key]
        while node is not None and not node.get("RestrictExtent"):
            node = parents.get(node)
        require(
            node is not None and node.get("RestrictExtent") == extent, f"Check historical target extent for {key}"
        )


def verify(sources):
    docs, hashes = {}, {}
    for owner in (ACT, WIA, WRA, LDA, WALES, W03, GOWA, W14, ERRA):
        versions = ("enacted" if owner in (ACT, W14, ERRA) else ASSENT, AS_OF)
        if owner == GOWA:
            versions = ("2016-03-21",)
        for version in versions:
            cap = sources.document(owner, version)
            hashes[cap.url] = cap.digest
            docs[owner, version] = cap.root
    require(
        sha256(json.dumps(hashes, sort_keys=True).encode()).hexdigest() == DOC_PIN,
        "Source edition changed. Recheck the statutory exceptions before using these readings",
    )
    original, addresses = {}, set()
    for (owner, version), root in docs.items():
        idx = {x.get("id"): x for x in root.iter() if x.get("id")}
        if owner == ACT:
            require(root.find(f".//{META}EnactmentDate").get("Date") == ASSENT, "Unexpected assent")
            contains(
                idx,
                "section-146-5-f",
                "an amendment or repeal has the same extent as the provision amended or repealed",
            )
            for n, phrase in HEADS.items():
                contains(idx, f"section-{n}", phrase)
            contains(idx, "section-82-2", "section 213 of the Water Industry Act 1991")
            contains(idx, "section-86-6", "After Schedule 2 insert")
            contains(idx, "schedule-13", "Procedure for appeals under section 12D")
            contains(idx, "section-86-7", "Schedule 4 to the Enterprise and Regulatory Reform Act 2013")
            contains(idx, "section-88-2", "section 27 of the Water Act 2003")
            contains(idx, "section-88-3", "paragraph 30(4) of Schedule 8 to the Water Act 2014")
            ids = {
                x.get("id"): "".join(text(x).split())
                for key in ["schedule-13", *(f"section-{n}" for n in HEADS)]
                for x in idx[key].iter()
                if x.get("id", "").startswith(key)
            }
            if version == "enacted":
                original = ids
                addresses = {ACT + "/" + key.replace("-", "/") for key in ids}
            else:
                require(ids == original, "Amendment wording or identity changed between editions")
        elif owner == WIA:
            contains(
                idx, "section-223-3", "Except for the purpose of giving effect to any scheme under Schedule 2"
            )
            contains(idx, "section-223-3", "extends to England and Wales only")
            contains(idx, "schedule-2", "transfer of the existing appointee")
            keys = [
                "section-" + n
                for n in [
                    "37A",
                    "37B",
                    "37C",
                    "37D",
                    "39B",
                    "39C",
                    "39D",
                    "94",
                    "141",
                    "27",
                    "12",
                    "13",
                    "17",
                    "213",
                    "216",
                ]
            ]
            if version == AS_OF:
                keys.extend(["section-" + n for n in ["94A", "141A", "141DA", "141DB", "27ZA", "12A", "12I"]])
                contains(idx, "schedule-2ZA", "Procedure for appeals under section 12D")
                check_extent(root, idx, ["schedule-2ZA"], "E+W+S+N.I.")
            check_extent(root, idx, keys)
        elif owner == WRA:
            for phrase in (
                "subsections (4) to (6) of section 2",
                "section 224",
                "section 166(3)",
                "territorial sea",
                "extends to England and Wales only",
            ):
                contains(idx, "section-225-3", phrase)
            contains(idx, "section-224", "Isles of Scilly")
            check_extent(
                root, idx, ["section-61"] + (["section-61ZA", "section-61ZB"] if version == AS_OF else [])
            )
        elif owner == W03:
            contains(idx, "section-105-12", "Sections 3, 4, 10 and 27 have the same extent")
            contains(idx, "section-105-12", "contained in the WRA")
            check_extent(root, idx, ["section-27"], "E+W+S")
        elif owner == W14:
            contains(idx, "section-93-1", "extends to England and Wales only")
            contains(idx, "section-93-2", "Schedule 8 extend also to Scotland, but only so far as required")
            contains(idx, "section-61-11-b", "River Esk")
            contains(idx, "section-61-11-b", "situated in Scotland")
            if version == "enacted":
                contains(idx, "schedule-8-paragraph-30-4", "Each reference to an enactment")
        elif owner == ERRA:
            contains(idx, "section-102-3", "Part 3 extends to England and Wales, Scotland and Northern Ireland")
            contains(idx, "schedule-4-paragraph-35-3", "specialist utility functions")
        elif owner == LDA:
            contains(idx, "section-76-3", "This Act extends to England and Wales only")
            check_extent(
                root, idx, ["section-" + n for n in ["37", "65", "41", "42", "44", "45", "46", "70", "72"]]
            )
        elif owner == WALES:
            require(root.find(f".//{META}EnactmentDate").get("Date") == "2016-03-21", "Welsh assent")
            contains(idx, "section-83", "Land Drainage Act 1991")
            check_extent(root, idx, ["section-83"])
        elif owner == GOWA:
            contains(idx, "section-108-2", "is not law so far as")
            contains(idx, "section-108-6-b", "it extends otherwise than only to England and Wales")
    return addresses, hashes


def basis(path, territory):
    if territory not in ("scotland", "northernIreland") or not path.startswith(ACT + "/"):
        return None
    local = path.removeprefix(ACT + "/")
    if local == "schedule/13":
        return "industry"
    match local.split("/"):
        case ["section", "78" | "79" | "80" | "81" | "82" | "83" | "85", *_]:
            return "industry"
        case ["section", "86", "1" | "2" | "3" | "4" | "5" | "6"]:
            return "industry"
        case ["section", "88", "1"]:
            return "resources"
        case ["section", "88", "2"] if territory == "northernIreland":
            return "water03"
        case ["section", "88", "3"] if territory == "northernIreland":
            return "water14"
        case ["section", "88"] if territory == "northernIreland":
            return "mixed88"
        case ["section", "94" | "96" | "97", *_]:
            return "drainage"
        case ["section", "95", *_]:
            return "welsh"
    return None


def decide(addresses, records):
    expected = {(p, t) for p in addresses for t in TERRITORIES}
    reviewed = {}
    for row in records:
        if row["path"] not in addresses:
            continue
        key = row["path"], row["territory"]
        require(row["act"] == ACT and key in expected and key not in reviewed, "Duplicate or unexpected row")
        reviewed[key] = row
    require(reviewed.keys() == expected, "Missing annual addresses or territories")
    decisions = []
    for path in sorted(addresses):
        for territory in TERRITORIES:
            reason = basis(path, territory)
            if not reason:
                continue
            row = reviewed[path, territory]
            require(
                row["extent_reading"] == "insidePublishedExtent"
                and row["start"][0] in ("noWholeAuthorityLocated", "wholeStarted", "fullyStartedBy")
                and row["reported_later_effects"] is True,
                "Unexpected annual reading",
            )
            decisions.append(
                {
                    "act": ACT,
                    "path": path,
                    "territory": territory,
                    "prior": row["start"],
                    "start": ["outsidePublishedExtent"],
                    "ordinary": ["outsidePublishedExtent"],
                    "reported_later_effects": row["reported_later_effects"],
                    "basis": PARENT + " and " + BASIS[reason],
                }
            )
    return decisions


def proof(addresses, decisions):
    index = {(row["path"], row["territory"]): row for row in decisions}
    require(len(index) == len(decisions), "Duplicate extent decision")
    rows = []
    for path in sorted(addresses):
        values = []
        for territory in TERRITORIES:
            row = index.get((path, territory))
            if row:
                require(
                    row["start"] == row["ordinary"] == ["outsidePublishedExtent"],
                    "Both lifecycle readings must be outside extent",
                )
                values.append("." + row["prior"][0])
            else:
                values.append(".keep")
        rows.append("  (" + json.dumps(path.removeprefix(ACT + "/").split("/")) + ", [" + ", ".join(values) + "])")
    return (
        """import Std

namespace EnvironmentWater
set_option maxRecDepth 8192
set_option maxHeartbeats 0

inductive Territory where
  | england | wales | scotland | northernIreland
deriving DecidableEq, BEq

inductive Prior where
  | keep | wholeStarted | fullyStartedBy | noWholeAuthorityLocated
deriving DecidableEq, BEq

inductive Target where
  | industry | resources | drainage | welsh | water03 | water14 | mixed88 | reserved
deriving DecidableEq, BEq

/-- Only over the reviewed text, with the three reserved addresses and mixed scopes preserved. -/
def target (path : List String) : Target :=
  match path with
  | ["schedule", "13"] => .industry
  | "section" :: n :: rest =>
    if ["78","79","80","81","82","83","85"].contains n then .industry
    else if n == "86" && [["1"],["2"],["3"],["4"],["5"],["6"]].contains rest then .industry
    else if n == "88" then
      match rest with
      | [] => .mixed88
      | ["1"] => .resources
      | ["2"] => .water03
      | ["3"] => .water14
      | _ => .reserved
    else if ["94","96","97"].contains n then .drainage
    else if n == "95" then .welsh
    else .reserved
  | _ => .reserved

def excludes (t : Target) (r : Territory) : Bool :=
  match t with
  | .industry | .resources | .drainage | .welsh => r == .scotland || r == .northernIreland
  | .water03 | .water14 | .mixed88 => r == .northernIreland
  | .reserved => false

theorem noEnglandOrWalesExclusions (t : Target) :
    excludes t .england = false ∧ excludes t .wales = false := by cases t <;> decide

theorem exceptions :
    excludes (target ["section", "86", "7"]) .northernIreland = false ∧
    excludes (target ["section", "86"]) .scotland = false ∧
    excludes (target ["section", "87"]) .scotland = false ∧
    excludes (target ["section", "88", "1"]) .scotland = true ∧
    excludes (target ["section", "88", "2"]) .scotland = false ∧
    excludes (target ["section", "88", "3"]) .scotland = false ∧
    excludes (target ["section", "88", "3"]) .northernIreland = true := by decide +kernel

def rows : List (List String × List Prior) := [
"""
        + ",\n".join(rows)
        + """]

def regions : List Territory := [.england, .wales, .scotland, .northernIreland]

theorem exactDecisions :
    rows.length = 87 ∧
    rows.all (fun r => (r.2.map (· != .keep)) == regions.map (excludes (target r.1))) = true := by
  decide +kernel

def count (p : Prior) := (rows.flatMap Prod.snd).count p

theorem reconciled :
    count .wholeStarted = 49 ∧ count .fullyStartedBy = 2 ∧
    count .noWholeAuthorityLocated = 114 ∧ count .keep = 183 := by decide +kernel

end EnvironmentWater
"""
    )


REPORT = """# Environment Act 2021 · Water amendments

At 11 December 2026 this review narrows **165 of 348 address and territory pairs** across
84 of 87 reviewed addresses. It moves 114 unresolved starts, 49 exact starts and 2 upper
bounds to outside extent. The 183 other pairs retain the annual reading. All 165 had a
later-effect flag, which remains in the evidence. No English or Welsh reading changes.

[Section 146(5)(f)](https://www.legislation.gov.uk/ukpga/2021/30/section/146/enacted)
gives an amendment or repeal the same extent as the provision it changes. The annual
edition can carry broader inherited XML labels. The statutory test concerns jurisdiction,
so language about an undertaker’s service area cannot by itself justify an exclusion.

| Environment Act address | Grounds for excluding Scotland and Northern Ireland unless otherwise specified |
| --- | --- |
| Sections 78–83 and 85 | [Water Industry Act 1991 s.223(3)](https://www.legislation.gov.uk/ukpga/1991/56/section/223/2021-11-09) limits extent to England and Wales except for giving effect to Schedule 2 schemes. The amendments concern planning, monitoring, reporting, storm overflows and the related regulation procedure. They do not implement a transfer scheme. |
| Section 86(1)–(6) and Schedule 13 | The same rule covers appointment conditions and appeals. Section 86(6) inserts [Schedule 2ZA](https://www.legislation.gov.uk/ukpga/1991/56/schedule/2ZA) after Schedule 2. This is a separate appeals procedure under s.12D. The UK-wide metadata on the Schedules container does not make this a Schedule 2 scheme. |
| Section 88(1) | [Water Resources Act 1991 s.225(3)](https://www.legislation.gov.uk/ukpga/1991/57/section/225/2021-11-09) governs the new abstraction compensation provisions 61ZA and 61ZB. Those targets have England and Wales extent. The references to s.2(4)–(6), the Isles of Scilly, s.166(3) in Scotland and territorial sea extensions do not identify a Scottish or Northern Irish extension of these provisions. |
| Section 88(2) | **Northern Ireland only.** [Water Act 2003 s.105(12)](https://www.legislation.gov.uk/ukpga/2003/37/section/105) gives s.27 the extent it would have in the Water Resources Act. The XML group for s.27 includes Scotland. This review leaves that discrepancy open. |
| Section 88(3) and section 88 as a whole | **Northern Ireland only.** [Water Act 2014 s.93(1)–(2)](https://www.legislation.gov.uk/ukpga/2014/21/section/93/enacted) permits Schedule 8 also to extend to Scotland for the limited River Esk purpose in s.61(11)(b). No decision is made on whether the particular repeal reaches Scotland. All three amended provisions exclude Northern Ireland. |
| Sections 94, 96 and 97 | [Land Drainage Act 1991 s.76(3)](https://www.legislation.gov.uk/ukpga/1991/59/section/76) limits the Act to England and Wales. |
| Section 95 | The target is [Environment (Wales) Act 2016 s.83](https://www.legislation.gov.uk/anaw/2016/3/section/83/enacted). The [Government of Wales Act 2006 s.108(2), (6)(b)](https://www.legislation.gov.uk/ukpga/2006/32/section/108/2016-03-21) at Welsh assent excluded extension beyond England and Wales. The review does not decide the application of Welsh regulations in England. |

## Reservations and verification

Section 86(7) amends Schedule 4 to the Enterprise and Regulatory Reform Act 2013.
[Section 102(3)](https://www.legislation.gov.uk/ukpga/2013/24/section/102/enacted)
covers Part 3 across the UK with exceptions for specified Schedule 6 paragraphs. This
prevents an exclusion for the whole of section 86. Section 87 amends the general
document service rule in s.216. Its possible use to implement a [Schedule 2
scheme](https://www.legislation.gov.uk/ukpga/1991/56/schedule/2) is left open.

The [reader](../../../../audit/water_extent_2021.py) checks 17 official XML captures,
compares enacted and dated amendment wording, and matches every reviewed address to
four annual ledger rows. The [receipt](coverage.json) preserves prior dates and sources.
[Lean](Checked.lean) checks the exclusions against the encoded target rules at every
reviewed address and reconciles prior categories. The legal reading and source extraction
are external judgments. Neither the original dates nor the exclusions establish continuing
legal effect. The [annual assessment](../REPORT.md) is unchanged.

~~~sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -B -m audit.water_extent_2021 --expect results/2026-12-11/primary-2021/water-extent
~~~
"""


def run(output=OUTPUT, expected=None, *, offline=True):
    require(digest(LEDGER) == LEDGER_PIN, "Annual ledger changed")
    addresses, hashes = verify(OfficialSources(CACHE / "official", offline=offline, timeout=40))
    with gzip.open(LEDGER) as stream:
        decisions = decide(addresses, (json.loads(row) for row in stream if ACT.encode() in row))
    counts = Counter(d["prior"][0] for d in decisions)
    require(
        counts == {"noWholeAuthorityLocated": 114, "wholeStarted": 49, "fullyStartedBy": 2}
        and len({d["path"] for d in decisions}) == 84,
        "Unexpected extent totals",
    )
    with TemporaryDirectory() as work:
        temp = Path(work)
        check = temp / "Checked.lean"
        check.write_text(proof(addresses, decisions))
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", str(check)], check=True)
        (temp / "REPORT.md").write_text(REPORT)
        record = {
            "as_of": AS_OF,
            "in_force_denominator": None,
            "reviewed_addresses": len(addresses),
            "counts": dict(counts),
            "decisions": decisions,
            "sources": hashes,
            "dependencies": {
                str(p): digest(p)
                for p in (
                    LEDGER,
                    Path("audit/water_extent_2021.py"),
                    Path("audit/sources.py"),
                    Path("audit/recovered_appointments.py"),
                    Path("audit/bulk_inputs.py"),
                    Path("audit/bulk.py"),
                )
            },
            "outputs": {p.name: digest(p) for p in (check, temp / "REPORT.md")},
        }
        json_file(temp / "coverage.json", record)
        if expected is not None:
            for file in temp.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Mismatch in {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(parents=True, exist_ok=True)
            for file in temp.iterdir():
                (output / file.name).write_bytes(file.read_bytes())
        return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--online", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, offline=not args.online)["counts"])
