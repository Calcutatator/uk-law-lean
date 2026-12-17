"""Recheck the 2010 direct-block matches using the complete provision element, offline."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import batched
from pathlib import Path
from tempfile import TemporaryDirectory

from . import clml
from . import continuity_2010 as prior
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, LEG, TNA, OfficialSources

OUTPUT = prior.ROOT / "continuity-blocks"
TRACE = "ukpga/2010/28/schedule/2/paragraph/32"
INPUT = prior.OUTPUT / "coverage.json"
INPUT_SHA = "bd815f2e2f2de034fd316923c8bf0abc9f6b3963a9429f13eb6d22f65aaf5151"
FILES = (Path("audit/continuity_blocks_2010.py"), Path("audit/provision_versions.py"),
         Path("audit/bulk.py"), Path("audit/bulk_inputs.py"), Path("audit/recovered_appointments.py"))
# Retain punctuation, numbering and layout attributes. Exclude machine locators,
# editorial dates and citation targets from text equality. Source hashes cover all bytes.
NON_TEXT = {"id", "shortId", "IdURI", "DocumentURI", "Ref", "URI", "RestrictStartDate", "RestrictEndDate",
            "RestrictExtent", "CommentaryRef", "ChangeId", "ConfersPower"}
# Ignore only newline indentation in structural containers. Never strip inline
# text or space-only tails. Preserve whitespace under xml:space="preserve".
STRUCTURAL = clml.PROVISIONS | clml.CONTAINERS | {
    LEG + name for name in (
        "P1para", "P2para", "P3para", "P4para", "P5para", "P6para", "P7para", "P1group", "P2group",
        "P", "Para", "BlockAmendment", "BlockExtract", "BlockText", "ScheduleBody", "TitleBlock", "Tabular",
        "ListItem", "OrderedList", "UnorderedList",
    )
} | {clml.HTML + name for name in ("table", "colgroup", "thead", "tbody", "tr", "tfoot")}
SPACE = "{http://www.w3.org/XML/1998/namespace}space"
QUOTES = str.maketrans({"‘": "'", "’": "'", "“": '"', "”": '"'})


def fingerprint(value):
    return sha256(json.dumps(value, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()


def events(root, *, literal=False, preserve=False):
    """Retain every element, every text boundary and child tail. The root's tail belongs to its parent."""
    def walk(node, keep):
        keep = node.get(SPACE, "preserve" if keep else "default") == "preserve"

        def emit(s):
            if s and (literal or keep or node.tag not in STRUCTURAL or not re.fullmatch(r"[ \t]*\n[ \n\t]*", s)):
                yield ("text", s)

        attrs = tuple(sorted((k, v) for k, v in node.attrib.items() if k not in NON_TEXT))
        yield ("open", node.tag, attrs)
        yield from emit(node.text)
        for child in node:
            yield from walk(child, keep)
            yield from emit(child.tail)
        yield ("close", node.tag)

    return tuple(walk(root, preserve))


def document_index(root):
    """References with IdURI are not additional provision definitions."""
    definitions, ids, parents = defaultdict(list), Counter(), {}
    for node in root.iter():
        if node.tag in clml.PROVISIONS and (path := clml.official_path(node.get("IdURI", ""))):
            definitions[path].append(node)
        if node.get("id"):
            ids[node.get("id")] += 1
        for child in node:
            parents[child] = node
    return definitions, ids, parents


def locate(index, path, uri):
    """Use only the selected canonical URI at a unique explicit identifier."""
    definitions, ids, parents = index
    nodes = definitions.get(path, [])
    if not nodes or not uri:
        return None, {"absentIdentifier"}, False
    if len(nodes) != 1:
        return None, {"multipleDefinitions"}, False
    node, = nodes
    issues = set()
    if not node.get("id"):
        issues.add("absentIdentifier")
    elif ids[node.get("id")] != 1:
        issues.add("multipleIdentifiers")
    if node.get("IdURI") != uri or clml.official_path(uri) != path:
        issues.add("identifierMismatch")
    ancestors, element = [], node
    while element in parents:
        element = parents[element]
        ancestors.append(element)
    if not any(a.tag in clml.TEXT_PARTS for a in ancestors) or any(
            a.tag in clml.EXCLUDED or a.tag in (LEG + "Versions", LEG + "Version") for a in ancestors):
        issues.add("notPrimaryOccurrence")
    for e in [*ancestors, *node.iter()]:
        if "AltVersionRefs" in e.attrib or e.tag in (LEG + "Versions", LEG + "Version"):
            issues.add("alternateVersion")
        if "PartialRefs" in e.attrib:
            issues.add("partialReference")
    preserve = next((e.get(SPACE) for e in ancestors if SPACE in e.attrib), "") == "preserve"
    return node, issues, preserve


