"""Check the sole Schedule and temporal rules in the Perpetuities and Accumulations Act 2009."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import territory_2009 as area
from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .provision_assessment import publication
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

OUTPUT = ROOT / "perpetuities"
ACT, SI = "ukpga/2009/18", "uksi/2010/37"
OLD = ACT + "/schedule"
NEW = OLD + "/n1"
START = "2010-04-06"
MODEL = Path("UKLaw/Legislation/Perpetuities2009.lean")
CASES = Path("audit/PerpetuitiesCases.lean")
REVIEW = area.OUTPUT / "coverage.json"
FILES = (ROSTER, area.effects.DATED, area.DATES, area.ORDERS, area.CHANGES, REVIEW, MODEL, CASES,
         *map(Path, ("audit/perpetuities_2009.py", "audit/territory_2009.py", "audit/recovered_appointments.py",
                     "audit/provision_assessment.py", "audit/clml.py", "audit/sources.py", "UKLaw/Evidence.lean",
                     "UKLaw/Core.lean")))
SHA = ("b6f01f83b41c4cc9092dd2a41607a1f924a42efca73b72bc5f8ad9b69337e342",
       "1e6e2bea34278ebbeb2cbccf09767b5406304aa40af65b1f242c6d9367ebc3d1",
       "c6d86f5873f70da4cc43a65390549016e83026b5e6750080c9b0acea148e3655")


def element(doc, label):
    node, = [e for e in doc.root.iter() if e.get("id") == label]
    return node


def norm(e):
    return "".join(text(e).replace("’", "'").split())


def schedule(doc, path):
    node, = doc.root.iter(LEG + "Schedule")
    headers = [text(e) for e in node if e.tag != LEG + "ScheduleBody" and text(e)]
    require(node.get("IdURI") == "http://www.legislation.gov.uk/id/" + path
            and headers == ["SCHEDULE", "Repeals", "Section 21"], "Check the sole Schedule")
    table, = node.iter(HTML + "table")
    groups = {k: [[text(c) for c in row] for parent in table.iter(HTML + k) for row in parent.iter(HTML + "tr")]
              for k in ("thead", "tbody", "tfoot")}
    rows = groups["thead"] + groups["tbody"] + groups["tfoot"]
    require(len(rows) == len(list(node.iter(HTML + "tr"))) == 8 and sum(map(len, rows)) == 15
            and rows[0] == ["Short title and chapter", "Extent of repeal"]
            and groups["tfoot"] == [["These repeals have effect in accordance with section 15 of this Act."]],
            "Review the table layout or temporal qualification")
    return {"path": path, "xml_id": node.get("id"), "rows": rows, "groups": {k: len(v) for k, v in groups.items()},
            "start_label": node.get("RestrictStartDate"), "extent_label": node.get("RestrictExtent")}


def compare(old, new):
    require((old["path"], new["path"]) == (OLD, NEW) and old["xml_id"] == "schedule" and new["xml_id"] == "schedule-n1"
            and old["rows"] == new["rows"] and new["start_label"] == START and new["extent_label"] == "E+W",
            "The single reviewed correspondence no longer matches")


def verify():
    sources = OfficialSources(CACHE / "official", offline=True)
    old = sources.document(ACT, "enacted")
    new = sources.document(ACT, str(AS_OF))
    order = sources.document(SI, "made")
    require((old.digest, new.digest, order.digest) == SHA, "Review the three official texts")
    record = read(ROSTER)["acts"][ACT]
    control = area.trusted(area.ORDERS)["orders"][SI]
    require(record["day"] == "2009-11-12" and record["original"]["sha256"] == old.digest
            and read(area.effects.DATED)["editions"][ACT]["dated"]["sha256"] == new.digest
            and control["sha256"] == order.digest and control["incoming"] == 0
            and "Lord Chancellor" in control["preamble"] and "section 22(2)" in control["preamble"],
            "Review authority, assent or intervening order changes")
    instruction = text(element(order, "article-2"))
    require("Sections 1 to 21 of and the Schedule" in instruction and "6th April 2010" in instruction,
            "Check scope of the appointment")
    sections = {}
    for i in range(1, 25):
        a, b = [element(d, "section-" + str(i)) for d in (old, new)]
        require(norm(a) == norm(b), f"Section {i} has different text")
        sections[str(i)] = text(a)
    for i, words in {
        "5": ["125 years"], "6": ["member concerned became a member"], "11": ["one but not both"],
        "12": ["100 years", "cannot be revoked"], "14": ["period of 21 years", "death of the settlor"],
        "15": ["a will executed before", "special power of appointment", "terms of the trust were exhausted"],
        "20": ["testator’s death", "a codicil"], "21": ["subject to the provision at the end of the Schedule"],
        "22": ["Lord Chancellor", "day on which this Act is passed"], "23": ["England and Wales only"],
    }.items():
        require(all(p in sections[i] for p in words), f"Review section {i}")
    left, right = schedule(old, OLD), schedule(new, NEW)
    compare(left, right)
    enacted, dated = publication(old, ACT, False), publication(new, ACT, True)
    require(len(enacted) == len(dated) == 152 and enacted.keys() - dated.keys() == {OLD}
            and dated.keys() - enacted.keys() == {NEW}, "Do not generalise this equivalence")
    area.trusted(area.DATES)
    with gzip.open(area.timing.OUTPUT / "timing.jsonl.gz") as stream:
        dates = {r["path"]: r for r in map(json.loads, stream) if r["act"] == ACT}
    require(dates.keys() == enacted.keys() and all(r["kind"] == "exact" and r["day"] ==
            ("2009-11-12" if int(p.split("/")[4]) >= 22 else START) for p, r in dates.items() if p != OLD)
            and dates[OLD]["day"] == START and dates[OLD]["kind"] == "exact", "Unexpected dates for the original")
    area.trusted(area.CHANGES)
    with gzip.open(area.effects.OUTPUT / "changes.jsonl.gz") as stream:
        records = [r for x in map(json.loads, stream) if (r := x["record"])["affected_act"] == ACT]
    entry, = [r for r in records if r["affected_path"] == OLD]
    require(len(records) == 22 and all(r["type"] == "coming into force" and r["affecting_act"] == SI
            and [stage["day"] for stage in r["stages"]] == [START] for r in records)
            and entry["affected_refs"][0]["attributes"]["Missing"] == "true", "Review the Schedule flag or changes")
    area.trusted(REVIEW)
    with gzip.open(area.OUTPUT / "territories.jsonl.gz") as stream:
        pairs = [r for r in map(json.loads, stream) if r["path"] in (OLD, NEW)]
    require(len(pairs) == 8 and all({(r["path"], r["start"]) for r in pairs if r["territory"] == t} ==
            ({(OLD, "exact"), (NEW, "laterOnly")} if t in ("england", "wales") else {(OLD, "outside"), (NEW, "outside")})
            for t in area.AREAS), "The two addresses no longer match the earlier territory assessment")
    return {"as_of": str(AS_OF), "act": ACT, "order": SI, "clause": instruction, "sections": sections,
            "schedule": {"enacted": left, "dated": right, "entry": entry, "raw_readings": pairs},
            "dates": dict(Counter(r["day"] for r in dates.values())), "sources": dict(sorted(sources.used.items())),
            "inputs": {str(p): digest(p) for p in FILES}}


def proof(data):
    return CASES.read_text() + f"""
