"""Reconcile Environment Act 2021 section 56 with the extent of the amended Schedule."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources
from .tax_insertions_2017 import named, signature
from .tax_parts import reviewed_edition

DAY = "2026-12-11"
BASE = Path("results") / DAY / "primary-2021"
OUTPUT = BASE / "environment-extent"
LEDGER = BASE / "lifecycle.jsonl.gz"
RECEIPT = BASE / "coverage.json"
OWNER = "ukpga/2021/30"
TARGET = "ukpga/2008/27"
ORDER = "nisr/2022/54"
PATH = OWNER + "/section/56"
BASIS = "Environment Act 2021 ss.56 and 146(3)(e), Climate Change Act 2008 s.99(3) and Sch.6"
ASSENT, EW, NI = "2021-11-09", "2022-01-09", "2022-02-28"
EXTENT = "E+W+N.I."
SCOTLAND = "scotland"
INSERTION = "key-28b377a60c75895cf79dd4a0117c72cf"
SUBSTITUTION = "key-2c34b23b8118b1e8a2763ba07943ad2e"
MATERIAL = "b442b908585ad6003d7676a279a90cbdc7c059528e545df030c6bebfcc3157f5"
FILES = (
    LEDGER,
    RECEIPT,
    Path("audit/environment_extent_2021.py"),
    *(
        Path("audit") / f"{n}.py"
        for n in (
            "primary_cohort_sources",
            "remote_gambling_2014",
            "tax_insertions_2017",
            "tax_parts",
            "sources",
            "primary_commencement",
        )
    ),
    *(Path("UKLaw/Interpretation") / f"{n}.lean" for n in ("PrimaryCommencement", "ProvisionLifecycle")),
)


def elements(node):
    return [text(t) for t in node.iter(LEG + "Text")]


def extent(node, uid):
    """Keep the closest explicit extent and verify no ancestor narrows it."""
    el = named(node, uid)
    parents = {child: parent for parent in node.iter() for child in parent}
    explicit = []
    while el is not None:
        if declared := el.get("RestrictExtent"):
            explicit.append(declared)
        el = parents.get(el)
    require(
        explicit and all(set(explicit[0].split("+")) <= set(t.split("+")) for t in explicit),
        "Unresolved or conflicting XML extent",
    )
    return explicit[0]


def sections(original):
    """Exhaust the express exceptions before using section 146(3)(e)."""
    sub = named(original, "section-146-3")
    rules = {e.get("id").split("-")[-1]: elements(e) for e in sub.iter(LEG + "P3")}
    require(list(rules) == list("abcde") and elements(sub)[0].startswith("In Part 3 of this Act"), "Check Part 3")
    cases = {k: [int(m) for t in rules[k] for m in re.findall(r"^sections? (\d+)\b", t)] for k in "abcd"}
    require(
        cases == {"a": [50, 51, 52, 53, 63], "b": [54, 55], "c": [60, 66, 68], "d": [71]}
        and all("56" not in phrase for phrase in elements(sub))
        and rules["e"]
        == [
            (
                "an amendment or repeal has the same extent as the provision amended or repealed, "
                "except where contained in a provision for which a different extent is provided by this subsection."
            )
        ],
        "Check the Part 3 extent and all exceptions",
    )
    require(
        "Scotland and Northern Ireland" in rules["a"][0]
        and "England and Wales and Northern Ireland" in rules["b"][0]
        and "England and Wales—" in rules["c"][0]
        and "extends to Northern Ireland" in rules["d"][0],
        "Check express territories",
    )
    return cases


def verify_target(doc, version, replacement):
    root = doc.root
    node = named(root, "section-99-3")
    require(len(elements(node)) == 1, "Ambiguous section 99(3)")
    clause = elements(node)[0]
    prefix = "Section 77 and Schedule 6 (charges for "
    suffix = ") extend to England and Wales and Northern Ireland only."
    if version == "enacted":
        require(clause == prefix + "single use carrier bags" + suffix, "Unexpected original extent")
    else:
        # Retained NI substitutions coexist in CLML. Compare each reading separately.
        t = next(node.iter(LEG + "Text"))
        require(
            (t.text, t[-1].tail) == (prefix, suffix)
            and [(c.tag, c.get("Extent"), c.get("CommentaryRef"), text(c)) for c in t]
            == [
                (LEG + "Repeal", "N.I.", SUBSTITUTION, "single use carrier bags"),
                (LEG + "Addition", "N.I.", SUBSTITUTION, "carrier bags"),
            ],
            "Territorial or descriptive words changed in section 99(3)",
        )
        require(extent(root, "schedule-6") == EXTENT, "Schedule 6 extent changed")
    inserted = [e for e in named(root, "schedule-6").iter() if e.get("id") == "schedule-6-paragraph-6A"]
    if version in ("enacted", ASSENT):
        require(not inserted, "Paragraph already there before the amendment")
    else:
        require(
            len(inserted) == 1
            and signature(inserted[0]) == signature(replacement)
            and extent(root, "schedule-6-paragraph-6A") == EXTENT
            and {c.get("CommentaryRef") for c in inserted[0].iter(LEG + "Addition")} == {INSERTION},
            "Dated target or source link does not match the insertion",
        )
    return {
        "edition": version,
        "schedule_extent": None if version == "enacted" else EXTENT,
        "paragraph_matches_insertion": bool(inserted),
    }


def stage_pairs(record):
    return [(v["day"], v["attributes"]["Qualification"]) for v in record["stages"]]


def effects(sources):
    data = {n: changes(sources, feed_for(sources, n), n) for n in (OWNER, TARGET, ORDER)}
    controls = [r for r in data[OWNER] if r["affected_label"] == "s. 56"]
    require(
        len(controls) == 2
        and all(
            r["type"] == "coming into force"
            and r["affected_path"] == PATH
            and not r["savings"]
            and len(r["stages"]) == 1
            for r in controls
        )
        and {r["affecting_path"]: stage_pairs(r) for r in controls}
        == {OWNER + "/section/147/2/f": [(EW, "for E.W.")], ORDER + "/article/2/1/h": [(NI, "for N.I.")]}
        and not data[ORDER],
        "Unexpected commencement or change to the NI order",
    )
    target = {r["id"]: r for r in data[TARGET]}
    entry = target[INSERTION]
    require(
        entry["type"] == "inserted"
        and entry["affected_label"] == "Sch. 6 para. 6A and cross-heading"
        and entry["affecting_path"] == PATH
        and stage_pairs(entry) == [(EW, "for E.W."), (NI, "for N.I.")]
        and target[SUBSTITUTION]["affecting_path"] == "nia/2014/7/section/1/b"
        and stage_pairs(target[SUBSTITUTION]) == [("2014-04-28", "wholly in force")],
        "Check amendment to Schedule 6",
    )
    return {
        "counts": {n: len(v) for n, v in data.items()},
        "starts": {r["id"]: r["affecting_path"] for r in controls},
        "insertion": INSERTION,
        "stages": [list(p) for p in stage_pairs(entry)],
        "ni_words": SUBSTITUTION,
    }


def examine(sources):
    owner = sources.document(OWNER, "enacted")
    target = sources.document(TARGET, "enacted")
    root = owner.root
    require(
        read_assent(owner) == {"day": ASSENT, "printed_dates": (ASSENT,)}
        and read_assent(target)["day"] == "2008-11-26",
        "Assent mismatch",
    )
    instruction = named(named(root, "part-3"), "section-56")
    require(
        elements(instruction)[0]
        == "In Schedule 6 to the Climate Change Act 2008 (power to impose carrier bag charge) after paragraph 6 insert—"
        and named(named(root, "part-8"), "section-146") is named(root, "section-146")
        and "this Part of this Act" in text(named(root, "section-147-1-b"))
        and "day on which this Act is passed" in elements(named(root, "section-147-1"))[0]
        and "this Part come into force on the day this Act is passed"
        in text(named(named(target.root, "part-6"), "section-100-1"))
        and named(named(target.root, "part-6"), "section-99-3") is named(target.root, "section-99-3"),
        "Check the extent rules and their own starts",
    )
    exceptions = sections(root)
    (replacement,) = [e for e in instruction.iter(LEG + "P1") if e is not instruction]
    require(
        text(replacement).startswith("6A 1 This paragraph applies to regulations made by—")
        and "the Secretary of State" in text(replacement)
        and "Rural Affairs in Northern Ireland" in text(replacement),
        "Wrong amendment",
    )
    ni_words = sources.document("nia/2014/7", "enacted")
    require(
        "for “single use carrier bags” (wherever occurring) substitute “carrier bags”."
        in text(named(ni_words.root, "section-1-b")),
        "Wrong NI amendment",
    )
    targets = [verify_target(target, "enacted", replacement)]
    for v in (ASSENT, EW, NI, DAY):
        targets.append(verify_target(reviewed_edition(sources, TARGET, v), v, replacement))
    for v in (EW, NI, DAY):
        dated = reviewed_edition(sources, OWNER, v).root
        require(
            extent(dated, "section-56") == "E+W+S+N.I."
            and all(
                signature(named(root, n)) == signature(named(dated, n))
                for n in ("section-56", "section-146-3", "section-147-2-f", "section-147-5", "section-147-6-h")
            ),
            "Check the published amendment, extent and commencement",
        )
    order = sources.document(ORDER, "made")
    require(
        "2 months beginning with the day on which this Act is passed" in elements(named(root, "section-147-2"))[0]
        and elements(named(root, "section-147-2-f"))
        == ["section 56 (carrier bag charge) so far as relating to England and Wales;"]
        and elements(named(root, "section-147-6-h"))
        == ["section 56 (carrier bag charge) so far as relating to Northern Ireland;"]
        and "56" not in text(named(root, "section-147-5"))
        and "147(6)" in text(order.root.find(".//" + LEG + "SecondaryPrelims"))
        and elements(named(order.root, "article-2-1-h")) == ["section 56 (charges for carrier bags);"]
        and "is 28th February 2022." in elements(named(order.root, "article-2"))
        and "section 50(6)" in text(named(order.root, "article-3")),
        "Confirm the two territorial stages",
    )
    return {
        "part3_exceptions": exceptions,
        "published_owner_extent": "E+W+S+N.I.",
        "target_editions": targets,
        "effects": effects(sources),
        "assent": ASSENT,
        "as_of": DAY,
        "in_force_denominator": None,
    }


def decision(rows):
    by_area = {r["territory"]: r for r in rows}
    require(
        len(rows) == len(by_area) == 4
        and set(by_area) == set(TERRITORIES)
        and all(
            r["act"] == OWNER
            and r["path"] == PATH
            and r["extent_reading"] == "insidePublishedExtent"
            and r["reported_later_effects"] is True
            and not r["remainder_days"]
            for r in rows
        ),
        "A different address, territory or annual extent",
    )
    for t, day in (("england", EW), ("wales", EW), ("northernIreland", NI)):
        require(
            by_area[t]["start"] == ["wholeStarted", day] and by_area[t]["whole_days"] == [day],
            "Do not replace an existing start",
        )
    row = by_area[SCOTLAND]
    require(
        row["start"] == ["noWholeAuthorityLocated"]
        and not row["whole_days"]
        and row["ordinary"] == ["startNeedsReview"],
        "The Scottish baseline changed",
    )
    return {
        "act": OWNER,
        "path": PATH,
        "territory": SCOTLAND,
        "prior": row["start"],
        "start": ["outsidePublishedExtent"],
        "ordinary": ["outsidePublishedExtent"],
        "basis": BASIS,
        "reported_later_effects": row["reported_later_effects"],
    }


def annual(data):
    require(
        digest(RECEIPT) == "1c701d83d357789ee515691bf2f927b86d7b4a245921b3d951407d797c516a42"
        and digest(LEDGER) == json.loads(RECEIPT.read_bytes())["ledger_hashes"][LEDGER.name],
        "Check annual hashes",
    )
    with gzip.open(LEDGER) as stream:
        rows = [json.loads(line) for line in stream if OWNER.encode() in line]
    affected = [r for r in rows if r["path"] == PATH or r["path"].startswith(PATH + "/")]
    data["decisions"] = [decision(affected)]
    data["prior_by_territory"] = {r["territory"]: r["start"] for r in affected}
    data["resolved"] = 1
    data["other_scottish_rows_for_review"] = {
        str(n): dict(
            Counter(
                r["start"][0]
                for r in rows
                if r["territory"] == SCOTLAND and r["path"].split("/")[3:5] == ["section", str(n)]
            )
        )
        for n in (
            57,
            58,
            59,
            61,
            62,
            64,
            65,
            67,
            69,
            70,
            72,
            78,
            79,
            80,
            81,
            82,
            83,
            85,
            86,
            87,
            88,
            94,
            95,
            96,
            97,
        )
    }


def proof(data):
    cases = data["part3_exceptions"]
    return f"""import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.EnvironmentExtent2021
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.PrimaryCommencement

