"""Replay Northern Ireland's express recordkeeping savings through three revocations."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .clml_bulk import document_record
from .collect_effects import collect_feed
from .local_act_prints import download_pdf
from .ni_chronological_tables import WORK, capture_page, page_rows
from .ni_table_identity import HEALTH, HEALTH_REVOKER, SNAPSHOT
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, TNA, OfficialSources

OUTPUT = SNAPSHOT / "recordkeeping"
MODEL = Path("UKLaw/Legislation/NorthernIrelandRecordkeeping.lean")
INTERPRETATION = "apni/1954/33"
ORDER = "nisi/1978/1039"
FIRST, AMEND92, EXTENSION = "nisr/1990/374", "nisr/1992/61", "nisr/1993/41"
SECOND, AMEND99 = "nisr/1995/51", "nisr/1999/36"
TRANSFER, FEES, SCOPE = "nisr/1999/150", "nisr/1996/14", "nisr/1998/67"
CHANGED = (FIRST, AMEND92, EXTENSION, SECOND, AMEND99, HEALTH, HEALTH_REVOKER)
PAGES = {FIRST: (1, 2, 6, 7, 12), AMEND92: (1,), EXTENSION: (1, 3), SECOND: (1, 2, 8, 9, 12, 13, 29)}
TABLES = {FIRST: 68, AMEND92: 70, EXTENSION: 71, SECOND: 73, AMEND99: 77}


def read_print(doc, item, download):
    _, year, number = item.split("/")
    filename = f"nisr_{year}{int(number):04d}_en.pdf"
    url = f"{TNA}/{item}/pdfs/{filename}"
    require(url in {u.replace("http://", "https://") for u in document_record(doc.root, AS_OF)["pdf_links"]},
            f"Official registration does not link to {url}")
    path = WORK / filename
    if download and not path.is_file():
        download_pdf(url, path, OfficialSources(CACHE / "official"))
    pages = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True).split("\f")
    selected = {i: plain(pages[i - 1]) for i in PAGES[item]}
    require(f"{year} No. {number}" in selected[1] and "Control of Substances Hazardous to Health" in selected[1],
            f"Print number or subject changed at {url}")
    return {"url": url, "sha256": digest(path), "pages": list(PAGES[item])}, selected


def anchors(sources, download):
    originals = {item: sources.document(item, "made") for item in (*CHANGED, FEES, SCOPE, TRANSFER)}
    dated = {i: sources.document(i, str(AS_OF)) for i in (HEALTH_REVOKER, INTERPRETATION, ORDER)}
    dated[HEALTH] = sources.document(HEALTH, "2003-02-27")
    prints = {i: read_print(originals[i], i, download) for i in PAGES}
    feeds = {i: collect_feed(sources, f"/changes/affected/{i}/data.feed") for i in (*CHANGED, TRANSFER)}
    tables = {}
    for item, number in TABLES.items():
        path = capture_page(WORK, str(number)) if download else WORK / f"{number}.html"
        receipt, rows = page_rows(path)
        _, y, n = item.split("/")
        row, = (r for r in rows if r["year"] == int(y) and r["number"] == n)
        target = "1995 No. 51" if item in (FIRST, AMEND92, EXTENSION) else "2000 No. 120"
        require("Control of Substances Hazardous to Health" in row["title"]
                and any(re.fullmatch(r"- rev\. with savings? " + re.escape(target), s) for s in row["notes"]),
                f"Chronological table changed at {item}")
        tables[item] = {"page": receipt, "row": row}
    capture = {"audit_day": str(AS_OF), "original": {i: reference(doc) for i, doc in originals.items()},
               "dated": {i: reference(doc) for i, doc in dated.items()},
               "prints": {i: link for i, (link, _) in prints.items()}, "changes": feeds, "tables": tables}
    return capture, originals, dated, {i: p for i, (_, p) in prints.items()}


def extract_periods(text):
    return [5 if years == "five" else int(years) for years in re.findall(r"\b(five|\d+) years\b", text)]


def one_start(text):
    match = re.search(r"shall come into operation on (\d{1,2})\s*(st|nd|rd|th) ([A-Za-z]+) (\d{4})\.", text)
    require(match is not None, "Missing operative start day")
    d, suffix, month, y = match.groups()
    day, = printed_date(f"{d}{suffix} {month} {y}")
    return day


def amendment_periods(text):
    # The embedded text layer reads 1O for 10. Printed page 155 was checked visually.
    match = re.search(r'7\. In regulations 1[0O]\(3\)\(a\) and 11\s*\(3\)\s*for the words "(\d+) years" '
                      r'there shall be substituted "(\d+) years" in both places', text)
    require(match is not None, "The 1993 substitution must identify both retention provisions")
    return [int(n) for n in match.groups()]


def early_rules(pages):
    first, second = pages[FIRST], pages[SECOND]
    starts = {FIRST: one_start(first[2]), EXTENSION: one_start(pages[EXTENSION][1]), SECOND: one_start(second[2])}
    require("At the end of regulation 4" in pages[AMEND92][1]
            and "For Schedule 1" in pages[AMEND92][1] and "Schedule 2 to the principal Regulations" in pages[AMEND92][1]
            and "1990 No. 374" in pages[AMEND92][1] and "1990 No. 374" in pages[EXTENSION][1],
            "Unreviewed early amendment to the 1990 Regulations")
    old, new = amendment_periods(pages[EXTENSION][3])
    periods = {}
    for item, control, monitoring, surveillance, expected in (
        (FIRST, first[6], first[7], first[7], old), (SECOND, second[8], second[8], second[9], new)
    ):
        control = control.split("Monitoring exposure at the workplace")[0]
        monitoring = monitoring.split("Monitoring exposure at the workplace")[-1].split("Health surveillance")[0]
        surveillance = surveillance.split("Health surveillance")[-1].split("(4) Where an employer")[0]
        require("a suitable summary thereof shall be kept available" in control and "from the date on which it was made" in control
                and "identifiable employees" in monitoring and "in any other case" in monitoring
                and "suitable summary" in monitoring and "from the date" not in monitoring
                and "record or a copy thereof" in surveillance and "from the date of the last entry made in it" in surveillance,
                f"Different record forms or retention anchors for {item}")
        durations = extract_periods(control) + extract_periods(monitoring) + extract_periods(surveillance)
        require(durations == [5, expected, 5, expected], f"Different original durations in {item}")
        periods[item] = durations
    require(old == 30 and new == 40 and extract_periods(second[29]) == [10, 40]
            and second[29].count("following the last known exposure") == 2, "Different amendment or list duration")
    require("The following Regulations are revoked" in second[12] and "S.R. 1982 No. 273" in second[12]
            and all(s in second[13].replace("i993", "1993") for s in
                    ("1990 No. 374", "1992 No. 61", "1993 No. 41", "revoked by paragraph (3)",
                     "in the same manner and for the same period", "Department may approve",
                     "at a place or in a form other than", "Sealed with the Official Seal")),
            "The 1995 revocations or saving changed")
    return {"starts": starts, "substitution": [old, new], "periods": periods,
            "list_periods": extract_periods(second[29])}


def comparison(doc, dated, item, tests):
    original = checked(doc, item, tests)
    require(checked(dated, item, tests) == original, f"Current or final text differs for {item}")
    require(dated.root.get("RestrictExtent") == "N.I.", f"Unexpected territory in {item}")
    return original


def revocation_footnote(doc, path, citation):
    clause, = (n for n in doc.root.iter() if n.get("id") == path.replace("/", "-"))
    link, = clause.iter(LEG + "FootnoteRef")
    note, = (n for n in doc.root.iter(LEG + "Footnote") if n.get("id") == link.get("Ref"))
    require(plain(" ".join(note.itertext())) == citation, f"Different revocation citation at {path}")


def modern_rules(originals, dated):
    clauses, periods, starts = {}, {}, {}
    for item in (HEALTH, HEALTH_REVOKER):
        doc = originals[item]
        preamble = plain(" ".join(doc.root.find(".//" + LEG + "SecondaryPrelims").itertext()))
        require(all(fragment in preamble for fragment in ("17(1)", "15", "Schedule 3 to",
                    "Health and Safety at Work (Northern Ireland) Order 1978")), f"Different enabling Order at {item}")
        monitor = "regulation/10/3" if item == HEALTH else "regulation/10/5"
        tests = {
            "regulation/1": ("shall come into operation on",),
            "regulation/9/4": ("record or a suitable summary", "from the date on which it was made"),
            monitor: ("record or a suitable summary",),
            monitor + "/a": ("representative of the personal exposures of identifiable employees", "at least"),
            monitor + "/b": ("in any other case", "at least"),
            "regulation/11/3": ("record or a copy thereof", "in a suitable form", "from the date of the last entry"),
            "regulation/18/2": ("Any record or register required to be kept", "in the same manner and for the same period",
                                "as if these Regulations had not been made", "the Executive may approve",
                                "at a place or in a form other than"),
        }
        if item == HEALTH:
            tests.update({
                "regulation/18/1": ("The following Regulations are revoked",),
                "regulation/18/1/a": ("Control of Substances Hazardous to Health Regulations (Northern Ireland) 1995",),
                "regulation/18/1/b": ("Control of Substances Hazardous to Health (Amendment) Regulations (Northern Ireland) 1999",),
                "schedule/3/paragraph/11/1": ("shall keep a list of employees",),
                "schedule/3/paragraph/11/2": ("Subject to sub-paragraph (3)", "at least", "following the last known exposure"),
                "schedule/3/paragraph/11/3": ("following the last known exposure",),
            })
            revocation_footnote(doc, "regulation/18/1/a", "S.R. 1995 No. 51")
            revocation_footnote(doc, "regulation/18/1/b", "S.R. 1999 No. 36")
        else:
            tests.update({
                "regulation/18/1": ("Control of Substances Hazardous to Health Regulations (Northern Ireland) 2000 are hereby revoked",),
                "schedule/3/paragraph/4/1": ("shall keep a list of employees",),
                "schedule/3/paragraph/4/3": ("list or a copy thereof", "at least", "from the date of the last entry"),
            })
            revocation_footnote(doc, "regulation/18/1", "S.R. 2000 No. 120")
        reading = comparison(doc, dated[item], item, tests)
        require(("from the date of the last entry made in it." in reading[monitor]) == (item == HEALTH_REVOKER),
                "The old and new monitoring clocks require further review")
        paths = ["regulation/9/4", monitor + "/a", monitor + "/b", "regulation/11/3"]
        paths += (["schedule/3/paragraph/11/2", "schedule/3/paragraph/11/3"] if item == HEALTH
                  else ["schedule/3/paragraph/4/3"])
        periods[item] = [extract_periods(reading[k])[0] for k in paths]
        require(periods[item] == [5, 40, 5, 40] + ([10, 40] if item == HEALTH else [40]), "Unexpected periods")
        starts[item] = one_start(reading["regulation/1"])
        clauses[item] = reading
    require(dated[HEALTH].root.get("RestrictStartDate") == starts[HEALTH]
            and dated[HEALTH].root.get("RestrictEndDate") == starts[HEALTH_REVOKER], "Unexpected dated interval")
    return {"starts": starts, "periods": periods, "text": clauses}


def other_authorities(originals, dated):
    result = {
        ORDER: checked(dated[ORDER], ORDER, {
            "article/2/1": ("The Interpretation Act (Northern Ireland) 1954", "Measure of the Northern Ireland Assembly"),
            "article/17/1": ("health and safety regulations",),
            "article/17/2": ("purposes mentioned in Schedule 3",),
            "schedule/3/paragraph/15": ("keeping and preservation of records",),
        }),
        INTERPRETATION: checked(dated[INTERPRETATION], INTERPRETATION, {
            "section/1/b": ("an Act or a statutory instrument",),
            "section/1/d": ("an instrument made under an Act",),
            "section/2/1": ("unless a contrary intention appears",),
            "section/14/2": ("immediately on the expiration of the day before that particular day",),
            "section/39/2": ("that day shall not be included in the period",),
            "section/39/4": ("Sunday or a public holiday",),
            "section/39/6/c": ("calendar month",),
            "section/39/6/d": ("period of twelve months",),
        }),
        TRANSFER: checked(originals[TRANSFER], TRANSFER, {
            "regulation/1/1": ("shall come into operation on",),
            "regulation/2": ("subject to the modifications",),
            "regulation/3": ("approval", "in force immediately before", "continue in force"),
        }),
        FEES: checked(originals[FEES], FEES, {
            "regulation/3/1": ("A fee shall be payable", "column 1 of Schedule 1"),
            "schedule/1": ("Regulation 11 of the Control of Substances Hazardous to Health Regulations (Northern Ireland) 1995",),
        }),
        AMEND99: checked(originals[AMEND99], AMEND99, {
            "regulation/2/1": ("1995 shall be amended in accordance with paragraphs (2) to (4)",),
            "regulation/2/2": ("In Schedule 1",), "regulation/2/3": ("For Schedule 2",), "regulation/2/4": ("In Schedule 8",),
        }),
        SCOPE: checked(originals[SCOPE], SCOPE, {"regulation/2": ("Regulation 5(1)(d)", "is hereby revoked")}),
    }
    text = plain(" ".join(originals[TRANSFER].root.itertext()))
    section = text.split("Control of Substances Hazardous to Health Regulations (Northern Ireland) 1995 S.R. 1995 No. 51 ")[1]
    authority = section.split("Chemicals (Hazard Information")[0].strip()
    require("the Executive” means the Health and Safety Executive for Northern Ireland" in authority
            and "14 and 17(4)" in authority and "there shall be substituted references to “the Executive”" in authority,
            "The approval authority transferred under a different provision")
    result[TRANSFER]["schedule_applicable_entry"] = authority
    return result


def verify_ending(row, expected_day):
    require(row["affected_act"] == HEALTH and row["type"] == "revoked" and row["affected_label"] == "Regulations"
            and row["affecting_act"] == HEALTH_REVOKER
            and row["affecting_path"] == f"{HEALTH_REVOKER}/regulation/18/1"
            and [ref["path"] for ref in row["savings"]] == [f"{HEALTH_REVOKER}/regulation/18/2"]
            and [stage["day"] for stage in row["stages"]] == [expected_day],
            "Unexpected revocation, savings scope or date for S.R. 2000/120")


def verify_1995_changes(rows, transfer_day):
    # The fee schedule cross-reference to reg 11 is distinct from a change
    # to the retention duty in reg 11(3). The authority transfer reached
    # reg 17(4), but did not change the duration or the person keeping the record.
    by_authority = {
        SCOPE: ["reg. 5(1)(d)"], FEES: ["reg. 11"], AMEND99: ["Sch. 1", "Sch. 2", "Sch. 8"],
        TRANSFER: ["reg. 2(1)", "reg. 11(4)", "reg. 11(11)", "reg. 11(13)", "reg. 14", "reg. 17(4)",
                   "Sch. 1 footnote 1", "Sch. 2 Note 4", "Sch. 9 para. 3(1)", "Sch. 9 para. 8(4)(e)",
                   "Sch. 9 para. 12(1)", "Sch. 9 para. 12(4)(5)", "Sch. 9 para. 13(1)", "Sch. 9 para. 14"],
    }
    recorded = Counter((r["affecting_act"], r["affected_label"]) for r in rows)
    require(recorded == Counter((item, label) for item, labels in by_authority.items() for label in labels),
            "Further changes to the 1995 Regulations require review")
    authority, = (r for r in rows if r["affected_label"] == "reg. 17(4)")
    require(authority["type"] == "words substituted" and authority["affecting_label"] == "reg. 2 Sch."
            and [s["day"] for s in authority["stages"]] == [transfer_day],
            "The 1999 approval authority changed")
    return authority


def verified_effects(sources, capture, starts):
    rows = {item: changes(sources, feed, item) for item, feed in capture["changes"].items()}
    require(all(not rows[i] for i in (FIRST, AMEND92, EXTENSION, AMEND99, TRANSFER)), "Earlier feed needs fresh review")
    authority = verify_1995_changes(rows[SECOND], starts[TRANSFER])
    for item in (HEALTH, HEALTH_REVOKER):
        start_rows = [r for r in rows[item] if r["type"] == "coming into force"]
        list_para = 11 if item == HEALTH else 4
        expected = {"reg. 1", "reg. 9", "reg. 10", "reg. 11", "reg. 18", f"Sch. 3 Pt. 1 para. {list_para}"}
        require(expected <= {r["affected_label"] for r in start_rows}
                and all(r["affecting_act"] == item and r["affecting_label"] == "reg. 1"
                        and [s["day"] for s in r["stages"]] == [starts[item]] for r in start_rows),
                f"Different commencement information at {item}")
    ending, = (row for row in rows[HEALTH] if row["type"] == "revoked")
    verify_ending(ending, starts[HEALTH_REVOKER])
    other_old = [r for r in rows[HEALTH] if r["type"] not in ("revoked", "coming into force")]
    require([(r["affected_label"], r["affecting_act"]) for r in other_old] == [("Sch. 3 para. 12(5)", "nisr/2001/295")],
            "An additional change predates the 2003 replacement")
    # The 2005 edit to reg 9(1) is separate from the record duty in reg 9(4).
    for r in rows[HEALTH_REVOKER]:
        if r["type"] == "coming into force":
            continue
        label = r["affected_label"]
        require((label == "reg. 9(1)" and r["affecting_act"] == "nisr/2005/165")
                or re.match(r"^(?:reg\. (?:2|3|4|5|6|7|12|13|15)\(|Sch\. (?:1|2|2A|7)\b)", label),
                f"Review a further change to the 2003 Regulations at {label}")
    return {"feed_counts": {i: len(r) for i, r in rows.items()}, "whole_revocation_with_saving": ending,
            "early_revocations_in_tables_but_absent_from_feeds": list(TABLES),
            "approval_authority_change": authority}


def evidence(download, pin):
    sources = OfficialSources(CACHE / "official", offline=not download)
    capture, originals, dated, pp = anchors(sources, download)
    require(pin is None or pin == capture, "The official source captures differ from the pinned receipt")
    early, modern = early_rules(pp), modern_rules(originals, dated)
    controls = other_authorities(originals, dated)
    starts = early["starts"] | modern["starts"] | {TRANSFER: one_start(controls[TRANSFER]["regulation/1/1"])}
    result = {"audit_day": str(AS_OF), "starts": starts, "early": early, "modern": modern,
              "other_authorities": controls, "changes": verified_effects(sources, capture, starts),
              "official_xml_and_feeds": sources.used, "model_sha256": digest(MODEL),
              "checker_sha256": digest(Path(__file__))}
    return capture, result


def term_examples(result):
    rows = []
    for item, edition in ((FIRST, "sr1990"), (SECOND, "sr1995"), (HEALTH, "sr2000"), (HEALTH_REVOKER, "sr2003")):
        durations = (result["early"]["periods"] | result["modern"]["periods"])[item]
        if item == SECOND:
            durations = durations + result["early"]["list_periods"]
        monitoring = ".lastEntry" if item == HEALTH_REVOKER else ".noExpressStart"
        assignments = [(".examinationsTestsAndRepairs", ".made", ".recordOrSuitableSummary", True),
                       ("(.monitoring .established)", monitoring, ".recordOrSuitableSummary", True),
                       ("(.monitoring .ruledOut)", monitoring, ".recordOrSuitableSummary", True),
                       (".healthSurveillance", ".lastEntry", ".recordOrCopyInSuitableForm", True)]
        if item in (SECOND, HEALTH):
            assignments += [("(.employeeList .ruledOut)", ".lastKnownExposure", ".list", True),
                            ("(.employeeList .established)", ".lastKnownExposure", ".list", False)]
        if item == HEALTH_REVOKER:
            assignments += [("(.employeeList .unverified)", ".lastEntry", ".recordOrCopyInSuitableForm", True)]
        for (kind, clock, manner, minimum), years in zip(assignments, durations, strict=True):
            rows.append(f"example : terms .{edition} {kind} false = "
                        f".established ⟨{years}, {clock}, {manner}, {str(minimum).lower()}⟩ := by decide +kernel")
    return "\n".join(rows)


def proof_source(result):
    starts = result["starts"]
    boundaries = []
    for item, edition in ((FIRST, "sr1990"), (SECOND, "sr1995"), (HEALTH, "sr2000"), (HEALTH_REVOKER, "sr2003")):
        start = day_term(starts[item])
        boundaries.append(f"example : start .{edition} .established = .established (.beginningOfDay {start}) ∧\n"
                          f"    editionOn {start} = .established .{edition} := by decide +kernel")
    old, new = result["early"]["substitution"]
    return f"""import UKLaw.Legislation.NorthernIrelandRecordkeeping

