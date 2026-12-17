"""Cross-check 2010 historical starts and distinguish the five unpaired original editions."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import continuity_2011 as base
from . import primary_span as span
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .originals_2010 import AS_OF, ROOT
from .recovered_appointments import require
from .sources import CACHE, TNA, OfficialSources, identifier, xml_url

ANNUAL = ROOT / "provision-assessment"
OUTPUT = ROOT / "continuity"
TRIAL = CACHE / "primary-cohorts/2010/assessment-trial"
EDITION = ROOT / "editions/dated-sources.json"
EDITION_SHA = "afa8ad2b44a02671ddaec221e4abe0e5542a87f1c28f11bedf01b26d60d0a3b0"
SELECT = base.SELECT
NO_PAIR = {f"ukla/2010/{i}": n for i, n in enumerate((13, 74, 74, 27, 60), 1)}
FILES = (EDITION, base.MODEL, *map(Path, (
    "audit/continuity_2010.py", "audit/continuity_2011.py", "audit/primary_span.py",
    "audit/provision_assessment.py", "audit/commencement_catalogue.py", "audit/clml.py",
    "audit/sources.py", "UKLaw/Interpretation/ProvisionLifecycle.lean",
)))


def check_roster(summary, manifest, editions):
    roster = manifest["acts"]
    by_act = {r["act"]: r for r in summary["acts"]}
    require(summary["year"] == manifest["year"] == editions["year"] == 2010
            and summary["as_of"] == manifest["audit_date"] == editions["as_of"] == str(AS_OF)
            and summary["language_for_totals"] == editions["language_for_totals"] == "en"
            and summary["in_force_denominator"] is None, "Wrong cohort or date")
    require(roster.keys() == by_act.keys() == editions["by_act"].keys()
            and len(by_act) == len(summary["acts"]) == summary["catalogue_registrations"] == 91,
            "Review registration set")
    missing = {owner for owner, r in roster.items() if not r["dated"].get("sha256")}
    require(missing == set(editions["without_dated"]) == NO_PAIR.keys()
            and summary["counts"]["dated_edition_available"] == 86
            and editions["totals"]["no_comparison"] == sum(NO_PAIR.values()), "Review the five unpaired editions")
    for owner, row in roster.items():
        dated, original = row["dated"], row["original"]
        require(dated["url"] == xml_url(owner, str(AS_OF))
                and all(editions["by_act"][owner].get(k) == v for k, v in dated.items())
                and editions["sources"].get(original["url"]) == original["sha256"]
                and by_act[owner]["counts"]["distinct_provisions"] == editions["address_counts"][owner]["distinct"],
                f"Different sources for {owner}")
        for ref in (original, dated):
            if "sha256" in ref:
                require(summary["official_source_hashes"].get(ref["url"]) == ref["sha256"], "Wrong source digest")
    return by_act


def ledger_selection(directory, summary, by_act):
    """Check all four territory rows, preserving unavailable editions separately."""
    selected, unavailable = defaultdict(list), defaultdict(list)
    totals, per_owner = Counter(), defaultdict(Counter)

    def paired(left, right):
        for pub, life in zip(map(json.loads, left), map(json.loads, right), strict=True):
            owner = life["act"]
            reading, = life["ordinary"]
            totals[reading] += 1
            per_owner[owner][reading] += 1
            require((pub["act"], pub["path"], pub["territory"], pub["edition_reading"]) ==
                    (owner, life["path"], life["territory"], life["edition_reading"]),
                    "Differing lifecycle and provision evidence")
            if owner in NO_PAIR:
                require(pub["in_original"] and not pub["dated_wording"] and pub["edition_reading"] == "unavailable",
                        "Unexpected dated wording in an unpaired original")
                unavailable[owner].append((life["path"], life["territory"], reading, life["start"][0]))
            elif reading == SELECT:
                require(pub["in_original"] and life["start"][0] in ("wholeStarted", "fullyStartedBy")
                        and not life["reported_later_effects"] and not pub["later_effects"]
                        and not pub["unresolved_targets_in_act"], "Inconsistent historical start")
                displayed = pub["edition_reading"] == "displayed" and pub["dated_wording"] == ["displayedWording"]
                selected[owner].append((life["path"], life["territory"], pub["dated_wording"],
                                        pub["edition_reading"], displayed))
            yield life

    with (gzip.open(directory / "provisions.jsonl.gz") as pub, gzip.open(directory / "provisions.jsonl.gz") as second,
          gzip.open(directory / "lifecycle.jsonl.gz") as life):
        count, starts = span.check_ledgers(map(json.loads, pub), paired(second, life), by_act, AS_OF)
    require(count == summary["counts"]["distinct_provisions"] and starts == summary["lifecycle_counts"]
            and totals == summary["ordinary_counts"]
            and all(per_owner[k] == r["ordinary_counts"] for k, r in by_act.items()), "Annual totals differ")
    require({k: len(v) for k, v in unavailable.items()} == {k: 4 * n for k, n in NO_PAIR.items()},
            "Unpaired local Act counts differ")
    return selected, unavailable


def compare(before, after):
    """An empty text node is insufficient even when both editions have one."""
    if after is None:
        return "noComparison"
    if not all(any(s.strip() for s in entry[1]) for entry in (before, after)):
        return "absent"
    return base.compare(before, after)


def classify(displayed, changes, passage):
    if passage == "noComparison":
        return "noComparison"
    return base.classify(displayed, changes, passage)


def difference_kind(before, after):
    """Character-level diagnostics only. None of these differences can support an exact match."""
    require(before != after, "A difference requires unequal text blocks")
    if len(before) != len(after):
        return "blockCount"
    left, right = (tuple("".join(block.split()) for block in blocks) for blocks in (before, after))
    if left == right:
        return "whitespace"
    folding = str.maketrans({"‘": "'", "’": "'", "“": '"', "”": '"'})
    if all(a.translate(folding) == b.translate(folding) for a, b in zip(left, right, strict=True)):
        return "quotesWithPossibleSpacing"
    return "otherCharacters"


def unpaired_cases(sources, roster, editions, unavailable, work):
    result = {}
    with audit.json_lines(work / "unpaired.jsonl.gz") as write:
        for owner, rows in sorted(unavailable.items()):
            entry = roster[owner]
            ref = editions["unqualified_sources"][owner]
            require(ref["url"] == f"{TNA}/{owner}/data.xml" and ref["edition"] == "enacted"
                    and entry["dated"]["error"].startswith("HTTP Error 404"), "Review missing dated source")
            original, fallback = (audit.pinned(sources, r) for r in (entry["original"], ref))
            paths = {r[0] for r in rows}
            require(original.digest == fallback.digest and identifier(fallback.root.get("DocumentURI", "")) == owner + "/enacted"
                    and set(audit.publication(original, owner, False)) == paths and len(paths) == NO_PAIR[owner],
                    f"Unqualified source or original paths differ at {owner}")
            blocks = base.text_at(owner, original, paths, False)
            for path, territory, reading, status in rows:
                write({"act": owner, "path": path, "territory": territory, "ordinary": reading, "start": status,
                       "finding": "noComparison", "comparison": compare(blocks[path], None),
                       "original_blocks_sha256": base.passage_digest(blocks[path][1]), "dated_blocks_sha256": None})
            result[owner] = {"title": entry["title"], "original": entry["original"], "dated": entry["dated"],
                             "unqualified": ref, "addresses": len(paths), "rows": len(rows),
                             "ordinary": dict(Counter(r[2] for r in rows))}
    return result


def inspect(directory, work, diagnostic=False):
    receipt = directory / ("exploratory.json" if diagnostic else "coverage.json")
    if diagnostic:
        require(directory.resolve() == TRIAL.resolve(), "Use the designated trial data only")
    summary = span.read(receipt)
    manifest = span.read(directory / "sources.json")
    require(digest(EDITION) == EDITION_SHA, "Edition inventory changed")
    editions = span.read(EDITION)
    by_act = check_roster(summary, manifest, editions)
    if not diagnostic:
        span.check_artifacts(directory, summary)
        require(digest(directory / "sources.json") == summary["capture_hashes"]["sources.json"]
                and digest(directory / "captures.json") == summary["order_capture_sha256"], "Annual sources changed")
    selected, unavailable = ledger_selection(directory, summary, by_act)
    changes = base.unfiltered(directory, summary)
    require(changes.keys() <= by_act.keys(), "Unexpected owner in later effects")
    sources = OfficialSources(CACHE / "official", offline=True)
    roster = manifest["acts"]
    no_pair = unpaired_cases(sources, roster, editions, unavailable, work)
    cases, totals, visibility, edition_readings = Counter(), Counter(), Counter(), Counter()
    differences = Counter()
    with audit.json_lines(work / "pairs.jsonl.gz") as write:
        for owner, rows in selected.items():
            paths = {r[0] for r in rows}
            old, new = (base.text_at(owner, audit.pinned(sources, roster[owner][key]), paths, key == "dated")
                        for key in ("original", "dated"))
            for path, territory, readings, edition_reading, displayed in rows:
                related = base.overlaps(path, changes[owner])
                result = compare(old[path], new[path])
                finding = classify(displayed, related, result)
                detail = None
                if finding == "changedPassage":
                    detail = difference_kind(old[path][1], new[path][1])
                    differences[detail] += 1
                write({"act": owner, "path": path, "territory": territory, "dated_wording": readings,
                       "edition_reading": edition_reading, "displayed": displayed,
                       "difference": detail,
                       "changes_without_territorial_filter": related, "comparison": result,
                       "original_blocks_sha256": base.passage_digest(old[path][1]),
                       "dated_blocks_sha256": base.passage_digest(new[path][1]), "finding": finding})
                cases[displayed, bool(related), result, finding] += 1
                totals[finding] += 1
                visibility["+".join(readings) or "absent"] += 1
                edition_readings[edition_reading] += 1
    selected_unpaired = sum(r["ordinary"].get(SELECT, 0) for r in no_pair.values())
    require(sum(cases.values()) + selected_unpaired == summary["ordinary_counts"][SELECT],
            "Unreconciled selected evidence")
    return cases, {"year": 2010, "as_of": str(AS_OF), "diagnostic": diagnostic,
                   "selected": summary["ordinary_counts"][SELECT], "paired_selected": sum(cases.values()),
                   "unpaired_selected": selected_unpaired, "counts": dict(totals), "display": dict(visibility),
                   "edition_readings": dict(edition_readings), "owners_with_selected_pairs": len(selected),
                   "differences_within_changed_passage": dict(differences),
                   "unpaired": no_pair, "no_comparison_addresses": sum(NO_PAIR.values()),
                   "no_comparison_rows": sum(r["rows"] for r in no_pair.values()),
                   "annual_sha256": digest(receipt), "sources_sha256": digest(directory / "sources.json"),
                   "official_source_hashes": dict(sorted(sources.used.items())), "in_force_denominator": None,
                   "dependencies": {str(p): digest(p) for p in FILES}}


def proof(cases, data):
    lines = [base.proof(cases),
             "/-- No second edition means no comparison, even if a historical start was established. -/",
             "private def secondPass (e : Option Evidence) : Option Reading :=",
             "  e.map (compareEvidence .startedWithNoApplicableEndingLocated)",
             "example : secondPass none = none := rfl",
             "example : secondPass none ≠ some .matchingPassages := by decide +kernel",
             "example : cases.all (fun (e, r, _) => secondPass (some e) == some r) = true := by decide +kernel",
             "private def noComparison : List (Nat × Nat) := ["]
    lines.append(",\n".join(f"  ({r['addresses']}, {r['rows']})" for r in data["unpaired"].values()))
    lines += ["]", "example : noComparison.all (fun (a, n) => n == 4 * a) = true := by decide +kernel",
              f"example : (noComparison.map Prod.fst).sum = {data['no_comparison_addresses']} := by decide +kernel",
              f"example : (noComparison.map Prod.snd).sum = {data['no_comparison_rows']} := by decide +kernel",
              f"example : (cases.map (·.2.2)).sum + {data['unpaired_selected']} = {data['selected']} := by decide +kernel"]
    parts = " + ".join(str(v) for v in data["differences_within_changed_passage"].values()) or "0"
    lines.append(f"example : {parts} = {data['counts'].get('changedPassage', 0)} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(data):
    notice = ("**Exploratory run.** The annual source and proof set is incomplete. "
              "These figures must be recomputed against the verified annual assessment.\n\n"
              if data["diagnostic"] else "")
    table = "\n".join(f"| [{row['title']}]({TNA}/{owner}/enacted) | {row['addresses']} | {row['rows']} |"
                      for owner, row in data["unpaired"].items())
    reasons = (("matchingPassages", "Matching displayed text at the same unique address"),
               ("changedPassage", "Different text at that address"),
               ("passageNeedsReview", "Missing text, ambiguous address or alternate version"),
               ("displayNeedsReview", "Dated display requires review"),
               ("changeNeedsReview", "Overlapping or unresolved change before geographic filtering"))
    pairs = "\n".join(f"| {reason} | {data['counts'].get(key, 0):,} |" for key, reason in reasons)
    diff = data["differences_within_changed_passage"]
    return f"""# A second check of the 2010 primary legislation

