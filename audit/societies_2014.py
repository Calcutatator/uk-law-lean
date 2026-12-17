"""Check the August 2014 societies consolidation, extent and selected operative rules."""

import argparse
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import publication
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import provisions, require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ACT = "ukpga/2014/14"
PREVIOUS = "ukpga/2010/7"
APPOINTMENT = "uksi/2014/183"
CONSEQUENTIAL = "uksi/2014/1815"
ARRANGEMENTS = "uksi/2014/1822"
DAY = "2014-08-01"
BEFORE = "2014-07-31"
TITLE = "Co-operative and Community Benefit Societies Act 2014"
OLD_TITLE = "Co-operative and Community Benefit Societies and Credit Unions Act 2010"
REGS = f"{OLD_TITLE} (Consequential Amendments) Regulations 2014"
PRINT = WORK / "2014/ukpga-2014-14.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/ukpga_20140014_en.pdf"
MODEL = Path("UKLaw/Legislation/Societies2014.lean")
OUTPUT = Path("results/2026-12-11/primary-2014/societies")
DEFECT = "Schedule 3 contain provisions applying in relation to certain pre-commencement societies."
GB = ("england", "wales", "scotland")


def paragraph(node):
    return plain("".join(node.itertext()))


def clause_subset(doc):
    return {p: plain(" ".join(blocks)).replace("’", "'") for p, blocks in source_words(doc, ACT).items()
            if p.startswith(("section/1/", "section/2/", "section/3/", "section/4/", "section/150/",
                             "section/151/", "section/152/", "section/153/", "schedule/5/"))
            or p in {"section/14", "section/67/2", "section/154"}}


def dated_material(original, first, dated):
    clauses = clause_subset(original)
    require(clauses == clause_subset(first) == clause_subset(dated),
            "The original, first-day and review-day rules differ")
    checks = {
        "section/1/1/a": ("on or after 1 August 2014",),
        "section/1/1/b": ("section 150(1)", "immediately before that date was registered or treated as registered"),
        "section/2/1": ("industry, business or trade",),
        "section/2/2/a": ("shown to the satisfaction of the FCA",),
        "section/2/2/a/i": ("bona fide co-operative society",),
        "section/2/2/a/ii": ("being, or is intended to be, conducted for the benefit of the community",),
        "section/2/2/b/i": ("at least 3 members",),
        "section/2/2/b/ii": ("2 members both of which are registered societies",),
        "section/2/2/c": ("matters mentioned in section 14",),
        "section/2/2/d": ("Great Britain or the Channel Islands",),
        "section/2/3": ("making profits mainly for the payment of interest, dividends or bonuses",),
        "section/2/4": ("as a credit union", "Credit Unions Act 1979"),
        "section/3/1": ("sending the following to the FCA",),
        "section/3/1/a/i": ("secretary and 3 of its members",),
        "section/3/1/a/ii": ("both or all of its members are registered societies", "secretaries of 2"),
        "section/3/1/b": ("2 copies", "electronic means, 1 copy"),
        "section/3/2": ("If the FCA is satisfied", "requirements under this Act as to registration", "it must"),
        "section/3/2/a": ("register the society",),
        "section/3/2/b": ("an acknowledgment of registration bearing the FCA's seal",),
        "section/3/5": ("Registration vests", "property", "in trust for the society"),
        "section/3/6": ("legal proceedings pending by or against the trustees", "brought or continued"),
        "section/4/1": ("withdrawable share capital", "object of carrying on the business of banking"),
        "section/4/2": ("Section 67(2)",),
        "section/14": ("If the society is to have a common seal, provision for its custody and use.",),
        "section/67/2": ("not more than £400 in any one payment", "not more than £400 for any one depositor",
                          "not less than 2 clear days"),
        "section/150/1": ("immediately before 1 August 2014", "registered or treated as registered under the 1965 Act"),
        "section/150/2/a": ("an acknowledgement", "anything treated, immediately before 1 August 2014"),
        "section/150/2/b": ("rules or amendments", "anything treated, immediately before 1 August 2014"),
        "section/150/3": ("expressed or implied", "another enactment or an instrument or document"),
        "section/151/4": ("listed in Schedule 7 are repealed or revoked to the extent specified",),
        "section/153/1": ("extends to England and Wales and Scotland",),
        "section/153/2": ("Chapter 1 of Part 5 extends to England and Wales only",),
        "section/153/3": ("Chapter 2 of Part 5 extends to Scotland only",),
        "section/153/4": ("also extend to Northern Ireland",),
        "section/153/4/a": ("this section",),
        "section/153/4/b": ("sections 136, 147, 154 and 155",),
        "section/153/4/c": ("Schedule 5",),
        "section/153/5": ("any part of the United Kingdom to which the provision amended, repealed or revoked extends",),
        "section/153/6": ("Nothing in this section applies to section 152",),
        "schedule/5/paragraph/1": ("does not affect the continuity of the law",),
        "schedule/5/paragraph/2/2": ("subject to its context", "corresponding provision repealed", "had effect"),
        "schedule/5/paragraph/3/2": ("subject to its context", "corresponding provision of this Act", "has effect"),
        "schedule/5/paragraph/5": ("in force or effective immediately before", "corresponding provision of this Act"),
        "schedule/5/paragraph/6/1": ("in place of section 17(2) of the Interpretation Act 1978",),
        "schedule/5/paragraph/6/2": ("subject to any specific transitional provision or saving",),
        "schedule/5/paragraph/7": ("not specifically reproduced", "remains capable of having effect"),
        "schedule/5/paragraph/8/2": ("not specifically reproduced", "remains capable of having effect"),
        "schedule/5/paragraph/9": ("made, served or issued after the repeal", "subject to its context"),
    }
    for p, fragments in checks.items():
        require(all(fragment in clauses[p] for fragment in fragments), f"Review the wording at {ACT}/{p}")
    require(clauses["section/150/4"] == DEFECT, "The original Schedule 3 wording has changed")
    rule_labels = [v for v in source_words(original, ACT)["section/14"] if re.match(r"^\d+\. ", v)]
    require(rule_labels == ["1. Name", "2. Objects", "3. Registered office", "4. Membership",
                            "5. Meetings, voting, changes to rules", "6. Committees and officers",
                            "7. Maximum shareholding", "8. Borrowing powers etc", "9. Shares", "10. Audit",
                            "11. Withdrawal etc", "12. Application of profits", "13. Seal",
                            "14. Investment of society’s funds"], "The section 14 list changed")
    exclusion, = [v for v in original.root.iter(LEG + "P2") if v.get("id") == "schedule-4-paragraph-3-2"]
    require("do not apply in relation to registration as a credit union" in paragraph(exclusion)
            and "section 2 (societies that may be registered)" in paragraph(exclusion),
            "The original Credit Unions Act amendment differs")
    return clauses, rule_labels