open UKLaw Std.Time UKLaw.Legislation.NorthernIrelandRecordkeeping

{chr(10).join(boundaries)}

example : extensionFrom = {day_term(starts[EXTENSION])} ∧
    executiveFrom = {day_term(starts[TRANSFER])} ∧
    checkedTo = {day_term(result["audit_day"])} := by decide +kernel

{term_examples(result)}

private def health (day : PlainDate) : Record :=
  {{ firstRequired := day, kind := .healthSurveillance, requiredUnderOriginal := .established,
    displaced := .ruledOut, lastEntry := some day }}

private def beforeExtension := health (extensionFrom.addDays (-1))
private def earliestAmended := health extensionFrom
private def first2000 := health Edition.sr2000.firstDay
private def last2000 := health (Edition.sr2003.firstDay.addDays (-1))
private def held (r : Record) (d : PlainDate) := ordinaryPeriodCovers r d .established
private def yearsAt (r : Record) (d : PlainDate) := (governingRule r d).map (·.originalTerms.years)

example : yearsAt beforeExtension beforeExtension.firstRequired = .established {old} ∧
    yearsAt beforeExtension checkedTo = .needsEvidence .transitionalRegulations ∧
    yearsAt {{ beforeExtension with amendmentAppliesToExistingDuty := .established }} checkedTo = .established {new} ∧
    yearsAt earliestAmended checkedTo = .established {new} ∧
    yearsAt {{ earliestAmended with kind := .monitoring .established }} checkedTo = .established {new} ∧
    yearsAt {{ earliestAmended with kind := .monitoring .ruledOut }} checkedTo = .established 5 :=
  by decide +kernel

