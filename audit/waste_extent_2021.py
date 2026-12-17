"""Reassess selected Environment Act 2021 amendments using the extent of the receiving provisions."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, index_variants
from .recovered_appointments import require
from .sources import CACHE, LEG, META, TNA, OfficialSources
from .tax_insertions_2017 import named, signature
from .tax_parts import ensure_clauses, reviewed_edition
from .tax_publications import extract, passage

ROOT = Path(f"results/{AS_OF}/primary-2021")
OUTPUT = ROOT / "waste-extent"
ACT = "ukpga/2021/30"
EPA, EA, POLLUTION = "ukpga/1990/43", "ukpga/1995/25", "ukpga/1999/24"
WASTE, REGULATIONS = "nisi/1997/2778", "nisr/2003/493"
PDF = CACHE / "primary-cohorts/2021/environment-extent/ukpgaen_20210030_en.pdf"
PDF_SHA = "52e6db982cc909ca2bdd586a5cf6ce160b3282ff05d306ba8198e83b0feb8d24"
DAY = str(AS_OF)
NI = "northernIreland"
GB = ("england", "wales", "scotland")
OUTSIDE = "outsidePublishedExtent"
# Each target classification here is an upper bound on extent. GB includes
# legislation extending to England and Wales only. No Scottish exclusion is
# inferred from the operation of an amendment solely in England.
FULL = {
    59: (NI, "1997 NI Order articles 5F, 5G–5H and 82"),
    61: (NI, "1997 NI Order articles 30 and 82"),
    67: (NI, "1997 NI Order article 27"),
    69: ("greatBritain", "1990 Act sections 33ZA–33ZB and 34ZA–34ZB"),
    70: ("greatBritain", "1999 Act Schedule 1 paragraph 4"),
    72: ("greatBritain", "1995 Act Part IV and Schedule 11"),
}
LIMBS = {
    57: {**{n: ("greatBritain", f"1990 Act section {s}") for n, s in
            ((2, "30"), (3, "33ZA"), (4, "45A and substitutions"), (5, "46"), (6, "47"))},
         8: ("greatBritain", "1995 Act section 41"), 9: ("greatBritain", "1995 Act section 108")},
    58: {4: ("greatBritain", "1995 Act section 41")},
    62: {10: ("greatBritain", "1995 Act section 41")},
    64: {2: ("greatBritain", "1995 Act section 41"), 3: ("greatBritain", "1995 Act section 56")},
    65: {1: (NI, "1997 NI Order articles 76 and 76A"),
         **{n: (NI, "2003 NI Regulations 17, 18 and 20A–20B") for n in (3, 4, 5, 6)}},
}
MODULE = "UKLaw.Legislation.EnvironmentAmendments2021"
MODEL = Path(MODULE.replace(".", "/") + ".lean")


def selected(path):
    if path == ACT + "/schedule/11" or path.startswith(ACT + "/schedule/11/"):
        return (72, *FULL[72])
    m = re.fullmatch(ACT + r"/section/(\d+)(?:/([a-z0-9]+)(?:/[a-z0-9]+)*)?", path)
    if not m:
        return None
    n, sub = int(m[1]), int(m[2]) if (m[2] or "").isdigit() else 0
    target = FULL.get(n) or LIMBS.get(n, {}).get(sub)
    return (n, *target) if target else None


def target(doc, owner, required, region):
    found = defaultdict(set)
    for path, _, _, variant, _ in index_variants(doc.root, owner, "")[0]:
        relative = path.removeprefix(owner + "/")
        if relative in required:
            require(variant.scope.extent and set(variant.scope.extent) <= set(region),
                    f"Check target territory {path} in {doc.url}")
            found[relative].update(variant.scope.extent)
    require(set(found) == set(required), f"Missing targets at {doc.url}: {set(required) - set(found)}")
    return {k: sorted(v) for k, v in sorted(found.items())}


def evidence(sources):
    original = sources.document(ACT, "enacted")
    dated = reviewed_edition(sources, ACT, DAY)
    require(original.digest == "57c285fea3444e676c960097360b8250b1a288e15af8553c87395699e2202e6a"
            and dated.digest == "24c44554e7df974befd08d78acc1376764dd9c3a7a3f615e499df46b143cc92e", "Changed Act")
    for n, low, high in ((3, 50, 71), (4, 72, 77), (5, 78, 97)):
        ids = [node.get("id") for node in named(original.root, "part-" + str(n)).iter(LEG + "P1")
               if node.get("id", "").startswith("section-")]
        require(ids == [f"section-{i}" for i in range(low, high+1)], "Check section sequence")
    for n in sorted(set(FULL) | set(LIMBS) | {146}):
        key = f"section-{n}"
        require(signature(named(original.root, key)) == signature(named(dated.root, key)), f"Review {key}")
    require(signature(named(original.root, "schedule-11")) == signature(named(dated.root, "schedule-11")),
            "Changed Schedule 11")
    rule = "an amendment or repeal has the same extent as the provision amended or repealed"
    ensure_clauses(original, {
        "section-146-3-e": [rule, "except where contained"], "section-146-4-c": [rule, "except where contained"],
        "section-146-5-f": [rule], "section-57": ["section 30", "section 33ZA", "section 45A", "section 46(2)",
            "section 47(3)", "section 41(1) of the Environment Act 1995", "section 108(15) of the Environment Act 1995"],
        "section-58-4": ["section 41(1) of the Environment Act 1995"], "section-59": ["Article 5F", "Article 82"],
        "section-61": ["Article 30", "Article 82"], "section-62-10": ["section 41 of the Environment Act 1995"],
        "section-64": ["section 41(1)", "section 56(1)"], "section-65": ["after Article 76", "Waste Management Licensing Regulations (Northern Ireland) 2003", "2003 No. 493",
            "regulation 17", "regulation 18", "regulation 20A"], "section-67": ["Article 27", "1997/2778"],
        "section-69": ["section " + n for n in ("33ZA", "33ZB", "34ZA", "34ZB")],
        "section-70": ["Schedule 1 to the Pollution Prevention and Control Act 1999", "paragraph 4"],
        "section-72": ["Schedule 11", "Part 4 of the Environment Act 1995"],
        "schedule-11-paragraph-1": ["The Environment Act 1995 is amended as follows"]})
    for n in (59, 61, 65):
        ensure_clauses(original, {f"section-{n}-1": ["1997/2778"]})
    anchors = ("Section 80", "After that section", "section 81", "Section 82", "section 83", "Section 84",
               "section 85", "Section 86", "section 86A", "Section 87", "section 88", "section 91", "Schedule 11")
    ensure_clauses(original, {f"schedule-11-paragraph-{i}": [a] for i, a in enumerate(anchors, 2)})
    targets = {}
    for year in ("2021-11-09", DAY):
        for owner, names in ((WASTE, "5F 27 30 76 82"), (EPA, "30 33ZA 33ZB 34ZA 34ZB 45A 46 47"),
                              (EA, "41 56 80 81 82 83 84 85 86 86A 87 88 91 108"), (POLLUTION, "")):
            doc = reviewed_edition(sources, owner, year)
            prefix = "article/" if owner == WASTE else "section/"
            numbers = names.split()
            if owner == EPA:
                limit = passage(doc, "section-164-4")
                require("Only the following provisions" in limit and "extend to Northern Ireland" in limit
                        and "section 141" in limit and all("section " + k not in limit for k in numbers),
                        "Check Northern Ireland list")
                if year == DAY:
                    numbers += ["45AZ" + n for n in "ABCDEFG"]
            elif owner == EA:
                ensure_clauses(doc, {"section-125-7": ["Except for this section", "shall not extend to Northern Ireland"],
                                     "section-125-10": ["same extent"]})
                if year == DAY:
                    numbers += ["80A", "81A", "83A", "85A"]
            elif owner == POLLUTION:
                ensure_clauses(doc, {"section-7-5": ["sections 3 and 5 extend to Northern Ireland",
                    "the other provisions of this Act do not extend there"], "section-7-6": ["amendment by this Act"]})
            elif year == DAY:
                numbers += ["5G", "5H", "76A"]
            required = [prefix + k for k in numbers]
            if owner == EA:
                required.append("schedule/11")
            if owner == POLLUTION:
                required.append("schedule/1/paragraph/4")
            targets[doc.url] = target(doc, owner, required, [NI] if owner == WASTE else GB)
    regs = sources.document(REGULATIONS, DAY)
    require(regs.root.get("DocumentURI").replace("http:", "https:") == f"{TNA}/{REGULATIONS}/{DAY}"
            and "Northern Ireland" in passage(regs, "regulation-1"), "Check secondary instrument identity")
    targets[regs.url] = target(regs, REGULATIONS, ["regulation/" + n for n in ("17", "18", "20A", "20B")], [NI])
    for owner in (WASTE, REGULATIONS):
        doc = sources.document(owner, DAY)
        require(doc.root.get("RestrictExtent") == "N.I." and
                all(x.get("RestrictExtent") in (None, "N.I.") for x in doc.root.iter()), "Check NI instrument")
    uri = f"{TNA}/{ACT}/pdfs/{PDF.name}"
    alt, = [e for e in original.root.iter(META + "Alternative") if e.get("URI", "").replace("http:", "https:") == uri]
    pages = {n: extract(PDF, PDF_SHA, n) for n in (222, 223)}
    for number in (59, 61, 65, 67):
        require(re.search(rf"Section {number} [^0-9]{{1,65}}No No No Yes", pages[222]), "Check NI notes")
    for number in (57, 58, 64, 69, 70, 72):
        require(re.search(rf"Section {number} [^0-9]{{1,65}}Yes (?:In part|Yes|No) (?:In part|Yes|No) No",
                          pages[222 if number < 69 else 223]), "Check notes")
    return {"targets": targets, "source_hashes": dict(sorted(sources.used.items())),
            "notes": {"url": uri, "sha256": PDF_SHA, "bytes": PDF.stat().st_size, "metadata_bytes": int(alt.get("Size"))}}


def verify(sources):
    inv = evidence(sources)
    ledger = ROOT / "lifecycle.jsonl.gz"
    require(digest(ledger) == "3cfc2ff104a34090e9b9d8f57ca8521fa8e83c2f16c94ccb1216e51f8b0f245a", "Annual ledger")
    rows, seen = [], set()
    with gzip.open(ledger, "rt") as stream:
        for record in map(json.loads, stream):
            if record["act"] != ACT:
                continue
            path, t = record["path"], record["territory"]
            reading = selected(path)
            if reading is None:
                continue
            n, region, citation = reading
            if (t == NI) == (region == NI):
                continue
            require((path, t) not in seen and t in TERRITORIES and record["reported_later_effects"] is True
                    and record["extent_reading"] == "insidePublishedExtent"
                    and record["start"][0] in ("noWholeAuthorityLocated", "wholeStarted", "fullyStartedBy"),
                    f"Review annual result for {path} {t}")
            seen.add((path, t))
            clause = "4)(c" if n == 72 else "3)(e"
            rows.append({"act": ACT, "path": path, "territory": t, "prior": record["start"],
                         "start": [OUTSIDE], "ordinary": [OUTSIDE], "reported_later_effects": True,
                         "basis": f"Environment Act 2021 s.146({clause}), {citation}"})
    counts = Counter(selected(r["path"])[0] for r in rows)
    require(counts == {57: 7, 58: 1, 59: 12, 61: 33, 62: 3, 64: 6, 65: 33, 67: 33, 69: 14, 70: 3, 72: 53},
            "Missing or unexpected amendment")
    return inv | {"as_of": DAY, "in_force_denominator": None, "decisions": rows,
                  "by_section": {str(n): counts[n] for n in sorted(counts)},
                  "old": dict(Counter(r["prior"][0] for r in rows))}


def proof(inv):
    lines = [f"import {MODULE}", "open UKLaw.Legislation.EnvironmentAmendments2021",
             "open UKLaw.Interpretation.ProvisionLifecycle", ""]
    counts = Counter((selected(r["path"])[:2], r["territory"], tuple(r["prior"])) for r in inv["decisions"])
    for ((section, area), t, old), count in sorted(counts.items()):
        prior = "." + old[0] + (" " + day_term(old[1]) if len(old) == 2 else "")
        lines += [f"-- {count} pairs",
                  (f"example : adjust {section} .{t} .established [some .{area}] ({prior}) = .outsidePublishedExtent"
                  " := by decide +kernel")]
    for k, n in inv["old"].items():
        values = [str(v) for (_, _, prior), v in sorted(counts.items()) if prior[0] == k]
        lines.append("example : " + " + ".join(values) + f" = {n} := by decide +kernel")
    lines.append("example : " + " + ".join(map(str, inv["old"].values())) +
                 f" = {len(inv['decisions'])} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    rows = "\n".join(f"| [{n}]({TNA}/{ACT}/section/{n}/enacted) | {v} |" for n, v in inv["by_section"].items())
    notes = inv["notes"]
    opened = inv["old"]["noWholeAuthorityLocated"]
    count = len(inv["decisions"])
    return f"""# Environment Act 2021, waste and air quality amendments

