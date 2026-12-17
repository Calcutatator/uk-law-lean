"""Reconcile 2012 c.6 and test its remedies against a published ombudsman decision."""

import argparse
import json
import re
import subprocess
from collections import Counter
from decimal import Decimal
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import Request, urlopen

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_assessment import effect_record, raw_effects
from .provision_commencement import day_term
from .recovered_appointments import require
from .social_housing_2013 import making_day
from .sources import CACHE, LEG, OfficialSources

ACT, ORDER, INTERPRETATION, AMENDING = "ukpga/2012/6", "uksi/2013/450", "ukpga/1978/30", "ukpga/2015/4"
AS_OF = "2026-12-11"
OUTPUT = Path("results/2026-12-11/primary-2012/consumer-insurance")
PRIMARY = OUTPUT.parent / "primary-sources.json"
DATED = OUTPUT.parent / "dated-sources.json"
MODULE = "UKLaw.Legislation.ConsumerInsurance2012"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
PERIODS = Path("UKLaw/Interpretation/Periods.lean")
DECISION = "DRN-3444940"
PDF = CACHE / "consumer-insurance-2012" / f"{DECISION}.pdf"
DECISION_URL = f"https://www.financial-ombudsman.org.uk/decision/{DECISION}.pdf"
DECISION_PIN = "fad194f8bfd55dac87515e3501908b57a014a384fd0154ba23612f46428153b4"
PINS = {
    (ACT, "enacted"): "cb52adad9241775f7eb8044ee2eb37079d37917354bd4c579ae45d7e3ac035e4",
    (ACT, AS_OF): "7d999050783508d65f3ef83bdd49774f78cd646a0e763af1351487f60fc362f6",
    (ORDER, "made"): "048c78f8f0d57b7c8dc7521d254956c6942532da2a720bc2a9ceb49f1273a0c3",
    (INTERPRETATION, AS_OF): "3fb5570ea5b09cad7996d72337d9a71928acbcaffe9045b77998443cb965c4a4",
    (AMENDING, "enacted"): "943986d4e6d1d70af7fdc0127478dc8b3e107017d86a2c8a657dbbe965d0a263",
}
TITLE = "Consumer Insurance (Disclosure and Representations) Act 2012"
PARA = "schedule/1/paragraph/"
MATH = "{http://www.w3.org/1998/Math/MathML}"
OMITTED = {"section/2/5", "section/11/1", "section/11/2"}
GROUP = "the insurer shows that without the misrepresentation, that insurer would not have agreed to provide " \
        "cover for C at all, or would have done so only on different terms."