example : (governingRule earliestAmended checkedTo).map (·.via) =
      .established [.regulation17of1995, .regulation18of2000, .regulation18of2003] ∧
    held earliestAmended checkedTo = .established true ∧
    held (health Edition.sr1995.firstDay) checkedTo = .established true ∧
    held first2000 checkedTo = .established true ∧
    held last2000 checkedTo = .established true ∧
    held {{ last2000 with lastEntry := some Edition.sr2003.firstDay }} checkedTo =
      .needsEvidence .transitionalRegulations := by decide +kernel

example : (governingRule first2000 first2000.firstRequired).map (·.via) = .established [] ∧
    (governingRule first2000 Edition.sr2003.firstDay).map (·.via) = .established [.regulation18of2003] ∧
    (governingRule first2000 checkedTo).andThen (fun o => ordinaryLastDay o .established) =
      .established ⟨2040, 6, 1, by decide +kernel⟩ ∧
    (governingRule (health Edition.sr2003.firstDay) checkedTo).map (·.via) = .established [] :=
  by decide +kernel

private def five : Record :=
  {{ first2000 with kind := .examinationsTestsAndRepairs, made := some first2000.firstRequired }}
private def fifth : PlainDate := ⟨2005, 6, 1, by decide +kernel⟩
private def leap : PlainDate := ⟨2004, 2, 29, by decide +kernel⟩

