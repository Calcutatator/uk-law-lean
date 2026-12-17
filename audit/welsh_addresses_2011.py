"""Reconcile 2011 Welsh Measure addresses while retaining both languages' edition flags."""

import argparse
import json
import re
import subprocess
from collections import Counter
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory

from . import welsh_measures as welsh
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_assessment import TERRITORIES, pinned, publication
from .recovered_appointments import require
from .sources import CACHE, LEG, TNA, OfficialSources

SOURCE = welsh.published(2011)
OUTPUT = SOURCE.parent / "welsh-addresses"
CONVENTION = "mwa/2011/2"
TRANSPORT = "mwa/2011/6"
HEAD = re.compile(r"(mwa/2011/2/schedule/part/[0-9]+(?:/chapter/[0-9]+)?/crossheading/)(article|erthygl)-([0-9]+)")
DEPENDENCIES = set(welsh.DEPENDENCIES) | set(map(Path, (
    "audit/welsh_addresses_2011.py", "audit/provision_assessment.py", "audit/provision_versions.py",
    "audit/clml.py", "audit/recovered_appointments.py",
)))


def headings(doc, lang):
    seen = {}
    for node in doc.root.iter(LEG + "Pblock"):
        path = node.get("IdURI", "").replace("http:", "https:", 1).removeprefix(TNA + "/id/")
        match = HEAD.fullmatch(path)
        if not match:
            continue
        prefix, word, number = match.groups()
        title, = node.findall(LEG + "Title")
        label = " ".join(" ".join(title.itertext()).split())
        expected = "Article" if lang == "en" else "Erthygl"
        require(label == f"{expected} {number}" and expected.lower() == word and path not in seen,
                f"Unverified or duplicate numbered heading at {path}")
        seen[path] = (prefix, number)
    require(seen and len(set(seen.values())) == len(seen), "Missing or ambiguous numbered headings")
    return seen


def translated(english, cymraeg, en, cy):
    eh, wh = headings(english, "en"), headings(cymraeg, "cy")
    require(set(eh.values()) == set(wh.values()), "Numbered article headings do not correspond")
    by_identity = {v: k for k, v in eh.items()}
    mapping = {}
    for path in sorted(cy.keys() - en.keys()):
        stem, sep, suffix = path.partition("/paragraph/")
        if stem not in wh or not sep or not suffix:
            continue
        target = by_identity[wh[stem]] + sep + suffix
        if target not in en:
            continue
        require(target not in cy and target not in mapping, f"Ambiguous match at {target}")
        mapping[target] = path
    require(len(set(mapping.values())) == len(mapping), "One Welsh address matched twice")
    return mapping, len(eh)


def signals(variants):
    return sorted(item["readings"] for item in variants)


def diagnose(en_doc, cy_doc, en, cy, effects):
    start, end = "RestrictStartDate", "RestrictEndDate"
    day = en_doc.root.get(start)
    require(day == en_doc.root.get(end) == cy_doc.root.get(start) == "2014-10-01" and end not in cy_doc.root.attrib
            and en_doc.root.get("RestrictExtent") == cy_doc.root.get("RestrictExtent") == "E+W"
            and effects["entries"] == effects["coming_into_force_entries"] == 18, "Check transport metadata")
    trial = deepcopy(en_doc)
    trial.root.attrib.pop(end)
    changed = publication(trial, TRANSPORT, True)
    require(en.keys() == cy.keys() == changed.keys() and len(en) == 32 and en_doc.root.get(end) == day,
            "The simulated metadata change altered the address set or the source")
    for path in en:
        require(signals(en[path]) == [("outsideEditionDates",) * 2 + ("outsideExtent",) * 2] and
                signals(changed[path]) == signals(cy[path]) == [("displayedWording",) * 2 + ("outsideExtent",) * 2],
                f"Unexplained status difference at {path}")
    return {"start": day, "english_end": day, "welsh_end": None, "addresses": len(en),
            "different_before": len(en), "different_after_omitting_english_end_in_memory": 0,
            "changes": effects}


