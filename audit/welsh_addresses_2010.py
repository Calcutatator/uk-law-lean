"""Compare the two official languages of eight Welsh Measures at original and dated CLML paths."""

import argparse
import json
import subprocess
from collections import Counter
from copy import deepcopy
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010, welsh_measures
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_assessment import TERRITORIES, pinned, publication, within
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

SOURCE = originals_2010.OUTPUT
OUTPUT = SOURCE.parent / "welsh-addresses"
PINS = {
    SOURCE / "sources.json": "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2",
    SOURCE / "coverage.json": "a7495cf8a802ffc53c1f047df647f3c9943b7c0626678918b6e2b4cdcd9a17d8",
}
DEPENDENCIES = set(originals_2010.DEPENDENCIES) | set(PINS) | set(map(Path, (
    "audit/welsh_addresses_2010.py", "audit/clml_bulk.py", "audit/remote_gambling_2014.py",
)))
CHILD, MENTAL, WASTE = "mwa/2010/1", "mwa/2010/7", "mwa/2010/8"
FLAGS = {CHILD: ("cy", (70,)), MENTAL: ("en", (3, 6, 8, 10, 12, 13, 14, 19, 20, 21, 22, 24, 25, 27, 28, 30, 48))}
EXTRA = [f"{WASTE}/section/9/3/b/{i}" for i in ("i", "ii")]
OLD, NEW = "wsi/2019/414", "wsi/2020/1339"
AMENDING = {
    OLD: {"en": "4cb2ec891869fad8680768c07f0e7e68057741356645c763fb38ef5578cbc8a9",
          "cy": "91e880581fd015d60d85fb35e970a56e86e67cf9f1d4422a8575fab7434c3f79"},
    NEW: {"en": "aac18438a5d5d5595d57a6c4efbe11ccc9a59e3b716a5a5f631673f8acd3f144",
          "cy": "9d211c5770e815a0d7bb4fc2ecde032c5ac6ee450dd61181d4a8e3b2e7303ef3"},
}


def signals(records):
    return sorted(list(v["readings"]) for v in records)


def exact(owner, en, cy):
    for paths in (en, cy):
        require(paths and all(p.startswith(owner + "/") and len(versions) == 1
                              and identifier(versions[0]["uri"]) == p for p, versions in paths.items()),
                f"Missing, duplicate or noncanonical address at {owner}")
    common = sorted(en.keys() & cy.keys())
    only_en, only_cy = sorted(en.keys() - cy.keys()), sorted(cy.keys() - en.keys())
    differences = [{"en": p, "cy": p, "en_flags": signals(en[p]), "cy_flags": signals(cy[p])}
                   for p in common if signals(en[p]) != signals(cy[p])]
    return {"counts": {"en": len(en), "cy": len(cy), "same_path": len(common), "matched_heading": 0,
                       "only_en": len(only_en), "only_cy": len(only_cy), "different_flags": len(differences)},
            "only_en": only_en, "only_cy": only_cy, "matched_heading": {}, "different_flags": differences,
            "paths": {"en": sorted(en), "cy": sorted(cy)}}


