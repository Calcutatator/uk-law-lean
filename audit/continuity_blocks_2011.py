"""Independently recheck 2011 direct passage matches with the complete-element reader."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from itertools import batched
from pathlib import Path
from tempfile import TemporaryDirectory

from . import continuity_2011 as prior
from . import continuity_blocks_2010 as full
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, LEG, TNA, OfficialSources

OUTPUT = prior.annual.ROOT / "continuity-blocks"
ANNUAL = prior.annual.OUTPUT
INPUT = prior.OUTPUT / "coverage.json"
INPUT_SHA = "fded4c4e9662a998919a41062fdf587e02b122a1aa01bc96c92c8d1aba015cc2"
TRACE = "nia/2011/15/section/4/3"
FILES = (*full.FILES, Path("audit/continuity_blocks_2011.py"), Path("audit/sources.py"),
         Path("audit/continuity_2010.py"), Path("UKLaw/Interpretation/ProvisionLifecycle.lean"))
HTML = full.clml.HTML
FINDINGS = {"review": "passageNeedsReview", "matching": "matchingPassages", "different": "changedPassage"}


def inputs():
    require(digest(INPUT) == INPUT_SHA, "Review the upstream 2011 receipt")
    data = prior.span.read(INPUT)
    annual = prior.span.read(ANNUAL / "coverage.json")
    pins = {INPUT: INPUT_SHA, prior.OUTPUT / "pairs.jsonl.gz": data["pairs_sha256"],
            prior.OUTPUT / "Checked.lean": data["proof_sha256"], ANNUAL / "coverage.json": data["annual_sha256"],
            ANNUAL / "sources.json": annual["capture_hashes"]["sources.json"]}
    pins.update({Path(k): v for k, v in data["dependencies"].items()})
    require(all(digest(path) == v for path, v in pins.items())
            and annual["year"] == data["year"] == 2011 and annual["language_for_totals"] == "en"
            and data["as_of"] == annual["as_of"] == str(prior.AS_OF)
            and annual["ordinary_counts"][prior.SELECT] == data["selected"], "Changed 2011 source or population")
    roster = prior.span.read(ANNUAL / "sources.json")["acts"]
    groups, counts, seen = Counter(), Counter(), set()
    selected = defaultdict(lambda: defaultdict(list))
    with gzip.open(prior.OUTPUT / "pairs.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            owner, path, territory = record["act"], record["path"], record["territory"]
            require((path, territory) not in seen and path.startswith(owner + "/") and territory in audit.TERRITORIES
                    and owner in roster, "Unidentified or repeated comparison")
            seen.add((path, territory))
            displayed = record["dated_wording"] == ["displayedWording"]
            changes = record["changes_without_territorial_filter"]
            result, finding = record["comparison"], record["finding"]
            require(prior.classify(displayed, changes, result) == finding, "Prior classification mismatch")
            groups[displayed, bool(changes), result, finding] += 1
            counts[finding] += 1
            if finding == "matchingPassages":
                require(displayed and not changes and record["original_blocks_sha256"]
                        and record["original_blocks_sha256"] == record["dated_blocks_sha256"],
                        "Incomplete prior match")
                selected[owner][path].append(record)
    require(counts == data["counts"] and len(seen) == data["selected"] and counts["matchingPassages"] == 4193
            and prior.proof(groups) == (prior.OUTPUT / "Checked.lean").read_text(), "Earlier grouped proof differs")
    return data, roster, selected, {str(p): h for p, h in pins.items()}


def trace_record(doc, index, uri):
    node, issues, _ = full.locate(index, TRACE, uri)
    require(not issues, "Ambiguous trace")
    amendment, = node.iter(LEG + "BlockAmendment")
    table, = amendment.iter(HTML + "table")
    groups = [child.tag.removeprefix(HTML) for child in table]
    labels = [[cell.tag.removeprefix(HTML) for cell in row] for row in table.iter(HTML + "tr")]
    rows = [["".join(cell.itertext()) for cell in row] for row in table.iter(HTML + "tr")]
    return {"url": doc.url, "sha256": doc.digest, "table_groups": groups, "cell_tags": labels, "rows": rows}


def check_trace(result):
    a, b = result["original"], result["dated"]
    require(result["direct"] == ["Before Schedule 1 insert—"] and result["comparison"]["status"] == "different"
            and result["comparison"]["diagnostic"] == "otherCharacters"
            and a["table_groups"] == ["thead", "tfoot", "tbody"] and b["table_groups"] == ["tfoot", "tbody"]
            and a["cell_tags"] == [["th", "th"], ["td"]] + [["td", "td"]] * 6
            and b["cell_tags"] == [["td"], ["th", "th"]] + [["td", "td"]] * 6
            and a["rows"][0] == b["rows"][1] == ["Common name", "Scientific name"]
            and a["rows"][1] == b["rows"][0] and a["rows"][1][0].startswith("NOTE: The first column")
            and len(a["rows"]) == 8 and a["rows"][2:] == b["rows"][2:], "Review inserted table and its order")


def compare_owner(owner, paths, entry, data, sources, write):
    docs, indices, direct = [], [], []
    for key in ("original", "dated"):
        ref = entry[key]
        require(data["official_source_hashes"].get(ref["url"]) == ref["sha256"], "Source identity changed")
        doc = audit.pinned(sources, ref)
        docs.append(doc)
        direct.append(prior.text_at(owner, doc, paths, key == "dated"))
        indices.append(full.document_index(doc.root))
    worked = None
    for path, records in sorted(paths.items()):
        before, after = [side[path] for side in direct]
        uri, blocks = before
        sha = prior.passage_digest(blocks)
        require(prior.compare(before, after) == "matching" and any(t.strip() for t in blocks)
                and all(sha == r["original_blocks_sha256"] == r["dated_blocks_sha256"] for r in records),
                "Earlier direct match cannot be reproduced")
        result = full.compare(*(full.side(index, path, uri) for index in indices))
        row = {"act": owner, "path": path, "uri": uri, "direct_sha256": sha,
               "territories": sorted(r["territory"] for r in records), **result}
        write(row)
        if path == TRACE:
            worked = {"path": path, "comparison": row, "direct": list(blocks),
                      "original": trace_record(docs[0], indices[0], uri), "dated": trace_record(docs[1], indices[1], uri)}
            check_trace(worked)
    return worked


def inspect(work):
    data, roster, selected, pins = inputs()
    sources = OfficialSources(CACHE / "official", offline=True)
    trace = None
    with audit.json_lines(work / "addresses.jsonl.gz") as write:
        for owner, paths in sorted(selected.items()):
            # Release the two parsed XML trees before opening another Act.
            worked = compare_owner(owner, paths, roster[owner], data, sources, write)
            if worked is not None:
                trace = worked
    require(trace and len(sources.used) == 2 * len(selected), "Missing worked trace or editions")
    json_file(work / "trace.json", trace)
    return selected, {"year": 2011, "as_of": str(prior.AS_OF), "input_hashes": pins,
                      "dependencies": {str(p): digest(p) for p in FILES}, "in_force_denominator": None,
                      "source_hashes": dict(sorted(sources.used.items())), "owners": len(selected)}, trace


def summarize(ledger, selected):
    seen = set()
    counts, addresses, diagnostics, issues, groups, features = (Counter() for _ in range(6))
    exceptions = []
    with gzip.open(ledger) as stream:
        for row in map(json.loads, stream):
            owner, key, areas = row["act"], row["path"], row["territories"]
            require(owner in selected and key in selected[owner] and key not in seen
                    and areas == sorted({r["territory"] for r in selected[owner][key]})
                    and all(row["direct_sha256"] == r["original_blocks_sha256"] for r in selected[owner][key]),
                    "Wrong address, territory or direct passage")
            seen.add(key)
            a, b = row["original"], row["dated"]
            problems = set(a["issues"] + b["issues"])
            if a.get("id") != b.get("id") or a.get("tag") != b.get("tag"):
                problems.add("identifierMismatch")
            equal = bool(a.get("structured_sha256")) and a["structured_sha256"] == b.get("structured_sha256")
            literal = bool(a.get("literal_sha256")) and a["literal_sha256"] == b.get("literal_sha256")
            status = "review" if problems else "matching" if equal else "different"
            diagnostic, n = row["diagnostic"], len(areas)
            require(status == row["status"] and sorted(problems) == row["issues"] and literal == row["literal_equal"]
                    and (diagnostic == "same") == equal and (not literal or equal)
                    and (problems or (a["id"] and a["runs"] and b["runs"])), "Inconsistent evidence")
            counts[status] += n
            addresses[status] += 1
            diagnostics[diagnostic] += n
            groups[bool(problems), equal, literal, status, n] += 1
            for issue in problems:
                issues[issue] += n
            for feature in ("amendments", "cells"):
                if a.get(feature) or b.get(feature):
                    features[feature] += n
            features["literal_equal"] += n * int(literal)
            if diagnostic == "otherCharacters":
                changes = {field: [a[field], b[field]] for field in
                           ("labels", "list_items", "amendments", "inline_amendments", "cells", "dash_cells")
                           if a[field] != b[field]}
                exceptions.append({"path": key, "pairs": n, "status": status, "structure": changes})
    require(seen == {k for a in selected.values() for k in a}
            and sum(counts.values()) == sum(diagnostics.values()) == 4193, "Missing or duplicate comparisons")
    return groups, {"counts": dict(counts), "addresses": dict(addresses), "diagnostics": dict(diagnostics),
                    "issues": dict(issues), "features": dict(features), "other_characters": exceptions}


def proof(groups, data, trace, ledger):
    lines = ["import UKLaw.Interpretation.Continuity", "", "namespace UKLaw.ContinuityBlocks2011",
             "open UKLaw.Interpretation.Continuity", "set_option maxHeartbeats 0", "",
             "private def classify (review equal : Bool) : Reading :=",
             "  let result := if review then Passage.ambiguous else if equal then .matching else .different",
             "  compareEvidence .startedWithNoApplicableEndingLocated ⟨true, false, result⟩",
             "theorem wholeElementMatch (review equal : Bool) :",
             "    classify review equal = .matchingPassages ↔ review = false ∧ equal = true := by",
             "  cases review <;> cases equal <;> decide +kernel", "",
             "private structure Group where", "  review : Bool", "  equal : Bool", "  literal : Bool",
             "  result : Reading", "  territories : Nat", "  addresses : Nat", "",
             "private def groups : List Group := ["]
    lines.append(",\n".join(f"  ⟨{str(r).lower()}, {str(e).lower()}, {str(raw).lower()}, .{FINDINGS[k]}, {n}, {total}⟩"
                            for (r, e, raw, k, n), total in sorted(groups.items())))
    lines += ["]", "private def pairs (gs : List Group) : Nat :=",
              "  (gs.map (fun g => g.territories * g.addresses)).sum",
              "example : groups.all (fun g => classify g.review g.equal == g.result &&",
              "    (!g.literal || g.equal) && g.territories > 0 && g.territories ≤ 4) = true := by decide +kernel"]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    check(f"pairs groups = {sum(data['counts'].values())}")
    check(f"(groups.map Group.addresses).sum = {sum(data['addresses'].values())}")
    check(f"pairs (groups.filter Group.literal) = {data['features']['literal_equal']}")
    for key, reading in FINDINGS.items():
        subset = f"(groups.filter (·.result == .{reading}))"
        check(f"pairs {subset} = {data['counts'][key]}")
        check(f"({subset}.map Group.addresses).sum = {data['addresses'][key]}")
    for field in ("original", "dated"):
        rows = json.dumps(trace[field]["rows"], ensure_ascii=False)
        lines.append(f"private def {field}Rows : List (List String) := {rows}")
    check("originalRows ≠ datedRows")
    check("originalRows[0]? = datedRows[1]?")
    check("originalRows[1]? = datedRows[0]?")
    check("originalRows.drop 2 = datedRows.drop 2")
    check("(originalRows.drop 2).length = 6")
    check("classify false (originalRows == datedRows) = .changedPassage")
    check("classify true true = .passageNeedsReview")
    lines += ["", "/- Digest pairs in ledger order. Python also compares all source events directly. -/",
              "private def verified (r : Bool × Nat × Nat × Reading) : Bool :=",
              "  classify r.1 (r.2.1 == r.2.2.1) == r.2.2.2"]
    lengths = []
    with gzip.open(ledger) as stream:
        for i, batch in enumerate(batched(map(json.loads, stream), 48)):
            lines.append(f"private def batch{i} : List (Bool × Nat × Nat × Reading) := [")
            rows = []
            for row in batch:
                a = row["original"].get("structured_sha256", "0")
                b = row["dated"].get("structured_sha256", "1")
                rows.append(f'  ({str(bool(row["issues"])).lower()}, 0x{a}, 0x{b}, .{FINDINGS[row["status"]]})')
            lines += [",\n".join(rows), "]"]
            check(f"batch{i}.all verified = true")
            lengths.append(f"batch{i}.length")
    check(" + ".join(lengths) + f" = {sum(data['addresses'].values())}")
    lines.append("end UKLaw.ContinuityBlocks2011")
    return "\n".join(lines) + "\n"


def report(data):
    counts, addresses, diag = (data[key] for key in ("counts", "addresses", "diagnostics"))

    def summary(changes):
        labels = {"labels": "Number elements", "list_items": "List items", "amendments": "Amendment blocks",
                  "inline_amendments": "Inline amendments", "cells": "Table cells", "dash_cells": "Dash cells"}
        return ", ".join(f"{labels[k]} {a} → {b}" for k, (a, b) in changes.items()) or "See XML ordering"

    observations = "\n".join(
        f'| [`{r["path"]}`]({TNA}/{r["path"]}/enacted) | [Dated]({TNA}/{r["path"]}/{prior.AS_OF}) | '
        f'{r["pairs"]} | {summary(r["structure"])} |' for r in data["other_characters"])
    return f"""# Whole-provision comparison for the 2011 cohort