def side(index, path, uri):
    node, issues, preserve = locate(index, path, uri)
    if node is None:
        return {"issues": sorted(issues), "id": None}, None, None
    content = events(node, preserve=preserve)
    literal = events(node, literal=True)
    texts = tuple(e[1] for e in content if e[0] == "text")
    require(tuple(e[1] for e in literal if e[0] == "text") == tuple(node.itertext()),
            "Text event traversal lost a descendant or child tail")
    if not any(s.strip() for s in texts):
        issues.add("emptyText")
    tags = Counter(e.tag for e in node.iter())
    return {"issues": sorted(issues), "id": node.get("id"), "tag": node.tag,
            "structured_sha256": fingerprint(content), "literal_sha256": fingerprint(literal),
            "text_runs_sha256": fingerprint(texts), "runs": len(texts), "events": len(content),
            "indentation_runs": len(literal) - len(content), "amendments": tags[LEG + "BlockAmendment"],
            "cells": tags[clml.HTML + "td"] + tags[clml.HTML + "th"],
            "dash_cells": sum("".join(e.itertext()).strip() == "—" for e in node.iter(clml.HTML + "td")),
            "inline_amendments": tags[LEG + "InlineAmendment"], "labels": tags[LEG + "Pnumber"],
            "list_items": tags[LEG + "ListItem"]}, content, literal


def diagnosis(a, b):
    """Diagnostics only. Never promote a weaker form of equality."""
    if a is None or b is None:
        return "missing"
    if a == b:
        return "same"
    left, right = [tuple(e[1] for e in row if e[0] == "text") for row in (a, b)]
    if left == right:
        return "structureOrAttributes"
    if "".join(left) == "".join(right):
        return "boundaries"
    x, y = ("".join("".join(seq).split()) for seq in (left, right))
    if x == y:
        return "spacingOrBoundaries"
    if x.translate(QUOTES) == y.translate(QUOTES):
        return "quoteStyleAndPossibleSpacing"
    return "otherCharacters"


def compare(before, after):
    left, a, ra = before
    right, b, rb = after
    issues = set(left["issues"] + right["issues"])
    if left.get("id") != right.get("id") or left.get("tag") != right.get("tag"):
        issues.add("identifierMismatch")
    reason = diagnosis(a, b)
    if issues:
        status = "review"
    else:
        status = "matching" if reason == "same" else "different"
    return {"status": status, "issues": sorted(issues), "diagnostic": reason,
            "literal_equal": ra is not None and ra == rb,
            "original": left, "dated": right}