def match_diagnostic(owner, docs, indexes, comparison):
    """Suppress only the asymmetric Match attributes in a copy, then re-run the entire index."""
    language, sections = FLAGS[owner]
    other = "en" if language == "cy" else "cy"
    trial = deepcopy(docs[language])
    affected = set()
    groups = []
    for number in sections:
        path = f"{owner}/section/{number}"
        key = f"section-{number}"
        nodes = []
        for doc in (docs[language], trial, docs[other]):
            group, = doc.root.findall(f".//{LEG}P1group/{LEG}P1[@id='{key}']/..")
            nodes.append(group)
        before, copy, opposite = nodes
        require(before.get("Match") == copy.get("Match") == "false" and opposite.get("Match") is None
                and before.get("RestrictStartDate") == opposite.get("RestrictStartDate"),
                f"Review asymmetric group at {path}")
        copy.attrib.pop("Match")
        require(before.get("Match") == "false", "Source mutation")
        paths = {p for p in indexes[language] if within(path, p)}
        require(path in paths and not affected & paths, f"Missing or overlapping group at {path}")
        affected.update(paths)
        groups.append({"path": path, "start": before.get("RestrictStartDate"), "addresses": len(paths)})
    remaining = []
    if owner == MENTAL:
        partial = publication(trial, owner, True)
        remaining = sorted(p for p in partial if signals(partial[p]) != signals(indexes[other][p]))
        for heading, members in (("part-2-crossheading-definitions", (12, 13)),
                                 ("part-3-crossheading-assessment-arrangements", (19, 20, 21))):
            block, = trial.root.findall(f".//{LEG}Pblock[@id='{heading}']")
            require(block.get("Match") == "false" and [p.get("id") for p in block.iter(LEG + "P1")] ==
                    [f"section-{n}" for n in members], "Check enclosing crossheading flags")
            block.attrib.pop("Match")
        require(remaining == sorted(p for p in affected if int(p.split("/")[4]) in (12, 13, 19, 20, 21)),
                "The two enclosing blocks do not explain the residual flags")
    changed = publication(trial, owner, True)
    require(affected == {v["en"] for v in comparison["different_flags"]}
            and changed.keys() == indexes["en"].keys() == indexes["cy"].keys(),
            "Section groups do not account for all observed discrepancies")
    for path in changed:
        before = signals(indexes[language][path])
        after = signals(changed[path])
        require(after == signals(indexes[other][path]) and (before != after) == (path in affected),
                f"Unexplained discrepancy at {path}")
        if path in affected:
            require(before == [["inactive", "inactive", "outsideExtent", "outsideExtent"]]
                    and after == [["displayedWording", "displayedWording", "outsideExtent", "outsideExtent"]],
                    f"Review the four territorial readings at {path}")
    return {"match_false_language": language, "groups": groups, "different_before": len(affected),
            "remaining_after_group_flags_removed": remaining, "different_after_group_and_block_flags_removed": 0}


def compare(sources, owner, phase, registration, capture, coverage, diagnostics):
    docs, indexes = {}, {}
    dated = phase == "dated"
    for lang, suffix, title in zip(("en", "cy"), ("", "_cy"), registration["title"].split(" / "), strict=True):
        key = phase + suffix
        if not dated:
            title = title.removesuffix(" (repealed)").removesuffix(" (diddymwyd)")
        doc = pinned(sources, capture[key])
        originals_2010.identity(doc, owner, welsh_measures.VERSIONS[key], title)
        preamble, = doc.root.findall(f"./{LEG}Primary/{LEG}PrimaryPrelims/{LEG}PrimaryPreamble")
        require(" ".join("".join(preamble.itertext()).split()) == coverage["welsh"]["editions"][key]["preamble"],
                f"Preamble differs at {owner}, {key}")
        docs[lang], indexes[lang] = doc, publication(doc, owner, dated)
    result = exact(owner, indexes["en"], indexes["cy"])
    result.update(english=docs["en"].url, welsh=docs["cy"].url)
    if not dated:
        require(result["counts"]["en"] == coverage["address_count"] and capture["original"] == coverage["original"],
                f"English original mismatch at {owner}")
    require(result["only_en"] == (EXTRA if dated and owner == WASTE else []) and not result["only_cy"],
            f"Review unmatched addresses at {owner}")
    if dated and owner in FLAGS:
        diagnostics[owner] = match_diagnostic(owner, docs, indexes, result)
    else:
        require(not result["different_flags"], f"Additional difference in published flags at {owner}")
    return result


def normalized_blocks(node):
    """Use only the two direct lettered limbs of the insert, excluding nested letters from the index."""
    parent, = [p for p in node.iter(LEG + "P2para") if p.find(LEG + "P3") is not None]
    limbs = parent.findall(LEG + "P3")
    require([text(p.find(LEG + "Pnumber")) for p in limbs] == ["a", "b"], "Check paragraph numbering")
    return limbs, [" ".join(" ".join(p.itertext()).split()) for p in limbs]


def block_signature(node):
    limbs, words = normalized_blocks(node)
    return {"paragraph_hashes": {key: sha256(value.encode()).hexdigest() for key, value in zip("ab", words, strict=True)},
            "b_subparagraphs": [text(p.find(LEG + "Pnumber")) for p in limbs[1].iter(LEG + "P4")],
            "extractive_waste_in_b": "The management of extractive waste" in words[1]}