Of the **{sum(counts.values()):,} provision and territory pairs** whose directly extracted passages
matched in the [earlier comparison](../continuity/REPORT.md), **{counts["matching"]:,}** pass the
whole-element comparison. There are {sum(addresses.values()):,} distinct addresses across {data["owners"]} entries.
An address may contribute up to four territory pairs. Parent and nested provisions can overlap.

| Result | Distinct addresses | Territory pairs |
|---|---:|---:|
| Matching structured text | {addresses["matching"]:,} | {counts["matching"]:,} |
| Different structured text | {addresses["different"]:,} | {counts["different"]:,} |
| Withheld for partial references | {addresses["review"]:,} | {counts["review"]:,} |

## A table inside an amendment

[Section 4(3) of the Wildlife and Natural Environment Act (Northern Ireland) 2011]({TNA}/{TRACE}/enacted)
and its [11 December 2026 edition]({TNA}/{TRACE}/{prior.AS_OF}) both say “Before Schedule 1 insert—”.
The earlier check compared that instruction. Inside the inserted Schedule A1, the
original XML puts the column headings before a note. The dated XML puts the note
first and moves the headings into the table body. The six common and scientific bird
name pairs remain identical and in order. The [trace](trace.json) records every row.
This is a difference in XML ordering. It does not establish a change to the list of birds.