def inputs():
    require(digest(INPUT) == INPUT_SHA, "Review the upstream continuity receipt")
    data = json.loads(INPUT.read_bytes())
    paths = {INPUT: INPUT_SHA, prior.OUTPUT / "pairs.jsonl.gz": data["pairs_sha256"],
             prior.OUTPUT / "unpaired.jsonl.gz": data["unpaired_sha256"],
             prior.OUTPUT / "Checked.lean": data["proof_sha256"], prior.ANNUAL / "sources.json": data["sources_sha256"],
             prior.ANNUAL / "coverage.json": data["annual_sha256"]}
    paths.update({Path(k): v for k, v in data["dependencies"].items()})
    require(all(digest(p) == sha for p, sha in paths.items()) and not data["diagnostic"]
            and data["as_of"] == str(prior.AS_OF) and data["year"] == 2010, "Upstream input changed")
    prior.verify_output(prior.OUTPUT, data)
    roster = json.loads((prior.ANNUAL / "sources.json").read_bytes())["acts"]
    selected = defaultdict(lambda: defaultdict(list))
    with gzip.open(prior.OUTPUT / "pairs.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            if record["finding"] != "matchingPassages":
                continue
            owner, path = record["act"], record["path"]
            require(path.startswith(owner + "/") and record["territory"] in audit.TERRITORIES
                    and record["displayed"] and record["comparison"] == "matching"
                    and not record["changes_without_territorial_filter"], "Unexpected parent result")
            selected[owner][path].append(record)
    require(sum(len(r) for acts in selected.values() for r in acts.values()) == data["counts"]["matchingPassages"]
            == 7056, "Wrong selected population")
    return data, roster, selected, {str(p): sha for p, sha in paths.items()}


def trace(docs, indices, row, direct):
    result = {"path": TRACE, "territories": row["territories"], "direct_blocks": list(direct), "comparison": row}
    for key, doc, index in zip(("original", "dated"), docs, indices, strict=True):
        node, issues, _ = locate(index, TRACE, row["uri"])
        require(not issues, "Trace occurrence unavailable")
        blocks = list(node.iter(LEG + "BlockAmendment"))
        labels = ["".join(el.find(LEG + "Pnumber").itertext()) for block in blocks for el in block.iter(LEG + "P1")]
        result[key] = {"url": doc.url, "sha256": doc.digest, "inserted_sections": labels,
                       "texts": ["".join(t.itertext()) for t in node.iter(LEG + "Text")]}
    require(result["direct_blocks"] == ["After section 425 insert—"] and row["status"] == "different"
            and result["original"]["inserted_sections"] == ["425A", "425B"]
            and result["dated"]["inserted_sections"] == ["425A"], "Check paragraph 32 and its amendment blocks")
    return result


def inspect(work):
    prior_data, roster, selected, pins = inputs()
    sources = OfficialSources(CACHE / "official", offline=True)
    worked = None
    with audit.json_lines(work / "addresses.jsonl.gz") as write:
        for owner, paths in sorted(selected.items()):
            docs, indices, direct = [], [], []
            for key in ("original", "dated"):
                ref = roster[owner][key]
                require(prior_data["official_source_hashes"][ref["url"]] == ref["sha256"],
                        f"Unexpected {key} source for {owner}")
                doc = audit.pinned(sources, ref)
                docs.append(doc)
                indices.append(document_index(doc.root))
                direct.append(prior.base.text_at(owner, doc, paths, key == "dated"))
            for path, records in sorted(paths.items()):
                (uri, blocks), (new_uri, current) = [d[path] for d in direct]
                sha = prior.base.passage_digest(blocks)
                require(uri and uri == new_uri and current == blocks and prior.compare((uri, blocks), (new_uri, current))
                        == "matching" and all(sha == r["original_blocks_sha256"] == r["dated_blocks_sha256"]
                                              for r in records), "Direct text comparison no longer reproducible")
                comparison = compare(*(side(index, path, uri) for index in indices))
                row = {"act": owner, "path": path, "uri": uri, "territories": sorted(r["territory"] for r in records),
                       "direct_sha256": sha, **comparison}
                write(row)
                if path == TRACE:
                    worked = trace(docs, indices, row, blocks)
    require(worked is not None, "Missing trace")
    json_file(work / "trace.json", worked)
    return selected, {"year": 2010, "as_of": str(prior.AS_OF), "input_hashes": pins,
                      "dependencies": {str(p): digest(p) for p in FILES}, "in_force_denominator": None,
                      "source_hashes": dict(sorted(sources.used.items())), "owners": len(selected)}, worked


def summarize(path, selected):
    seen = set()
    counts, addresses, diagnostics, issues, cases = (Counter() for _ in range(5))
    exceptions, features = [], Counter()
    with gzip.open(path) as stream:
        for record in map(json.loads, stream):
            owner, key, areas = record["act"], record["path"], record["territories"]
            require(owner in selected and key in selected[owner] and key not in seen
                    and areas == sorted({r["territory"] for r in selected[owner][key]})
                    and all(record["direct_sha256"] == r["original_blocks_sha256"] for r in selected[owner][key]),
                    "Wrong address, territory or direct passage")
            seen.add(key)
            a, b = record["original"], record["dated"]
            problems = set(a["issues"] + b["issues"])
            if a.get("id") != b.get("id") or a.get("tag") != b.get("tag"):
                problems.add("identifierMismatch")
            equal = bool(a.get("structured_sha256")) and a["structured_sha256"] == b.get("structured_sha256")
            literal = bool(a.get("literal_sha256")) and a["literal_sha256"] == b.get("literal_sha256")
            status = "review" if problems else "matching" if equal else "different"
            diagnostic, n = record["diagnostic"], len(areas)
            require(status == record["status"] and sorted(problems) == record["issues"]
                    and literal == record["literal_equal"] and (diagnostic == "same") == equal
                    and (not literal or equal) and (problems or (a["id"] and a["runs"] and b["runs"])),
                    "Mismatched full-element evidence")
            counts[status] += n
            addresses[status] += 1
            cases[bool(problems), equal, literal, status, n] += 1
            diagnostics[diagnostic] += n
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
            and sum(counts.values()) == sum(diagnostics.values()) == 7056, "Missing or duplicate comparisons")
    return cases, {"counts": dict(counts), "addresses": dict(addresses), "diagnostics": dict(diagnostics),
                   "issues": dict(issues), "features": dict(features), "other_characters": exceptions}