def amendment(sources, owner, lang):
    old = owner == OLD
    version = "made/welsh" if lang == "cy" else "made"
    doc = pinned(sources, {"url": xml_url(owner, version), "sha256": AMENDING[owner][lang]})
    made, = doc.root.iter(META + "Made")
    require(identifier(doc.root.get("IdURI", "")) == owner and doc.root.get(welsh_measures.LANG, "en") == lang
            and made.get("Date") == ("2019-02-28" if old else "2020-11-23"), "Review amending instrument")
    if old:
        intro, = doc.root.findall(".//*[@id='regulation-6-1']")
        clause, = doc.root.findall(".//*[@id='part-3']//*[@id='regulation-6-2']")
        require(("Waste (Wales) Measure 2010" if lang == "en" else "Mesur Gwastraff (Cymru) 2010") in text(intro),
                "Check the amended Measure")
    else:
        intro, = doc.root.findall(".//*[@id='regulation-2-1']")
        clause, = doc.root.findall(".//*[@id='regulation-2-2']//*[@id='regulation-2-2-a']")
        parent, = doc.root.findall(".//*[@id='regulation-2-2']")
        require("2019" in text(intro) and any("2019/414" in text(p) for p in doc.root.iter(LEG + "Footnote"))
                and ("In regulation 6" if lang == "en" else "Yn rheoliad 6") in text(parent)
                and ("for paragraph (2) substitute" if lang == "en" else "yn lle paragraff (2) rhodder") in text(clause),
                "Check the substituted 2019 rule")
    require(("section 9(3)" if lang == "en" else "adran 9(3)") in text(clause), "Check the target section")
    sig = block_signature(clause)
    require(sig["b_subparagraphs"] == ([] if old else ["i", "ii"]) and sig["extractive_waste_in_b"] != old,
            "Review the shape of the proposed insertion")
    return {"url": doc.url, "clause": clause.get("id"), **sig}


def waste(sources, capture):
    rows = changes(sources, capture["effects"], WASTE)
    effects = {r["id"]: r for r in rows}
    section, = [r for r in rows if r["attributes"].get("AffectedProvisions") == "s. 9"
                and r["type"] == "coming into force"]
    stage, = section["stages"]
    require(section["affecting_path"] == WASTE + "/section/21/2" and stage["day"] == "2011-02-15"
            and stage["attributes"]["Qualification"] == "wholly in force", "Check publication of section 9 start")
    diagnostic = {"published_section_start": stage["day"], "start_entry": section["id"],
                  "changes_entries": len(rows), "versions": {}}
    for lang, key in (("en", "dated"), ("cy", "dated_cy")):
        doc = pinned(sources, capture[key])
        node, = doc.root.findall(".//*[@id='section-9-3']")
        limbs, _ = normalized_blocks(node)
        ids = {n.get("CommentaryRef") for p in limbs for n in p.iter(LEG + "Addition")}
        effect, = ids
        note, = doc.root.findall(f".//{LEG}Commentary[@id='{effect}']")
        require(note.get("Type") == "F" and "2019/414" in text(note) and "2020/1339" in text(note)
                and any(c.get("SectionRef") == "regulation-2-2-a" for c in note.iter(LEG + "CitationSubRef")),
                "Review the publication annotation")
        row = effects[effect]
        stage, = row["stages"]
        expected = NEW + "/regulation/2/2/a" if lang == "en" else OLD + "/regulation/6/2"
        require(stage["day"] == "2020-12-31" and stage["attributes"]["Qualification"] == "wholly in force"
                and row["attributes"]["Applied"] == ("true" if lang == "en" else "false")
                and row["attributes"]["AffectedProvisions"].startswith("s. 9(3)")
                and identifier(row["attributes"]["AffectingURI"]) == expected.split("/regulation/")[0]
                and row["attributes"]["AffectingProvisions"] == ("reg. 2(2)(a)" if lang == "en" else "reg. 6(2)"),
                "Check whether the two XML additions still cite the observed effects")
        original = amendment(sources, OLD, lang)
        replacement = amendment(sources, NEW, lang)
        actual = block_signature(node)
        same, different = (replacement, original) if lang == "en" else (original, replacement)
        require(all(actual[k] == same[k] for k in actual)
                and all(actual["paragraph_hashes"][k] != different["paragraph_hashes"][k] for k in "ab"),
                "The two language editions need a new comparison")
        diagnostic["versions"][lang] = {"dated": actual, "as_made_2019": original, "as_made_2020": replacement,
                                        "addition_effect": effect, "changes_feed_applied": row["attributes"]["Applied"],
                                        "reported_day": stage["day"], "source": expected}
    return diagnostic