[Section 146(3)(e) and (4)(c)]({TNA}/{ACT}/section/146/enacted) give an amendment or repeal the
extent of its target unless a specific rule displaces that result. The annual XML gave a
broader result for **{count} provision and territory pairs**. Of these, {opened} previously
lacked a whole start and {count - opened} carried a historical start or bound. All now fall
outside the reviewed extent. Nothing here changes the dates in the other territories.

| Section, including Schedule 11 under section 72 | Excluded pairs |
| --- | ---: |
{rows}

## Why the receiving law matters

* Sections 59, 61 and 67 amend the [1997 Northern Ireland Order]({TNA}/{WASTE}/{DAY}).
  Section 65(1) and (3)–(6) amend it and the [2003 Regulations]({TNA}/{REGULATIONS}/{DAY}).
  The review checks the NI-only documents and target articles and excludes Great Britain.
  The transitional wording in section 65(2) and the enclosing address are reserved.
* [Environmental Protection Act 1990 section 164(4)]({TNA}/{EPA}/section/164/2021-11-09)
  lists provisions reaching Northern Ireland. The waste provisions receiving sections
  57(2)–(6) and 69 are outside that list. Sections 57 and 58 also contain instructions
  about section 160A, which is treated separately. Section 62 amends section 141, which
  is expressly on the list. Only section 62(10) and its descendants are narrowed here.
