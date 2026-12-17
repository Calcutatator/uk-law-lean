"""Bind enacted tax rewrite and appropriation commencement to original English provision addresses."""

import argparse
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_timing_2010 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

OUTPUT = timing.ROOT / "tax-rewrites"
REVIEW = timing.OUTPUT / "coverage.json"
TAX = {4: (1184, 1185, 4), 8: (381, 382, 11)}
SUPPLY = {5: (5, 2), 12: (2, 2), 30: (5, 3)}
FILES = (Path("UKLaw/Legislation/TaxRewrite2010.lean"), Path("audit/tax_rewrite_2010.py"), REVIEW, timing.ORIGINALS)
EARLY = {
    4: ("section 1178", "section 1179", "section 1180(2) to (4)", "section 1183", "this section", "section 1185"),
    8: ("section 372", "section 373", "the amendments in TCGA 1992 and ITA 2007 made by Part 13 of Schedule 8",
        "section 374 so far as relating to those amendments", "section 375", "section 376",
        "section 377(2) and (3)", "section 380", "this section", "section 382"),
}


def partition8(doc):
    part, = doc.root.findall('.//*[@id="schedule-8-part-13"]')
    groups = {}
    for group in part.findall(LEG + "P1group"):
        heading, = group.findall(LEG + "Title")
        title = " ".join(" ".join(heading.itertext()).split())
        for node in group.findall(LEG + "P1"):
            num = int(node.get("id").removeprefix("schedule-8-paragraph-"))
            require(num not in groups, "Repeated paragraph in Part 13")
            groups[num] = title
    require(set(groups) == set(range(313, 333)), "Check Schedule 8 Part 13 layout")
    tcga = [n for n, label in groups.items() if label.startswith("Taxation of Chargeable Gains Act 1992")]
    ita = [n for n, label in groups.items() if label.startswith("Income Tax Act 2007")]
    require(tcga == [317, 318, 319] and ita == [326, 327, 328], "Review the six amendments")
    return tcga + ita


def tax_units(n, doc, words):
    clause, last, schedules = TAX[n]
    stem = "section/" + str(clause)
    require("comes into force on 1 April 2010" in words[stem + "/1"]
            and "accounting periods ending on or after" in words[stem + "/1/a"]
            and "tax year 2010-11 and subsequent" in words[stem + "/1/b"]
            and "come into force on the day on which this Act is passed" in words[stem + "/2"],
            "Review commencement and application")
    members = {k.split("/")[-1]: v.rstrip(",.").removesuffix(", and").removesuffix(" and").rstrip(",")
               for k, v in words.items() if k.startswith(stem + "/2/")}
    require(members == {chr(97+i): label for i, label in enumerate(EARLY[n])}, "Review exceptions to 1 April")
    if n == 4:
        early = [1178, 1179, 1183, 1184, 1185]
        split, last_sub, mixed = 1180, 4, set()
    else:
        require("chargeable periods beginning on or after 1 July 2010" in words[stem + "/1/c"],
                "Review petroleum revenue tax")
        early = [372, 373, 375, 376, 380, 381, 382]
        split, last_sub, mixed = 377, 3, {374}
    for sec in range(1, last+1):
        label = "split" if sec == split or sec in mixed else "assent" if sec in early else "april"
        yield f"section/{sec}", f".sectionNo {sec}", label
    for sub in range(1, last_sub+1):
        yield f"section/{split}/{sub}", f".subsection {split} {sub}", "april" if sub == 1 else "assent"
    for sch in range(1, schedules+1):
        yield f"schedule/{sch}", f".schedule {sch}", "split" if sch == 8 else "april"
    if n == 8:
        early_paras = partition8(doc)
        for para in range(1, 333):
            yield f"schedule/8/paragraph/{para}", f".schedule8Paragraph {para}", "assent" if para in early_paras else "april"


def group_addresses(addresses, units):
    groups = defaultdict(list)
    require(set(units) <= addresses, "Missing section, subsection, schedule or paragraph")
    for p in sorted(addresses):
        root = p
        while root not in units and "/" in root:
            root = root.rsplit("/", 1)[0]
        require(root in units and (root == p or units[root][1] != "split"), f"Unclassified address {p}")
        groups[root].append(p)
    return groups