def verify(sources):
    require(all(digest(p) == sha for p, sha in PINS.items()), "Review original Welsh source receipts")
    capture = originals_2010.read(SOURCE / "sources.json")["measures"]
    coverage = originals_2010.read(SOURCE / "coverage.json")
    require(coverage["source_sha256"] == digest(SOURCE / "sources.json") and coverage["year"] == 2010
            and coverage["as_of"] == str(AS_OF), "Source receipts disagree")
    roster = welsh_measures.registrations(sources, 2010)
    require(set(roster) == capture.keys() == {k for k in coverage["acts"] if k.startswith("mwa/")}
            == {f"mwa/2010/{n}" for n in range(1, 9)}, "Wrong Welsh roster")
    views, totals, diagnostics = {}, {}, {}
    for phase in ("original", "dated"):
        views[phase] = {k: compare(sources, k, phase, roster[k], capture[k], coverage["acts"][k], diagnostics)
                        for k in sorted(roster)}
        count = Counter()
        for row in views[phase].values():
            count.update(row["counts"])
        totals[phase] = dict(count)
    diagnostics[WASTE] = waste(sources, capture[WASTE])
    return {"as_of": str(AS_OF), "territory_order": TERRITORIES, "totals": totals, "views": views,
            "diagnostics": diagnostics, "sources": dict(sorted(sources.used.items())),
            "hashes": {str(p): digest(p) for p in sorted(DEPENDENCIES)}, "in_force_denominator": None}