def proof(cases, data, trace_record, ledger):
    """Lean checks the guarded decision and weighted totals. Extraction belongs to Python."""
    lines = [
        "import UKLaw.Interpretation.Continuity", "", "open UKLaw.Interpretation.Continuity",
        "set_option maxHeartbeats 0", "",
        "private def classify (review equal : Bool) : Reading :=",
        "  let result := if review then Passage.ambiguous else if equal then .matching else .different",
        "  compareEvidence .startedWithNoApplicableEndingLocated ⟨true, false, result⟩",
        "theorem wholeElementMatch (review equal : Bool) :",
        "    classify review equal = .matchingPassages ↔ review = false ∧ equal = true := by",
        "  cases review <;> cases equal <;> decide +kernel", "",
        "private structure Group where",
        "  review : Bool", "  equal : Bool", "  literal : Bool", "  expected : Reading",
        "  territories : Nat", "  addresses : Nat", "",
        "private def groups : List Group := [",
    ]
    tags = {"review": "passageNeedsReview", "matching": "matchingPassages", "different": "changedPassage"}
    lines.append(",\n".join(f"  ⟨{str(r).lower()}, {str(e).lower()}, {str(raw).lower()}, .{tags[k]}, {n}, {total}⟩"
                            for (r, e, raw, k, n), total in sorted(cases.items())))
    lines += ["]", "private def pairs (gs : List Group) : Nat :=",
              "  (gs.map (fun g => g.territories * g.addresses)).sum",
              "example : groups.all (fun g => classify g.review g.equal == g.expected &&",
              "    (!g.literal || g.equal) && g.territories > 0 && g.territories ≤ 4) = true := by decide +kernel"]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    check(f"pairs groups = {sum(data['counts'].values())}")
    check(f"(groups.map Group.addresses).sum = {sum(data['addresses'].values())}")
    check(f"pairs (groups.filter Group.literal) = {data['features']['literal_equal']}")
    for key, reading in tags.items():
        subset = f"(groups.filter (·.expected == .{reading}))"
        check(f"pairs {subset} = {data['counts'][key]}")
        check(f"({subset}.map Group.addresses).sum = {data['addresses'][key]}")
    for edition in ("original", "dated"):
        labels = json.dumps(trace_record[edition]["inserted_sections"])
        lines.append(f"private def {edition}Sections : List String := {labels}")
    check('"425B" ∈ originalSections')
    check('"425B" ∉ datedSections')
    check('classify false (originalSections == datedSections) = .changedPassage')
    check('classify true true = .passageNeedsReview')
    lines += ["", "/- The following hash pairs are in address-ledger order. Python also compares",
              "   the complete event sequences directly before computing these digests. -/",
              "private def verified (r : Bool × Nat × Nat × Reading) : Bool :=",
              "  classify r.1 (r.2.1 == r.2.2.1) == r.2.2.2"]
    lengths = []
    with gzip.open(ledger) as stream:
        for i, batch in enumerate(batched(map(json.loads, stream), 48)):
            lines.append(f"private def batch{i} : List (Bool × Nat × Nat × Reading) := [")
            rows = []
            for record in batch:
                # Missing text has no equality witness, even if both endpoints are absent.
                a = record["original"].get("structured_sha256", "0")
                b = record["dated"].get("structured_sha256", "1")
                rows.append(f'  ({str(bool(record["issues"])).lower()}, 0x{a}, 0x{b}, .{tags[record["status"]]})')
            lines += [",\n".join(rows), "]"]
            check(f"batch{i}.all verified = true")
            lengths.append(f"batch{i}.length")
    check(" + ".join(lengths) + f" = {sum(data['addresses'].values())}")
    return "\n".join(lines) + "\n"


