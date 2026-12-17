"""Reconcile the 2017 Finance (No. 2) Act and insertions into two 2010 tax Acts."""

import argparse
import gzip
import hashlib
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .finance_scope_2012 import CUE
from .loss_relief_numbering_2010 import INTERPRETATION, PINS, named
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_versions import TERRITORIES, edition, index_variants, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources, xml_url

BASE = Path(f"results/{AS_OF}")
OUTPUT = BASE / "primary-2017/tax-insertions"
SERIES = BASE / "primary-series-2010/coverage.json"
FINANCE, CTA, TIOPA = "ukpga/2017/32", "ukpga/2010/4", "ukpga/2010/8"
DAY, PRE = "2017-11-16", "2017-11-15"
MODEL = Path("UKLaw/Legislation/CorporateInterest2017.lean")
CASES = Path("audit/CorporateInterestCases.lean")
GUIDE = CACHE / "primary-cohorts/2017/tax-insertions/cfm98250.html"
URL = "https://www.gov.uk/hmrc-internal-manuals/corporate-finance-manual/cfm98250"
FILES = (SERIES, MODEL, CASES, *map(Path, ("audit/tax_insertions_2017.py", "audit/finance_scope_2012.py",
    "audit/commencement_catalogue.py", "audit/provision_versions.py", "audit/provision_assessment.py",
    "audit/remote_gambling_2014.py", "audit/provision_commencement.py", "audit/loss_relief_numbering_2010.py",
    "audit/primary_cohort_sources.py", "audit/primary_commencement.py", "audit/sources.py",
    "UKLaw/Legislation/TaxRewrite2010.lean")))
SHA = {
    (FINANCE, DAY): "df2a2eefe3d201515897d13c3a0741906b60bdc47ed31596503a7e7c1184e3e0",
    (CTA, DAY): "3351a27877b56514092833fac8005154bcbaa5ec22fb946cc844b7b1159f5c1f",
    (CTA, PRE): "1afd3da3cd8372c59733132d10f557cf04eec9ccd5a3847d1ae9cc6b641ab5e9",
    (TIOPA, DAY): "dacaafd82f0d74811d1587e0fa4b8bd8bcd1df9e73d85acef2cd7fa645687634",
    (TIOPA, PRE): "6fbe141dac7ab928a57f4b452639d6476d6de39fdc7e891944ba0f711b529793",
    (TIOPA, "enacted"): "cf8d0fb8fcbe83d2b424aaa0027be123bfae9fa4ae2b1032111a13fd054494fb",
    (TIOPA, str(AS_OF)): "b2e4eceabb890d6c75a8bddc5e166f88d5e24c291c377de7360cb6dd10511c21",
}
BLOCKS = {
    CTA: [(4, 16, "part-7ZA"), (4, 23, "part-5A"),
          *((4, 75 + i, "part-14-chapter-2" + c) for i, c in enumerate("ABCDE"))],
    TIOPA: [(5, 1, "part-10"), (5, 2, "schedule-7A")],
}
MOVED = {372: 499, 373: 500, 374: 501, 377: 502, 378: 503, 379: 504, 380: 505, 381: 506, 382: 507}
# The review is bounded to these affirmative scopes of this pinned original.
SECTIONS = set(range(1, 44)) - {14, 18, 21, 25, 35} | {45, 46, 47, 63, 64, 67, 68, 69, 70, 71, 72}
SCHEDULES = {3, 5, 8, 9, 10, 11, 15, 18}
EXCEPTIONS = {2: {59}, 4: set(range(93, 106)) | {193}, 12: {2}, 16: {42, 43}}
OLD = ["noWholeAuthorityLocated"]


def selected(path):
    match = re.fullmatch(r"(section|schedule)/([1-9]\d*)(?:/(.*))?", path)
    if not match:
        return False
    kind, n, suffix = match.groups()
    if kind == "section":
        return int(n) in SECTIONS
    if int(n) in SCHEDULES:
        return True
    paragraph = re.fullmatch(r"paragraph/([1-9]\d*)(?:/.*)?", suffix or "")
    return bool(paragraph and int(n) in EXCEPTIONS and int(paragraph[1]) not in EXCEPTIONS[int(n)])