{notice}The first pass selected {data['selected']:,} provision and territory pairs with
a historical start and no applicable ending located by that pass. Of these,
{data['paired_selected']:,} have two editions available across {data['owners_with_selected_pairs']}
registrations. The second pass checks the original and {data['as_of']} text in English.

| Result for selected pairs with two editions | Rows |
|---|---:|
{pairs}

The reader rechecks changes without a territorial filter. It flags an overlapping
ancestor or descendant and any change with no resolved target. Those flags have
priority over display issues. An address must have a single non-alternate version
and the same identifier in both editions. A match also requires nonempty, equal
sequences of normalised text blocks. Differences can arise from presentation,
markup or edits and require investigation.

Of the rows classified as different, {diff.get('whitespace', 0):,} agree after dropping
whitespace within each block. A further {diff.get('quotesWithPossibleSpacing', 0):,}
agree after also treating straight and curly quotation marks alike. The remaining
rows differ in block count ({diff.get('blockCount', 0):,}) or other characters
({diff.get('otherCharacters', 0):,}). This diagnostic leaves every such row classified
as different. Even a spacing change can alter the meaning.

## Original text only

Five local Acts have no captured dated edition. Each unqualified XML response
returns the enacted text with the original digest. Comparing it with itself
would incorrectly create matching text. A separate [ledger](unpaired.jsonl.gz)
marks all {data['no_comparison_rows']:,} territory rows at {data['no_comparison_addresses']:,}
addresses as having no comparison. Of these, {data['unpaired_selected']:,} met
the first-pass selection. The two tables use different populations.