TIMING = {
    "section/12/2": "Section 1 and this section come into force on the day on which this Act is passed, but "
                    "otherwise this Act comes into force on such day as the Treasury may by order made by "
                    "statutory instrument appoint.",
    "section/12/3": "An order under subsection (2) may not appoint a day sooner than the end of the period "
                    "of 1 year beginning with the day on which this Act is passed.",
    "section/12/4": "This Act applies only in relation to consumer insurance contracts entered into, and variations "
                    "to consumer insurance contracts agreed, after the Act comes into force. In the case of group "
                    "insurance (see section 7), that includes the provision of cover for C by means of an insurance "
                    "contract entered into by A after the Act comes into force, or varied or extended so as to do so "
                    "after the Act comes into force.",
    "section/12/6": "Apart from the provisions listed in subsection (7), this Act extends to England and Wales, "
                    "Scotland and Northern Ireland.",
    "section/12/7/a": "subsection (3) extends to England and Wales and Scotland only;",
    "section/12/7/b": "subsection (4) extends to Northern Ireland only.",
}
REVIEWED = {
    "section/1": "wholly or mainly for purposes unrelated to the individual's trade, business or profession",
    "section/2/1": "before a consumer insurance contract is entered into or varied",
    "section/2/2": "take reasonable care not to make a misrepresentation",
    "section/2/3": "is capable of being a misrepresentation",
    "section/2/4": "replaces any duty",
    "section/3/1": "all the relevant circumstances",
    "section/3/3": "that of a reasonable consumer",
    "section/3/4": "was, or ought to have been, aware",
    "section/3/5": "dishonestly is always to be taken as showing lack of reasonable care",
    "section/4/1/a": "in breach of the duty set out in section 2(2), and",
    "section/4/1/b": "that insurer would not have entered into the contract (or agreed to the variation) at all, "
                     "or would have done so only on different terms.",
    "section/4/3": "only such remedies available are set out in Schedule 1.",
    "section/5/2/a": "did not care whether or not it was untrue or misleading, and",
    "section/5/2/b": "did not care whether or not it was relevant to the insurer.",
    "section/5/3": "careless if it is not deliberate or reckless",
    "section/5/4": "for the insurer to show",
    "section/5/5": "unless the contrary is shown",
    "section/5/5/a": "knowledge of a reasonable consumer",
    "section/5/5/b": "clear and specific question",
    "section/6/2": "not capable of being converted into a warranty",
    "section/7/4": "does not affect the contract so far as it relates to the others",
    "section/8/2/b": "determined by reference to L",
    "section/9": "for the purposes of this Act only",
    "section/10/1": "to that extent of no effect",
    "section/10/3": "contract for the settlement of a claim",
    PARA + "2/a": "may avoid the contract and refuse all claims",
    PARA + "2/b": "except to the extent (if any) that it would be unfair",
    PARA + "5": "may avoid the contract and refuse all claims, but must return the premiums paid",
    PARA + "6": "on those different terms if the insurer so requires",
    PARA + "7": "would have charged a higher premium, the insurer may reduce proportionately",
    PARA + "8": "under the different terms provided for by virtue of paragraph 6",
    PARA + "9/1/b": "does not relate to any outstanding claim",
    PARA + "9/4": "either (or both) of the rights conferred by paragraph 6 or 7",
    PARA + "9/5": "may not terminate a contract under sub-paragraph (4)(b) if it is wholly or mainly one of life insurance",
    PARA + "9/6": "consumer may terminate the contract by giving reasonable notice",
    PARA + "9/7": "must refund any premiums paid for the terminated cover in respect of the balance",
    PARA + "9/8": "does not affect the treatment of any claim arising under the contract in the period before termination",
    PARA + "9/9": "Nothing in this paragraph affects any contractual right",
    PARA + "11": "can reasonably be treated separately",
    PARA + "12": "whole contract (for this purpose treated as including the variation)",
    PARA + "14": "that part of the contract which provides for cover for C",
    PARA + "15": "claims and premiums in relation to that cover",
    PARA + "16/a": "whoever paid the premiums",
    PARA + "16/b": "in paragraph 9(4) and (6), as a reference to A",
    PARA + "17": "subject to the provisions of this Schedule",
    "schedule/2/paragraph/3/1": "unless, in the light of all the relevant circumstances",
}


def words(doc, item):
    return {path: plain(" ".join(parts)).replace("’", "'").replace("“ ", "“").replace(" ”", "”")
            for path, parts in source_words(doc, item).items()}


def assent(doc):
    value = read_assent(doc)
    require(value["printed_dates"] == (value["day"],), "Review printed and reported Royal Assent")
    return value["day"]


def appointment(preamble, clauses):
    require(preamble == f"The Treasury, in exercise of the power conferred by section 12(2) of the {TITLE}, "
            "make the following Order:" and set(clauses) == {"article/1", "article/2"}
            and clauses["article/2"] == f"Sections 2 to 11 of, and Schedules 1 and 2 to, the {TITLE} "
            "come into force on 6th April 2013.", "Review the Treasury appointment")
    day, = printed_date(clauses["article/2"])
    return day


def compare_passages(original, dated):
    for k, text in TIMING.items():
        require(original.get(k) == text, f"Review timing at {k}")
    for k, text in REVIEWED.items():
        require(text in original.get(k, ""), f"Review the rule at {k}")
    omitted = {k: v for k, v in original.items() if any(k == p or k.startswith(p + "/") for p in OMITTED)}
    require(len(original) == 135 and len(omitted) == 11 and dated ==
            {k: v for k, v in original.items() if k not in omitted}, "Unexpected difference between Act editions")
    return omitted


def formula(root):
    provision, = root.findall(f".//{LEG}P1[@id='schedule-1-paragraph-8']")
    formula, = provision.iter(LEG + "Formula")
    math, = formula.iter(MATH + "math")
    fraction, = math.iter(MATH + "mfrac")
    top, bottom = [plain(" ".join(n.itertext())) for n in fraction]
    tokens = [plain(t.text) for t in math.iter() if t.text and t.text.strip()]
    require((top, bottom) == ("Premium actually charged", "Higher premium") and
            tokens in (["X", "=", top, bottom, "×", "100"], ["X", "=", top, bottom, "x", "100"]),
            "Review MathML premium ratio")
    return {"numerator": top, "denominator": bottom, "percentage_multiplier": int(tokens[-1])}


