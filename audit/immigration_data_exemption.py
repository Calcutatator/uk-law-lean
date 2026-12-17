"""Verify the Data Protection Act's successive immigration exemption rules."""

import argparse
import json
import subprocess
from pathlib import Path
from xml.etree import ElementTree as ET

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_2018_commencement import OUTPUT
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT = "ukpga/2018/12"
ORIGINAL_ORDER, POLICY_ORDER, SAFEGUARDS_ORDER = "uksi/2018/625", "uksi/2022/76", "uksi/2024/342"
MODEL = Path("UKLaw/Legislation/ImmigrationDataExemption.lean")
FOLDER = WORK / "2018/immigration"
AKN = "{http://docs.oasis-open.org/legaldocml/ns/akn/3.0}"
PART = "schedule/2/part/1"


def judgment(year, number, date, tests):
    source = FOLDER / f"{year}-{number}.xml"
    url = f"https://caselaw.nationalarchives.gov.uk/ewca/civ/{year}/{number}/data.xml"
    root = ET.parse(source).getroot()
    require(root.tag == AKN + "akomaNtoso" and root.find(AKN + "judgment") is not None
            and url in {n.get("value") for n in root.iter(AKN + "FRBRthis")}
            and {n.get("date") for n in root.iter(AKN + "FRBRdate") if n.get("name") == "judgment"} == {date},
            f"The judgment identity differs at {url}")
    parts = {node.get("eId"): plain(" ".join(node.itertext())) for node in root.iter(AKN + "paragraph")
             if node.get("eId") in tests}
    require(parts.keys() == tests.keys() and all(all(fragment in parts[k] for fragment in v) for k, v in tests.items()),
            f"The reviewed paragraphs differ at {url}")
    return {"url": url, "sha256": digest(source), "date": date, "paragraphs": list(tests)}


def amendment_order(sources, item, power):
    source = sources.document(item, "made")
    preamble, acts = enabling_sources(source)
    require(ACT in acts and f"{power} of the Data Protection Act 2018" in preamble,
            f"The enabling power differs at {item}")
    words = checked(source, item, {
        "regulation/1/2/a": (),
        "regulation/1/2/b": ("if later, the day after the day on which they are made",),
    })
    named, = printed_date(words["regulation/1/2/a"])
    _, anchors = official_evidence(sources, {source.url: source.digest}, AS_OF)
    made, basis = verified_making_day(anchors[item], AS_OF)
    require(made is not None, f"The making date is unresolved at {item}")
    return {**reference(source), "preamble": preamble, "clauses": words, "specified_day": named,
            "making_day": str(made), "making_basis": basis}


