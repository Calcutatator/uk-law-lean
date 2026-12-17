"""Reconcile both definitions, the incorporation and the two partial start dates."""

import argparse
import itertools
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import westminster_timing_2010 as commons
from .bulk import json_file
from .bulk_inputs import digest
from .numbering_2010 import normalized
from .originals_2010 import AS_OF, ROOT, read
from .primary_cohort_sources import feed_for
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources, xml_url

ACT, PIPE = "ukpga/2010/29", "ukpga/1991/56/section/219"
PINS = {
    (PIPE, "2010-10-01"): "4d636a2ea7bb3a7cc598c850ba49c7d5b4f23a6ed6dc6773b22ef61b4f779643",
    (PIPE, str(AS_OF)): "202b3fc1215c7ea989713243613abb28428fbc74c7a935e44863469206e8f394",
    ("ukpga/2014/21", "enacted"): "212bb1814489abcd7fdb5df58988b0e2cd21f5befef69bb86bd382c0c43209ca",
    ("uksi/2016/465", "made"): "e34c36c8c7ac9ac35f798b461f82fb21ee3810a0d612b4c4a7178b7f0f00f801",
}
MODEL = Path("UKLaw/Legislation/Flood2010.lean")
FIRST = ROOT / "westminster-timing/coverage.json"
OUTPUT = ROOT / "flood"
FILES = (FIRST, MODEL, Path("UKLaw/Core.lean"), Path("audit/flood_2010.py"),
         Path("audit/numbering_2010.py"), Path("audit/westminster_timing_2010.py"))
FINDINGS = {True: "established", False: "ruledOut", None: "unverified"}


def text(doc, address):
    node, = doc.root.findall(f'.//*[@id="{address}"]')
    return normalized(node).replace("“ ", "“").replace(" ”", "”")


def main_definition(doc):
    e, = [e for e in doc.root.iter(LEG + "ListItem") if e.find('.//*[@id="term-water-main"]') is not None]
    return normalized(e).replace(" ,", ",")


def reconstruct(wording):
    for old, new in (("licensed water supplier", "water supply licensee"), ("or supplier", "or licensee")):
        require(wording.count(old) == 1, "Substitution is ambiguous")
        wording = wording.replace(old, new)
    return wording


def incorporation(sources):
    earlier, current, amendment, order = [pinned(sources, {"url": xml_url(*key), "sha256": sha})
                                          for key, sha in PINS.items()]
    original, modified = map(main_definition, (earlier, current))
    require(reconstruct(original) == modified and "not being a pipe for the time being vested" in modified
            and "general supply of water available to customers or potential customers" in modified
            and "as distinct from for the purpose of providing a supply to particular customers" in modified,
            "Check the water main definition")
    for doc in (earlier, current):
        general, extra = text(doc, "section-219-1"), text(doc, "section-219-2")
        require("except in so far as the context otherwise requires" in general
                and "does not include any electronic communications apparatus unless" in general
                and "is or is to be situated inside or in the close vicinity" in general
                and "intended to be used only in connection with the use or maintenance" in general
                and "tunnel or conduit which serves or is to serve" in extra
                and "any accessories for the pipe" in extra, "Check the scope of pipe and accessories")
    changeset = text(amendment, "schedule-7-paragraph-120-2-e")
    require("for “licensed water supplier” there is substituted “water supply licensee”" in changeset
            and "for “or supplier” there is substituted “or licensee”" in changeset
            and "come into force on 1st April 2016" in text(order, "article-2")
            and "Schedule 7 (further amendments) specified in Schedule 1" in text(order, "article-2-m")
            and "paragraph 120(2) so far as not already commenced" in text(order, "schedule-1-paragraph-1-aa"),
            "Review the two amendments and appointment")
    effects = changes(sources, feed_for(sources, "uksi/2016/465"), "uksi/2016/465")
    require(len(effects) == 15 and sorted(e["affected_label"] for e in effects if e["type"] != "coming into force")
            == [f"Sch. 2 para. {n}" for n in range(1, 4)], "Review the 2016 Order")
    return {"2010-10-01": original, str(AS_OF): modified, "instruction": changeset, "remainder_by": "2016-04-01"}