def group_override(root):
    node, = root.findall(f".//{LEG}P2[@id='section-7-3']//{LEG}BlockAmendment//{LEG}Text")
    value = plain(" ".join(node.itertext()))
    require(value == GROUP, "Group cover has a different inducement test")
    return value


def effects(sources, day):
    from datetime import date

    primary, secondary = (feed_for(sources, item) for item in (ACT, ORDER))
    require(primary["complete"] and primary["unique_entries"] == primary["total_reported"] == 33 and
            secondary["complete"] and secondary["unique_entries"] == secondary["total_reported"] == 0,
            "Review the Act or appointment changes")
    expected = [f"s. {i}" for i in range(2, 12)]
    expected += [f"Sch. {s} para. {p}" for s, n in [(1, 17), (2, 4)] for p in range(1, n + 1)]
    signatures = Counter()
    for *_, raw in raw_effects(sources, primary):
        row = effect_record(raw, date.fromisoformat(AS_OF))
        stage, = row["stages"]
        require(stage["qualification"] == "whole" and stage["attributes"]["Applied"] == "true", "Review stage")
        signatures[(row["affected_label"], row["affecting_act"], row["affecting_label"], row["type"], stage["day"])] += 1
    wanted = [(p, ORDER, "art. 2", "coming into force", day) for p in expected]
    wanted += [("s. 2(5)", AMENDING, "s. 14(4)", "omitted", "2016-08-12"),
               ("s. 11(1)(2)", AMENDING, "s. 21(6)", "omitted", "2016-08-12")]
    require(signatures == Counter(wanted), "Review published effects on the Act")
    return {"act": primary, "order": secondary, "verified_subjects": expected,
            "omissions": [list(r) for r in wanted[-2:]]}


def later_changes(doc):
    passages = words(doc, AMENDING)
    checks = {"14/4": "subsection (5) is omitted.", "21/6": "subsections (1) and (2) are omitted.",
              "22/1": "Part 2 (and section 21) and section 14 apply only in relation to",
              "22/1/a": "contracts of insurance entered into after the end of the relevant period",
              "22/1/b": "variations, agreed after the end of the relevant period",
              "22/3": "18 months beginning with the day on which this Act is passed",
              "23/2": "18 months beginning with the day on which it is passed"}
    selected = {k: passages["section/" + k] for k in checks}
    require(all(v in selected[k] for k, v in checks.items()) and TITLE in selected["14/4"] and TITLE in selected["21/6"],
            "Review the transitional rules for the two omissions")
    return selected


def ombudsman_findings(pages):
    require(len(pages) == 4 and pages[0].startswith(DECISION), "Unexpected decision identity or pages")
    reason, award = pages[2:]
    require("failed to take reasonable care" in reason and "made a qualifying misrepresentation" in reason and
            "treated as careless (rather than deliberate or reckless)" in reason and
            "still have provided cover – but charged a higher premium" in reason and
            "uphold Mr W’s complaint in part" in award, "Review the ombudsman's findings")
    match = re.search(r"premium paid by Mr W was £([\d.]+) and the .*? is £([\d.]+) then the proportionate "
                      r"reduction should be ([\d.]+)%. Applying this proportion to the estimated repair cost of "
                      r"£([\d,]+) gives a proportionate reduction of £([\d,]+). That is, Mr W should receive "
                      r"£([\d,]+) \(less the policy excess\)", award)
    require(match, "Missing published calculation or policy excess")
    actual, higher = (int(Decimal(v) * 100) for v in match.group(1, 2))
    base, deduction, net = (int(v.replace(",", "")) for v in match.group(4, 5, 6))
    require(0 < actual < higher and base == net + deduction and
            f"reduction of {match[3]}% (£{match[5]}) of the estimated repair cost of £{match[4]} "
            "(less the policy excess)" in award, "Review the final direction")
    exact = Fraction(base * actual, higher)
    tenths = int(Decimal(match[3]) * 10)
    require(round(exact) == net and round(base - exact) == deduction and
            round(Fraction(1000 * (higher - actual), higher)) == tenths, "Rounding no longer reconciles")
    return {"decision": DECISION, "url": DECISION_URL, "sha256": DECISION_PIN,
            "role": "Case-specific Financial Ombudsman findings. No judicial precedent or independent fact finding.",
            "pages": {"3": "lack of reasonable care, qualifying, careless, cover available at higher premium",
                      "4": "premium ratio and direction before policy excess"},
            "actual_pence": actual, "higher_pence": higher, "base_pounds": base, "net_before_excess_pounds": net,
            "deduction_pounds": deduction, "displayed_deduction_tenths_percent": tenths,
            "exact_pre_excess_pounds": [exact.numerator, exact.denominator]}


