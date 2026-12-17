"""Verify the amended 1999 Act and its worked contract and arbitration cases."""

import argparse
import json
import re
import subprocess
from hashlib import sha256
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .judgment_sources import verify_judgment
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_commencement import AS_OF, Rule, expected_day, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ACT = "ukpga/1999/31"
LLP_EW, LLP_NI, RAIL, COMPANIES = "uksi/2001/1090", "nisr/2004/307", "uksi/2005/2092", "uksi/2009/1941"
COURTS, COURTS_ORDER = "ukpga/2013/22", "uksi/2014/954"
OUTPUT = Path("results/2026-12-11/contract-third-party-rights")
COURT = CACHE / "primary-cohorts" / "contracts-third-parties"
MODEL = Path("UKLaw/Legislation/ThirdPartyRights1999.lean")
JUDGMENTS = (
    {
        "file": "pcs2024uksc41.pdf",
        "citation": "[2024] UKSC 41",
        "date": "2024-11-20",
        "printed_date": "20 November 2024",
        "url": "https://supremecourt.uk/uploads/uksc_2023_0075_0076_0077_judgment_78b5359c30.pdf",
        "sha256": "7547c5c3016aa08379e596dcb8e55aa4e302621331d108bc9ca70c44a484ab2f",
        "pins": [
            {"location": "para 98", "page": 33, "phrase": "positive common intention"},
            {"location": "para 112", "page": 37, "phrase": "James Cox when he started at the Home Office in 2002"},
            {"location": "para 119", "page": 40, "phrase": "no basis for implying a term"},
        ],
    },
    {
        "file": "spain2026uksc36.pdf",
        "citation": "[2026] UKSC 36",
        "date": "2026-10-28",
        "printed_date": "28 October 2026",
        "url": "https://supremecourt.uk/uploads/uksc_2025_0034_judgment_3d8636752f.pdf",
        "sha256": "758a205fca90ab2aaecde7bc7f36cc37d9a3b43252f1e57c76f6b6484df709a5",
        "pins": [
            {"location": "para 64", "page": 18, "phrase": "aligns with the approach spelt out in section 8(1)"},
            {"location": "para 65", "page": 18, "phrase": "a third party entitled to enforce a contract containing an arbitration clause"},
        ],
    },
)


def element_texts(capture, id_value):
    return [text(node) for node in capture.root.iter() if node.get("id") == id_value]


def limitation_substitution(capture):
    provision, = (node for node in capture.root.iter() if node.get("id") == "section-9-3")
    return [text(node) for node in provision.iter(f"{LEG}Text")]


def partnership(sources, item, path):
    order = sources.document(item, "made")
    clauses = checked(order, item, {"regulation/1": ("Limited Liability Partnerships Regulations",),
                                    path: ("In section 6, after subsection (2) insert",)})
    insertion, = element_texts(order, path.replace("/", "-"))
    require("any incorporation document of a limited liability partnership" in insertion
            and "any limited liability partnership agreement as defined" in insertion,
            f"The original partnership insertion differs at {item}")
    day, = printed_date(clauses["regulation/1"])
    return {**reference(order), "day": day, "clauses": clauses, "insertion": insertion}