-- Climate Change Act 2008 s.99(3), verified independently of the amending Act's metadata.
def scheduleSix : List Territory := [.england, .wales, .northernIreland]

-- Section 146(3)(a)-(d) override the inherited extent for enumerated sections.
-- 'target' is the extent of the particular provision being amended, not its parent Act.
def partThreeAmendment (sectionNumber : Nat) (target : List Territory) : List Territory :=
  if {cases["a"]}.contains sectionNumber then [.england, .wales, .scotland, .northernIreland]
  else if {cases["b"]}.contains sectionNumber then [.england, .wales, .northernIreland]
  else if {cases["c"]}.contains sectionNumber then [.england, .wales]
  else if {cases["d"]}.contains sectionNumber then [.northernIreland]
  else target

theorem inherited (target : List Territory) : partThreeAmendment 56 target = target := by rfl
example : (partThreeAmendment 63 scheduleSix).contains .scotland = true := by decide +kernel

private def today : PlainDate := {day_term(DAY)}
private def assent : PlainDate := {day_term(ASSENT)}
private def ew : PlainDate := {day_term(EW)}
private def ni : PlainDate := {day_term(NI)}

example : readTiming .parliamentAct assent .commencement (.monthsFromAssent 2) =
    .dated .commencement ew := by decide +kernel