def assess(n, row, doc):
    owner = row["act"]
    words = authority_passages(doc, owner)[0]
    paths = {p.removeprefix(owner + "/") for p in publication(doc, owner, False)}
    if n in TAX:
        root = f"section/{TAX[n][0]}"
        times = {r["clause"]: r["outcome"] for r in row["readings"]}
        require(times[root + "/1"] == ["dated", "commencement", "2010-04-01"]
                and times[root + "/2"] == ["dated", "commencement", row["day"]], "Review primary timing")
        rules = {"assent": (owner + "/" + root + "/2", row["day"]), "april": (owner + "/" + root + "/1", "2010-04-01")}
        units = {p: (term, label) for p, term, label in tax_units(n, doc, words)}
    else:
        sections, schedules = SUPPLY[n]
        words_to_check = " ".join(words.values())
        require(row["default_scope"] == ["whole"] and not row["headings"] and
                "comes into force" not in words_to_check and "come into force" not in words_to_check
                and row["default_source"][0] == "ukpga/1978/30/section/4/b", "Review appropriation default")
        roots = [f"section/{j}" for j in range(1, sections+1)] + [f"schedule/{j}" for j in range(1, schedules+1)]
        roots.extend(["schedule/n1", "schedule/n2"])
        require("shall have effect as part of this Act" in words_to_check or
                "shall have effect as part of" in " ".join(" ".join(doc.root.itertext()).split()),
                f"Check abstracts in {owner}")
        units = {p: ("", "assent") for p in roots}
        rules = {"assent": (row["default_source"][0], row["day"])}
    groups = group_addresses(paths, units)
    count, bindings, checks = Counter(), [], []
    for label, (clause, day) in rules.items():
        targets = [p for p, (_, kind) in units.items() if label == kind]
        bindings.append({"clause": clause, "day": day, "roots": targets,
                         "basis": "enactedClause" if n in TAX else "statutoryDefault"})
    for p, (term, label) in units.items():
        count[label] += len(groups[p])
        if n in TAX:
            act = "corporation" if n == 4 else "international"
            result = "none" if label == "split" else "some " + day_term(rules[label][1])
            checks.append(f"day .{act} ({term}) = {result}")
    withheld = [p for p, (_, v) in units.items() if v == "split"]
    require(sum(count.values()) == len(paths) and count["split"] == len(withheld), "Check address partition")
    return {"original": row["original"], "counts": dict(count), "addresses": len(paths), "bindings": bindings,
            "mixed": withheld, "weights": {k: len(v) for k, v in groups.items()}}, checks


def verify(sources):
    rows = timing.read(REVIEW)["acts"]
    defaults = timing.default_evidence(sources)
    originals = timing.read(timing.ORIGINALS)["acts"]
    acts, checks, totals = {}, [], Counter()
    for n in sorted(TAX | SUPPLY):
        owner = f"ukpga/2010/{n}"
        row = rows[owner]
        doc = pinned(sources, originals[owner]["original"])
        require(doc.digest == row["original"]["sha256"] and timing.read_assent(doc)["day"] == row["day"],
                "Different primary source")
        if n in SUPPLY:
            require(tuple(row["default_source"]) == defaults["parliamentAct"], "Unexpected default authority")
        act, cases = assess(n, row, doc)
        require(act["addresses"] == originals[owner]["address_count"], f"Different original scope at {owner}")
        totals.update(act["counts"])
        checks.extend(cases)
        acts[owner] = act
    return {"as_of": str(AS_OF), "acts": acts, "totals": dict(totals), "source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}, "in_force_denominator": None}, checks


def proof(result, checks):
    lines = ["import UKLaw.Legislation.TaxRewrite2010", "open UKLaw.Legislation.TaxRewrite2010",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192"]
    for i in range(0, len(checks), 30):
        lines.append("example :\n  " + " ∧\n  ".join(checks[i:i+30]) + " := by decide +kernel")
    for owner, row in result["acts"].items():
        lines.append("-- " + owner)
        for label, amount in row["counts"].items():
            roots = (row["mixed"] if label == "split" else next(b["roots"] for b in row["bindings"]
                     if (b["day"] == "2010-04-01") == (label == "april")))
            values = [row["weights"][r] for r in roots]
            lines.append("-- " + label)
            pieces = []
            for i in range(0, len(values), 100):
                v = values[i:i+100]
                pieces.append("(" + str(v) + ".sum)")
            lines.append("example : " + " + ".join(pieces) + f" = {amount} := by decide +kernel")
        lines.append(f'example : {list(row["counts"].values())}.sum = {row["addresses"]} := by decide +kernel')
    for label, total in result["totals"].items():
        values = [act["counts"].get(label, 0) for act in result["acts"].values()]
        lines.append(f"example : {values}.sum = {total} := by decide +kernel")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    result, checks = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(result, checks))
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        result["proof_sha256"], result["tax_unit_checks"] = digest(path), len(checks)
        json_file(work / "coverage.json", result)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Tax or appropriation evidence changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