example : commencement = ⟨2010,4,6,by decide⟩ := by rfl
example : {data['dates']['2009-11-12']} + {data['dates'][START]} = 152 := by decide
example : 151 + 1 + 1 = 153 ∧ 153 - 1 = 152 := by decide
example : {json.dumps(data['schedule']['enacted']['rows'])} =
    ({json.dumps(data['schedule']['dated']['rows'])} : List (List String)) := by decide +kernel
"""


def report():
    return """# Perpetuities and Accumulations Act 2009

[Section 22](https://www.legislation.gov.uk/ukpga/2009/18/section/22/enacted) starts sections 22–24 on
12 November 2009. [Article 2 of SI 2010/37](https://www.legislation.gov.uk/uksi/2010/37/article/2/made)
starts sections 1–21 and the Schedule on **6 April 2010**. The Act extends to England and Wales.

## One Schedule with two addresses

The [territorial review](../territory-review/REPORT.md) found the [original Schedule](https://www.legislation.gov.uk/ukpga/2009/18/schedule/enacted)
absent at its old address. Its changes record even marks the target missing. The dated XML has a single
[Schedule under a different identifier](https://www.legislation.gov.uk/ukpga/2009/18/schedule/n1/2026-12-11).
Both point to section 21 and have the same title. All 15 cells in eight rows match after grouping
the header with the main rows and reading the footer separately. The footer subjects the repeals to
section 15. All 24 sections match after ignoring whitespace and normalising apostrophes.

This explains the two missing displays and the two corresponding later-only readings for England
and Wales. The raw union of 153 addresses in this Act corresponds to 152 after this one specific match.
The [annual figures](../REPORT.md) preserve the raw paths for reproducibility. No general renumbering
rule or second appointment is inferred.

## What changes at the boundary

The [Lean model](../../../../UKLaw/Legislation/Perpetuities2009.lean) separates the temporal test in
[section 15](https://www.legislation.gov.uk/ukpga/2009/18/section/15/enacted) from the classification
of an interest and the exceptions. These examples assume no other displacing rule.

| Facts | Result under the model |
| --- | --- |
| Will signed 5 April 2010, testator dies in 2020 | The ordinary provisions in section 15(1) do not apply. The earlier-instrument route may be available. |
| Will signed 6 April 2010, same death, no special power | The ordinary timing test passes. The will takes effect at death. |
| A later non-will instrument exercises a special power created by an instrument effective 5 April 2010 | Neither the ordinary timing test nor the section 12 gateway is met. |
| A qualifying earlier trust refers to lives in being and the trustees make the prescribed deed | The model gives 100 years, the specified retrospective rules and an irrevocable election. |
| An ordinary covered interest specifies 80 years | Section 5 gives 125 years. Section 6 can move the starting point to the creation of a power or pension membership. |
| A covered charitable accumulation exceeds 21 years | The limit starts on the first day accumulation is required or permitted, subject to court, Commission and specified death exceptions. |

The checks also cover dual powers, charity and pension exclusions, prior acts and the exception
for exclusion of an entire class. Facts about the trust, the terms of a power, the existence of
an exception order, Crown limits and the conditions for relief are inputs. Further work includes
remoteness in a particular disposition, the full earlier law, section 9 acceleration, section 10
and the treatment of non-charitable purpose trusts. The examples determine no personal rights.

[Source comparison](sources.json) · [Lean examples](Checked.lean) · [Reader](../../../../audit/perpetuities_2009.py)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.perpetuities_2009 --expect results/2026-12-11/primary-2009/perpetuities
~~~
"""


def run(output=OUTPUT, expected=None):
    data = verify()
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report())
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "sources.json", data)
        if expected:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["dates"])