def compare(sources, item, reg, capture, dated, evidence):
    keys = ("dated", "dated_cy") if dated else ("original", "original_cy")
    for k in keys:
        require(welsh.edition(sources, reg, k, capture[k]), f"Edition missing at {item}/{k}")
    english, cymraeg = (pinned(sources, capture[k]) for k in keys)
    en, cy = (publication(doc, item, dated) for doc in (english, cymraeg))
    pairs = {p: p for p in sorted(en.keys() & cy.keys())}
    aliases = {}
    if dated and item == CONVENTION:
        aliases, evidence["numbered_headings"] = translated(english, cymraeg, en, cy)
        pairs.update(aliases)
    if dated and item == TRANSPORT:
        evidence["transport"] = diagnose(english, cymraeg, en, cy, welsh.effects(sources, item, capture["effects"]))
    only_en, only_cy = sorted(en.keys() - pairs.keys()), sorted(cy.keys() - set(pairs.values()))
    require(len(pairs) == len(set(pairs.values())) and len(en) == len(pairs) + len(only_en)
            and len(cy) == len(pairs) + len(only_cy), "Address collision")
    differences = [{"en": e, "cy": c, "en_flags": signals(en[e]), "cy_flags": signals(cy[c])}
                   for e, c in pairs.items() if dated and signals(en[e]) != signals(cy[c])]
    return {"counts": {"en": len(en), "cy": len(cy), "same_path": len(pairs) - len(aliases),
                       "matched_heading": len(aliases), "only_en": len(only_en), "only_cy": len(only_cy),
                       "different_flags": len(differences)},
            "only_en": only_en, "only_cy": only_cy, "matched_heading": aliases,
            "different_flags": differences, "english": english.url, "welsh": cymraeg.url}


def proof(views, totals):
    lines = ["""-- The reader checks CLML and indexes exact paths. These proofs compare
-- the path components, preserve unmatched addresses and check partitions.
private def samePlace (enRoot cyRoot : String) (enNo cyNo : Nat)
    (enTail cyTail : String) : Bool :=
  enRoot == cyRoot && enNo == cyNo && enTail == cyTail

set_option maxHeartbeats 0

example : samePlace "part/1" "part/2" 1 1 "2" "2" = false := by decide +kernel
example : samePlace "part/1" "part/1" 1 2 "2" "2" = false := by decide +kernel
example : samePlace "part/1" "part/1" 1 1 "2" "2/a" = false := by decide +kernel
"""]
    for phase, entries in views.items():
        for item, case in [*entries.items(), ("total", {"counts": totals[phase]})]:
            v = case["counts"]
            joined = f"{v['same_path']} + {v['matched_heading']}"
            lines.append(f"-- {phase} {item}")
            lines.append(f"example : {joined} + {v['only_en']} = {v['en']} ∧ {joined} + {v['only_cy']} = {v['cy']} ∧ "
                         f"{v['different_flags']} ≤ {joined} := by decide +kernel")
            for en, cy in case.get("matched_heading", {}).items():
                a, b = (s.split("/crossheading/") for s in (en, cy))
                x, y = (v[1].split("/paragraph/") for v in (a, b))
                n, m = x[0].removeprefix("article-"), y[0].removeprefix("erthygl-")
                require(n.isdigit() and m.isdigit(), "Unsupported translated address")
                lines.append(f'example : samePlace "{a[0]}" "{b[0]}" {n} {m} "{x[1]}" "{y[1]}" = true := by decide +kernel')
        for metric, n in totals[phase].items():
            terms = " + ".join(str(entry["counts"][metric]) for entry in entries.values())
            lines.append(f"example : {terms} = {n} := by decide +kernel")
    return "\n".join(lines) + "\n"


def run(output, expected=None):
    capture = SOURCE / "sources.json"
    manifest = json.loads(capture.read_bytes())
    original = json.loads((SOURCE / "coverage.json").read_bytes())
    require(original["artifact_hashes"]["sources.json"] == digest(capture) and manifest["as_of"] == str(AS_OF),
            "Welsh source receipt mismatch")
    sources = OfficialSources(CACHE / "official", offline=True)
    roster = welsh.registrations(sources, 2011)
    require(roster.keys() == manifest["measures"].keys() and len(roster) == 7, "Wrong Measure roster")
    evidence, views, totals = {}, {}, {}
    for phase in ("original", "dated"):
        views[phase] = {k: compare(sources, k, roster[k], manifest["measures"][k], phase == "dated", evidence)
                        for k in sorted(roster)}
        count = Counter()
        for case in views[phase].values():
            count.update(case["counts"])
        totals[phase] = dict(count)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(views, totals))
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        record = {"as_of": str(AS_OF), "territory_order": TERRITORIES, "totals": totals, "views": views,
                  "diagnostics": evidence, "sources": dict(sorted(sources.used.items())), "proof_sha256": digest(lean),
                  "hashes": {str(p): digest(p) for p in sorted(DEPENDENCIES | {capture, SOURCE / "coverage.json"})},
                  "in_force_denominator": None}
        json_file(work / "coverage.json", record)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Published address comparison differs")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
