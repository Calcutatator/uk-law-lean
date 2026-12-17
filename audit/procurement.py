"""Verify the Procurement Act regime, reporting and publication rules."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, order_extent, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import Timing, citation_and_qualifier, require, text
from .sources import CACHE, LEG, OfficialSources

ACT = "ukpga/2023/54"
TRANSITION = "uksi/2024/716"
TRANSITION_AMENDMENT = "uksi/2024/959"
PAYMENTS = "uksi/2025/1316"
PLATFORM = "uksi/2026/360"
DEFERRAL = "uksi/2026/746"
PUBLIC_CONTRACTS = "uksi/2015/102"
OUTPUT = Path("results/2026-12-11/primary-2023")
INPUTS = WORK / "2023" / "procurement"
MODEL = Path("UKLaw/Legislation/Procurement.lean")


def reconciled_appointment_edition(sources, original, changes):
    """Rebuild the appointment as changed before its originally stated date."""
    timing = "regulation/2/2"
    relevant = [row for row in changes if not re.match(r"^reg\. (?:3|5|7|8)\b", row["affected_label"])]
    expected = {
        ("reg. 2(2)", "reg. 2(2)", "words substituted"),
        ("reg. 2(7)(a)", "Sch. heading", "words substituted"),
        ("reg. 2(7)(b)", "Sch.", "words inserted"),
        ("reg. 2(7)(c)", "Sch.", "word substituted"),
    }
    if (len(relevant) != len(expected) or any(row["affecting_act"] != TRANSITION_AMENDMENT for row in relevant)
            or {(row["affecting_label"], row["affected_label"], row["type"]) for row in relevant} != expected):
        return None

    amender = sources.document(TRANSITION_AMENDMENT, "made")
    revised = sources.document(TRANSITION, str(AS_OF))
    old_day, revised_day = "28th October 2024", "24th February 2025"
    substitution = f'for “{old_day}” substitute “{revised_day}”'
    checked(amender, TRANSITION_AMENDMENT, {
        "regulation/1/2": ("come into force on 17th September 2024",),
        timing: (substitution,),
        "regulation/2/7/a": (substitution,),
        "regulation/2/7/b": ("after the entry relating to section 92, insert",),
        "regulation/2/7/c": ('in the entry relating to section 111, for “111” substitute “110”',),
    })
    insertion, = (node for node in amender.root.iter(LEG + "P3") if node.get("id") == "regulation-2-7-b")
    added, = (text(node) for block in insertion.iter(LEG + "BlockAmendment") for node in block.iter(LEG + "Text"))
    require(added == "Section 93 (pipeline notices).", "The Procurement schedule insertion has changed")

    before, after = (source_words(capture, TRANSITION) for capture in (original, revised))
    primary = {"regulation/1", "regulation/2"}
    before_provisions, after_provisions = ({p: w for p, w in words.items() if "/".join(p.split("/")[:2]) in primary}
                                          for words in (before, after))
    require(before_provisions[timing] == (f"The provisions of the Act set out in the Schedule come into force on {old_day}.",),
            "The original Procurement appointment wording changed")
    before_provisions[timing] = (before_provisions[timing][0].replace(old_day, revised_day),)
    require(before_provisions == after_provisions, "The revised Procurement appointment clauses have changed")
    schedule = list(before["schedule"])
    schedule.insert(schedule.index("Section 92 (trade disputes).") + 1, added)
    old_entry = "Section 111 (guidance following procurement investigations)."
    schedule[schedule.index(old_entry)] = old_entry.replace("111", "110", 1)
    require(tuple(schedule) == after["schedule"], "The revised Procurement commencement schedule has changed")
    for capture, day in ((original, old_day), (revised, revised_day)):
        heading, = capture.root.iter(LEG + "Schedule")
        require(text(heading.find(f"./{LEG}TitleBlock/{LEG}Title")) ==
                f"Provisions of the Procurement Act 2023 coming into force on {day}"
                and text(heading.find(LEG + "Reference")) == "Regulation 2(2)",
                "The Procurement commencement schedule heading or reference has changed")
    return reference(revised)


def transition_appointments(order):
    relative = "regulation/2/1"
    require("“the Act” means the Procurement Act 2023;" in order.at("regulation/1/3"),
            "The Procurement appointment's reference to the Act has changed")
    require(order.at(relative) == "Subsections (2), (3) and (4) of section 115 of the Act come into force "
            "the day after the day on which these Regulations are made.", "The Procurement section 115 appointment changed")
    area = order_extent(order.words)
    timing = order.timing("regulation/2/2", "The provisions of the Act set out in the Schedule come into force on ")
    day_after_making = Timing((order.made + timedelta(days=1)).isoformat(), "dayAfterMaking", relative)
    rows = [order.appointment(relative, day_after_making, ["section 115(2), (3) and (4)"], territories=area)]
    for line in order.words["schedule"]:
        citation, tail = citation_and_qualifier(line.removeprefix("In "), index=order.index)
        if line.startswith("In "):
            require(re.fullmatch(r"section [0-9]+", citation, re.IGNORECASE) and re.match(r"^subsections? \(", tail),
                    f"The Procurement schedule has an unresolved subsection entry: {line}")
            citation, tail = f"{tail} of {citation}", ""
        remainder = tail == "to the extent that it is not already in force"
        require(not tail or (remainder and citation in {"Schedule 2", "Schedule 4"}),
                f"Unresolved Procurement commencement scope: {line}")
        rows.append(order.appointment("schedule", timing, [citation], territories=area, remainder=remainder))
        rows[-1]["wording"] = {"schedule": line, timing.clause: order.at(timing.clause)}
    return rows, []

SAVING_TERMS = {
    "regulation/3/2": ("with reference to the 2011 Regulations", "before 24th February 2025"),
    "regulation/3/2/a": ("awarded the contract or concluded the framework agreement",),
    "regulation/3/2/b": ("sought offers", "Part B services contract", "regulation 7 or 9"),
    "regulation/3/2/c": ("contacted an economic operator", "negotiated procedure without prior publication"),
    "regulation/3/2/d": ("restricted procedure has submitted a contract notice",),
    "regulation/3/2/e": ("negotiated procedure has submitted a contract notice",),
    "regulation/3/2/f": ("competitive dialogue procedure has submitted a contract notice",),
    "regulation/3/3": ("the Act does not apply",),
    "regulation/5/2": ("before 26th May 2023", "sub-central contracting authority", "prior information notice as a call for competition"),
    "regulation/5/3": ("with reference to the 2015 Regulations", "before 24th February 2025"),
    "regulation/5/3/a": ("awarded the contract, concluded the framework agreement or established the dynamic purchasing system",),
    "regulation/5/3/b": ("contacted an economic operator", "regulation 32"),
    "regulation/5/3/c": ("submitted for publication", "regulation 51"),
    "regulation/5/3/c/i": ("a contract notice required by regulation 26(8) or 75(1)(a)",),
    "regulation/5/3/c/ii": ("a contest notice required by regulation 79",),
    "regulation/5/3/d": ("has had published", "a voluntary transparency notice", "regulation 99(3)(b)"),
    "regulation/5/3/e": ("has published", "on Contracts Finder", "regulation 110(2)"),
    "regulation/5/4/a": ("the Act does not apply",),
    "regulation/5/4/b/i": ("may not be changed after 23rd February 2026",),
    "regulation/5/4/b/ii": ("expires", "at the end of 23rd February 2029"),
    "regulation/7/1": ("the 2016 CC Regulations", "before 24th February 2025"),
    "regulation/7/1/a": ("awarded the contract",),
    "regulation/7/1/b": ("submitted", "for publication in accordance with regulation 33(1)"),
    "regulation/7/1/b/i": ("a concession notice required by regulation 31(1)",),
    "regulation/7/1/b/ii": ("a prior information notice required by regulation 31(3)",),
    "regulation/7/2": ("the Act does not apply",),
    "regulation/8/2": ("before 26th May 2023", "a periodic indicative notice as a call for competition"),
    "regulation/8/3": ("with reference to the 2016 UC Regulations", "before 24th February 2025"),
    "regulation/8/3/a": ("awarded the contract, concluded the framework agreement or established the dynamic purchasing system",),
    "regulation/8/3/b": ("contacted an economic operator", "regulation 33"),
    "regulation/8/3/c": ("contacted an economic operator", "regulation 50"),
    "regulation/8/3/d": ("notices has been submitted for publication", "regulation 71(1)"),
    "regulation/8/3/d/i": ("qualification system required by regulation 68",),
    "regulation/8/3/d/ii": ("contract notice required by regulation 69",),
    "regulation/8/3/d/iii": ("contest notice required by regulation 95",),
    "regulation/8/4/a": ("the Act does not apply",),
    "regulation/8/4/b/i": ("may not be changed after 23rd February 2026",),
    "regulation/8/4/b/ii": ("at the end of 23rd February 2029",),
    "regulation/8/4/c/i": ("may not be changed after 23rd February 2026",),
    "regulation/8/4/c/ii": ("at the end of 23rd February 2029",),
}

ACT_TERMS = {
    "section/53/1": ("enters into a public contract must publish a contract details notice",),
    "section/53/1/a": ("light touch contract", "120 days beginning with the day"),
    "section/53/1/b": ("30 days beginning with the day",),
    "section/53/3": ("estimated value of more than £5 million", "must publish a copy"),
    "section/53/3/a": ("light touch contract", "180 days beginning with the day"),
    "section/53/3/b": ("90 days beginning with the day",),
    "section/53/4": ("Subsection (3) does not apply",),
    "section/53/4/a": ("a devolved Welsh authority or a transferred Northern Ireland authority", "reserved procurement arrangement"),
    "section/53/4/b": ("devolved Welsh procurement arrangement or a transferred Northern Ireland procurement arrangement",),
    "section/53/6/a": ("to private utilities",),
    "section/53/6/b": ("paragraph 15 of Schedule 5", "user choice contracts"),
    "section/69/1": ("30 days beginning with the last day of a reporting period",),
    "section/69/1/a": ("made a payment under a public contract",),
    "section/69/1/b": ("under a public contract became payable",),
    "section/69/3/a": ("31 March or 30 September", "whichever is earlier"),
    "section/69/3/b": ("each successive period of six months",),
    "section/69/6/a": ("to a transferred Northern Ireland authority",),
    "section/69/6/b": ("to private utilities",),
    "section/69/6/c": ("public contract awarded by a school",),
    "section/69/6/d": ("a concession contract",),
    "section/70/1": ("more than £30,000",),
    "section/70/2": ("30 days beginning with the last day of the quarter",),
    "section/70/4/a": ("a utilities contract awarded by a private utility",),
    "section/70/4/b": ("a concession contract",),
    "section/70/4/c": ("awarded by a school",),
    "section/70/4/d": ("transferred Northern Ireland authority", "reserved procurement arrangement or devolved Welsh procurement arrangement"),
    "section/70/4/e": ("under a transferred Northern Ireland procurement arrangement",),
    "section/70/5": ("31 March, 30 June, 30 September or 31 December",),
    "section/101/1": ("may not enter into a public contract, or modify a public contract or a convertible contract",
                      "during any applicable standstill period"),
    "section/101/1/a": ("proceedings under this Part are commenced",),
    "section/101/1/b": ("contracting authority is notified",),
    "section/101/2": ("court may lift or modify",),
    "section/101/3/a": ("at first instance have been determined, discontinued or otherwise disposed of",),
    "section/101/3/b": ("has not made an order to extend the restriction",),
    "section/119/1": ("The enactments set out in Schedule 11 are repealed or revoked",),
    "section/127/2": ("such day as a Minister of the Crown may by regulations appoint",),
}


def original_and_dated(sources, item, original_version, requirements):
    original = sources.document(item, original_version)
    dated = sources.document(item, str(AS_OF))
    wording = checked(original, item, requirements)
    require(wording == checked(dated, item, requirements), f"Selected statutory wording changed at {dated.url}")
    return {"original": reference(original), "dated": reference(dated), "passages": wording}


def publication_switch(sources, directory, transition):
    made = sources.document(PLATFORM, "made")
    current = sources.document(PLATFORM, str(AS_OF))
    amendment = sources.document(DEFERRAL, "made")
    initial = checked(made, PLATFORM, {"regulation/1/4": ("Regulation 5 comes into force on 1st October 2026",)})
    revised = checked(current, PLATFORM, {"regulation/1/4": ("Regulation 5 comes into force on 1st May 2027",)})
    modification = checked(amendment, DEFERRAL, {
        "regulation/1/2": ("on the day after the day on which these Regulations are made",),
        "regulation/2": ("In regulation 1(4)", "for “1st October 2026”, substitute “1st May 2027”"),
    })
    _, anchors = official_evidence(sources, {amendment.url: amendment.digest}, AS_OF)
    made_day, basis = verified_making_day(anchors[DEFERRAL], AS_OF)
    require(made_day is not None, "The deferral instrument's making date is unresolved")
    change_day = (made_day + timedelta(days=1)).isoformat()
    initial_day, = printed_date(initial["regulation/1/4"])
    revised_day, = printed_date(revised["regulation/1/4"])
    require(change_day < initial_day <= str(AS_OF) < revised_day, "The platform change chronology differs")

    terms = {
        "regulation/5": ("saving provisions relating to the 2015 Regulations",),
        "regulation/5/a": ("paragraph (4)(aa) to (e)",),
    }
    checked_text = checked(current, PLATFORM, terms)
    require(checked_text == checked(made, PLATFORM, terms), "The platform amendments' operative text changed")
    insertion, = (text(n) for n in current.root.iter(LEG + "BlockAmendment")
                 if text(n).startswith("ba those Regulations are to be read as if regulation 106"))
    require(all(t in insertion for t in ("publication of information on Contracts Finder where contract notices are used) were omitted",
                                         "regulation 108", "paragraph (1)(a) were omitted", "regulation 112", "the central digital platform")),
            "The saved public contracts rules were modified differently")
    affected = complete_changes(sources, json.loads((directory / "2026-changes.json").read_bytes()))
    amendments = [r for r in affected if r["type"] != "coming into force"]
    require(len(amendments) == 1 and
            (amendments[0]["affecting_act"], amendments[0]["affecting_label"], amendments[0]["affected_label"],
             [s["day"] for s in amendments[0]["stages"]]) == (DEFERRAL, "reg. 2", "reg. 1(4)", [change_day]),
            "The platform instrument has a different later amendment history")
    reg_five, = (r for r in affected if r["type"] == "coming into force" and r["affected_label"] == "reg. 5")
    require([s["day"] for s in reg_five["stages"]] == [revised_day], "The official changes feed does not match the revised date")
    require(not complete_changes(sources, json.loads((directory / "uksi-2026-746-changes.json").read_bytes())),
            "The platform deferral has recorded later effects")
    downstream = [r for r in transition if r["affecting_act"] == PLATFORM]
    require(len(downstream) == 3 and all([s["day"] for s in r["stages"]] == [revised_day] for r in downstream),
            "The old regulations' three deferred modifications differ")
    note, = (text(n) for n in current.root.iter(LEG + "Commentary")
             if n.get("Type") == "I" and text(n).startswith("Reg. 5 in force at "))
    displayed = re.fullmatch(r"Reg\. 5 in force at (\d{1,2})\.(\d{1,2})\.(\d{4}), see reg\. 1\(4\)", note)
    require(displayed is not None and date(*map(int, reversed(displayed.groups()))).isoformat() == initial_day,
            "The stale platform commencement annotation changed")
    return {"made": reference(made), "dated": reference(current), "amendment": reference(amendment),
            "making_day_basis": basis, "deferral_day": change_day, "original_start": initial_day, "scheduled_start": revised_day,
            "original_clause": initial, "revised_clause": revised, "deferral_clause": modification, "stale_annotation": note,
            "platform_insertions": insertion, "start_effect": reg_five, "affected_modifications": downstream}


def payment_stages(sources, directory):
    act = sources.document(PAYMENTS, "made")
    words = checked(act, PAYMENTS, {
        "regulation/2/1": ("on 1st January 2026", "public contracts awarded in accordance with the Procurement Act 2023"),
        "regulation/2/1/a": ("section 69", "other than in respect of a procurement regulated by the Welsh Ministers"),
        "regulation/2/2": ("on 1st April 2026", "public contracts awarded in accordance with the Procurement Act 2023"),
        "regulation/2/2/a": ("section 69 in respect of a procurement regulated by the Welsh Ministers",),
        "regulation/2/2/b": ("section 70", "other than in respect of a procurement regulated by the Welsh Ministers"),
        "regulation/2/3/a": ("a devolved Welsh authority", "reserved procurement arrangement or a transferred Northern Ireland procurement arrangement"),
        "regulation/2/3/b": ("a procurement under a devolved Welsh procurement arrangement",),
    })
    require(ACT in enabling_sources(act)[1], "The payment appointment names a different enabling Act")
    require(not complete_changes(sources, json.loads((directory / "uksi-2025-1316-changes.json").read_bytes())),
            "The fourth commencement instrument has recorded later effects")
    amendment = sources.document(PLATFORM, str(AS_OF))
    stages = checked(amendment, PLATFORM, {
        "regulation/1/3": ("3(2)(a), 3(5), 3(6), 3(7) and 6 come into force on 1st April 2026",),
        "regulation/6/1": ("3(2)(a) and (7)", "do not affect any procurement commenced before", "section 70"),
        "regulation/6/2/a": ("a tender notice has been published", "or provided in accordance with section 40(1) to (3)"),
        "regulation/6/2/b": ("a transparency notice has been published",),
        "regulation/6/2/c": ("a contract to be awarded in accordance with a framework", "contacted a supplier",),
        "regulation/6/2/d": ("a below-threshold tender notice has been published",),
        "regulation/6/2/e": ("has invited the submission of tenders in relation to a regulated below-threshold contract",),
        "regulation/6/2/f": ("a below-threshold contract to which neither sub-paragraph (d) nor (e) applies", "contacted a supplier"),
    })
    prescribed, = (text(n) for n in amendment.root.iter(LEG + "BlockAmendment")
                   if text(n).startswith("Contract payment information 38A"))
    require("what information about a payment must be published under section 70(1)" in prescribed,
            "The payment information prescription changed")
    january, = printed_date(words["regulation/2/1"])
    april, = printed_date(words["regulation/2/2"])
    return {"order": reference(act), "order_passages": words, "transitional": reference(amendment), "transitional_passages": stages,
            "prescribed_information": prescribed, "general_section_69_day": january,
            "welsh_section_69_day": april, "general_section_70_day": april}


def verify(output, directory):
    sources = OfficialSources(CACHE / "official", offline=True)
    statute = original_and_dated(sources, ACT, "enacted", ACT_TERMS)
    old_made = sources.document(TRANSITION, "made")
    old_current = sources.document(TRANSITION, str(AS_OF))
    transition_amendment = sources.document(TRANSITION_AMENDMENT, "made")
    amend = checked(transition_amendment, TRANSITION_AMENDMENT, {
        "regulation/2/2": ("28th October 2024", "24th February 2025"),
    })
    original = checked(old_made, TRANSITION, {"regulation/2/2": ("come into force on 28th October 2024",)})
    updated = checked(old_current, TRANSITION, {"regulation/2/2": ("come into force on 24th February 2025",)})
    schedule = source_words(old_current, TRANSITION)["schedule"]
    require("Section 53 (contract details notices and publiction of contracts)." in schedule
            and any(s.startswith("Section 101 ") for s in schedule) and "Section 119 (repeals etc.)." in schedule,
            "The Procurement Act's general appointment covers different provisions")
    transition = complete_changes(sources, json.loads((directory / "2024-order-changes.json").read_bytes()))
    terms = checked(old_current, TRANSITION, SAVING_TERMS)
    procurement_day, = printed_date(updated["regulation/2/2"])
    proof_platform = publication_switch(sources, directory, transition)
    reporting = payment_stages(sources, directory)
    old_public = sources.document(PUBLIC_CONTRACTS, "2025-02-23")
    old_terms = checked(old_public, PUBLIC_CONTRACTS, {
        "regulation/106/1": ("submits a contract notice", "published on Contracts Finder"),
        "regulation/108/1/a": ("submits a contract award notice",),
        "regulation/108/1/b": ("awards a contract based on a framework agreement",),
        "regulation/108/2": ("published on Contracts Finder",),
        "regulation/112/1": ("Where a public contract is awarded", "publish on Contracts Finder"),
    })
    output.mkdir(parents=True, exist_ok=True)
    proof = output / "Procurement.lean"
    d = day_term
    proof.write_text(f"""import UKLaw.Legislation.Procurement