def decision(offline):
    if not PDF.exists() and not offline:
        with urlopen(Request(DECISION_URL, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"}), timeout=30) as r:
            raw = r.read()
        require(sha256(raw).hexdigest() == DECISION_PIN, "Ombudsman PDF changed")
        PDF.parent.mkdir(exist_ok=True, parents=True)
        PDF.write_bytes(raw)
    raw = PDF.read_bytes()
    require(sha256(raw).hexdigest() == DECISION_PIN, "Wrong cached Ombudsman PDF")
    text = subprocess.run(["pdftotext", "-layout", "-enc", "UTF-8", "-", "-"], input=raw,
                          stdout=subprocess.PIPE, check=True).stdout.decode()
    return ombudsman_findings([plain(p) for p in text.split("\f") if p.strip()])


def evidence(offline=True):
    sources = OfficialSources(CACHE / "official", offline=offline)
    docs = {key: sources.document(*key) for key in PINS}
    require({k: doc.digest for k, doc in docs.items()} == PINS, "A reviewed edition changed")
    original, current = docs[ACT, "enacted"], docs[ACT, AS_OF]
    order, amending = docs[ORDER, "made"], docs[AMENDING, "enacted"]
    dated_row = json.loads(DATED.read_bytes())["by_act"][ACT]
    require(reference(original) == json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"]
            and all(dated_row[k] == v for k, v in reference(current).items()), "Act differs from 2012 register")
    act, dated = words(original, ACT), words(current, ACT)
    removed = compare_passages(act, dated)
    ratio, group = formula(original.root), group_override(original.root)
    require(ratio == formula(current.root) and group == group_override(current.root), "Review non-text clauses")
    interpretation = words(docs[INTERPRETATION, AS_OF], INTERPRETATION)["section/4/a"]
    require("at the beginning of that day" in interpretation, "Review the start instant")
    preamble, acts = enabling_sources(order)
    clauses = words(order, ORDER)
    require(acts == [ACT], "Check the appointment power")
    day = appointment(preamble, clauses)
    dates = {"assent": assent(original), "orderMade": str(making_day(order.root)), "commencement": day,
             "insuranceActAssent": assent(amending)}
    return {"sources": [reference(d) for d in docs.values()], "dates": dates, "preamble": preamble, "articles": clauses,
            "interpretation_s4a": interpretation, "common_passages": dated, "omitted_passages": removed,
            "insurance_act_2015": later_changes(amending), "effects": effects(sources, day),
            "group_substitution": group, "formula": ratio, "ombudsman": decision(offline),
            "model_sha256": digest(MODEL), "periods_sha256": digest(PERIODS), "reader_sha256": digest(Path(__file__))}


def proof_source(result):
    dates, fos = result["dates"], result["ombudsman"]
    facts = " ∧\n    ".join(f"{name} = {day_term(day)}" for name, day in dates.items())
    omissions = result["effects"]["omissions"]
    require(len({r[-1] for r in omissions}) == 1, "Separate omission days need separate review")
    n, d = fos["exact_pre_excess_pounds"]
    return f"""import {MODULE}

open Std.Time UKLaw {MODULE}

example : {facts} ∧
    earliestAppointment = ⟨2013, 3, 8, by decide +kernel⟩ ∧
    omissionDay = {day_term(omissions[0][-1])} := by decide +kernel

example : starts .definitions = assent ∧ starts .finalSection = assent ∧
    starts .remainingSections = commencement ∧ starts .schedules = commencement ∧
    extendsTo .section11_3 .scotland = true ∧ extendsTo .section11_3 .northernIreland = false ∧
    extendsTo .section11_4 .england = false ∧ extendsTo .section11_4 .northernIreland = true ∧
    extendsTo .schedules .northernIreland = true := by decide +kernel

private def personal : ContractFacts := ⟨.established, .established, .established, .established⟩
private def laterEvent : Option EventTime := some ⟨commencement.addDays 1, none⟩
private def earlierEvent : Option EventTime := some ⟨commencement.addDays (-1), none⟩

example : applies personal (.entry earlierEvent) = .ruledOut ∧
    applies personal (.entry (some ⟨commencement, none⟩)) = .unverified ∧
    applies personal (.entry (some ⟨commencement, some 0⟩)) = .ruledOut ∧
    applies personal (.variation (some ⟨commencement, some 1⟩) .unverified) = .established ∧
    applies personal (.variation laterEvent .established) = .established ∧
    applies personal (.entry none) = .unverified ∧
    applies ⟨.established, .established, .ruledOut, .established⟩ (.entry laterEvent) = .ruledOut := by
  decide +kernel

example : applies personal (.group .entry earlierEvent .established .established .established) = .ruledOut ∧
    applies personal (.group .extension laterEvent .established .established .established) = .established ∧
    applies personal (.group .variation laterEvent .established .ruledOut .established) = .ruledOut ∧
    applies personal (.group .variation laterEvent .established .established .unverified) = .unverified ∧
    unitOfCover (.variation laterEvent .established) = some .variationAlone ∧
    unitOfCover (.variation laterEvent .ruledOut) = some .contractIncludingVariation ∧
    unitOfCover (.variation laterEvent .unverified) = none ∧
    fairnessSubject .cOnly = .premiumPayerForC ∧ noticeParty .cOnly = .policyholderA := by decide +kernel

example : omissionTiming (some (omissionDay.addDays (-1))) = .ruledOut ∧
    omissionTiming (some omissionDay) = .established ∧ omissionTiming none = .unverified ∧
    informationAndMind .established = some (.consumer, .lifeAssured) ∧
    insurerAgent .ruledOut .established .ruledOut .unverified = .established ∧
    insurerAgent .ruledOut .ruledOut .ruledOut .ruledOut = .ruledOut ∧
    termIneffectiveToExtent .established .established = .ruledOut ∧
    termIneffectiveToExtent .established .ruledOut = .established ∧
    conversionBar .established .established = .established := by decide +kernel

private def failure : Conduct := ⟨.established, .unverified, .established⟩
private def noFinding : Mind := ⟨.unverified, .unverified, .unverified, .unverified⟩
private def ordinary : Mind := ⟨.ruledOut, .ruledOut, .established, .ruledOut⟩

example : breach ⟨.unverified, .ruledOut, .established⟩ = .unverified ∧
    breach ⟨.established, .established, .unverified⟩ = .established ∧
    qualifying failure .differenceNotShown = .ruledOut ∧
    qualifying failure .unassessed = .unverified ∧
    qualifying failure .higherOnly = .established ∧
    knowledge .ruledOut .established .ruledOut = .established ∧
    relevanceKnowledge .ruledOut .established .established = .ruledOut ∧
    deliberateOrReckless ⟨.ruledOut, .established, .established, .ruledOut⟩ = .established ∧
    deliberateOrReckless ordinary = .ruledOut := by decide +kernel

example : assess personal (.entry earlierEvent) failure .both ordinary = .outsideRule ∧
    assess personal (.entry laterEvent) failure .both noFinding = .needsEvidence .subjectMatter ∧
    assess personal (.variation laterEvent .established) failure .both ordinary =
      .established (.variationAlone, .adjustments true true) ∧
    assess personal (.group .extension laterEvent .established .established .established)
      failure .wouldDecline ordinary = .established (.cOnly, .mayAvoidAndRefuse .allPremiums) ∧
    rights failure .higherOnly .established = .established (.mayAvoidAndRefuse .unfairToRetainExtent) ∧
    rights failure .lowerPremiumOnly .ruledOut = .established (.adjustments false false) ∧
    rights failure .differenceNotShown .established = .outsideRule := by decide +kernel

example : premiumReturn .allPremiums 80 none = some 80 ∧
    premiumReturn .unfairToRetainExtent 80 none = none ∧
    premiumReturn .unfairToRetainExtent 80 (some 25) = some 25 ∧
    premiumReturn .unfairToRetainExtent 80 (some 81) = none := by decide +kernel

private def both : Remedy := .adjustments true true
private def requireBoth : Election := ⟨true, true⟩

example : adjustedClaim both requireBoth (some 100) (some 80) (some (75, 100)) = some ⟨6000, 100⟩ ∧
    adjustedClaim both ⟨false, true⟩ (some 100) (some 80) (some (75, 100)) = some ⟨7500, 100⟩ ∧
    adjustedClaim both ⟨true, false⟩ (some 100) (some 80) none = some ⟨80, 1⟩ ∧
    adjustedClaim both ⟨false, false⟩ (some 100) none none = some ⟨100, 1⟩ ∧
    adjustedClaim both requireBoth (some 100) none (some (75, 100)) = none ∧
    adjustedClaim (.adjustments false true) requireBoth (some 100) (some 80) (some (75, 100)) = none ∧
    adjustedClaim both requireBoth (some 100) (some 80) none = none ∧
    reduced 100 0 0 = none ∧ reduced 100 80 75 = none ∧ reduced 100 75 75 = none := by decide +kernel

example : futureOptions both .established .ruledOut .established = ⟨.ruledOut, .ruledOut, .ruledOut⟩ ∧
    futureOptions both .ruledOut .established .established = ⟨.established, .ruledOut, .established⟩ ∧
    futureOptions both .ruledOut .ruledOut .ruledOut = ⟨.established, .established, .ruledOut⟩ ∧
    futureOptions (.mayAvoidAndRefuse .allPremiums) .ruledOut .ruledOut .ruledOut =
      ⟨.ruledOut, .ruledOut, .ruledOut⟩ ∧
    refundForBalance .established (some 55) = .established 55 ∧
    refundForBalance .established none = .needsEvidence .subjectMatter ∧
    earlierClaimProtected (some ⟨commencement, 99⟩) (some ⟨commencement, 100⟩) = .established ∧
    earlierClaimProtected none (some ⟨commencement, 100⟩) = .unverified := by decide +kernel

/- {DECISION}, pp. 3–4. Take the Ombudsman's factual findings as inputs.
   The issue tested is the proportional remedy before the policy excess.
   No inference about the contract entry date from the date of the loss. -/
private def actual := {fos["actual_pence"]}
private def higher := {fos["higher_pence"]}
private def base := {fos["base_pounds"]}
private def published := {fos["net_before_excess_pounds"]}
private def deduction := {fos["deduction_pounds"]}
private def displayTenths := {fos["displayed_deduction_tenths_percent"]}

private def award : Assessment (Option Fraction) :=
  (rights failure .higherOnly .ruledOut).map fun r =>
    adjustedClaim r ⟨false, true⟩ (some base) none (some (actual, higher))

example : award = .established (some ⟨base * actual, higher⟩) ∧
    base * actual * {d} = {n} * higher ∧
    published + deduction = base := by decide +kernel

/-- Check the reported rounding without imposing a statutory rounding rule. -/
example : (2 * published - 1) * higher < 2 * base * actual ∧
    2 * base * actual < (2 * published + 1) * higher ∧
    (2 * displayTenths - 1) * higher < 2000 * (higher - actual) ∧
    2000 * (higher - actual) < (2 * displayTenths + 1) * higher ∧
    (base * (1000 - displayTenths) + 500) / 1000 ≠ published := by decide +kernel
"""


def report(result):
    c = result["ombudsman"]
    n, d = c["exact_pre_excess_pounds"]
    return f"""# Consumer insurance and misrepresentation

The [2012 Act](https://www.legislation.gov.uk/ukpga/2012/6/2026-12-11) defines
the consumer duty. Sections 1 and 12 started on 8 March 2012. The Treasury made
[SI 2013/450](https://www.legislation.gov.uk/uksi/2013/450/made) on 27 February
2013 and appointed 6 April 2013 for sections 2–11 and both schedules. The
one-year restriction in section 12(3) limits the appointed day. The earlier
making date passes this particular check.

## Which transaction counts

Section 12(4) looks at entry or agreement to vary, including an entry, variation
or extension providing group cover. A claim date alone cannot establish
application. This model reads “after” strictly relative to the beginning of the
appointed day under [Interpretation Act 1978 section 4(a)](https://www.legislation.gov.uk/ukpga/1978/30/section/4).
It excludes the exact starting instant. A date alone on 6 April remains
unresolved. The extent exceptions concern section 11(3) and (4).

The official changes feed records 31 appointments and two later omissions.
The [Insurance Act 2015](https://www.legislation.gov.uk/ukpga/2015/4/enacted)
removed sections 2(5) and 11(1)–(2) from the revised text on 12 August 2016.
Sections 22(1), (3) and 23(2) require separate attention to contract and
variation dates. The reader checks the remaining extracted passages against
the edition for 11 December 2026, the group substitution and the premium
fraction in both MathML representations. Feed coverage has publication limits.

## How the remedy is selected

The insurer must show an underwriting difference in addition to the consumer's
breach. A missed confirmation request can amount to a misrepresentation.
That conclusion and the assessment of reasonable care need evidence.
Dishonesty establishes lack of care. The deliberate or reckless category
requires both limbs in section 5(2). The insurer bears the burden subject to
rebuttable presumptions. Missing evidence in this audit leaves the branch open.

| Established case | Statutory option under [Schedule 1](https://www.legislation.gov.uk/ukpga/2012/6/schedule/1) |
| --- | --- |
| Deliberate or reckless | Avoid and refuse claims. Return premiums to the extent retention would be unfair. |
| Careless, cover would be declined | Avoid and refuse claims with all premiums returned. |
| Careless, different non-premium terms | Apply those terms if required by the insurer. |
| Careless, higher premium | Optionally multiply the amount otherwise payable by actual premium charged divided by the higher premium. Apply any required changed terms first. |

Variation scope depends on reasonable separability. Group remedies concern C’s
cover. Fairness in retaining premiums is assessed for the payer. Notices under
paragraph 9(4) and (6) concern A. The life insurance restriction prevents the
insurer's paragraph 9 termination while preserving the other party's option
after notice. Outstanding claims, earlier claims, unused premiums and separate
contractual rights must be distinguished.

## A published calculation

[Financial Ombudsman decision {DECISION}]({DECISION_URL}), PDF pages 3–4,
treats a misrepresentation as careless and accepts that the insurer would
have charged more. On those findings the reader supplies a premium of
£{c['actual_pence']/100:,.2f} and an alternative premium of £{c['higher_pence']/100:,.2f}.
The payment on the £{c['base_pounds']:,} repair estimate before the excess is exactly
{n:,}/{d:,} pounds. This reconciles to the reported £{c['net_before_excess_pounds']:,}
and £{c['deduction_pounds']:,} reduction at whole-pound precision. Using the displayed
{c['displayed_deduction_tenths_percent']/10:.1f}% reduction as an intermediate calculation
would change the result. Lean checks the rounding intervals separately.
This example supplies no general rule about rounding or applying an excess.

## Boundaries and replay

The findings in this particular decision are inputs. It is an ombudsman
decision, with no claim here of judicial precedent or ultimate payment.
The model leaves reasonable care, knowledge, attribution, agency circumstances,
whether a variation can be separated, necessary modifications, underwriting,
premium allocation, fairness and reasonable notice to external findings.
It leaves any application of Marine Insurance Act 1906 section 84, contractual
rights, third-party claims and choice of law outside the calculation. It does
not decide an individual's cover. The Python reader validates sources and
maps them to explicit premises. Lean verifies the encoded implications.

[Source receipts](sources.json) and [kernel checks](Checked.lean) accompany the
[Lean definitions](../../../../UKLaw/Legislation/ConsumerInsurance2012.lean).
From the repository root, an offline replay with cached XML, feeds, the
published decision and Poppler uses the following command.

```sh
python -m audit.consumer_insurance_2012 --expect {OUTPUT}/sources.json --output /tmp/consumer-insurance-replay
```
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--online", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = evidence(not args.online)
    with TemporaryDirectory() as work:
        staging = Path(work)
        proof = staging / "Checked.lean"
        proof.write_text(proof_source(result), encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"] = digest(proof)
        summary = staging / "REPORT.md"
        summary.write_text(report(result), encoding="utf-8")
        result["report_sha256"] = digest(summary)
        manifest_write(staging / "sources.json", result)
        if args.expect:
            for path in staging.iterdir():
                expected = args.expect if path.name == "sources.json" else args.expect.parent / path.name
                require(path.read_bytes() == expected.read_bytes(), f"Consumer insurance replay differs at {path.name}")
        args.output.mkdir(parents=True, exist_ok=True)
        for path in staging.iterdir():
            (args.output / path.name).write_bytes(path.read_bytes())
    print(f"Checked 2012 c.6, {ORDER}, 33 published effects, both premium formulas and {DECISION}.")


if __name__ == "__main__":
    main()