def document(sources, owner, version):
    doc = sources.document(owner, version)
    require(doc.url == xml_url(owner, version) and doc.digest == SHA.get((owner, version), PINS.get(doc.url)),
            f"Review source change at {doc.url}")
    if version != "enacted":
        info = edition(doc.root)
        require(info and info["act"] == owner and info["scope"] == "whole" and info["language"] == "en"
                and info["edition_selector"] == version and not info["extent_selector"]
                and info["self_uri"].replace("http:", "https:", 1) == doc.url,
                f"Wrong edition at {doc.url}")
    return doc


def evidence(doc, owner):
    index = defaultdict(list)
    by_uri = defaultdict(list)
    for node in doc.root.iter():
        if uri := node.get("IdURI"):
            by_uri[uri].append(node)
    for path, uri, branch, variant, _ in index_variants(doc.root, owner, "")[0]:
        exact = uri.removeprefix("http://www.legislation.gov.uk/id/") == path and len(by_uri[uri]) == 1
        index[path].append((by_uri[uri][0] if exact and not branch else None, variant))
    return dict(index)


def unique(index, path, day=None):
    rows = index.get(path, [])
    if len(rows) != 1:
        return None
    node, variant = rows[0]
    if day and (any(read_in(variant, day, t) != "displayedWording" for t in TERRITORIES)
                or (day == DAY and variant.scope.start != DAY)):
        return None
    return node


def signature(node):
    """Preserve words, numerals, punctuation, ordered labels and nesting. Ignore editorial link markup."""
    blocks = {LEG + k for k in ("Pnumber", "Text", "Title", "Number", "Para", "Formula")}
    math = "{http://www.w3.org/1998/Math/MathML}"

    def chunks(n):
        if n.tag in blocks:
            yield " "
        if n.tag.startswith(math):
            yield "<" + n.tag + ">" + (n.text or "").strip()
        else:
            yield n.text or ""
        for c in n:
            yield from chunks(c)
            yield (c.tail or "").strip() if n.tag.startswith(math) else (c.tail or "")
        if n.tag.startswith(math):
            yield "</" + n.tag + ">"
        if n.tag in blocks:
            yield " "

    def norm(e):
        return " ".join("".join(chunks(e)).split()).translate(str.maketrans("’‘“”", "''\"\""))

    def shape(child):
        numbered = re.fullmatch(r"P[1-7]", child.tag.removeprefix(LEG))
        if numbered:
            label = child.find(LEG + "Pnumber")
            yield child.tag, norm(label) if label is not None else ""
        for nested in child:
            yield from shape(nested)
        if numbered:
            yield child.tag, None

    return norm(node), tuple(shape(node))