def verify(sources, feed, court):
    original, dated = (sources.document(ACT, version) for version in ("enacted", str(AS_OF)))
    before, after = ({k: comparable_wording(v) for k, v in source_words(doc, ACT).items()} for doc in (original, dated))
    changed = {path for path in before.keys() | after.keys() if before.get(path) != after.get(path)}
    require(changed == {"section/2/7", "section/6/2", "section/6/2A", "section/6/8/a", "section/9/2"},
            "The original and dated provisions have further differences")
    interpretation = checked(dated, ACT, {
        "section/10/2": ("comes into force on the day on which it is passed", "six months beginning with that day"),
        "section/10/3/a": ("on or after the day on which this Act is passed",),
        "section/10/3/b": ("expressly provides for the application of this Act",),
        "section/10/4/a": ("section 9 extends to Northern Ireland only",),
        "section/10/4/b": ("extend to England and Wales and Northern Ireland only",),
    })
    assent = read_assent(original)["day"]
    _, _, general_application = expected_day("parliamentAct", assent, Rule("temporalApplication", "monthsFromAssent", 6))
    partnerships = {
        "england_and_wales": partnership(sources, LLP_EW, "schedule/5/paragraph/20"),
        "northern_ireland": partnership(sources, LLP_NI, "schedule/4/paragraph/16"),
    }
    variants = element_texts(dated, "section-6-2A")
    require(len(variants) == 2 and variants[0] == variants[1]
            and "determines the mutual rights and duties" in variants[0], "The two territorial LLP insertions differ")
    company_order = sources.document(COMPANIES, "made")
    company_clauses = checked(company_order, COMPANIES, {
        "article/1/2": ("provisions of this Order come into force on",),
        "schedule/1/paragraph/179/2/a": ("section 33 of the Companies Act 2006",),
        "schedule/1/paragraph/179/2/b": ("determines the mutual rights and duties",),
        "schedule/1/paragraph/179/3": ("In section 9 (application to Northern Ireland), omit subsection (2)",),
    })
    company_day, = printed_date(company_clauses["article/1/2"])
    company_reference = checked(dated, ACT, {"section/6/2": ("section 33 of the Companies Act 2006",)})
    references = [int(n) for n in re.findall(r"\((\d+)\)", after["section/9/1"])]
    ni_subsections = sorted({int(m[1]) for path in after if (m := re.match(r"^section/9/(\d+)(?:/|$)", path))})
    missing = sorted(set(references) - set(ni_subsections))
    require(references == [2, 3] and ni_subsections == [1, 3, 4] and missing == [2]
            and "Companies (Northern Ireland) Order 1986" in before["section/9/2"],
            "The Northern Ireland cross-reference differs")
    ni_instruction, ni_limitation = limitation_substitution(dated)
    require([ni_instruction, ni_limitation] == limitation_substitution(original)
            and "In Articles 4(a) and 15" in ni_limitation and "contract under seal" in ni_limitation,
            "The Northern Ireland limitation substitution differs")
    court_insertion = sources.document(f"{COURTS}/schedule/9/paragraph/71", "enacted")
    court_clause = checked(court_insertion, COURTS, {
        "schedule/9/paragraph/71": ("after “exercisable” insert", "by both the High Court and the county court"),
    })
    order = sources.document(COURTS_ORDER, "made")
    appointment = checked(order, COURTS_ORDER, {
        "article/2": ("so far as not already in force", "come into force on"),
        "article/2/c": ("Schedule 9 (Single County Court in England and Wales)",),
        "article/3": ("before 22nd April 2014", "same effect on and after that date"),
    })
    court_day, = printed_date(appointment["article/2"])
    require("is exercisable by both the High Court and a county court" in before["section/2/7"]
            and "exercisablein England and Wales" in after["section/2/7"]
            and "and in Northern Ireland by both the High Court and a county court" in after["section/2/7"],
            "The revised court provision has different wording")
    rail = sources.document(RAIL, "made")
    rail_words = checked(rail, RAIL, {
        "regulation/1": ("specified in the London, Edinburgh and Belfast Gazettes",
                         "the Protocol enters into force in respect of the United Kingdom"),
        "schedule/3/paragraph/3": ("section 6(8)(a)", "regulation 3 of the Railways"),
    })
    require(feed["path"] == f"/changes/affected/{ACT}/data.feed", "Wrong changes-feed identity")
    effects = complete_changes(sources, feed)
    identities = {(r["affected_label"], r["affecting_act"]) for r in effects}
    require(len(effects) == 7 and identities == {
        ("s. 2(7)", COURTS), ("s. 6(2A)", LLP_EW), ("s. 6(2A)", LLP_NI), ("s. 6(8)(a)", RAIL),
        ("s. 6(2)", COMPANIES), ("s. 6(2A)", COMPANIES), ("s. 9(2)", COMPANIES),
    }, "Review the Act's recorded changes")
    omitted, = (r for r in effects if r["affected_label"] == "s. 9(2)")
    require(omitted["type"] == "omitted" and omitted["affecting_label"] == "Sch. 1 para. 179(3)"
            and [(r["day"], r["qualification"]) for r in omitted["stages"]] == [(company_day, "whole")],
            "The date or source of the omitted NI provision differs")
    for judgment in JUDGMENTS:
        verify_judgment(judgment, court)
    return {
        "as_of": str(AS_OF), "original": reference(original), "dated": reference(dated),
        "operative_wording_sha256": {k: sha256(v.encode()).hexdigest() for k, v in after.items()},
        "assent": assent, "ordinary_application": general_application, "application_clauses": interpretation,
        "partnerships": partnerships,
        "companies": {**reference(company_order), "day": company_day, "amending_clauses": company_clauses,
                      "company_reference": company_reference},
        "courts": {"day": court_day, "order": {**reference(order), "clauses": appointment},
                   "amendment": {**reference(court_insertion), "clauses": court_clause},
                   "published_wording": after["section/2/7"], "publication_issue": "missing_word_separator"},
        "northern_ireland_reference": {"section": "section/9/1", "wording": after["section/9/1"],
                                      "cites": references, "available": ni_subsections, "omitted": missing,
                                      "limitation_substitution": ni_limitation, "omission_effect": omitted},
        "rail": {**reference(rail), "clauses": rail_words,
                 "recorded_effect": next(r for r in effects if r["affecting_act"] == RAIL)},
        "effects": effects, "judgments": list(JUDGMENTS),
    }