example : held five fifth = .established true ∧
    held five (fifth.addDays 1) = .established false ∧
    held {{ five with firstRequired := leap, made := some leap }} checkedTo = .needsEvidence .anniversaryDate ∧
    held {{ five with made := none }} checkedTo = .needsEvidence .documentDate ∧
    held {{ first2000 with kind := .monitoring .established }} checkedTo = .needsEvidence .referenceContext ∧
    held {{ first2000 with kind := .monitoring .unverified }} checkedTo = .needsEvidence .subjectMatter ∧
    held {{ health Edition.sr2003.firstDay with kind := .monitoring .established }} checkedTo = .established true :=
  by decide +kernel

private def formerList (special : Finding) : Record :=
  {{ first2000 with
    kind := .employeeList special
    lastKnownExposure := some first2000.firstRequired
    employeeListCountsAsRecordOrRegister := .established }}

example : held (formerList .established) checkedTo = .established true ∧
    held (formerList .ruledOut) checkedTo = .established false ∧
    held (formerList .unverified) checkedTo = .needsEvidence .subjectMatter ∧
    held {{ first2000 with requiredUnderOriginal := .unverified }} checkedTo = .needsEvidence .accruedMatter ∧
    held {{ formerList .ruledOut with employeeListCountsAsRecordOrRegister := .unverified }} checkedTo =
      .needsEvidence .transitionalRegulations ∧
    held {{ first2000 with displaced := .established }} checkedTo = .displaced ∧
    held first2000 (checkedTo.addDays 1) = .needsEvidence .subsequentMatter := by decide +kernel