def basis(sources, act, incoming):
    default = source_words(document(sources, INTERPRETATION, DAY), INTERPRETATION)
    require(read_assent(act) == {"day": DAY, "printed_dates": (DAY,)}
            and default["section/4/b"] == (("where no provision is made for its coming into force, "
                "at the beginning of the day on which the Act receives the Royal Assent."),)
            and "any Act passed after" in default["section/22/1"][0] and "1st January 1979" in default["section/26"][0],
            "Review the default commencement rule")
    words = {k: " ".join(v) for k, v in source_words(act, FINANCE).items()}
    cues = {p: v for p, v in words.items() if CUE.search(v) and selected(p)}
    require(set(cues) == {"section/68/7", "schedule/4/paragraph/52/1", "schedule/4/paragraph/55/a",
                          "schedule/5/paragraph/34/5", "schedule/5/paragraph/35/2"},
            f"Review commencement references: {list(cues)}")
    require("transaction" in cues["section/68/7"] and "post-commencement" in cues["schedule/4/paragraph/52/1"]
            and "post-commencement" in cues["schedule/4/paragraph/55/a"]
            and "commercial restructuring" in cues["schedule/5/paragraph/34/5"]
            and "consequential provision" in cues["schedule/5/paragraph/35/2"], "Review timing references")
    starts = Counter(r["affected_label"].split(" para.")[0] for r in incoming if r["type"] == "coming into force")
    require(starts.total() == 65 and all(re.fullmatch(r"Sch\. 14|s\. (?:4[89]|5\d|6[01])(?:\(.*)?", k)
                                         for k in starts), f"New start in scope: {starts}")
    require("Parts 1 to 9 and 11" in words["schedule/4/paragraph/190/1"]
            and "accounting periods beginning on or after 1 April 2017" in words["schedule/4/paragraph/190/1"]
            and "begin on or after 1 April 2017" in words["schedule/5/paragraph/25/1"]
            and "apart from those made by paragraph 11" in words["schedule/5/paragraph/25/2"]
            and "18 months or less" in words["schedule/5/paragraph/25/4/b"]
            and "before the end of the period of 30 months" in words["schedule/5/paragraph/25/4/c"]
            and "31 March 2017" in words["schedule/5/paragraph/25/7/a"]
            and "1 April 2017" in words["schedule/5/paragraph/25/7/b"], "Review application periods")
    return {"selected_timing_references": cues, "commencement_records_by_target": dict(starts)}


def insertion_record(records, owner, schedule, number, container):
    ref = f"schedule-{schedule}-paragraph-{number}"
    matches = [r for r in records if r["affected_act"] == owner and r["type"] == "inserted"
               and r["affecting_act"] == FINANCE and r["affecting_label"] == f"Sch. {schedule} para. {number}"
               and r["affected_refs"][-1]["attributes"]["Ref"] == container
               and r["affecting_refs"][-1]["attributes"]["Ref"] == ref]
    require(len(matches) == 1, f"Missing or ambiguous insertion at {container}")
    row, = matches
    stage, = row["stages"]
    qualification = "Sch. 4 para. 190" if schedule == 4 else "Sch. 5 para. 25(1)" + ("-(3)" if number == 1 else "(2)")
    require(row["attributes"]["Applied"] == "true" and stage["qualification"] == "qualified"
            and stage["day"] == DAY and stage["attributes"]["OtherQualification"] == qualification
            and stage["attributes"]["Qualification"] == "with effect in accordance with", "Review insertion timing")
    return row


def numbered(root):
    pairs = [(text(e.find(LEG + "Pnumber")), e) for e in root.iter(LEG + "P1")]
    require(len(pairs) == len(dict(pairs)) and pairs, "Duplicate or missing top-level numbers")
    return dict(pairs)


def check_mappings(act, before, first, records):
    instruction = text(named(act.root, "schedule-5-paragraph-10"))
    require("existing Part 10 of that Act becomes a new Part 11" in instruction
            and "existing sections 375 and 376" in instruction and "existing section 381(2)(e) and (f)" in instruction
            and "do not affect any orders made under section 375 or 376" in instruction, "Review savings and repeal")
    prior = numbered(named(before.root, "part-10"))
    later = numbered(named(first.root, "part-11"))
    for old, new in MOVED.items():
        require(f"existing section {old} becomes section {new}" in instruction
                and str(old) in prior and str(new) in later
                and sum(r["type"] == f"s. {old} renumbered as s. {new}" and r["affected_label"] == f"s. {new}"
                        and r["affecting_act"] == FINANCE for r in records) == 1, f"Check move {old}")
    return {str(k): v for k, v in MOVED.items()}