def territorialStart (t : Territory) (niOrder : Option PlainDate) : StartReading :=
  let extent : TerritorialEvidence := if (partThreeAmendment 56 scheduleSix).contains t then
    .insidePublishedExtent else .outsidePublishedExtent
  let stages := match t with
    | .england | .wales => [ew]
    | .northernIreland => niOrder.toList
    | .scotland => []
  readStart today extent stages []

theorem scotland (order : Option PlainDate) :
    territorialStart .scotland order = .outsidePublishedExtent := by rfl

example : readStart today .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readOrdinary today (territorialStart .scotland (some ni)) none true = .outsidePublishedExtent ∧
    territorialStart .england (some ni) = .wholeStarted ew ∧
    territorialStart .wales (some ni) = .wholeStarted ew ∧
    territorialStart .northernIreland none = .noWholeAuthorityLocated ∧
    territorialStart .northernIreland (some ni) = .wholeStarted ni := by decide +kernel

end UKLaw.EnvironmentExtent2021
"""


def report(data):
    counts = data["effects"]["counts"]
    return f"""# Environment Act 2021 section 56

**One Scottish row changes from an open start to outside extent.** The original annual ledger is unchanged. The English, Welsh and Northern Irish dates are preserved.

| Territory | Reviewed result | Authority |
| --- | --- | --- |
| England and Wales | 9 January 2022 | [Section 147(2)(f)](https://www.legislation.gov.uk/ukpga/2021/30/section/147/enacted) sets two months from assent on 9 November 2021 |
| Northern Ireland | 28 February 2022 | Section 147(6)(h) and [S.R. 2022/54 article 2(1)(h)](https://www.legislation.gov.uk/nisr/2022/54/article/2/made) |
| Scotland | Outside extent | [Section 146(3)(e)](https://www.legislation.gov.uk/ukpga/2021/30/section/146/enacted) and [Climate Change Act 2008 section 99(3)](https://www.legislation.gov.uk/ukpga/2008/27/section/99) |

## Reason for the change

[Section 56](https://www.legislation.gov.uk/ukpga/2021/30/section/56/enacted) consists of a single instruction inserting the registration power into Schedule 6 to the 2008 Act. The numbered material in the quotation belongs to that Schedule. The annual ledger accordingly contains just one section 56 address in each territory.

The express exceptions in section 146(3)(a)–(d) omit section 56. Paragraph (e) therefore gives this amendment the extent of its target. The target's own extent provision limits Schedule 6 to England, Wales and Northern Ireland. The 2014 [Northern Ireland terminology change](https://www.legislation.gov.uk/nia/2014/7/section/1/enacted) alters the description of carrier bags in section 99(3) and leaves the territorial words intact. The original and revised versions at assent, each territorial start and 11 December 2026 support this reading. [Paragraph 6A](https://www.legislation.gov.uk/ukpga/2008/27/schedule/6/paragraph/6A) matches the insertion, including numbered descendants.

The amending section's XML group displays UK-wide extent. The amended Schedule and the enacted rule supply the narrower extent. The ledger label `outsidePublishedExtent` here records that statutory reading despite the broader source tag. Absence of a Scottish appointment alone would be insufficient. No conclusion follows about current regulations, fees or liabilities.

## Verification and further review

The [reader](../../../../audit/environment_extent_2021.py) checks the source editions and the three complete affected-legislation feeds, containing {counts[OWNER]}, {counts[TARGET]} and {counts[ORDER]} entries respectively for the 2021 Act, the 2008 Act and the NI Order. The [receipt](coverage.json) preserves the later-effect flag and both appointment references. [Lean](Checked.lean) checks statutory inheritance given the reviewed targets and exceptions, the two-month date, and all four outcomes. Text extraction, address matching and legal interpretation remain separate checks.

The other Scottish rows listed in the receipt remain unchanged. Review of sections 59, 61, 65 and 67 requires the Northern Ireland waste instruments. Sections 57, 58, 64 and 69 need separate checks for each target. Section 72 and Schedule 11 concern air quality. Sections 78–88 and 94–96 require the water and drainage legislation, including exceptions to the normal extent and amendments to other Acts. These checks should cover existing starts as well as open rows.

To repeat offline with the official captures available, run

~~~sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.environment_extent_2021 --expect {OUTPUT} --output .audit-cache/environment-extent-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    sources = OfficialSources(CACHE / "official", offline=True)
    data = examine(sources)
    require(
        sha256(json.dumps(sources.used, sort_keys=True).encode()).hexdigest() == MATERIAL, "Check source captures"
    )
    annual(data)
    data["sources"] = dict(sorted(sources.used.items()))
    data["dependencies"] = {str(f): digest(f) for f in FILES}
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp)
        lean = path / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (path / "REPORT.md").write_text(report(data))
        data["outputs"] = {k.name: digest(k) for k in sorted(path.iterdir())}
        json_file(path / "coverage.json", data)
        if expected is not None:
            for file in path.iterdir():
                require(digest(expected / file.name) == digest(file), f"Different {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for file in path.iterdir():
                file.replace(output / file.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["decisions"])