def original_print(sources, note, original):
    links = {e.attrib["URI"].replace("http://", "https://") for e in original.root.iter(META + "Alternative")}
    require(note["url"] == PRINT_URL and PRINT_URL in links, "The official print locator changed")
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == note["sha256"], "The original print changed")
    page = subprocess.check_output(["pdftotext", "-layout", "-f", "90", "-l", "90", str(PRINT), "-"], text=True)
    words = plain(re.sub(r"pre-\s*\n\s*commencement", "pre-commencement", page))
    require(words.startswith(f"80 {TITLE} (c. 14)") and "150 Pre-commencement societies" in words
            and f"(4) {DEFECT} 151 Amendments, repeals etc" in words
            and all(f"Schedule {n} contains" in words for n in (4, 5, 6)), "The printed comparison no longer holds")
    schedule, = [v for v in original.root.iter(LEG + "Schedule") if v.get("id") == "schedule-3"]
    require("Provision for certain pre-commencement societies Section 150" in paragraph(schedule),
            "The Schedule 3 heading differs")
    return {**note, "printed_page": 80, "pdf_page": 90, "clause": ACT + "/section/150/4", "text": DEFECT,
            "comparison": ["section/151/1", "section/151/2", "section/151/3"]}


def correction_check(sources, note, editions):
    page = sources.read(f"{TNA}/{ACT}/resources")
    require(reference(page) == note, "The original-print resources page changed")
    title = page.root.find('.//*[@id="pageTitle"]')
    content = page.root.find('.//*[@id="content"]')
    require(title is not None and paragraph(title) == TITLE and content is not None,
            "The print resources belong to another Act")
    links = [node.get("href") for node in content.iter() if node.get("href", "").endswith(".pdf")]
    require(links == [PRINT_URL.removeprefix(TNA)]
            and "There are no associated documents for this legislation." in paragraph(content)
            and "Correction slips if issued will be listed separately" in paragraph(content)
            and all(not any(e.tag.endswith("}CorrectionSlip") for e in doc.root.iter()) for doc in editions),
            "Review possible correction slips for the 2014 Act")
    return {**note, "correction_slips_listed": 0}