def model_words(first):
    words = {
        373: ["exceeds", "the amount of the excess", "interest reactivation cap", "at least one member"],
        390: ["aggregate net tax-interest expense", "aggregate net tax-interest income", "negative"],
        392: ["interest allowance of the group for the current period", "available in the current period",
              "less than the de minimis amount", "£2 million", "proportionately increased or reduced"],
        394: ["used", "originating period", "aggregate net tax-interest expense", "reactivation of interest"],
        396: ["basic interest allowance", "aggregate net tax-interest income", "group ratio election"],
        397: ["lower of", "30%", "fixed ratio debt cap"],
        398: ["lower of", "group ratio percentage of the aggregate tax-EBITDA", "group ratio debt cap"],
        399: ["negative or higher than 100%", "is zero", "qualifying net group-interest expense", "group-EBITDA"],
        400: ["immediately preceding", "greater than the carry-forward limit", "total disallowed amount"],
        405: ["negative, nil"],
        414: ["downward adjustments", "is nil"],
        443: ["qualifying infrastructure company", "only the de minimis provisions", "exceeds the ordinary amount",
              "nothing else in this Chapter has effect"],
    }
    for n, phrases in words.items():
        require(all(p in text(named(first.root, f"section-{n}")) for p in phrases), f"Review model s.{n}")
    return sorted(words)


def owner_clauses(source, first, incoming, sources):
    guards = basis(sources, source, incoming)
    original, at_start = evidence(source, FINANCE), evidence(first, FINANCE)
    classes, decisions = Counter(), {}
    for path in sorted(original):
        clause = path.removeprefix(FINANCE + "/")
        if not selected(clause):
            classes["reservedScope"] += 1
            continue
        a, b = unique(original, path), unique(at_start, path, DAY)
        if a is None or b is None:
            classes["noExactFirstAddress"] += 1
        elif signature(a) != signature(b):
            classes["firstTextDiffers"] += 1
        else:
            decisions[path] = "Interpretation Act 1978 s.4(b) on assent, Finance (No. 2) Act 2017 as enacted"
            classes["matched"] += 1
    guards["original"] = dict(classes)
    return guards, decisions


def inserted_clauses(owner, sources, source, incoming):
    docs = {v: document(sources, owner, v) for v in ("enacted", PRE, DAY, str(AS_OF))}
    indexes = {v: evidence(doc, owner) for v, doc in docs.items()}
    at_start, dated = indexes[DAY], indexes[str(AS_OF)]
    decisions, blocks, collisions = {}, {}, {}
    if owner == TIOPA:
        moves = check_mappings(source, docs[PRE], docs[DAY], incoming)
        model = model_words(docs[DAY])
    for n, m, key in BLOCKS[owner]:
        change = insertion_record(incoming, owner, n, m, key)
        instruction = named(source.root, f"schedule-{n}-paragraph-{m}")
        amendment = next(instruction.iter(LEG + "BlockAmendment"))
        container = named(docs[DAY].root, key)
        require("insert" in text(instruction)[:95] and container.get("RestrictStartDate") == DAY
                and container.get("IdURI") == change["affected_refs"][-1]["attributes"]["URI"],
                f"Check timing or destination at {key}")
        original = numbered(amendment)
        first = numbered(container)
        different, matched = [], []
        counts = Counter()
        for number, p1 in first.items():
            same = number in original and signature(original[number]) == signature(p1)
            (matched if same else different).append(number)
            for node in p1.iter():
                uri = node.get("IdURI", "")
                path = uri.removeprefix("http://www.legislation.gov.uk/id/")
                if path not in at_start or path not in dated:
                    continue
                if path in indexes["enacted"] or path in indexes[PRE]:
                    counts["reusedOrPreexisting"] += 1
                    collisions[path] = {"target": key, "original": path in indexes["enacted"],
                                        "before": path in indexes[PRE]}
                    continue
                if not same:
                    counts["firstTextDiffersOrAdded"] += 1
                    continue
                current = unique(dated, path, str(AS_OF))
                if unique(at_start, path, DAY) is not node or current is None:
                    counts["ambiguousOrNotDisplayed"] += 1
                    continue
                if signature(node) != signature(current):
                    counts["datedTextDiffers"] += 1
                    continue
                require(path not in decisions, f"Two insertions support {path}")
                decisions[path] = f"{FINANCE}/schedule/{n}/paragraph/{m} ({change['id']}) and Interpretation Act 1978 s.4(b)"
                counts["matched"] += 1
        require(set(original) <= set(first), f"Missing insertion at {key}")
        blocks[key] = {"insertion": change, "matched_numbers": matched, "different_or_added": different,
                       "addresses": dict(counts)}
    detail = {"blocks": blocks, "address_reuse": dict(sorted(collisions.items()))}
    if owner == TIOPA:
        detail.update(moved=moves, model_sections=model)
        require(set(map(str, model)) <= set(blocks["part-10"]["matched_numbers"]),
                "A model section differs from the original insertion")
    return detail, decisions


