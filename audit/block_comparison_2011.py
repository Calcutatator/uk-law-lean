"""Audit the extraction of the 2011 continuity screen's matching and different passage blocks."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import continuity_2011 as screen
from .bulk import json_file
from .bulk_inputs import digest
from .provision_assessment import json_lines, pinned
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

OUTPUT = screen.OUTPUT.parent / "block-comparison"
PARENT = screen.OUTPUT / "coverage.json"
PAIRS = screen.OUTPUT / "pairs.jsonl.gz"
ROSTER = screen.annual.OUTPUT / "sources.json"
PINS = {
    PARENT: "fded4c4e9662a998919a41062fdf587e02b122a1aa01bc96c92c8d1aba015cc2",
    PAIRS: "e746bd699d3df059a42120a54b7bfa0b63f0a7063792be6c6135a3fd4f5d4cf1",
    ROSTER: "c002b6d42eb51c5cb2d8b54f7a0fa5a8ac4cc65932544937833c2f3389a8bc1d",
}
DIFFERENT, MATCH = "changedPassage", "matchingPassages"
HTML = "{http://www.w3.org/1999/xhtml}"
# (address count, territory-row count) in the frozen pair ledger.
EXPECTED = {
    DIFFERENT: {"boundaries": (4, 4), "spacing": (296, 449), "enSpace": (1, 4),
                "apostrophes": (194, 225), "dots": (2, 8), "quotation": (1, 4),
                "blockToInline": (12, 21), "appendedText": (1, 4)},
    MATCH: {"sameSequence": (3166, 4165), "listNumbers": (21, 27), "tableHeading": (1, 1)},
}


def sha(value):
    return sha256(value.encode("utf-8")).hexdigest()


def compact(value):
    """Case-sensitive Unicode letters and numbers. Loses punctuation, spacing and word boundaries."""
    return "".join(c for c in value if c.isalnum())


def sequence(node):
    return compact("".join(node.itertext()))


def expand_labels(node):
    pieces = [node.text or ""]
    for index, child in enumerate(node):
        if node.tag == LEG + "OrderedList" and node.get("Type") == "alpha":
            require(child.tag == LEG + "ListItem" and index < 2, "Review generated list numbering")
            pieces.append("ab"[index])
        pieces.extend((expand_labels(child), child.tail or ""))
    return "".join(pieces)


def table_change(x, y):
    old, = x.iter(HTML + "table")
    new, = y.iter(HTML + "table")
    require([n.tag for n in old] == [HTML + name for name in ("thead", "tfoot", "tbody")]
            and [n.tag for n in new] == [HTML + name for name in ("tfoot", "tbody")],
            "Unexpected table structure")
    header, footer, body = map(sequence, old)
    require(header == "CommonnameScientificname" and sequence(new[0]) == footer
            and sequence(new[1]) == header + body and sequence(new[1][0]) == header
            and sequence(x).replace(header + footer + body, footer + header + body, 1) == sequence(y),
            "Table change is not confined to header position")


def matching(path, x, y):
    if sequence(x) == sequence(y):
        return "sameSequence"
    if path == "nia/2011/15/section/4/3":
        table_change(x, y)
        return "tableHeading"
    lists = [n for n in x.iter(LEG + "OrderedList") if n.get("Type") == "alpha"]
    require(len(lists) == 1 and len(lists[0]) == 2 and compact(expand_labels(x)) == sequence(y)
            and any([e.text for e in n.iter(LEG + "Pnumber")] == ["a", "b"] for n in y.iter(LEG + "BlockAmendment")),
            f"Review matching blocks with different XML descendants at {path}")
    return "listNumbers"


def lexical(value):
    return re.findall(r"[^\W_]+", value)


def different(path, before, after, x, y):
    require(before != after and sequence(x) == sequence(y), f"Check changed descendant text at {path}")
    a, b = " ".join(before), " ".join(after)
    if a == b:
        return "boundaries"
    u, v = "".join(a.split()), "".join(b.split())
    if u == v:
        if lexical(a) == lexical(b):
            return "spacing"
        require(path == "ukpga/2011/3/section/10/2" and "whether by Por any" in a
                and a.replace("whether by Por any", "whether by P or any") == b
                and any(e.get("Name") == "EnSpace" and (e.tail or "").startswith("or any")
                        for e in x.iter(LEG + "Character"))
                and "whether by P\u2002or any" in "".join(y.itertext()), "Unexpected token join")
        return "enSpace"
    if u.replace("’", "'") == v:
        require(lexical(a) == lexical(b), "Check apostrophe word boundaries")
        return "apostrophes"
    if path in ("ukpga/2011/2/schedule/1", "ukpga/2011/2/schedule/n2"):
        require(v.replace("." * 20, "", 1) == u, "Check dotted leader")
        return "dots"
    if path == "ukpga/2011/18/section/22/5/b/i":
        require(u.replace("““qualifyingperson””", "“qualifyingperson”") == v, "Check quotation marks")
        return "quotation"
    if path == "ukpga/2011/18/schedule/2/paragraph/7":
        tail = "but this paragraph is subject to paragraph 8."
        require(before == (*after, tail) and any(tail in "".join(e.itertext()) for e in y.iter(LEG + "AppendText")),
                "Review qualification outside a Text element")
        return "appendedText"
    old, = x.iter(LEG + "BlockAmendment")
    new, = y.iter(LEG + "InlineAmendment")
    require(sequence(old) == sequence(new) != "" and not list(x.iter(LEG + "InlineAmendment"))
            and not list(y.iter(LEG + "BlockAmendment")) and compact(a) + sequence(old) == compact(b),
            f"Review changed wording at {path}")
    return "blockToInline"


def intake():
    require(all(digest(p) == pin for p, pin in PINS.items()), "Review the frozen continuity inputs")
    previous = json.loads(PARENT.read_bytes())
    summary = screen.annual.OUTPUT / "coverage.json"
    require(previous["pairs_sha256"] == digest(PAIRS) and previous["annual_sha256"] == digest(summary)
            and previous["proof_sha256"] == digest(screen.OUTPUT / "Checked.lean")
            and all(digest(Path(k)) == v for k, v in previous["dependencies"].items()),
            "Earlier evidence or extraction code changed")
    grouped = defaultdict(lambda: defaultdict(list))
    counts = Counter()
    seen = set()
    with gzip.open(PAIRS) as raw:
        for record in map(json.loads, raw):
            key = record["path"], record["territory"]
            require(key not in seen and record["path"].startswith(record["act"] + "/"), "Repeated or wrong address")
            seen.add(key)
            counts[record["finding"]] += 1
            if record["finding"] in EXPECTED:
                grouped[record["act"]][record["path"]].append(record)
    require(counts == previous["counts"] and sum(counts.values()) == previous["selected"], "Missing pair ledger rows")
    return previous, grouped


def nodes(root):
    by_id = defaultdict(list)
    for n in root.iter():
        if n.get("id"):
            by_id[n.get("id")].append(n)
    return by_id


def compare(owner, path, rows, maps, material):
    name = path.removeprefix(owner + "/").replace("/", "-")
    require(all(len(m.get(name, [])) == 1 for m in maps), f"Ambiguous full XML node at {path}")
    x, y = (m[name][0] for m in maps)
    old, new = (m[path] for m in material)
    require(x.get("IdURI") == y.get("IdURI") == old[0] == new[0] and old[0] and old[1] and new[1],
            f"Wrong source or ambiguous passage at {path}")
    decision = MATCH if old[1] == new[1] else DIFFERENT
    require(all(r["finding"] == decision and r["comparison"] == screen.compare(old, new)
                and not r["changes_without_territorial_filter"]
                and r["original_blocks_sha256"] == screen.passage_digest(old[1])
                and r["dated_blocks_sha256"] == screen.passage_digest(new[1]) for r in rows),
            f"Passage hashes do not replay for {path}")
    kind = matching(path, x, y) if decision == MATCH else different(path, old[1], new[1], x, y)
    return {"act": owner, "path": path, "territories": sorted(r["territory"] for r in rows),
            "original_blocks_sha256": rows[0]["original_blocks_sha256"], "dated_blocks_sha256": rows[0]["dated_blocks_sha256"],
            "original_descendant_alnum_sha256": sha(sequence(x)), "dated_descendant_alnum_sha256": sha(sequence(y)),
            "finding": decision, "diagnostic": kind}


def inspect(work):
    previous, grouped = intake()
    sources = OfficialSources(CACHE / "official", offline=True)
    roster = json.loads(ROSTER.read_bytes())["acts"]
    counts = {key: defaultdict(lambda: [0, 0]) for key in EXPECTED}
    owners = defaultdict(set)
    with json_lines(work / "addresses.jsonl.gz") as write:
        for owner, addresses in sorted(grouped.items()):
            docs = [pinned(sources, roster[owner][k]) for k in ("original", "dated")]
            material = [screen.text_at(owner, source, set(addresses), i == 1) for i, source in enumerate(docs)]
            maps = [nodes(d.root) for d in docs]
            for path, rows in sorted(addresses.items()):
                record = compare(owner, path, rows, maps, material)
                write(record)
                name, kind = record["finding"], record["diagnostic"]
                owners[name].add(owner)
                counts[name][kind][0] += 1
                counts[name][kind][1] += len(rows)
    require({k: {t: tuple(n) for t, n in values.items()} for k, values in counts.items()} == EXPECTED,
            "Review the partition of passage diagnostics")
    require(all(previous["official_source_hashes"].get(url) == pin for url, pin in sources.used.items()),
            "Different official sources")
    result = {"year": previous["year"], "as_of": previous["as_of"], "continuity_rows": previous["selected"],
              "examined_rows": sum(previous["counts"][key] for key in EXPECTED), "acts": len(grouped),
              "addresses": sum(map(len, grouped.values())), "partition": {
                  key: {"acts": len(owners[key]), "rows": previous["counts"][key],
                        "addresses": sum(n for n, _ in values.values()),
                        "counts": {kind: {"addresses": n, "rows": r} for kind, (n, r) in sorted(values.items())}}
                  for key, values in counts.items()},
              "inputs": {str(p): pin for p, pin in PINS.items()},
              "reader_sha256": digest(Path(__file__)), "official_source_hashes": dict(sorted(sources.used.items())),
              "addresses_sha256": digest(work / "addresses.jsonl.gz"), "in_force_denominator": None}
    return result


def proof(data):
    lines = ["import UKLaw.Interpretation.Continuity", "open UKLaw.Interpretation.Continuity", "",
             "-- Aggregate arithmetic on Python's classifications. No XML is processed in Lean.",
             "private def cases : List (Reading × String × Nat × Nat) := ["]
    lines.append(",\n".join(f'  (.{key}, "{kind}", {counts["addresses"]}, {counts["rows"]})'
                            for key, part in data["partition"].items() for kind, counts in part["counts"].items()))
    lines += ["]", "private def changed := cases.filter (·.1 == .changedPassage)",
              "private def matching := cases.filter (·.1 == .matchingPassages)",
              'private def controls := matching.filter (·.2.1 != "sameSequence")', ""]
    tests = ["cases.all (fun r => 0 < r.2.2.1 && r.2.2.1 ≤ r.2.2.2 && r.2.2.2 ≤ 4 * r.2.2.1) = true"]
    for name, addresses, rows in (("cases", data["addresses"], data["examined_rows"]),
                                  ("changed", data["partition"][DIFFERENT]["addresses"], data["partition"][DIFFERENT]["rows"]),
                                  ("matching", data["partition"][MATCH]["addresses"], data["partition"][MATCH]["rows"]),
                                  ("controls", 22, 28)):
        tests += [f"({name}.map (·.2.2.1)).sum = {addresses}", f"({name}.map (·.2.2.2)).sum = {rows}"]
    tests += [f'{data["continuity_rows"]} - (cases.map (·.2.2.2)).sum = 765',
              "(changed.map (·.2.2.2)).sum + (matching.map (·.2.2.2)).sum = (cases.map (·.2.2.2)).sum"]
    lines.extend(f"example : {t} := by decide +kernel" for t in tests)
    return "\n".join(lines) + "\n", len(tests)


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = inspect(work)
        source, checks = proof(result)
        path = work / "Checked.lean"
        path.write_text(source)
        subprocess.run(["lake", "build", "UKLaw.Interpretation.Continuity"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        result.update(proof_sha256=digest(path), checks=checks)
        json_file(work / "coverage.json", result)
        if expected is not None:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        output.mkdir(exist_ok=True)
        for file in work.iterdir():
            file.replace(output / file.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.output, args.expect)
    print(result["examined_rows"], result["addresses"], result["checks"])