def repeal_table(doc):
    schedule, = (v for v in doc.root.iter(LEG + "Schedule") if v.get("id") == "schedule-7")
    rows = [r for r in schedule.iter() if r.tag.endswith("}tr")]
    i, = (i for i, row in enumerate(rows) if len(row) == 2 and paragraph(row[0]) == OLD_TITLE + " (c. 7)")
    require(rows[i][0].get("rowspan") == "2" and len(rows[i + 1]) == 1
            and paragraph(rows[i][1]) == "Sections 1 and 2." and paragraph(rows[i + 1][0]) == "Section 4.",
            "The two-row repeal of the 2010 sections differs")
    require(any(len(row) == 2 and paragraph(row[0]) == "Industrial and Provident Societies Act 1965 (c. 12)"
                and paragraph(row[1]) == "The whole Act." for row in rows), "The repeal of the 1965 Act differs")


def chronology(docs, effects, clauses):
    old = docs[PREVIOUS, "enacted"]
    prior = docs[PREVIOUS, BEFORE]
    next_day = docs[PREVIOUS, DAY]
    tests = {
        "section/1/1": ("For section 1 of the Industrial and Provident Societies Act 1965",),
        "section/8/2": ("such day as the Treasury may by order appoint",),
        "section/8/3": ("must be made by statutory instrument",),
        "section/8/4": ("Sections 5 and 6 extend to Northern Ireland",),
        "section/8/6": ("Subject to subsections (4) and (5)", "Great Britain only"),
    }
    require(checked(old, PREVIOUS, tests) == checked(prior, PREVIOUS, tests), "The 2010 authority changed before appointment")
    notes = [paragraph(n) for n in next_day.root.iter(LEG + "Commentary") if paragraph(n).startswith("S. 1 ")]
    require(any("in force at 1.8.2014 by S.I. 2014/183, art. 3" in t for t in notes)
            and any("repealed (1.8.2014 immediately after" in t and "s. 154, Sch. 7" in t for t in notes)
            and "section/1/1" not in source_words(next_day, PREVIOUS), "The same-day repeal record changed")
    rules = [(APPOINTMENT, PREVIOUS, "section 8(2)", "article/3",
              f"Section 1 of the {OLD_TITLE} comes into force on 1st August 2014."),
             (CONSEQUENTIAL, PREVIOUS, "section 6", "regulation/1/2",
              f"These Regulations come into force on 1st August 2014, immediately after the {TITLE}."),
             (ARRANGEMENTS, ACT, "section 118", "article/1/2",
              f"This Order comes into force on 1st August 2014, immediately after the {REGS}.")]
    chain = {ACT + "/section/154": clauses["section/154"]}
    require(clauses["section/154"].startswith(f"This Act comes into force on 1 August 2014, immediately after section 1 of the {OLD_TITLE} ("),
            "The order of the 2014 consolidation differs")
    for item, parent, power, path, wording in rules:
        doc = docs[item, "made"]
        preamble, parents = enabling_sources(doc)
        require(parents == [parent] and power in preamble and source_words(doc, item)[path] == (wording,),
                f"Check the authority and timing of {item}")
        chain[f"{item}/{path}"] = wording
        require(not effects[item], f"Later effects recorded for {item}")
    require(all(printed_date(text) == (DAY,) for text in chain.values()), "Different dates in the August chain")
    affected = [(r["affected_label"], r["type"], r["affecting_act"], r["affecting_label"], s["day"])
                for r in effects[PREVIOUS] for s in r["stages"] if r["affected_label"] in {"s. 1", "s. 2", "s. 4"}]
    expected = [("s. 1", "coming into force", APPOINTMENT, "art. 3", DAY),
                ("s. 4", "coming into force", "uksi/2013/2936", "art. 2", "2013-12-01")]
    expected += [(f"s. {n}", "repealed", ACT, "Sch. 7", DAY) for n in (1, 2, 4)]
    require(sorted(affected) == sorted(expected), "The effects for the 2010 sections differ")
    require(not any(re.match(r"^s\. (150|151|153|154)\b", row["affected_label"])
                    or row["type"] in {"repealed", "revoked"} and row["affected_label"] == "Act"
                    for row in effects[ACT]), "Review changes to the consolidation authorities")
    return {"appointments": chain, "previous_section_1_notes": notes, "listed_2010_repeals": [1, 2, 4]}


