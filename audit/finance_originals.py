"""Reviewed original provisions of ten Finance Acts under Interpretation Act 1978 s.4(b)."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .commencement_followups import PRIOR, validate
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, OfficialSources
from .tax_insertions_2017 import BASE, SERIES, named, signature, unique
from .tax_parts import check_default, evidence, reference_roots, reviewed_edition

OUTPUT = BASE / "finance-originals"
CONFIG = Path("audit/finance_originals.json")
ACTS = tuple(json.loads(CONFIG.read_bytes()))
FILES = (CONFIG, SERIES, *(Path(f"audit/{n}.py") for n in ("finance_originals", "tax_parts",
        "tax_insertions_2017", "commencement_followups", "provision_versions", "remote_gambling_2014",
        "primary_cohort_sources", "primary_commencement", "sources", "commencement_catalogue")))
TRIGGER = re.compile(r"into force|on such day as|date appointed|to be appointed|into operation|appointed date|appointed day|day appointed|always had effect", re.IGNORECASE)


def includes(owner, path, scope):
    if not path.startswith(owner + "/"):
        return False
    suffix = path[len(owner) + 1:]
    m = re.fullmatch(r"(section|schedule)/([1-9]\d*)(?:/.*)?", suffix)
    if not m:
        return False
    part, index = m.groups()
    spec = scope[part]
    if int(index) > spec["last"] or int(index) in spec["reserve"]:
        return False
    if owner == "ukpga/2025/8":
        return suffix not in {"schedule/4", "schedule/9"} and not re.match(
            r"schedule/(?:4/paragraph/51|9/paragraph/6)(?:/|$)", suffix)
    return True


def same_text(left, right):
    """Preserve exact token boundaries and the nested sequence of printed numbers."""
    a, sa = signature(left)
    b, sb = signature(right)
    if sa != sb:
        return None
    if a == b:
        return "identical"
    # CLML link wrappers can introduce blanks just inside quoted replacements.
    # Dropping whitespace globally would equate different words or numbers.
    tokens = r"\w+|[^\w\s]"
    if re.findall(tokens, a) == re.findall(tokens, b):
        return "sameTokens"
    return None


def inspect(sources, owner, spec):
    original = sources.document(owner, "enacted")
    day = spec["assent"]
    if owner in ("ukpga/2024/3", "ukpga/2024/12", "ukpga/2025/8"):
        # These three digest-pinned editions have no language field.
        first = sources.document(owner, day)
        data = edition(first.root)
        phrase = {
            "ukpga/2024/3": "temporary full expensing etc for expenditure on plant or machinery",
            "ukpga/2024/12": "Income tax is charged for the tax year 2024-25.",
            "ukpga/2025/8": "Income tax is charged for the tax year 2025-26.",
        }[owner]
        require(data and data["act"] == owner and data["scope"] == "whole" and data["language"] == ""
                and data["edition_selector"] == day and not data["extent_selector"]
                and data["self_uri"].replace("http:", "https:") == first.url
                and phrase in text(named(first.root, "section-1")),
                "Check the unlabelled first edition")
    else:
        first = reviewed_edition(sources, owner, day)
    require(original.digest == spec["enacted_sha256"] and first.digest == spec["first_sha256"]
            and read_assent(original) == {"day": day, "printed_dates": (day,)}, f"Check editions of {owner}")
    check_default(sources, day)
    feed = feed_for(sources, owner)
    effects = changes(sources, feed, owner)
    starts = [r for r in effects if r["type"] == "coming into force"]
    scope = spec["scope"]
    require(len(starts) == spec["starts"] and all(not includes(owner, owner + "/" + key, scope)
            for record in starts for key in reference_roots(record)), f"Review appointment in scope at {owner}")
    words = source_words(original, owner)
    for label, rules in scope.items():
        seen = {int(p.split("/")[1]) for p in words if p.startswith(label + "/")}
        require(seen == set(range(1, rules["last"] + 1)) and set(rules["reserve"]) <= seen, "Unexpected roots")
    triggers = {p: " ".join(v) for p, v in words.items() if includes(owner, owner + "/" + p, scope)
                and TRIGGER.search(" ".join(v))}
    require(not any(re.search(r"always.{0,30}in force", " ".join(v), re.IGNORECASE)
                    for p, v in words.items() if includes(owner, owner + "/" + p, scope)),
            "A provision deemed always in force cannot receive an exact start from assent")
    before, initial = evidence(original, owner), evidence(first, owner)
    passed = {}
    counts = Counter()
    for path in sorted(before):
        if not includes(owner, path, scope):
            counts["reserved"] += 1
            continue
        a, b = unique(before, path), unique(initial, path, day)
        if a is None or b is None:
            counts["missingAmbiguousOrNotDisplayedAcrossUK"] += 1
            continue
        result = same_text(a, b)
        if result is None:
            counts["differentText"] += 1
            continue
        passed[path] = result
        counts[result] += 1
    return passed, {"assent": day, "scope": scope, "original_addresses": len(before),
                    "original_checks": dict(counts), "timing_mentions_in_scope": triggers,
                    "effect_records": len(effects), "commencement_entries": len(starts)}


def join(owner, item, paths, annual, emit):
    file = (BASE / annual["receipt"]).parent / "lifecycle.jsonl.gz"
    require(digest(file) == annual["ledger_hashes"][file.name], f"Different annual receipt for {owner}")
    seen, counts, flags = set(), Counter(), Counter()
    with gzip.open(file) as lines:
        for line in lines:
            if owner.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != owner:
                continue
            path, territory = row["path"], row["territory"]
            if row["start"][0] in PRIOR:
                counts["initiallyOpen"] += 1
            if path not in paths:
                continue
            key = path, territory
            require(key not in seen and territory in TERRITORIES, "Duplicate or unknown territory")
            seen.add(key)
            status = row["start"][0]
            if status not in PRIOR:
                counts["alreadyClassified"] += 1
                continue
            require(row["extent_reading"] == PRIOR[status] and not row["whole_days"] and not row["remainder_days"]
                    and isinstance(row["reported_later_effects"], bool), "Unexpected prior evidence")
            record = {"act": owner, "path": path, "territory": territory, "prior": row["start"],
                      "start": ["wholeStarted", item["assent"]],
                      "basis": f"{owner} as enacted and on assent ({paths[path]}), Interpretation Act 1978 s.4(b)"}
            validate(record, (owner,))
            counts[status] += 1
            flags["reported" if row["reported_later_effects"] else "notReported"] += 1
            emit(record)
    require(len(seen) == len(paths) * 4 and len(seen) == flags.total() + counts["alreadyClassified"],
            f"Missing annual rows at {owner}")
    return {"prior": dict(counts), "later_effects": dict(flags), "resolved": flags.total(),
            "remaining": counts["initiallyOpen"] - flags.total()}


def study(work):
    sources = OfficialSources(CACHE / "official", offline=True)
    by_year = {r["year"]: r for r in json.loads(SERIES.read_bytes())["annual"]}
    reviews = {}
    with json_lines(work / "resolutions.jsonl.gz") as emit:
        for k, spec in json.loads(CONFIG.read_bytes()).items():
            accepted, data = inspect(sources, k, spec)
            data.update(join(k, data, accepted, by_year[int(k.split("/")[1])], emit))
            reviews[k] = data
    return {"as_of": str(AS_OF), "in_force_denominator": None, "studies": reviews,
            "resolved": sum(r["resolved"] for r in reviews.values()),
            "sources": dict(sorted(sources.used.items())), "dependencies": {str(p): digest(p) for p in FILES}}


def proof(inv):
    lines = ["import UKLaw.Interpretation.PrimaryCommencement", "open UKLaw.Interpretation.PrimaryCommencement", ""]
    for owner, row in inv["studies"].items():
        d = day_term(row["assent"])
        c, prior = row["original_checks"], row["prior"]
        lines += [f"-- {owner}", f"example : readTiming .parliamentAct {d} .commencement .statutoryDefault =",
                  f"    .dated .commencement {d} := by decide +kernel",
                  f"example : {' + '.join(map(str, c.values()))} = {row['original_addresses']} := by decide +kernel",
                  (f"example : ({c.get('sameTokens', 0)} + {c.get('identical', 0)}) * 4 = {row['resolved']} + "
                  f"{prior.get('alreadyClassified', 0)} := by decide +kernel"),
                  f"example : {row['resolved']} + {row['remaining']} = {prior.get('initiallyOpen', 0)} := by decide +kernel"]
    terms = " + ".join(str(r["resolved"]) for r in inv["studies"].values())
    lines.append(f"example : {terms} = {inv['resolved']} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    lines = ["# Original provisions in ten Finance Acts", "",
             (f"Evidence supports the assent-day start for **{inv['resolved']:,} additional provision and territory pairs**. "
             "The counts describe the enacted provisions. A later amendment may change their application or wording."), "",
             "| Act and official text | Assent | Open before | Historical starts | Remaining | Later effects flagged on new starts |",
             "| --- | --- | ---: | ---: | ---: | ---: |"]
    for k, r in inv["studies"].items():
        lines.append(f"| [{k}](https://www.legislation.gov.uk/{k}/enacted) | {r['assent']} | "
                     f"{r['prior']['initiallyOpen']:,} | {r['resolved']:,} | {r['remaining']:,} | "
                     f"{r['later_effects'].get('reported', 0):,} |")
    lines += ["", "## Method", "",
              ("Each [reviewed scope](../../../audit/finance_originals.json) identifies the original and first editions by digest. "
              "Both must yield a unique provision at the exact address and in the same numbered hierarchy. "
              "The first edition must display it in all four territories. The 2024 and 2025 editions lack a language field. Each is pinned and checked against the English opening section. Internal links pointing at it are excluded "
              "from the set of provision nodes. Spaces introduced at punctuation by editorial markup can differ. "
              "Word boundaries, numbers, order, punctuation tokens and labelled descendants must agree."), "",
              ("The reader verifies [Interpretation Act 1978 section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4) "
              "on each assent date. Each scope was reviewed for other timing provisions and checked against the complete "
              "affected-legislation feed. Tax years, accounting periods and transactions are separate tests. References "
              "to the start of other legislation, regulations, entry notices or certificates are recorded in the receipt. "
              "The review leaves out mixed and deferred blocks, including the 2017 soft drinks levy Part, "
              "the 2019 Part on carbon emissions tax, and the 2025 Schedule 13 provisions including the 2032 repeal. "
              "It also excludes Finance Act 2025 Schedule 4 paragraph 51 and its parent Schedule because certain "
              "amendments there have an express earlier date."), "",
              ("The review also reserves Finance Act 2019 section 87 and Finance Act 2020 sections 73, 74, 103 and 104 because of provisions deemed always in force. Finance Act 2025 Schedule 9 paragraph 6 and the Schedule as a whole are reserved under section 40(5). Finance Act 2024 Schedule 13 is held for territorial review. The application dates under Finance Act 2020 section 105(5) and Finance Act 2024 section 18(2) are separate from the start of those amending instructions. The historical ledger retains the earlier later-effect flags, including false flags. An empty flag "
              "does not exclude unrecorded changes, later expiry or limits on application."), "",
              ("[Sources and decisions](coverage.json) · [Ledger](resolutions.jsonl.gz) · [Proofs](Checked.lean) · "
              "[Income tax calculations](../income-tax-rates/REPORT.md)"), "",
              "To repeat the source comparison and Lean checks with the cached inputs, run", "",
              "~~~sh", (f"uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.finance_originals --expect {OUTPUT} "
              "--output .audit-cache/finance-originals-replay"), "~~~", ""]
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = study(work)
        (work / "Checked.lean").write_text(proof(inv))
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv))
        inv["outputs"] = {p.name: digest(p) for p in work.iterdir()}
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
    print(run(args.output, args.expect)["resolved"])