def verify(sources, capture):
    primary = sources.document(ACT, "enacted")
    published = sources.document(ACT, str(AS_OF))
    require(capture["original"] == reference(primary) and capture["dated"] == reference(published),
            "The 2018 cohort uses different whole-item editions")
    start_order = sources.document(ORIGINAL_ORDER, "made")
    require(enabling_sources(start_order)[1] == [ACT], "The original order has a different enabling Act")
    opening = checked(start_order, ORIGINAL_ORDER, {
        "regulation/2/1": ("so far as not already in force", "25th May 2018"),
        "regulation/2/1/b": ("Schedules 1, 2, 3, 4, 5 and 6",),
    })
    initial_day, = printed_date(opening["regulation/2/1"])
    policy = amendment_order(sources, POLICY_ORDER, "sections 16 and 182(5)")
    safeguards = amendment_order(sources, SAFEGUARDS_ORDER, "sections 16(1)(b) and (2)(a) and 182(5)")
    before = sources.document(f"{ACT}/{PART}", "2024-03-07")
    after = sources.document(f"{ACT}/{PART}", "2024-03-08")
    policy_clauses = checked(before, ACT, {
        "schedule/2/paragraph/4/1A": ("an immigration exemption policy document in place",),
        "schedule/2/paragraph/4A/1/b": ("have regard", "immigration exemption policy document"),
    })
    tests = {
        "schedule/2/paragraph/4/1": ("personal data processed by the Secretary of State", "likely to prejudice"),
        "schedule/2/paragraph/4/1/a": ("maintenance of effective immigration control",),
        "schedule/2/paragraph/4/1/b": ("investigation or detection of activities", "undermine"),
        **{f"schedule/2/paragraph/4/2/{letter}": (article,) for letter, article in zip("abcdef", (
            "Article 13(1) to (3)", "Article 14(1) to (4)", "Article 15(1) to (3)",
            "Article 17(1) and (2)", "Article 18(1)", "Article 21(1)",
        ), strict=True)},
        "schedule/2/paragraph/4/2/g": ("Article 5", "so far as its provisions correspond", "sub-paragraphs (a) to (f)"),
        "schedule/2/paragraph/4A/2/a": ("on a case by case basis",),
        "schedule/2/paragraph/4A/2/b": ("separately in respect of each",),
        "schedule/2/paragraph/4A/2/c": ("afresh on each occasion",),
        "schedule/2/paragraph/4A/3": ("all the circumstances of the case",),
        "schedule/2/paragraph/4A/3/a": ("any potential vulnerability",),
        "schedule/2/paragraph/4A/3/b": ("all the rights and freedoms", "Convention rights"),
        "schedule/2/paragraph/4A/3/c": ("any relevant duties or obligations",),
        "schedule/2/paragraph/4A/4/a": ("substantial risk of prejudice",),
        "schedule/2/paragraph/4A/4/b": ("risk outweighs the risk of prejudice to the interests of the data subject",),
        "schedule/2/paragraph/4A/4/c": ("necessary and proportionate to the risks in the particular case",),
        "schedule/2/paragraph/4B/1": ("must keep a record of it and the reasons for it",),
        "schedule/2/paragraph/4B/2": ("must also inform the data subject", "unless", "may be prejudicial"),
    }
    new_clauses = checked(published, ACT, tests)
    at_start = checked(after, ACT, tests)
    require(all(comparable_wording([at_start[k]]) == comparable_wording([v]) for k, v in new_clauses.items())
            and "schedule/2/paragraph/4/1A" not in source_words(after, ACT),
            "Review the changes to the replacement exemption")
    gdpr = sources.document("eur/2016/679/article/23", str(AS_OF))
    gdpr_clauses = checked(gdpr, "eur/2016/679", {
        "article/23/1": ("The Secretary of State may restrict", "necessary and proportionate measure"),
        "article/23/2": ("shall contain specific provisions",),
        "article/23/2/d": ("the safeguards to prevent abuse or unlawful access or transfer",),
        "article/23/3": ("only by making regulations under section 16",),
    })
    effects = [r for r in complete_changes(sources, capture["effects"]) if r["affected_label"].startswith("Sch. 2 para. 4")]
    expected = {ORIGINAL_ORDER: (initial_day, 1), POLICY_ORDER: (policy["specified_day"], 6),
                SAFEGUARDS_ORDER: (safeguards["specified_day"], 7), "uksi/2019/419": ("2020-12-31", 3)}
    for instrument, (day, count) in expected.items():
        rows = [r for r in effects if r["affecting_act"] == instrument]
        require(len(rows) == count and all([(s["day"], s["qualification"]) for s in r["stages"]] == [(day, "whole")]
                                           for r in rows), f"The effects for {instrument} differ")
    require(len(effects) == sum(count for _, count in expected.values()), "Review additional changes to the exemption")
    cases = [
        judgment(2021, 800, "2021-05-26", {
            "para_29": ("no legislative measure", "mandatory requirements of Article 23(2)", "it is unlawful"),
            "para_49": ("tailored to the derogation", "legally enforceable", "reasonably foreseeable outcome"),
        }),
        judgment(2023, 1474, "2023-12-11", {
            "para_26": ("declaration was suspended until 31 January 2022",),
            "para_69": ("whether the safeguards required by Article 23(2)(d) are set out in the Regulations themselves",),
            "para_93": ("uphold the declaration granted by the Judge", "incompatible with Article 23"),
            "para_104": ("period of three months from the date of the order of this Court",),
        }),
    ]
    return {"original": reference(primary), "opening": {"order": reference(start_order), "clauses": opening, "day": initial_day},
            "original_declaration_suspended_until": "2022-01-31", "second_suspension_months_from_order": 3,
            "policy": policy, "policy_clauses_last_day": {**reference(before), "clauses": policy_clauses},
            "replacement": safeguards, "replacement_first_day": reference(after),
            "current_clauses": {**reference(published), "clauses": new_clauses},
            "article23": {**reference(gdpr), "clauses": gdpr_clauses},
            "judgments": cases, "effects": effects, "effects_feed": capture["effects"]}