open Std.Time UKLaw UKLaw.Procurement

example : mainCommencementDay = {d(procurement_day)} ∧
    compare ({d(proof_platform['deferral_day'])} : PlainDate) {d(proof_platform['original_start'])} = .lt := by decide +kernel

example : originalPublicationPlatformChangeDay = {d(proof_platform['original_start'])} ∧
    publicationDeferralDay = {d(proof_platform['deferral_day'])} ∧
    publicationPlatformChangeDay = {d(proof_platform['scheduled_start'])} ∧
    savedPublicationDestination {d(str(AS_OF))} .aboutFrameworkAward = .contractsFinder ∧
    savedPublicationDestination {d(proof_platform['scheduled_start'])} .aboutFrameworkAward = .centralDigitalPlatform := by decide +kernel

example : generalPaymentsComplianceStart = {d(reporting['general_section_69_day'])} ∧
    welshPaymentsComplianceStart = {d(reporting['welsh_section_69_day'])} ∧
    generalPaymentInformationStart = {d(reporting['general_section_70_day'])} ∧
    paymentInformationSavedByStep .invitedBelowThresholdTenders
      (some (generalPaymentInformationStart.addDays (-1))) .established = .established := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"as_of": str(AS_OF), "act": statute,
            "transition": {"original": reference(old_made), "dated": reference(old_current), "amendment": reference(transition_amendment),
                           "amendment_passages": amend, "original_appointment": original, "operative_appointment": updated,
                           "main_start": procurement_day, "savings": terms},
            "platform_switch": proof_platform, "payment_stages": reporting,
            "saved_publication_requirements": {"source": reference(old_public), "passages": old_terms},
            "official_source_hashes": sources.used, "model_sha256": digest(MODEL),
            "proof_sha256": digest(proof), "parser_sha256": digest(Path(__file__))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources", type=Path, default=INPUTS)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(args.output, args.sources)
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The procurement source replay differs")
    json_file(args.output / "procurement-sources.json", receipt)


if __name__ == "__main__":
    main()