def apply_to_ledger(owner, decisions, emit):
    year = int(owner.split("/")[1])
    entry, = [a for a in json.loads(SERIES.read_bytes())["annual"] if a["year"] == year]
    file = (BASE / entry["receipt"]).parent / "lifecycle.jsonl.gz"
    require(digest(file) == entry["ledger_hashes"][file.name], "Lifecycle has changed")
    counts, seen = Counter(), set()
    with gzip.open(file) as lines:
        for line in lines:
            if owner.encode() not in line:
                continue
            row = json.loads(line)
            path = row["path"]
            if row["act"] != owner or path not in decisions:
                continue
            territory = row["territory"]
            require((path, territory) not in seen and territory in TERRITORIES, "Duplicate or unknown territory")
            seen.add((path, territory))
            if row["start"] != OLD:
                counts["otherPrior"] += 1
                continue
            require(row["extent_reading"] == "insidePublishedExtent"
                    and not row["whole_days"] and not row["remainder_days"], f"Check prior dates at {path}")
            emit({"act": owner, "path": path, "territory": territory, "prior": OLD,
                  "start": ["wholeStarted", DAY], "basis": decisions[path]})
            counts["resolved"] += 1
    require(len(seen) == len(decisions) * len(TERRITORIES), "Unmatched address")
    return dict(counts)


def study(work):
    sources = OfficialSources(CACHE / "official", offline=True)
    act = document(sources, FINANCE, "enacted")
    studies = {}
    with json_lines(work / "resolutions.jsonl.gz") as emit:
        for owner, size in ((FINANCE, 301), (CTA, 2202), (TIOPA, 889)):
            feed = feed_for(sources, owner)
            incoming = changes(sources, feed, owner)
            require(len(incoming) == size == feed["total_reported"], "Changed incoming effects")
            if owner == FINANCE:
                study, decisions = owner_clauses(act, document(sources, owner, DAY), incoming, sources)
            else:
                study, decisions = inserted_clauses(owner, sources, act, incoming)
            study["ledger"] = apply_to_ledger(owner, decisions, emit)
            study["effects"] = feed
            studies[owner] = study
    return {"as_of": str(AS_OF), "start": DAY, "studies": studies, "sources": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}, "in_force_denominator": None,
            "resolved": sum(v["ledger"]["resolved"] for v in studies.values())}


def manual(html):
    start = html.index('<h4 id="example-1">')
    end = html.index("</table>", html.index('<h4 id="example-3">', start)) + len("</table>")
    fragment = html[start:end]
    sha = hashlib.sha256(fragment.encode()).hexdigest()
    require(sha == "9060c722ac1bccbde7efb3fd449bcb77383215324462845b651ff348c829e898",
            "Review HMRC examples")
    tables = re.findall(r"<table>(.*?)</table>", fragment, re.DOTALL)
    values = []
    for table in tables:
        data = [re.findall(r"<td>(.*?)</td>", row, re.DOTALL) for row in re.findall(r"<tr>(.*?)</tr>", table, re.DOTALL)]
        values.append([next((int(x[1:-8]) for x in cells if re.fullmatch(r"£\d+ million", x)), None)
                       for cells in data if cells])
    require(len(values) == 4 and [v[0] for v in values] == [310, 273, 259, 300]
            and [v[-1] for v in values] == [10, 5, 5, 14]
            and values[0][3:5] == [300, 10] and values[1][5:7] == [270, 3]
            and values[2][5:10] == [270, None, 11, 10, 1]
            and values[3][3:10] == [280, 284, None, 10, 294, 280, 20]
            and "Group ratio percentage (40%) x ANTIE (GE)" in tables[3]
            and "aggregate tax-EBITDA is £700 million" in fragment, f"Check manual arithmetic {values}")
    return {"source": URL, "examples_html_sha256": sha, "units": "millions of pounds",
            "net_expense": [v[0] for v in values], "excess_debt_cap_carried": [v[-1] for v in values],
            "third_example": {"rate_percent": 40, "label_base": 300, "statutory_base": 700,
                              "label_result": 120, "printed_result": 280, "classification": "guidanceLabel"}}