def proof_source(result):
    policy, modern = (result[k] for k in ("policy", "replacement"))
    return f"""import UKLaw.Legislation.ImmigrationDataExemption

open Std.Time UKLaw UKLaw.ImmigrationDataExemption

example : originalStart = {day_term(result['opening']['day'])} ∧
    amendmentStart {day_term(policy['specified_day'])} {day_term(policy['making_day'])} = policyStart ∧
    amendmentStart {day_term(modern['specified_day'])} {day_term(modern['making_day'])} = statutorySafeguardsStart ∧
    amendmentStart {day_term(modern['specified_day'])} {day_term('2024-03-10')} = {day_term('2024-03-11')} :=
  by decide +kernel

example : printedRegime {day_term('2022-01-30')} = some .original ∧
    printedRegime {day_term(result['original_declaration_suspended_until'])} = some .policyDocument ∧
    printedRegime {day_term('2024-03-07')} = some .policyDocument ∧
    printedRegime statutorySafeguardsStart = some .statutory ∧
    reviewedArticle23Conclusion .original = .ruledOut ∧
    reviewedArticle23Conclusion .policyDocument = .ruledOut ∧
    reviewedArticle23Conclusion .statutory = .unverified := by decide +kernel

private def qualifying : DecisionFacts :=
  ⟨.established, .effectiveImmigrationControl, .established, .established, .established,
   .established, .established, .established, .established, .established, .established, .established⟩

example : restrictionConditions 15 3 qualifying = .established ∧
    restrictionConditions 15 4 qualifying = .ruledOut ∧
    restrictionConditions 16 1 qualifying = .ruledOut ∧
    restrictionConditions 15 1 {{qualifying with freshOnThisOccasion := .ruledOut}} = .ruledOut ∧
    restrictionConditions 15 1 {{qualifying with riskOutweighsHarmToSubject := .unverified}} = .unverified ∧
    restrictionConditions 15 1 {{qualifying with processedBySecretaryOfState := .ruledOut}} = .ruledOut :=
  by decide +kernel

example : relatedArticle5Restriction .established .ruledOut = .ruledOut ∧
    relatedArticle5Restriction .established .established = .established ∧
    dutiesAfterDecision .established .established = ⟨.established, .ruledOut⟩ ∧
    dutiesAfterDecision .established .ruledOut = ⟨.established, .established⟩ ∧
    dutiesAfterDecision .established .unverified = ⟨.established, .unverified⟩ :=
  by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "edition-capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    capture = json.loads(args.capture.read_bytes())
    require(capture["audit_date"] == str(AS_OF), "The source snapshot differs")
    result = verify(OfficialSources(CACHE / "official", offline=True), capture["acts"][ACT])
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "ImmigrationDataExemptionCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": str(AS_OF), **result, "capture_sha256": digest(args.capture),
               "proof": {"file": proof.name, "sha256": digest(proof)},
               "model_sha256": digest(MODEL), "script_sha256": digest(Path(__file__))}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The immigration exemption receipt differs")
    json_file(args.output / "immigration-exemption-sources.json", receipt)
    print("Checked the immigration exemption's three regimes and two Court of Appeal judgments")


if __name__ == "__main__":
    main()