def proof(views, totals, diagnostics):
    lines = ["""-- The Python reader independently lists CLML addresses and hashes the two
-- paragraphs in each language. Kernel comparisons concern those extracted values.
set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def selects (actual old replacement : String × String) : Option Bool :=
  if old.1 == replacement.1 || old.2 == replacement.2 then none
  else if actual == replacement then some true
  else if actual == old then some false
  else none

example : selects ("x", "2") ("x", "1") ("y", "2") = none := by decide +kernel
example : selects ("x", "1") ("x", "1") ("x", "1") = none := by decide +kernel
"""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    for phase, entries in views.items():
        for owner, row in entries.items():
            lines.append(f"-- {phase} {owner}")
            # The two lists are extracted from different documents. The kernel
            # checks every sorted address string in bounded batches.
            en, cy = row["paths"]["en"], row["paths"]["cy"]
            if row["only_en"]:
                require(owner == WASTE and phase == "dated" and row["only_en"] == EXTRA,
                        "The two structural exceptions changed")
                expected = json.dumps(EXTRA)
                positions = [en.index(p) for p in EXTRA]
                require(positions[1] == positions[0] + 1, "The two extra limbs are no longer adjacent")
                check(f"({json.dumps(en[positions[0]:positions[1]+1])} : List String) = {expected}")
                en = [p for p in en if p not in EXTRA]
            require(not row["only_cy"] and len(en) == len(cy), "A Welsh address has no counterpart")
            for offset in range(0, len(en), 32):
                left = json.dumps(en[offset:offset+32], ensure_ascii=False)
                right = json.dumps(cy[offset:offset+32], ensure_ascii=False)
                lines.append(f"example : ({left} : List String) =\n  {right} := by rfl")
            counts = row["counts"]
            check(f"{counts['same_path']} + {counts['only_en']} = {counts['en']} ∧ "
                  f"{counts['same_path']} + {counts['only_cy']} = {counts['cy']} ∧ "
                  f"{counts['different_flags']} ≤ {counts['same_path']}")
        for key, n in totals[phase].items():
            terms = " + ".join(str(entry["counts"][key]) for entry in entries.values())
            check(f"{terms} = {n}")
    for owner in FLAGS:
        obs = diagnostics[owner]
        terms = " + ".join(str(g["addresses"]) for g in obs["groups"])
        check(f"{terms} = {views['dated'][owner]['counts']['different_flags']}")
    for language, data in diagnostics[WASTE]["versions"].items():
        terms = []
        for edition in ("dated", "as_made_2019", "as_made_2020"):
            hashes = data[edition]["paragraph_hashes"]
            terms.append(f'("{hashes["a"]}", "{hashes["b"]}")')
        check("selects " + " ".join(terms) + " = some " + str(language == "en").lower())
        expected = ["i", "ii"] if language == "en" else []
        check(f'({json.dumps(data["dated"]["b_subparagraphs"])} : List String) = {json.dumps(expected)}')
        check(f'({json.dumps(data["as_made_2020"]["b_subparagraphs"])} : List String) = ["i", "ii"]')
    return "\n".join(lines) + "\n"


def report(record):
    table = []
    for item, dated in record["views"]["dated"].items():
        original = record["views"]["original"][item]["counts"]
        counts = dated["counts"]
        table.append(f"| [{item[-1]}]({TNA}/{item}) | {original['same_path']} | {counts['en']} | {counts['cy']} "
                     f"| {counts['same_path']} | {counts['different_flags']} |")
    numbers = "\n".join(table)
    return f"""# Welsh Assembly Measures of 2010 in both languages

All **2,070 original addresses** pair exactly. On 11 December 2026 there are 1,820 English
addresses and 1,818 Welsh addresses. The 1,818 exact pairs include 138 differences in the
reader’s interpretation of publication flags. The two English-only paths both occur in
one provision of the Waste (Wales) Measure. The original and dated counts describe two
views of the same legislation.

| Measure | Original pairs | Dated English | Dated Welsh | Dated pairs | Pairs with different flags |
|---|---:|---:|---:|---:|---:|
{numbers}

## Waste (Wales) Measure 2010, section 9(3)

The [English XML]({TNA}/{WASTE}/{AS_OF}/data.xml) has subparagraphs (b)(i) and (b)(ii).
The [Welsh XML]({TNA}/{WASTE}/{AS_OF}/welsh/data.xml) has an undivided paragraph (b).
Paragraph (a) illustrates why the same address can still carry different wording.

The reader compares each language to the two instructions in that same language.
It extracts the complete lettered paragraphs, including the text of nested amendments,
and joins XML text fragments with single spaces. It preserves case and punctuation.

| Dated language | Both (a) and (b) match | Paragraph (b) |
|---|---|---|
| English | [2020 replacement]({TNA}/{NEW}/regulation/2/2/a/made) | Two subparagraphs including the extractive waste wording |
| Welsh | [2019 wording]({TNA}/{OLD}/regulation/6/2/made/welsh) | One omission from Article 3(2) |

Both the [Welsh replacement]({TNA}/{NEW}/made/welsh/data.xml) and its
[English counterpart]({TNA}/{NEW}/made/data.xml) have (b)(i) and (ii).
Both dated annotations cite that replacement. The [official changes feed]({TNA}/changes/affected/{WASTE})
marks the replacement entry as applied and the [original regulation 6(2)]({TNA}/{OLD}/regulation/6/2/made)
entry as unapplied. The former is linked to the English insertions, the latter to the Welsh
ones. Each entry gives 31 December 2020. The feed separately records commencement of section 9
on 15 February 2011.

This is a confirmed discrepancy between published consolidations. The comparison does
not resolve the governing text, exercise of powers, timing of amendments or present legal
effect. It adds no finding to an in-force drafting-error register.

## Differences in publication flags

* [Children and Families]({TNA}/{CHILD}/section/70/{AS_OF}/welsh) has a Welsh-only
  `Match="false"` on the section 70 group. Seven paired addresses differ.
* [Mental Health]({TNA}/{MENTAL}/{AS_OF}/data.xml) has English-only suppression on
  17 section groups, covering 131 paired addresses. Removing those attributes alone leaves
  {len(record['diagnostics'][MENTAL]['remaining_after_group_flags_removed'])} differences
  in sections 12–13 and 19–21. Their two enclosing crossheadings also carry the flag.

In copies held in memory, removing just the identified group and crossheading attributes
eliminates all 138 flag differences without changing the address sets. The original inputs
and the reported observations are retained. The labels “inactive” and “displayed wording”
describe this reader’s treatment of CLML in England and Wales. They do not determine
commencement or repeal. Scotland and Northern Ireland show no flag disagreement.

## Replay

The [receipt](coverage.json) retains each language’s sorted paths, unmatched paths,
territorial flags at differing addresses, paragraph fingerprints, edition URLs and hashes.
The [Lean checks](Checked.lean) compare the supplied path strings, check the partitions
and totals and distinguish the two fingerprints in each language. XML extraction, matching
source instructions to their targets and hashing are performed by the reader. No general
semantic equivalence between translations is asserted.

Run `python -m audit.welsh_addresses_2010 --expect` with the captured cache and Lean
to regenerate and compare the files byte for byte.
"""


def run(output=OUTPUT, expected=None):
    record = verify(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(record["views"], record["totals"], record["diagnostics"]), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        record["proof_sha256"] = digest(lean)
        json_file(work / "coverage.json", record)
        (work / "README.md").write_text(report(record), encoding="utf-8")
        if expected:
            for path in work.iterdir():
                require((expected / path.name).read_bytes() == path.read_bytes(), f"Changed comparison at {path.name}")
        if expected != output:
            output.mkdir(exist_ok=True, parents=True)
            for path in work.iterdir():
                (output / path.name).write_bytes(path.read_bytes())
    return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