def verify(sources):
    review = read(FIRST)["numbering"][ACT]
    require(json.loads(json.dumps(commons.flood(sources))) == review, "Review original print and orders")
    old, new = (sources.document(ACT, version) for version in ("enacted", str(AS_OF)))
    terms = [text(new, f"section-{n}") for n in (1, 2)]
    require(terms == [text(old, f"section-{n}") for n in (1, 2)]
            and "includes any case where land not normally covered by water" in terms[0]
            and "unless wholly or partly caused by an increase in the volume of rainwater" in terms[0]
            and "including snow and other precipitation" in terms[0] and "burst water main" in terms[0]
            and "section 219 of the Water Industry Act 1991" in terms[0]
            and "erosion of the coast of any part of England or Wales" in terms[0]
            and "combination of the probability" in terms[1] and "include, in particular" in terms[1]
            and "environment (including cultural heritage)" in terms[1], "Different statutory definitions")
    si = sources.document("uksi/2010/2169", "made")
    require("section 2 (definition of “risk”)" in text(si, "article-3-2-b") and
            "Section 2, so far as not already commenced Definition of “risk”" in text(si, "schedule"),
            "Review section 2 appointment")
    events = [(r["affecting_act"], r["affecting_label"], s["day"], s["qualification"])
              for r in changes(sources, review["effects_feed"], ACT) if r["affected_label"] == "s. 2"
              for s in r["stages"]]
    require(events == [("uksi/2010/2169", "art. 3(2)(b)", "2010-09-01", "qualified"),
                       ("uksi/2010/2169", "art. 4 Sch.", "2010-10-01", "remainder")], "Review s.2 stages")
    return {"as_of": str(AS_OF), "definitions": terms, "labels": review["printed"]["labels"],
            "s2_appointments": events, "water_main": incorporation(sources),
            "hashes": dict(sorted(sources.used.items())), "dependencies": {str(p): digest(p) for p in FILES}}


def verdict(land, sewer, rain, burst):
    """Independent check using all Boolean completions of the missing facts."""
    possibilities = [(True, False) if x is None else (x,) for x in (land, sewer, rain, burst)]
    outcomes = set()
    for covered, sewage, weather, main in itertools.product(*possibilities):
        if main or (sewage and not weather):
            outcomes.add(False)
        elif covered:
            outcomes.add(True)
        else:
            outcomes.add(None)
    return outcomes.pop() if len(outcomes) == 1 else None


def proof(data):
    lines = ["import UKLaw.Legislation.Flood2010", "open UKLaw UKLaw.Legislation.Flood2010",
             "set_option maxHeartbeats 0"]
    counts = Counter()

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    causes = ["heavyRain", "river", "dam", "tide", "groundwater", "otherOrCombined"]
    for cause, label in zip(causes, data["labels"], strict=True):
        check(f'printedLabel .{cause} = "{label}"')
    for args in itertools.product(FINDINGS, repeat=4):
        land, sewer, rain, main = (FINDINGS[x] for x in args)
        result = FINDINGS[verdict(*args)]
        counts[result] += 1
        check(f"classify .{land} (exclusion .{sewer} .{rain} .{main}) = .{result}")
    for day, need, outcome in (("2010-08-31", True, False), ("2010-09-01", True, True),
                                ("2010-09-30", None, None), ("2010-10-01", False, True)):
        check(f"commenced {day_term(day)} .established .{FINDINGS[need]} = .{FINDINGS[outcome]}")
    check("waterMain ⟨.established, .ruledOut, .established, .ruledOut, .ruledOut, .established, .established⟩ = .established")
    check("accessory .established .established .established .ruledOut = .ruledOut")
    check("coastalErosion .established .ruledOut = .ruledOut")
    check("risk .established ⟨.established, .established, .established, .established, .unverified⟩ = .established")
    check("namedConsiderations ⟨.established, .established, .established, .established, .unverified⟩ = .unverified")
    data["classification_cases"] = dict(counts)
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data))
        subprocess.run(["lake", "build", "UKLaw.Legislation.Flood2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "sources.json", data)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Flood review or proof changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["classification_cases"])