private def approver (d : PlainDate) :=
  (governingRule earliestAmended d).map (fun o => variationAuthority o d)
private def moveOnly : Storage := ⟨.ruledOut, .established, .established, .ruledOut, .established⟩

example : approver (executiveFrom.addDays (-1)) = .established (some .department) ∧
    approver executiveFrom = .established (some .executive) ∧
    approvalAtTransfer .established .established = .established ∧
    approvalAtTransfer .established .unverified = .unverified ∧
    storageUnderSaving first2000 first2000.firstRequired moveOnly = .outsideRule ∧
    storageUnderSaving first2000 checkedTo moveOnly = .established .established ∧
    storageUnderSaving first2000 checkedTo {{ moveOnly with originalForm := .ruledOut }} =
      .established .ruledOut ∧
    storageUnderSaving first2000 checkedTo {{ moveOnly with placeApproved := .unverified }} =
      .established .unverified := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--download", action="store_true", help="Retrieve missing official sources with the shared rate limit")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    require(args.capture.is_file() or args.expect is None, "An expected result requires a pinned capture")
    capture, result = evidence(args.download, json.loads(args.capture.read_bytes()) if args.capture.is_file() else None)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandRecordkeeping"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Different recordkeeping replay")
    manifest_write(args.output / "capture.json", capture)
    manifest_write(args.output / "sources.json", result)
    print("Verified the recordkeeping periods, amendment, authority transfer and successive express savings.")


if __name__ == "__main__":
    main()
