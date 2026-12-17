"""Reconcile reviewed insertions into the two 2010 corporation and international tax Acts."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .clml import PROVISIONS
from .commencement_catalogue import source_words
from .commencement_followups import match, validate
from .finance_scope_2012 import CUE
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition, index_variants
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources
from .tax_insertions_2017 import (
    BASE,
    CTA,
    INTERPRETATION,
    OLD,
    SERIES,
    TIOPA,
    named,
    numbered,
    signature,
    unique,
)

OUTPUT = BASE / "primary-2010/tax-parts"
PRIOR = BASE / "primary-followups/resolutions.jsonl.gz"
CONFIG = Path("audit/tax_parts.json")
CASES = Path("audit/TaxPartCases.lean")
MODELS = ("ControlledForeignCompanies", "HybridMismatches", "PatentBox")
DEPENDENCIES = (SERIES, PRIOR, CONFIG, CASES, Path("UKLaw/Interpretation/Periods.lean"), *(Path(f"UKLaw/Legislation/{m}.lean") for m in MODELS),
                *(Path(f"audit/{n}.py") for n in ("tax_parts", "tax_insertions_2017", "commencement_followups",
                  "primary_cohort_sources", "remote_gambling_2014", "provision_versions", "provision_assessment",
                  "primary_commencement", "sources", "finance_scope_2012", "commencement_catalogue")))
RETRO = ("ukpga/2014/26", "schedule-16-paragraph-4")
# A compact index of anchors in the dated sections actually used for each model.
CLAUSES = {
    CTA: {
        "357A": ["special IP rate of corporation tax is 10%", "standard small profits rate", "new entrant"],
        "357B": ["condition A or B", "member of a group", "income falls to be taxed"],
        "357BA": ["to the exclusion of all other persons", "greater part", "enforce, assign or grant"],
        "357BC": ["12 months", "conditions A and B", "during that period"],
        "357BE": ["all or almost all", "significant amount", "357BC(2) or (3)"],
        "357G": ["on or before the last day", "all subsequent accounting periods"],
        "357GA": ["period of 5 years", "day after the last day"],
        "1172": ["time basis", "respective lengths"],
    },
    TIOPA: {
        "371BA": ["if (and only if)", "chargeable profits", "none of the exemptions"],
        "371BC": ["P%", "Q%", "appropriate rate", "371BG to 371BI"],
        "371BD": ["at least 25%", "connected or associated"],
        "371BE": ["diversity", "£500,000", "reduced proportionately"],
        "371BF": ["reasonably believes", "in no way attributable"],
        "371LB": ["£50,000", "£500,000", "less than 12 months", "reduced proportionately"],
        "371LC": ["condition A or B", "wholly or mainly", "371LB(2) or (4)", "Part 21B"],
        "371MB": ["no more than 10%", "before any deduction for interest", "goods used", "related"],
        "371MC": ["main purposes", "in consequence"],
        "371NB": ["no further steps", "designer rate", "at least 75%", "just and reasonable"],
        "259BB": ["quasi-payment", "economic rights", "payer jurisdiction"],
        "259CA": ["conditions A to D", "payer is also a payee", "structured arrangement", "commercial"],
        "259CD": ["reduced by an amount equal to"],
        "259CE": ["does not fully counteract", "lesser of", "just and reasonable"],
    },
}
# These clauses make application and commencement distinct, or specify an exception.
GUARDS = {
    "ukpga/2012/14": {
        "schedule-2-paragraph-7": ["beginning on or after 1 April 2013", "just and reasonable"],
        "schedule-2-paragraph-8": ["201360%201470%201580%201690%"],
        "schedule-20-paragraph-49": ["1 January 2013", "subject to paragraph 50"],
        "schedule-20-paragraph-50": ["life assurance subsidiary", "immediately after the end"],
        "schedule-20-paragraph-54": ["33 to 36"], "schedule-20-paragraph-55": ["3, 5 and 9"],
    },
    "ukpga/2014/26": {"schedule-16-paragraph-6": ["This Schedule is to be treated as having come into force on 1 April 2014"]},
    "ukpga/2015/11": {"schedule-2-paragraph-9": ["so far as necessary", "3 December 2014"]},
    "ukpga/2016/24": {
        "section-64-7": ["1 July 2016"], "section-64-8": ["1 July 2021"],
        "section-64-10": ["30 June 2016"], "section-64-11": ["357GA(5)"],
        "schedule-10-paragraph-18": ["payments made", "payment period begins"],
        "schedule-10-paragraph-19": ["relevant PE period"], "schedule-10-paragraph-20": ["Chapters 9 and 10"],
        "schedule-10-paragraph-21": ["imported mismatch payments"],
        "schedule-10-paragraph-23": ["18 and 21", "time basis", "unjust or unreasonable"],
        "schedule-10-paragraph-24": ["19, 20 and 22(b)", "1172", "unjust or unreasonable"],
        "schedule-10-paragraph-25": ["1 January 2017"],
    },
    "ukpga/2021/26": {"schedule-7-paragraph-39": ["retrospection election"]},
    "ukpga/2026/11": {"section-46-2": ["beginning on or after 1 January 2026"]},
}


def evidence(doc, owner):
    """Match only provision nodes. InternalLink elements can carry the same IdURI."""
    by_uri, index = defaultdict(list), defaultdict(list)
    for node in doc.root.iter():
        if node.tag in PROVISIONS and (uri := node.get("IdURI")):
            by_uri[uri].append(node)
    for path, uri, branch, version, _ in index_variants(doc.root, owner, "")[0]:
        exact = uri.removeprefix("http://www.legislation.gov.uk/id/") == path and len(by_uri[uri]) == 1
        index[path].append((by_uri[uri][0] if exact and not branch else None, version))
    return dict(index)


def reviewed_edition(sources, owner, day, fragment=""):
    doc = sources.document(owner + ("/" + fragment if fragment else ""), day)
    data = edition(doc.root)
    require(data and data["act"] == owner and data["language"] == "en" and not data["extent_selector"]
            and data["edition_selector"] == day and data["self_uri"].replace("http:", "https:") == doc.url
            and data["scope"] == ("fragment" if fragment else "whole"), f"Unexpected edition at {doc.url}")
    return doc


def ensure_clauses(doc, clauses):
    for ref, phrases in clauses.items():
        passage = text(named(doc.root, ref))
        require(all(p in passage for p in phrases), f"Check model anchor {doc.url} {ref}")


def check_default(sources, day):
    rules = source_words(reviewed_edition(sources, INTERPRETATION, day), INTERPRETATION)
    require(rules["section/4/b"] == (("where no provision is made for its coming into force, "
            "at the beginning of the day on which the Act receives the Royal Assent."),)
            and "any Act passed after" in rules["section/22/1"][0]
            and "1st January 1979" in rules["section/26"][0], "Check default rule")


def reference_roots(record):
    roots = set()
    for item in record["affected_refs"]:
        attrs = item["attributes"]
        if "Ref" in attrs:
            roots.add("/".join(attrs["Ref"].split("-")[:2]))
        else:
            start, end = ("/".join(attrs[k].split("-")[:2]) for k in ("Start", "End"))
            require(start == end, f"Review cross-root range {record['id']}")
            roots.add(start)
    require(roots, "Unspecified commencement target")
    return roots


def authority(sources, owner, review):
    doc = sources.document(owner, "enacted")
    day = review["assent"]
    require(doc.digest == review["sha256"] and read_assent(doc) == {"day": day, "printed_dates": (day,)},
            f"Review inserted text or assent for {owner}")
    check_default(sources, day)
    ensure_clauses(doc, GUARDS.get(owner, {}))
    records = changes(sources, feed_for(sources, owner), owner)
    require(len(records) == review["effects"], f"Changed effect inventory for {owner}")
    roots = {"/".join(key.split("-")[:2]) for key in review["insertions"]}
    starts = [r for r in records if r["type"] == "coming into force"]
    for row in starts:
        references = reference_roots(row)
        require(references and not roots.intersection(references), f"Review commencement {row['id']}")
    words = source_words(doc, owner)
    cues = sorted(p for p, w in words.items() if "/".join(p.split("/")[:2]) in roots and CUE.search(" ".join(w)))
    return doc, {"assent": day, "commencement_entries": len(starts), "reviewed_timing_references": cues}


def check_record(records, owner, ref, spec, assent):
    row, = [r for r in records if r["id"] == spec["effect"]]
    stage, = row["stages"]
    day = "2014-04-01" if (owner, ref) == RETRO else assent
    require(row["affected_act"] == spec["target"] and row["type"] == "inserted"
            and row["affecting_act"] == owner and row["affecting_refs"][-1]["attributes"]["Ref"] == ref
            and row["attributes"]["Applied"] == stage["attributes"]["Applied"] == "true"
            and stage["attributes"] == spec["timing"] and stage["day"] == day, f"Review {ref} of {owner}")
    return day, row


def coordinates(root):
    """Match a clause only under its original hierarchy of printed labels."""
    result = defaultdict(list)

    def visit(node, path):
        if node.tag == LEG + "BlockAmendment":
            return
        if re.fullmatch(r"P[1-7]", node.tag.removeprefix(LEG)):
            number = node.find(LEG + "Pnumber")
            if number is None:
                return
            path += ((node.tag, text(number)),)
            result[path].append(node)
        for child in node:
            visit(child, path)
    visit(root, ())
    return result


def compare_clauses(original, receiving):
    authored = coordinates(original)
    received = coordinates(receiving)
    same = signature(original) == signature(receiving)
    for position, nodes in received.items():
        for node in nodes:
            if len(nodes) != 1 or len(authored[position]) != 1:
                yield node, "ambiguousOrAdded"
            elif same:
                yield node, "wholeSection"
            elif signature(authored[position][0]) == signature(node):
                yield node, "numberedClause"
            else:
                yield node, "changedAtInsertion"


def reconcile_node(node, quality, path, day, first, before, original, dated):
    if path in original or path in before:
        return "priorAddress"
    if quality not in ("wholeSection", "numberedClause"):
        return quality
    if unique(first, path, day) is not node or first[path][0][1].scope.start != day:
        return "ambiguousFirstEdition"
    last = unique(dated, path, str(AS_OF))
    if last is None:
        return "missingOrAmbiguousDated"
    if last.tag != node.tag or text(last.find(LEG + "Pnumber")) != text(node.find(LEG + "Pnumber")):
        return "labelChanged"
    return "sameDatedText" if signature(last) == signature(node) else "changedSinceInsertion"


def block(doc, ref, spec, record, day, receiving, indexes, table):
    instruction = named(doc.root, ref)
    require("insert" in text(instruction)[:180].lower(), f"Review instruction {ref}")
    inserted = numbered(next(instruction.iter(LEG + "BlockAmendment")))
    first = {}
    for key in spec["containers"]:
        refdata, = [e["attributes"] for e in record["affected_refs"] if e["attributes"]["Ref"] == key]
        root = named(receiving.root, key)
        require(root.get("IdURI") == refdata["URI"] and root.get("RestrictStartDate") == day,
                f"Check insertion at {key}")
        group = numbered(root)
        require(not first.keys() & group.keys(), "Duplicate receiving section")
        first.update(group)
    require(inserted.keys() <= first.keys(), f"Lost top level insertion {ref}")
    counts, matched, numbers = Counter(), Counter(), []
    for label, top in inserted.items():
        if signature(top) == signature(first[label]):
            numbers.append(label)
        for node, quality in compare_clauses(top, first[label]):
            path = node.get("IdURI", "").removeprefix("http://www.legislation.gov.uk/id/")
            if path not in indexes["first"]:
                continue
            result = reconcile_node(node, quality, path, day, **indexes)
            counts[result] += 1
            if result not in ("sameDatedText", "changedSinceInsertion"):
                continue
            require(path not in table, f"Two authority routes for {path}")
            mode = "Schedule 16 para.6" if day == "2014-04-01" else "Interpretation Act 1978 s.4(b)"
            src = record["affecting_act"] + "/" + ref.replace("-", "/")
            table[path] = (day, f"{src} ({record['id']}), {mode}", result)
            matched[quality] += 1
    return {"target": spec["target"], "containers": spec["containers"], "day": day, "effect_id": record["id"],
            "receiving_edition": receiving.url, "qualification": spec["timing"], "address_counts": dict(counts),
            "matched_by": dict(matched), "matching_top_numbers": numbers, "not_in_source": sorted(first.keys() - inserted.keys())}


def attach(table, emit):
    entry, = [a for a in json.loads(SERIES.read_bytes())["annual"] if a["year"] == 2010]
    file = (BASE / entry["receipt"]).parent / "lifecycle.jsonl.gz"
    require(digest(file) == entry["ledger_hashes"][file.name], "Changed annual ledger")
    with gzip.open(PRIOR) as stream:
        previous = {(r["path"], r["territory"]): r for r in map(json.loads, stream) if r["act"] in (CTA, TIOPA)}
    counts, grouped, seen = defaultdict(Counter), Counter(), set()
    with gzip.open(file) as stream:
        for original in map(json.loads, stream):
            owner, path, territory = (original[k] for k in ("act", "path", "territory"))
            if path not in table:
                continue
            day, basis, outcome = table[path]
            row = {"act": owner, "path": path, "territory": territory, "basis": basis,
                   "prior": OLD, "start": ["wholeStarted", day]}
            key = validate(row, (CTA, TIOPA))
            require(key not in seen, "Duplicate annual address")
            seen.add(key)
            if key in previous:
                require(previous[key]["start"] == row["start"], "Conflicting earlier resolution")
                counts[owner]["alreadyReviewed"] += 1
            elif original["start"] != OLD:
                counts[owner]["otherPrior"] += 1
            else:
                match(row, original)
                counts[owner][outcome] += 1
                grouped[owner, day] += 1
                emit(row)
    require(len(seen) == len(table) * len(TERRITORIES), "Unmatched address")
    return {"by_owner": {k: dict(v) for k, v in counts.items()}, "resolved": grouped.total(),
            "groups": [{"act": owner, "day": d, "pairs": n} for (owner, d), n in sorted(grouped.items())]}


def study(work):
    sources = OfficialSources(CACHE / "official", offline=True)
    config = json.loads(CONFIG.read_bytes())
    table, studies = {}, {}
    for target, total in ((CTA, 2202), (TIOPA, 889)):
        effects = changes(sources, feed_for(sources, target), target)
        require(len(effects) == total, f"Check effects for {target}")
        original = evidence(sources.document(target, "enacted"), target)
        last = reviewed_edition(sources, target, str(AS_OF))
        ensure_clauses(last, {f"section-{n}": texts for n, texts in CLAUSES[target].items()})
        dated = evidence(last, target)
        for owner, review in config.items():
            batch = defaultdict(list)
            for ref, spec in review["insertions"].items():
                if spec["target"] == target:
                    day, record = check_record(effects, owner, ref, spec, review["assent"])
                    batch[day, spec["fragment"]].append((ref, spec, record))
            if not batch:
                continue
            source, checks = authority(sources, owner, review)
            study = studies.setdefault(owner, {**checks, "instructions": {}})
            for (day, fragment), items in batch.items():
                prev = str(date.fromisoformat(day) - timedelta(days=1))
                before = evidence(reviewed_edition(sources, target, prev), target)
                receiving = reviewed_edition(sources, target, day, fragment)
                first = evidence(receiving, target)
                indexes = {"first": first, "before": before, "original": original, "dated": dated}
                for ref, spec, record in items:
                    study["instructions"][ref] = block(source, ref, spec, record, day, receiving, indexes, table)
    require(sum(len(x["instructions"]) for x in studies.values()) == sum(len(x["insertions"]) for x in config.values()),
            "Incomplete insertion review")
    with json_lines(work / "resolutions.jsonl.gz") as emit:
        stats = attach(table, emit)
    return {**stats, "as_of": str(AS_OF), "in_force_denominator": None, "studies": studies,
            "sources": dict(sorted(sources.used.items())), "dependencies": {str(p): digest(p) for p in DEPENDENCIES}}


def proof(inv):
    lines = ["import UKLaw.Interpretation.PrimaryCommencement",
             "import UKLaw.Interpretation.ProvisionLifecycle",
             *(f"import UKLaw.Legislation.{m}" for m in MODELS), "",
             "open UKLaw.Interpretation.PrimaryCommencement UKLaw.Interpretation.ProvisionLifecycle", ""]
    for owner, study in inv["studies"].items():
        day = day_term(study["assent"])
        lines.extend([f"-- {owner}", f"example : readTiming .parliamentAct {day} .commencement .statutoryDefault =",
                      f"    .dated .commencement {day} := by decide +kernel"])
        for ref, row in study["instructions"].items():
            if row["day"] != study["assent"]:
                require((owner, ref) == RETRO, "Unreviewed deemed start")
                deemed = day_term(row["day"])
                lines.extend([f"example : readTiming .parliamentAct {day} .commencement (.namedDay {deemed}) =",
                              f"    .dated .commencement {deemed} := by decide +kernel"])
    for row in inv["groups"]:
        day, check = day_term(row["day"]), day_term(str(AS_OF))
        lines.extend([f"-- {row['act']} · {row['pairs']} pairs",
                      f"example : readStart {check} .insidePublishedExtent [{day}] [] = .wholeStarted {day} ∧",
                      f"    readOrdinary {check} (.wholeStarted {day}) none true = .laterEffectNeedsReview := by decide +kernel"])
    for k, counter in inv["by_owner"].items():
        entries = [r for s in inv["studies"].values() for r in s["instructions"].values() if r["target"] == k]
        matched = " + ".join(str(sum(r["matched_by"].values())) for r in entries)
        lines.append(f"example : ({matched}) * 4 = {' + '.join(map(str, counter.values()))} := by decide +kernel")
        total = " + ".join(str(r["pairs"]) for r in inv["groups"] if r["act"] == k)
        lines.append(f"example : {total} = {counter['sameDatedText']} + {counter['changedSinceInsertion']} := by decide +kernel")
    total = " + ".join(str(r["pairs"]) for r in inv["groups"])
    lines.append(f"example : {total} = {inv['resolved']} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    names = {CTA: "Corporation Tax Act 2010", TIOPA: "Taxation (International and Other Provisions) Act 2010"}
    lines = ["# Insertions into two 2010 tax Acts", "",
             (f"The review supplies **{inv['resolved']:,} additional historical starts** across four UK territories. "
             "All retain the later-effects warning. A start is for the specified insertion at the address. "
             "It does not establish that the current text has been operative since that date."), "",
             "| Receiving Act | Same dated text | Dated text changed | Already counted and excluded |",
             "| --- | ---: | ---: | ---: |"]
    for owner, counts in inv["by_owner"].items():
        lines.append(f"| {names[owner]} | {counts['sameDatedText']:,} | {counts['changedSinceInsertion']:,} | "
                     f"{counts['alreadyReviewed']:,} |")
    lines += ["", "## Authority and exclusions", "",
              ("Each row below links to the original instruction. Its effect entry must identify both endpoints "
              "and match the reviewed date and qualifications. The original and day-before receiving editions "
              "must lack the address. The insertion-day edition must display a unique address and its original "
              "printed labels and wording. When a section differs, only matching numbered clauses under the "
              "same labels can pass. An extra section appearing in that edition cannot inherit this start. "
              "The dated address must remain unambiguous in all four territories."), "",
              ("The Interpretation Act 1978 [section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4) "
              "default applies where the legislation specifies no different commencement. Finance Act 2014 "
              "[Schedule 16 paragraph 6](https://www.legislation.gov.uk/ukpga/2014/26/schedule/16/enacted) "
              "expressly deems the Schedule in force on 1 April 2014. Finance Act 2015 Schedule 2 paragraph 9 "
              "provides limited earlier treatment for interpreting that paragraph. This review dates the whole "
              "insertion separately. It reserves the Northern Ireland rate regime under "
              "[section 5 of the 2015 Act](https://www.legislation.gov.uk/ukpga/2015/21/section/5/enacted), "
              "which distinguishes immediate powers from an appointed financial year."), "",
              ("For the two insertions in 2026 the accounting periods may begin as early as 1 January 2026 under "
              "[section 46](https://www.legislation.gov.uk/ukpga/2026/11/section/46/enacted). The historical "
              "insertion date remains 18 March 2026. Other application conditions and transitional rules are "
              "identified in the last column where the publisher recorded them."), "",
              "| Receiving Act | Whole start | Additional pairs |", "| --- | --- | ---: |"]
    for r in inv["groups"]:
        lines.append(f"| {names[r['act']]} | {r['day']} | {r['pairs']:,} |")
    lines += ["", "## Instructions", "", "| Original provision | Receiving provision | Application reference |",
              "| --- | --- | --- |"]
    for owner, study in inv["studies"].items():
        for ref, row in sorted(study["instructions"].items()):
            url = f"https://www.legislation.gov.uk/{owner}/{ref.replace('-', '/')}/enacted"
            destination = row["receiving_edition"].removesuffix("/data.xml") + "#" + row["containers"][0]
            terms = row["qualification"]
            lines.append(f"| [{owner[6:]} {ref}]({url}) | [{', '.join(row['containers'])}]({destination}) | "
                         f"{terms.get('OtherQualification', terms['Qualification'])} |")
    lines += ["", "## Legal rules checked", "",
              ("The [Patent Box model](../../../../UKLaw/Legislation/PatentBox.lean) covers qualification, "
              "election timing, the revocation restriction and transitional exception, and the deduction. "
              "See the [published formula and HMRC example](../../tax-publications/REPORT.md)."), "",
              ("The [controlled foreign company model](../../../../UKLaw/Legislation/ControlledForeignCompanies.lean) "
              "covers the transition from the old regime, low profits, low margins, the tax exemption, "
              "entry to the charge calculation, the 25% test, offshore fund exceptions and the ordinary "
              "step 5 difference. Gateway profits, statutory adjustments, apportionments and several factual "
              "judgements are inputs. It withholds the ordinary result when a special basis may apply."), "",
              ("The [hybrid mismatch model](../../../../UKLaw/Legislation/HybridMismatches.lean) covers payments "
              "and the split at January 2017, quasi-payments, the four financial instrument conditions and "
              "counteraction of a supplied mismatch. A multi-payee allocation requires a separate judgement."), "",
              ("[Ledger](resolutions.jsonl.gz) · [Sources](coverage.json) · [Generated proofs](Checked.lean) · "
              "[Boundary cases](../../../../audit/TaxPartCases.lean)"), "",
              ("Python verifies the source and address joins. Lean checks the selected rules, cases and "
              "grouped date and total computations. To repeat the checks offline with the captured sources, run"), "",
              "~~~sh", (f"uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.tax_parts --expect {OUTPUT} "
              "--output .audit-cache/tax-parts-replay"), "~~~", ""]
    return "\n".join(lines)


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = study(work)
        (work / "Checked.lean").write_text(proof(inv))
        for path in (CASES, work / "Checked.lean"):
            subprocess.run(["lake", "env", "lean", str(path)], check=True)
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