def proof_source(result):
    dates = [result["assent"], result["ordinary_application"], result["companies"]["day"], result["courts"]["day"],
             result["partnerships"]["england_and_wales"]["day"], result["partnerships"]["northern_ireland"]["day"]]
    original, ordinary, companies, courts, llp_ew, llp_ni = map(day_term, dates)
    cross = result["northern_ireland_reference"]
    return f"""import UKLaw.Legislation.ThirdPartyRights1999

open Std.Time UKLaw UKLaw.ThirdPartyRights1999

example : assentDay = {original} ∧ ordinaryApplicationDay = {ordinary} ∧
    companyLawAmendmentDay = {companies} ∧ singleCountyCourtDay = {courts} ∧
    partnershipExclusionStart .englandAndWales = some {llp_ew} ∧
    partnershipExclusionStart .northernIreland = some {llp_ni} := by decide +kernel

private def subsectionReferences : List Nat := {cross["cites"]}
private def publishedSubsections : List Nat := {cross["available"]}

example : subsectionReferences.filter (fun n => !(publishedSubsections.contains n)) = {cross["omitted"]} :=
  by decide +kernel
""" + WORKED_CASES


WORKED_CASES = """
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def ordinaryContract : ApplicationFacts :=
  ⟨.englandAndWales, ordinaryApplicationDay, .ruledOut⟩

example : actApplies snapshot ordinaryContract = .established ∧
    actApplies snapshot { ordinaryContract with contractMade := assentDay } = .ruledOut ∧
    actApplies snapshot { ordinaryContract with contractMade := assentDay, expresslyAdoptsAct := .established } =
      .established ∧
    actApplies snapshot
      { ordinaryContract with contractMade := assentDay.addDays (-1), expresslyAdoptsAct := .established } =
      .ruledOut ∧
    actApplies snapshot { ordinaryContract with law := .northernIreland } = .established ∧
    actApplies snapshot { ordinaryContract with law := .outsideAct } = .ruledOut := by decide +kernel

private def ordinaryTerms : EnforcementFacts :=
  ⟨.established, .established, .established, .ruledOut, .established, .ruledOut, .established,
   .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩, .ruledOut⟩

-- [2024] UKSC 41 paragraphs 98, 112 and 119. The term in the employment
-- contract benefits the identified union. The claim is against the employer.
private def checkOff : EnforcementFacts :=
  { ordinaryTerms with employment :=
      ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ }

-- The recorded year of the employee's start is enough for the application boundary.
private def coxContract (formation : PlainDate) : ApplicationFacts :=
  ⟨.englandAndWales, formation, .ruledOut⟩

example : sectionOneEnforceable snapshot (coxContract ⟨2002, 1, 1, by decide +kernel⟩) checkOff = .established ∧
    sectionOneEnforceable snapshot (coxContract ⟨2002, 12, 31, by decide +kernel⟩) checkOff = .established ∧
    sectionOneEnforceable snapshot ordinaryContract
      { checkOff with objectivelyIntendedToExcludePersonFromEnforcement := .established } = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract
      { checkOff with expresslyIdentifiedByNameClassOrDescription := .ruledOut } = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract
      { checkOff with employment :=
          ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ } = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract
      { ordinaryTerms with expressRightToEnforce := .established, termPurportsToBenefitPerson := .ruledOut } =
      .established := by decide +kernel

private def carriageTerms : EnforcementFacts :=
  { ordinaryTerms with seaCarriage := ⟨.established, .ruledOut, .ruledOut, .established⟩ }

private def llpTerms : EnforcementFacts :=
  { ordinaryTerms with incorporationDocumentOrGoverningAgreementOfLLP := .established }

example : sectionOneEnforceable snapshot ordinaryContract carriageTerms = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract { carriageTerms with exclusionOrLimitationOfLiability := .established } =
      .established ∧
    sectionOneEnforceable snapshot ordinaryContract { ordinaryTerms with contractOnNegotiableInstrument := .established } =
      .ruledOut ∧
    sectionOneEnforceable ⟨2003, 6, 1, by decide +kernel⟩ ordinaryContract llpTerms = .ruledOut ∧
    sectionOneEnforceable ⟨2003, 6, 1, by decide +kernel⟩
      { ordinaryContract with law := .northernIreland } llpTerms = .established ∧
    sectionOneEnforceable snapshot { ordinaryContract with law := .northernIreland } llpTerms = .ruledOut :=
  by decide +kernel

private def sentConsent : VariationFacts :=
  ⟨.established, .established, .sent .ruledOut, .ruledOut, .ruledOut, .ruledOut, .statutory⟩

private def uncertainReliance : VariationFacts :=
  { sentConsent with relianceReasonablyForeseeable := .established, actualReliance := .unverified }

example : consentRequired sentConsent = .ruledOut ∧
    consentRequired { sentConsent with assent := .sent .established } = .established ∧
    consentRequired { sentConsent with promisorAwareOfActualReliance := .established } = .established ∧
    consentRequired { uncertainReliance with actualReliance := .established } = .established ∧
    consentRequired { uncertainReliance with contractClause := .permitsWithoutConsent } = .ruledOut ∧
    consentRequired { sentConsent with contractClause := .specifiedCircumstances .established } = .established ∧
    mayDispenseBecauseConsentUnavailable { sentConsent with assent := .sent .established }
      .established .established .ruledOut = .established ∧
    mayDispenseWithRelianceGround uncertainReliance .established .established = .established ∧
    consentRequirementMet .established .ruledOut .established .ruledOut = .ruledOut ∧
    consentRequirementMet .established .ruledOut .established .established = .established := by decide +kernel

example : courtsForDispensation .englandAndWales (singleCountyCourtDay.addDays (-1)) = some .highCourtAndACountyCourt ∧
    courtsForDispensation .englandAndWales singleCountyCourtDay = some .highCourtAndTheCountyCourt ∧
    courtsForDispensation .northernIreland singleCountyCourtDay = some .highCourtAndACountyCourt ∧
    companyConstitutionReference .northernIreland (companyLawAmendmentDay.addDays (-1)) =
      some .northernIrelandOrder1986Article25 ∧
    companyConstitutionReference .northernIreland companyLawAmendmentDay = some .companiesAct2006Section33 ∧
    limitationRoute .northernIreland false = some .northernIrelandOrderArticle4a ∧
    limitationRoute .northernIreland true = some .northernIrelandOrderArticle15 ∧
    limitationRoute .englandAndWales true = some .limitationActSection8 := by decide +kernel

private def expressDefence : DefenceFacts :=
  ⟨.established, .ruledOut, .established, .established, .ruledOut, .established⟩

example : defenceOrSetOffAvailable expressDefence = .established ∧
    defenceOrSetOffAvailable { expressDefence with expresslyProvidedAgainstThirdParty := .ruledOut } = .ruledOut ∧
    statutoryCounterclaimAvailable
      { expressDefence with
        availableIfThirdPartyWereAContractingParty := .established
        expresslyExcludedByContract := .ruledOut } .established = .established ∧
    termAvailableToThirdPartyDefendant .established .ruledOut = .ruledOut ∧
    mustAccountForPromiseeRecovery .established .ruledOut .established = .established ∧
    disappliesUCTASectionTwoTwo .established .ruledOut = .ruledOut ∧
    remedyAvailable .established .established .unverified = .unverified := by decide +kernel

private def arbitration : ArbitrationFacts :=
  ⟨.established, .ruledOut, .ruledOut, .established, .established⟩

example : deemedPartyImmediatelyBeforeExercise arbitration = .established ∧
    deemedPartyImmediatelyBeforeExercise { arbitration with exercisedThatRight := .ruledOut } = .ruledOut ∧
    partyForSubstantiveClaim
      { arbitration with
        rightToSubstantiveTermSubjectToArbitration := .established
        disputeWithPromisorConcernsEnforcementOfSubstantiveTerm := .established } = .established ∧
    deemedPartyImmediatelyBeforeExercise
      { arbitration with
        rightToSubstantiveTermSubjectToArbitration := .established
        disputeWithPromisorConcernsEnforcementOfSubstantiveTerm := .established } = .ruledOut ∧
    boundByArbitrationThroughClaim .established .established .established = .established ∧
    boundByArbitrationThroughClaim .established .ruledOut .established = .ruledOut := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--feed", type=Path, default=OUTPUT / "effects-feed.json")
    parser.add_argument("--court", type=Path, default=COURT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=True), json.loads(args.feed.read_bytes()), args.court)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "ThirdPartyRightsCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {**result, "effects_feed_sha256": digest(args.feed), "model_sha256": digest(MODEL),
               "script_sha256": digest(Path(__file__)), "proof": {"file": proof.name, "sha256": digest(proof)}}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The 1999 rights receipt differs")
    json_file(args.output / "sources.json", receipt)
    print("Verified the 1999 Act's amendment history, two Supreme Court judgments and the missing Northern Ireland reference")


if __name__ == "__main__":
    main()