| Local Act | Original addresses | Territory rows |
|---|---:|---:|
{table}

The [paired ledger](pairs.jsonl.gz) records the display assessment, overlapping
change identifiers and text digests. The [Lean checks](Checked.lean) verify
the classification of each evidence combination, the grouped counts and the
separate outcome for an unavailable edition. The [receipt](coverage.json)
links those checks to the inputs. Matching endpoints cannot establish continuous
operation between dates or present legal force. The exercise does not assess
every saving, application condition, intervening amendment or Welsh-language text.
"""


def verify_output(directory, data):
    totals, display, differences = Counter(), Counter(), Counter()
    seen = set()
    with gzip.open(directory / "pairs.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            key = record["path"], record["territory"]
            require(key not in seen and record["act"] not in NO_PAIR, "Repeated or unpaired comparison")
            seen.add(key)
            finding = record["finding"]
            totals[finding] += 1
            display[record["edition_reading"]] += 1
            require((finding == "changedPassage") == (record["difference"] is not None), "Bad difference grouping")
            if record["difference"]:
                differences[record["difference"]] += 1
            require(record["displayed"] == (record["edition_reading"] == "displayed"
                                            and record["dated_wording"] == ["displayedWording"])
                    and record["comparison"] != "noComparison"
                    and finding == classify(record["displayed"], record["changes_without_territorial_filter"],
                                            record["comparison"]), "Incorrect paired result")
            if finding == "matchingPassages":
                require(record["original_blocks_sha256"]
                        and record["original_blocks_sha256"] == record["dated_blocks_sha256"], "Missing matching text")
    require(totals == data["counts"] and display == data["edition_readings"]
            and differences == data["differences_within_changed_passage"]
            and len(seen) == data["paired_selected"], "Incorrect paired totals")
    unpaired, first = Counter(), 0
    with gzip.open(directory / "unpaired.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            key = record["path"], record["territory"]
            require(key not in seen and record["act"] in NO_PAIR and record["dated_blocks_sha256"] is None
                    and record["finding"] == record["comparison"] == "noComparison", "Invalid missing edition result")
            seen.add(key)
            unpaired[record["act"]] += 1
            first += record["ordinary"] == SELECT
    require(unpaired == {k: 4 * n for k, n in NO_PAIR.items()} and first == data["unpaired_selected"]
            and first + sum(totals.values()) == data["selected"], "Incorrect missing-edition totals")


def run(output=OUTPUT, expected=None, *, diagnostic=False):
    directory = TRIAL if diagnostic else ANNUAL
    if diagnostic:
        require(output.resolve() == (TRIAL.parent / "continuity-trial").resolve(),
                "Trial data must stay in the local diagnostic directory")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        cases, data = inspect(directory, work, diagnostic)
        verify_output(work, data)
        checks = work / "Checked.lean"
        checks.write_text(proof(cases, data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Interpretation.Continuity"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(checks)], check=True)
        data.update(proof_sha256=digest(checks), pairs_sha256=digest(work / "pairs.jsonl.gz"),
                    unpaired_sha256=digest(work / "unpaired.jsonl.gz"))
        json_file(work / "coverage.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        if expected:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        if expected != output:
            output.mkdir(exist_ok=True)
            for file in work.iterdir():
                file.replace(output / file.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--trial", action="store_true", help="Run local diagnostics on the provisional 2010 assessment")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--expect", type=Path, nargs="?", const=Path("."))
    args = parser.parse_args()
    output = args.output or (TRIAL.parent / "continuity-trial" if args.trial else OUTPUT)
    expected = output if args.expect == Path(".") else args.expect
    result = run(output, expected, diagnostic=args.trial)
    print(result["counts"], result["display"], result["no_comparison_rows"])