## What was compared

The [address ledger](addresses.jsonl.gz) retains all selected territories and both
edition digests for each address. Each earlier direct passage digest is reproduced
from the pinned XML before applying the [2010 comparison method](../../primary-2010/continuity-blocks/REPORT.md).

* A match requires a unique provision URI and XML identifier in both versions.
  Citations cannot supply the provision. Missing or multiple identifiers, alternate
  versions and partial references prevent a match. All {data["issues"].get("partialReference", 0)} withheld
  pairs here have partial references.
* The ordered comparison retains all descendant elements and their text, inline
  boundaries, child tails, labels, punctuation, numbering and layout attributes.
  It includes {data["features"]["amendments"]:,} pairs with amendment blocks and {data["features"]["cells"]:,} with table cells.
  The selected element's own tail and sibling headings belong outside the element.
  External targets are not followed. Link identifiers, editorial dates, extent
  attributes and power annotations are outside text equality.
* The main comparison ignores newline indentation in structural containers unless
  XML space preservation applies. It keeps inline whitespace and punctuation. The
  literal comparison including indentation gave **{data["features"]["literal_equal"]:,}** identical pairs.

## Diagnostic breakdown

These diagnostics include the review group. The weaker comparisons never promote
a result. The first matching step determines each row.

| Diagnostic | Pairs |
|---|---:|
| Same structured text | {diag.get("same", 0):,} |
| Same ordered text runs with structural or attribute differences | {diag.get("structureOrAttributes", 0):,} |
| Equal only after joining text runs | {diag.get("boundaries", 0):,} |
| Equal after also stripping all whitespace | {diag.get("spacingOrBoundaries", 0):,} |
| Equal after also folding straight and curly quotes | {diag.get("quoteStyleAndPossibleSpacing", 0):,} |
| Other character differences | {diag.get("otherCharacters", 0):,} |