* [Environment Act 1995 section 125(7)]({TNA}/{EA}/section/125/2021-11-09) excludes
  Northern Ireland except in specified cases. That supports the same exclusion for sections
  57(8)–(9), 58(4), 62(10), 64(2)–(3), 72 and Schedule 11. The check covers the receiving
  financial, inspection and air quality provisions. The temporary modification in section
  64(4) is reserved.
* [Pollution Prevention and Control Act 1999 section 7(5)–(8)]({TNA}/{POLLUTION}/section/7/2021-11-09)
  leaves Schedule 1 paragraph 4 outside Northern Ireland. Section 70 changes that paragraph.
  The power to make certain regulations with wider reach is a separate question.

The reader compares the enacted and dated text, the targets at assent and in the snapshot
where available, and [the explanatory notes, Annex A, printed pages 220–221]({notes['url']}#page=222).
The Northern Ireland regulations use the dated edition. The downloaded notes have
{notes['bytes']:,} bytes against {notes['metadata_bytes']:,} in the publisher metadata.
Their hash is recorded. The notes combine extent and application, so they only corroborate
the reading. For instance, an England-only function by itself cannot exclude Scotland.

[Model](../../../../{MODEL}) · [Checked cases](Checked.lean) · [Sources and decisions](coverage.json)

Lean proves that an express rule takes priority and that a mixed target reaching a territory
prevents an inherited whole-address exclusion there. The Python review supplies the target
set and an outer limit for each extent, and assigns the reviewed address and territory.
These findings do not establish ongoing application.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = verify(OfficialSources(CACHE / "official", offline=True))
        inv["dependencies"] = {str(f): digest(f) for f in (MODEL, ROOT / "lifecycle.jsonl.gz",
                               *(Path(f"audit/{n}.py") for n in ("waste_extent_2021", "tax_parts",
                                 "tax_publications", "tax_insertions_2017", "sources", "provision_versions")))}
        (work / "Checked.lean").write_text(proof(inv))
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv))
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["old"])
