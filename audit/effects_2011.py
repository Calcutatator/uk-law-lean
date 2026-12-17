"""Reconcile every original primary registration of 2011 with published effects."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_timing_2011 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .reviewed_timing_2013 import effect_inventory
from .sources import CACHE, LEG, OfficialSources
from .supplemental_orders_2011 import additional

OUTPUT = timing.ROOT / "published-effects"
PROPERTY = "asp/2011/8"
FOREIGN = "asp/2011/88"
ORDERS = {
    "ssi/2011/328": ("1(3)", "2", "3", "7", "10(5)", "13", "14", "15", "25", "26"),
    "ssi/2012/149": ("1(1)", "3", "4 to 6", "7", "8 and 9", "10(1) to (4)", "11", "13", "16"),
}
DEPENDENCIES = timing.DEPENDENCIES | set(map(Path, (
    "audit/effects_2011.py", "audit/reviewed_timing_2013.py", "audit/remote_gambling_2014.py",
    "audit/supplemental_orders_2011.py", "audit/provision_changes.py", "UKLaw/Legislation/PropertyFactors2011.lean",
    "results/2026-12-11/primary-2011/primary-timing/coverage.json",
)))


def parts(schedule):
    rows = []
    for node in schedule.iter():
        if not node.tag.endswith("}tr"):
            continue
        cells = [" ".join(" ".join(cell.itertext()).split()) for cell in node]
        if cells and cells[0] and not cells[0].startswith("Column 1"):
            require(len(cells) == 3, "Unexpected schedule format")
            rows.append(cells)
    return rows


def orders(sources):
    results = {}
    for item, expected in ORDERS.items():
        doc = sources.document(item, "made")
        words = source_words(doc, item)
        schedule, = doc.root.iter(LEG + "Schedule")
        rows = parts(schedule)
        labels = [r[0].removeprefix("Section ").removeprefix("Sections ") for r in rows]
        require(tuple(labels) == expected, f"Review appointment list in {item}")
        control = feed_for(sources, item)
        require(not changes(sources, control, item), f"Review later changes to {item}")
        section3, = [r for r in rows if r[0] == "Section 3"]
        article, = words["article/2/1"]
        require("Property Factors (Scotland) Act 2011" in article and "column 1" in article,
                f"Check order identity at {item}")
        if item == "ssi/2011/328":
            require("23rd September 2011" in article and "Only for the purpose of enabling determinations of fees"
                    in section3[2], "Check preparatory commencement")
        else:
            require("1stJuly2012" in article.replace(" ", "") and "not already in force" in section3[2],
                    "Check remaining purposes")
            require("not guilty of an offence under section12(1)" in words["article/3"][0]
                    and "not operating as a property factor on 1st July 2012" in words["article/3/a"][0]
                    and "1stOctober 2012 having made an application" in words["article/3/a"][0]
                    and "application has not yet been determined" in words["article/3/b"][0],
                    "Check transitional exception")
        results[item] = {"schedule": rows, "articles": words, "later_changes": control}
    return results


def section12(sources, acts):
    rows = changes(sources, feed_for(sources, PROPERTY), PROPERTY)
    starts = [r for r in rows if r["type"] == "coming into force"]
    discrepancy, = [r for r in starts if r["affecting_act"] == FOREIGN]
    require({r["affecting_act"] for r in starts} == {PROPERTY, FOREIGN, *ORDERS}
            and PROPERTY in acts and FOREIGN not in acts and len([k for k in acts if k.startswith("asp/")]) == 16,
            "Review Scottish roster or order set")
    stage, = discrepancy["stages"]
    require(discrepancy["affected_path"] == PROPERTY + "/section/12"
            and discrepancy["affecting_path"] == FOREIGN + "/section/33/2"
            and stage["qualification"] == "whole" and stage["day"] == "2012-10-01", "Different record")
    current = sources.document(PROPERTY, str(AS_OF))
    section, = current.root.findall('.//*[@id="section-12"]')
    ref = discrepancy["id"]
    annotation, = [c for c in current.root.iter(LEG + "Commentary") if c.get("id") == ref]
    note = " ".join(" ".join(annotation.itertext()).split())
    require(ref in {x.get("Ref") for x in section.iter(LEG + "CommentaryRef")}
            and note == discrepancy["attributes"]["SuggestedCommentary"] == "S. 12 in force at 1.10.2012, see s. 33(2)",
            "Unmatched commentary")
    original = sources.document(PROPERTY, "enacted")
    words = authority_passages(original, PROPERTY)[0]
    for part, number in (("part-1", "12"), ("part-3", "33")):
        require(original.root.find(f'.//*[@id="{part}"]//*[@id="section-{number}"]') is not None, "Part changed")
    require("1 October 2012 or such earlier date" in words["section/33/2"]
            and "Except where subsection (2) or (3) applies" in words["section/12/1"]
            and "on the day on which section 3 comes into force" in words["section/12/2/a"]
            and "application has not yet been determined" in words["section/12/2/b"]
            and "removed from the register under section 8(1)" in words["section/12/3"]
            and "appeal is concluded" in words["section/12/3/b"]
            and "an application is determined only when" in words["section/12/8/a"],
            "Review the Act's timing or exception")
    return {"record": discrepancy, "annotation": note, "enacted": original.url, "dated": current.url,
            "fallback": words["section/33/2"], "orders": orders(sources)}


def prove(result, path):
    inv = result["inventory"]
    starts = inv["types"]["coming into force"]
    terms = ", ".join(str(x) for x in inv["by_act"].values())
    types = ", ".join(str(x) for x in inv["types"].values())
    total = inv["total"]
    sizes = [len(inv["candidate_instruments"]), len(result["church_orders"])]
    path.write_text(f"""import UKLaw.Legislation.PropertyFactors2011