The final group covers {len(data["other_characters"])} addresses. Changes in list numbering,
quotation markup and table order can create these differences. They do not establish statutory errors.

| Original | Revised | Pairs | XML element counts before and after |
|---|---|---:|---|
{observations}

## Verification boundary

The [receipt](coverage.json) pins inputs, code, sources and output hashes. Python
reproduces the earlier selection, compares complete event sequences and reconciles
the ledger. The [Lean checks](Checked.lean) prove the guard for matching, check every
structured digest pair, reconcile grouped totals and compare the rows in the example.
The checks depend on the extracted data. This comparison covers previously selected
English-language evidence only. Two editions cannot establish uninterrupted operation
or current legal force.

With the captured cache and Lean, run `python -m audit.continuity_blocks_2011 --expect`
to rebuild the five files offline and compare each byte.
"""


def run(output=OUTPUT, expected=None):
    require(output.resolve() not in {prior.OUTPUT.resolve(), ANNUAL.resolve(), full.OUTPUT.resolve()},
            "Use a separate output directory")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        selected, data, worked = inspect(work)
        ledger = work / "addresses.jsonl.gz"
        groups, counts = summarize(ledger, selected)
        data.update(counts)
        lean = work / "Checked.lean"
        lean.write_text(proof(groups, data, worked, ledger), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Interpretation.Continuity"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["output_hashes"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        require(all(digest(Path(p)) == v for p, v in (data["input_hashes"] | data["dependencies"]).items()),
                "Changed input during comparison")
        json_file(work / "coverage.json", data)
        if expected is not None:
            for path in work.iterdir():
                require((expected / path.name).read_bytes() == path.read_bytes(), f"Different {path.name}")
        if expected != output:
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=Path("."))
    args = parser.parse_args()
    result = run(args.output, args.output if args.expect == Path(".") else args.expect)
    print(result["counts"], result["addresses"])