def proof(inv):
    studies = inv["studies"]
    lines = ["import UKLaw.Legislation.CorporateInterest2017", "", "open UKLaw.Legislation.CorporateInterest2017",
             "open UKLaw.Interpretation.PrimaryCommencement", "",
             "example : readTiming .parliamentAct assent .commencement .statutoryDefault =",
             "    .dated .commencement assent := general_start", "",
             "example : compare firstPeriod assent = .lt := by decide +kernel"]
    for old, new in studies[TIOPA]["moved"].items():
        lines.append(f"example : lookup false {old} = lookup true {new} := move_preserves_referent _ _ (by decide)")
    for owner in (CTA, TIOPA, FINANCE):
        group = studies[owner]
        if owner == FINANCE:
            matched = str(group["original"]["matched"])
        else:
            matched = " + ".join(str(entry["addresses"]["matched"]) for entry in group["blocks"].values())
        ledger = group["ledger"]
        lines.append(f"example : ({matched}) * 4 = {ledger['resolved']} + {ledger.get('otherPrior', 0)} := by decide +kernel")
    total = " + ".join(str(entry["ledger"]["resolved"]) for entry in studies.values())
    lines.append(f"example : {total} = {inv['resolved']} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    studies = inv["studies"]
    counts = [studies[x]["ledger"]["resolved"] for x in (FINANCE, CTA, TIOPA)]
    reused = len(studies[TIOPA]["address_reuse"])
    return f"""# Corporate interest, loss relief and the Finance (No. 2) Act 2017

This review supplies a historical whole start for **{inv['resolved']:,} previously unresolved provision and territory pairs**.
The [ledger](resolutions.jsonl.gz) records the affected address, territory, former reading, start and authority.
Later effects and savings remain open. The date describes the original provision at that address or the specified insertion.

| Source of the address | Pairs assigned 16 November 2017 |
| --- | ---: |
| Selected original provisions of the Finance (No. 2) Act 2017 | {counts[0]:,} |
| Insertions into the Corporation Tax Act 2010 | {counts[1]:,} |
| Insertions into the Taxation (International and Other Provisions) Act 2010 | {counts[2]:,} |

## Two clocks and one reused number

[The 2017 Act](https://www.legislation.gov.uk/ukpga/2017/32/enacted) received Royal Assent on 16 November.
The selected provisions have the default start under [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2017-11-16).
[Schedule 4 paragraph 190](https://www.legislation.gov.uk/ukpga/2017/32/schedule/4/paragraph/190/enacted)
uses 1 April 2017 for specified accounting periods. [Schedule 5 paragraph 25](https://www.legislation.gov.uk/ukpga/2017/32/schedule/5/paragraph/25/enacted)
uses that date for worldwide group periods, with a special rule for qualifying straddling statements.
Paragraph 26 deals separately with the paragraph 11 repeals. A period starting in April can therefore
be within the rules enacted that November. Establishing commencement leaves application to a transaction open.

The official [15 November section 372](https://www.legislation.gov.uk/ukpga/2010/8/section/372/2017-11-15)
concerned regulation-making powers. The [16 November section 372](https://www.legislation.gov.uk/ukpga/2010/8/section/372/2017-11-16)
introduces the corporate interest restriction. [Schedule 5 paragraph 10](https://www.legislation.gov.uk/ukpga/2017/32/schedule/5/paragraph/10/enacted)
moved the former section to 499, renumbered eight others and repealed sections 375 and 376 with a saving for earlier orders.
It also repealed two limbs in former section 381. The [receipt](coverage.json) identifies {reused} pre-existing addresses
within the new Part. We kept them out of the additions. The original ledger continues to describe the old
referents there. Its dates cannot be transferred to the replacement wording.

## What was checked

The [reader](../../../../audit/tax_insertions_2017.py) checks the original and assent-day Act, the cited tax Acts
on both sides of the insertion date and on 11 December 2026, the historical default rule and 3,392 published
change entries. It reserves delegated or mixed scopes, including the Northern Ireland commencement interactions.
The affirmative list excludes the provisions named by all 65 commencement records on the 2017 Act.
The five timing references retained in the reviewed scopes concern earlier periods, connected transactions,
restructurings or consequential regulations. The receipt gives their text.

For a new tax address we require a specific insertion authority, a matching numbered section or paragraph
in the amendment and first edition, absence from both earlier indexes, unique full identifiers, an ordinary
UK-wide reading on both review dates and matching text of the individual provision. We compare words,
punctuation, numbered structure and mathematical expressions, normalizing layout and quotation marks.
Retrospective changes can appear even in the first dated XML. For example, the reader excludes the changed
section 378 and later-added section 454A. The original 2017 provisions use their own original and assent-day texts.

## Checking the calculation against HMRC

The [Lean model](../../../../UKLaw/Legislation/CorporateInterest2017.lean) covers the original group-level
calculation under sections 373, 390, 392, 394(2), 396–400, 405, 414 and 443. Inputs include already adjusted
figures, eligibility, the year fraction, prior available allowance and, where needed, two alternative
infrastructure calculations. It uses exact rational pounds. It does not derive company-level allocations,
all elections, previous allowance expiry, later statutory changes or tax due.

The [worked proofs](../../../../audit/CorporateInterestCases.lean) reproduce the common first year and three
second-year scenarios in [HMRC manual CFM98250]({URL}#examples). Amounts below are £ millions.

| Scenario | Interest capacity | Disallowed | Excess debt cap carried forward |
| --- | ---: | ---: | ---: |
| First year | 300 | 10 | 10 |
| Example 1 | 270 | 3 | 5 |
| Example 2 | 270 | 0 | 5 |
| Example 3 | 280 | 20 | 14 |

**Guidance discrepancy.** [Example 3]({URL}#example-3) labels the £280 million calculation as 40% of
aggregate net tax-interest expense. That base is £300 million and gives £120 million.
[Section 398(1)(a) as inserted](https://www.legislation.gov.uk/ukpga/2017/32/schedule/5/paragraph/1/enacted)
uses aggregate tax-EBITDA of £700 million here. Its result agrees with the table's £280 million.
The group EBITDA input of £710 million is inferred from £284 million and the supplied 40% ratio.
This is a label discrepancy in guidance. It adds nothing to the legislative wording register.

## Replay

The manual reader pins the examples fragment so page furniture can change independently.
With the compiled library and cached sources, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.tax_insertions_2017 --expect {OUTPUT} --output .audit-cache/tax-insertions-replay
~~~

Use the optional --collect-guide flag on an initial run to obtain the HMRC page.
The [generated checks](Checked.lean) verify the default date, moves and counts. Python checks the XML
and matches it to the ledger. The interpretation of the text remains a reviewed input.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = study(work)
        inv["guidance"] = manual(GUIDE.read_text(encoding="utf-8"))
        (work / "Checked.lean").write_text(proof(inv), encoding="utf-8")
        for path in (CASES, work / "Checked.lean"):
            subprocess.run(["lake", "env", "lean", str(path)], check=True)
        (work / "REPORT.md").write_text(report(inv), encoding="utf-8")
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
    parser.add_argument("--collect-guide", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.collect_guide:
        if args.expect:
            parser.error("Replay only reads captured sources")
        with urlopen(URL, timeout=60) as response:
            page = response.read()
        manual(page.decode())
        GUIDE.parent.mkdir(exist_ok=True, parents=True)
        GUIDE.write_bytes(page)
    print(run(args.output, args.expect)["resolved"])