-- The reader checks the roster, paths, feed identity and both order schedules.
-- The sums below concern feed entries, which can have multiple legal targets.
example : ([{terms}] : List Nat).sum = {total} := by decide +kernel
example : ([{types}] : List Nat).sum = {total} := by decide +kernel
example : {starts} + {total-starts} = {total} := by decide +kernel
example : {sizes[0]} + {sizes[1]} = {sum(sizes)} := by decide +kernel

open UKLaw.Legislation.PropertyFactors2011
private def arrivedLater : Facts :=
  ⟨.unverified, .established, .unverified, .ruledOut, .ruledOut,
   .ruledOut, .established, .established, .established⟩
example : transition arrivedLater = .established ∧
    exceptionApplies arrivedLater = .established ∧
    transition {{ arrivedLater with operatingJuly1 := .established }} = .ruledOut ∧
    transition {{ arrivedLater with applicationPendingUnderOrder := .unverified }} = .unverified := by decide +kernel
""")
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)


def run(output, expected=None):
    sources = OfficialSources(CACHE / "official", offline=True)
    regular, extra, _, _ = timing.inventory(sources)
    acts = timing.read(timing.ROOT / "primary-timing/coverage.json")["acts"]
    require(regular.keys() | extra.keys() == acts.keys(), "Timing and effects cohorts differ")
    inv = effect_inventory(sources, acts)
    church = sorted(k for k in inv["other_cited_authorities"] if k.startswith("ukci/"))
    require(set(inv["other_cited_authorities"]) == {FOREIGN, *church} and inv["other_cited_authorities"][FOREIGN] == 1,
            "Unclassified authority")
    flags = Counter()
    for owner in acts:
        for record in changes(sources, feed_for(sources, owner), owner):
            if record["type"] == "coming into force":
                flags[record["affecting_act"]] += 1
    require(sum(flags.values()) == inv["types"]["coming into force"] and
            flags.keys() <= set(acts) | set(inv["candidate_instruments"]) | set(church) | {FOREIGN},
            "Unclassified commencement entry")
    supplement = additional(sources)
    result = {"as_of": str(AS_OF), "inventory": inv, "starts_by_authority": dict(sorted(flags.items())),
              "church_orders": church, "supplement": supplement, "property_factors": section12(sources, acts),
              "evidence": dict(sorted(sources.used.items())), "in_force_denominator": None,
              "hashes": {str(p): digest(p) for p in sorted(DEPENDENCIES)}}
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        prove(result, work / "Checked.lean")
        result["proof_sha256"] = digest(work / "Checked.lean")
        json_file(work / "coverage.json", result)
        if expected:
            require(all(f.read_bytes() == (expected / f.name).read_bytes() for f in work.iterdir()),
                    "Effects evidence or proof changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    inv = run(args.output, args.expect)["inventory"]
    print(len(inv["by_act"]), inv["total"], inv["types"]["coming into force"])