def start_ledger(original, first, current):
    index = provisions(original)
    require(index.chapters["part/5/chapter/1"] == ("section/59", "section/60", "section/61")
            and index.chapters["part/5/chapter/2"] == ("section/62", "section/63", "section/64"),
            "The Part 5 chapter boundaries differ")
    entries = publication(original, ACT, False)
    first_day = publication(first, ACT, True)
    review = publication(current, ACT, True)
    grouped = defaultdict(list)
    for path in sorted(entries):
        kind, number, *_ = path.removeprefix(ACT + "/").split("/")
        grouped[kind, int(number)].append(path)
    require(set(grouped) == {("section", i) for i in range(1, 156)} | {("schedule", i) for i in range(1, 8)},
            "Unexpected original section or schedule inventory")
    totals = Counter()
    rows = []
    for (kind, n), paths in sorted(grouped.items()):
        extents = None
        if kind == "section" and n != 152:
            if f"section/{n}" in index.chapters["part/5/chapter/1"]:
                extents = ("england", "wales")
            elif f"section/{n}" in index.chapters["part/5/chapter/2"]:
                extents = ("scotland",)
            elif n in (136, 147, 153, 154, 155):
                extents = tuple(TERRITORIES)
            else:
                extents = GB
        elif kind == "schedule" and n in (1, 2, 3, 5):
            extents = tuple(TERRITORIES) if n == 5 else GB
        if extents is not None:
            for path in paths:
                for edition in (first_day, review):
                    version, = edition[path]
                    require(version["extent"] == extents, f"Published extent differs at {path}")
        answers = {t: ("extentUnresolved" if extents is None else DAY if t in extents else "outsideExtent")
                   for t in TERRITORIES}
        for answer in answers.values():
            totals[answer] += len(paths)
        rows.append({"kind": kind, "number": n, "addresses": paths, "original_start": answers})
    require(sum(totals.values()) == 4 * len(entries), "Missing territory rows")
    variant, = review[ACT + "/section/150/4"]
    require(variant["readings"] == ("displayedWording",) * 3 + ("outsideExtent",),
            "The GB wording in section 150(4) needs review")
    return {"roots": rows, "original_addresses": len(entries), "territory_rows": dict(totals),
            "additional_review_edition_addresses": sorted(review.keys() - entries.keys())}


def evidence(capture, sources):
    require(capture["as_of"] == str(AS_OF), "A different revision date was supplied")
    expected = {(ACT, edition) for edition in ("enacted", DAY, str(AS_OF))}
    expected |= {(PREVIOUS, edition) for edition in ("enacted", BEFORE, DAY)}
    expected |= {(item, "made") for item in (APPOINTMENT, CONSEQUENTIAL, ARRANGEMENTS)}
    require(capture["sources"].keys() == {f"{item}/{edition}" for item, edition in expected}
            and capture["changes"].keys() == {item for item, _ in expected}, "The societies source inventory differs")
    docs = {}
    for item, version in sorted(expected):
        doc = sources.document(item, version)
        require(reference(doc) == capture["sources"][f"{item}/{version}"], f"The source changed at {doc.url}")
        docs[item, version] = doc
    records = {item: changes(sources, feed, item) for item, feed in capture["changes"].items()}
    require(len(records[ACT]) == 91 and len(records[PREVIOUS]) == 10, "The primary effects require further review")
    editions = [docs[ACT, edition] for edition in ("enacted", DAY, str(AS_OF))]
    wording, labels = dated_material(*editions)
    for edition in editions:
        repeal_table(edition)
    timeline = chronology(docs, records, wording)
    print_reading = original_print(sources, capture["print"], editions[0])
    print_reading["resources"] = correction_check(sources, capture["resources"], editions)
    ledger = start_ledger(*editions)
    return {
        "as_of": str(AS_OF),
        "chronology": timeline,
        "printed_defect": print_reading,
        "matched_clause_hashes": {path: sha256(value.encode()).hexdigest() for path, value in wording.items()},
        "rules_list": labels,
        "effects": {item: len(rows) for item, rows in records.items()},
        "official_hashes": sources.used,
        "model_sha256": digest(MODEL),
        "script_sha256": digest(Path(__file__)),
    }, ledger