def report(data):
    counts, addresses, diag, issues = (data[key] for key in ("counts", "addresses", "diagnostics", "issues"))
    def summary(changes):
        labels = {"labels": "Number elements", "list_items": "List items", "amendments": "Amendment blocks",
                  "inline_amendments": "Inline amendments", "cells": "Table cells", "dash_cells": "Dash cells"}
        return ", ".join(f"{labels[k]} {a} → {b}" for k, (a, b) in changes.items())

    observations = "\n".join(
        f'| [`{r["path"]}`]({TNA}/{r["path"]}/enacted) | [Dated]({TNA}/{r["path"]}/{prior.AS_OF}) | '
        f'{r["pairs"]} | {summary(r["structure"])} |' for r in data["other_characters"])
    return f"""# Whole-provision comparison for the 2010 cohort

Of the **{sum(counts.values()):,} provision and territory pairs** whose directly extracted passages
matched in the [earlier comparison](../continuity/README.md), **{counts["matching"]:,}** pass the
stricter test below. This covers {sum(addresses.values()):,} distinct addresses across {data["owners"]} entries.
An address can contribute up to four pairs. Parent and nested provisions can overlap.

| Result | Distinct addresses | Territory pairs |
|---|---:|---:|
| Matching structured text | {addresses["matching"]:,} | {counts["matching"]:,} |
| Different structured text | {addresses["different"]:,} | {counts["different"]:,} |
| Withheld for review | {addresses["review"]:,} | {counts["review"]:,} |

## Worked example

[Financial Services Act 2010 Schedule 2 paragraph 32 as enacted]({TNA}/{TRACE}/enacted)
and the [11 December 2026 edition]({TNA}/{TRACE}/{prior.AS_OF}) both say “After section 425 insert—”.
That was the entire passage compared by the earlier check. In the original XML the
following amendment block contains two numbered sections, **425A and 425B**.
The dated block contains **425A** alone. The comparison therefore changes for all
four territories. The [trace](trace.json) records both sequences, text blocks, hashes
and source addresses. The finding concerns the versions of the amending paragraph.
It does not establish what happened to section 425B in the amended Act.

## Comparison rules

The [address ledger](addresses.jsonl.gz) binds the original comparison digest and
all selected territories to each address. The reader rechecks both official sources
offline and reproduces the earlier direct passage digest before comparing the whole
element. The earlier cohort and its classifications remain unchanged.

* The same unique provision URI and XML identifier must locate the element in each
  edition. Links referring to a provision cannot serve as its definition. A missing,
  multiple or inconsistent identifier blocks a match. Alternate versions and partial
  references at, above or within the element are held for review. These account for
  {issues.get("alternateVersion", 0)} and {issues.get("partialReference", 0)} pairs respectively.
* The ordered comparison retains all descendant elements, text, inline boundaries,
  child tails, labels, punctuation, numbering and layout attributes. It includes
  {data["features"]["amendments"]:,} pairs with amendment blocks and {data["features"]["cells"]:,} with table cells.
  The selected element's own tail and sibling headings belong outside that element.
  External targets are not followed. Identifiers, link targets, editorial dates,
  extent attributes and power annotations are outside text equality.
* The main comparison ignores newline-only indentation between structural elements
  unless XML space preservation applies. It keeps inline whitespace and punctuation.
  The stricter literal comparison including indentation gave **{data["features"]["literal_equal"]:,}**
  identical pairs. Source digests cover the original bytes.

## Diagnostic breakdown

These diagnostics cover all selected pairs, including the review group. They describe
the first equality obtained by relaxing the test. They never upgrade a result.

| Diagnostic | Pairs |
|---|---:|
| Same structured text | {diag.get("same", 0):,} |
| Same ordered text runs with structural or attribute differences | {diag.get("structureOrAttributes", 0):,} |
| Equal only after joining text runs | {diag.get("boundaries", 0):,} |
| Equal after also stripping all whitespace | {diag.get("spacingOrBoundaries", 0):,} |
| Equal after also folding straight and curly quotes | {diag.get("quoteStyleAndPossibleSpacing", 0):,} |
| Other character differences | {diag.get("otherCharacters", 0):,} |

The last group contains {len(data["other_characters"])} addresses. Changes in list numbering and table
representation can produce character differences. No statutory defect follows from
this comparison alone.

| Original | Revised | Pairs | XML element counts before and after |
|---|---|---:|---|
{observations}

## Verification boundary

The [receipt](coverage.json) pins inputs, outputs and the code used. Python parses XML,
compares event sequences and reconciles every territory. The [Lean checks](Checked.lean)
prove the guard for equality, check the decision on each pair of structured digests,
reconcile the grouped totals and compare the inserted section numbers in the worked
example. They rely on the extracted data.
Two matching snapshots cannot establish uninterrupted operation or current legal force.
The comparison covers only the previously selected English-language pairs.

Run `python -m audit.continuity_blocks_2010 --expect` with the original cache and Lean
to rebuild all five outputs offline and check each byte.
"""


def run(output=OUTPUT, expected=None):
    require(output.resolve() not in {prior.OUTPUT.resolve(), prior.ANNUAL.resolve()}, "Use a separate output directory")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        selected, data, worked = inspect(work)
        cases, counts = summarize(work / "addresses.jsonl.gz", selected)
        data.update(counts)
        lean = work / "Checked.lean"
        lean.write_text(proof(cases, data, worked, work / "addresses.jsonl.gz"), encoding="utf-8")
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