def proof_source(result, ledger):
    appointments = result["chronology"]["appointments"]
    dates = {key: day_term(printed_date(t)[0]) for key, t in appointments.items()}
    text = json.dumps(result["printed_defect"]["text"], ensure_ascii=False)
    lines = [f"""import UKLaw.Legislation.Societies2014

open UKLaw Std.Time UKLaw.Legislation.Societies2014

-- S.I. 2014/183 art. 3, section 154, S.I. 2014/1815 reg. 1(2), 2014/1822 art. 1(2).
private def sequenceOfStarts : List Start :=
  [⟨.sectionOneOf2010Act, {dates[APPOINTMENT + '/article/3']}, none⟩,
   ⟨.consolidation, {dates[ACT + '/section/154']}, some .sectionOneOf2010Act⟩,
   ⟨.consequentialRegulations, {dates[CONSEQUENTIAL + '/regulation/1/2']}, some .consolidation⟩,
   ⟨.arrangementsOrder, {dates[ARRANGEMENTS + '/article/1/2']}, some .consequentialRegulations⟩]

example : validSequence sequenceOfStarts = true ∧
    validSequence sequenceOfStarts.reverse = false ∧
    validSequence (sequenceOfStarts.map (fun r => {{r with follows := none}})) = false ∧
    sectionOne2010InForce .wales .sectionOneOf2010Act = true ∧
    sectionOne2010InForce .northernIreland .sectionOneOf2010Act = false ∧
    sectionOne2010InForce .wales .consolidation = false ∧
    lastStageOn {day_term(BEFORE)} = .beforeAppointment ∧
    lastStageOn consolidationDay = .arrangementsOrder := by decide +kernel

example : generalContinuation .established .established .established .ruledOut = .established ∧
    generalContinuation .established .established .established .established = .ruledOut ∧
    recognisedEarlierRecord .established .ruledOut .established = .established ∧
    readCorrespondingReference (.toNewProvisionForEarlierMatter .established)
      .established .established .ruledOut = .established ∧
    readCorrespondingReference (.toRepealedEnactmentInLaterDocument .ruledOut)
      .established .established .ruledOut = .ruledOut ∧
    unreproducedSaving .established .ruledOut .unverified = .unverified := by decide +kernel

private def rulesWithoutSeal : RulesEvidence :=
  ⟨.established, .established, .established, .established, .established,
   .established, .established, .established, .established, .established,
   .established, .established, .ruledOut, .ruledOut, .established⟩

private def ordinary : Application :=
  ⟨.communityBenefit .established, .established, 2, .established, rulesWithoutSeal, .established⟩

example : ordinary.sectionTwoConditions = .established ∧
    Application.sectionTwoConditions {{ordinary with bothRegistered := .unverified}} = .unverified ∧
    RulesEvidence.meetsSection14 {{rulesWithoutSeal with willHaveSeal := .established}} = .ruledOut ∧
    ordinaryApplicationDelivered .established .ruledOut .established .established true 1 = .established ∧
    ordinaryApplicationDelivered .established .ruledOut .ruledOut .established true 1 = .ruledOut ∧
    ordinaryDuties .established = .established [.register, .giveSealedAcknowledgement] ∧
    ordinaryDuties .unverified = .needsEvidence .subjectMatter ∧
    propertyVests .established .ruledOut = .ruledOut ∧
    proceedingsByOrAgainstSociety .established .established = .established ∧
    depositException 40000 40000 2 = true ∧ depositException 40000 40001 2 = false ∧
    depositException 40000 40000 1 = false ∧ bankingBar .established .unverified = .unverified := by decide +kernel

private def printedSection150_4 : String := {text}

-- Text identity is machine checked. The grammatical assessment is editorial.
example : printedSection150_4.startsWith "Schedule 3 contain provisions" = true ∧
    printedSection150_4.startsWith "Schedule 3 contains provisions" = false := by decide +kernel

-- One independent result per original root and territory. Its original addresses
-- are listed in starts.json. Dated-only additions are excluded.
"""]
    options = {DAY: ".established consolidationDay", "extentUnresolved": ".needsEvidence .territorialExtent",
               "outsideExtent": ".outsideRule"}
    for row in ledger["roots"]:
        term = f"(.{row['kind']}Number {row['number']})"
        tests = [f"originalStart {term} .{t} = {options[status]}" for t, status in row["original_start"].items()]
        lines.append("example : " + " ∧\n    ".join(tests) + " := by decide +kernel\n")
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true", help="Acquire missing original official documents")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download, timeout=40)
    result, ledger = evidence(json.loads(args.capture.read_bytes()), sources)
    result["capture_sha256"] = digest(args.capture)
    args.output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(proof_source(result, ledger), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.Societies2014"], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        manifest_write(draft / "starts.json", ledger)
        result["proof_sha256"] = digest(proof)
        result["starts_sha256"] = digest(draft / "starts.json")
        result["original_addresses"] = ledger["original_addresses"]
        result["territory_rows"] = ledger["territory_rows"]
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The societies replay differs")
        manifest_write(draft / "sources.json", result)
        for file in ("Checked.lean", "starts.json", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"Checked {len(ledger['roots'])} original roots, {ledger['original_addresses']} addresses and {len(result['matched_clause_hashes'])} clauses.")
    print(json.dumps(ledger["territory_rows"], indent=2))


if __name__ == "__main__":
    main()
