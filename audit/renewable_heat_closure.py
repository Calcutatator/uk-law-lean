"""Check the Northern Ireland renewable heat scheme closure and its savings."""

import argparse
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path

from .bulk_inputs import digest
from .judgment_sources import VisibleHTML, plain
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require
from .secondary_effects import OUTPUT as EFFECT_LEDGER, json_gzip
from .sources import CACHE, OfficialSources

OUTPUT = Path("results/2026-12-11/ni-rhi-closure")
WORK = CACHE / "ni-rhi-closure"
MODEL = Path("UKLaw/Legislation/RenewableHeatClosure.lean")
INSTRUMENT = "nisr/2026/155"
CLOSURE_ACT = "nia/2026/5"
FORMER_RULES = {"nisr/2012/396": "reg. 46(a)", "nisr/2017/32": "reg. 46(e)", "nisr/2025/195": "reg. 46(f)"}
MINUTES = ("https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/"
           "session-2026---2027/monday-7-september-2026/")
REPORT = "https://aims.niassembly.gov.uk/officialreport/report.aspx?docID=496564&eveDate=2026%2F09%2F07"
MOTION = "the draft renewable heat incentive scheme (closure) regulations (northern ireland) 2026"


def visible_text(path):
    visible = VisibleHTML()
    visible.feed(path.read_text(encoding="utf-8"))
    return plain("".join(visible.content)).casefold()


def assembly_approval():
    minutes = WORK / "assembly-minutes.html"
    report = WORK / "assembly-report.html"
    published = visible_text(minutes)
    heading = re.match(r"^monday, (\d{1,2} september 20\d{2})\b", published)
    require(heading is not None, "Missing dated heading in the Assembly minutes")
    day = datetime.strptime(heading[1], "%d %B %Y").date()
    section = re.search(rf"11\.1 motion: {re.escape(MOTION)}\b(.+?)12\. committee business", published)
    require(section is not None and "the question being put, the motion was carried." in section[1],
            "The minutes do not establish that the draft was approved")
    resolved = f"question put and agreed to. resolved: that {MOTION} be approved."
    hansard = visible_text(report)
    require(f"monday {day.strftime('%d %B %Y').casefold()}" in hansard and resolved in hansard,
            "The Official Report differs from the minutes")
    return {"day": day.isoformat(), "minutes": {"url": MINUTES, "sha256": digest(minutes), "motion": section[0]},
            "report": {"url": REPORT, "sha256": digest(report), "resolution": resolved}}


def regulation_evidence(sources):
    original = sources.document(INSTRUMENT, "made")
    clauses = checked(original, INSTRUMENT, {
        "regulation/1/2": ("on the day following the day on which they are approved by resolution of the Assembly",),
        "regulation/2": ("These Regulations expire on",),
        "regulation/7/1": ("must convert an existing accreditation", "if satisfied that"),
        "regulation/7/1/a": ("complied with regulation 6",),
        "regulation/7/1/b": ("installation is an eligible installation",),
        "regulation/7/3": ("deemed to take effect on conversion day", "even if conversion day occurs before"),
        "regulation/8/1": ("If an existing accreditation is not converted, it is revoked",),
        "regulation/8/2": ("on the day these Regulations come into operation",),
        "regulation/9/1": ("day following its final quarter day",),
        "regulation/9/2": ("periodic support payment under the 2012 Regulations is payable", "on and including"),
        "regulation/9/3": ("Where there is no final quarter day", "that the Department considers appropriate"),
        "regulation/44/1": ("Part 5 of the 2012 Regulations", "entitlement to that periodic support payment arose before"),
        "regulation/44/2": ("in respect of a period of time in which the person is entitled to an annual closure payment",),
        "regulation/44/3": ("Regulation 24 of the 2012 Regulations", "received notification", "before the coming into operation"),
        "regulation/44/4": ("Regulation 24A of the 2012 Regulations", "received notification", "before the coming into operation"),
        "regulation/44/5": ("Regulation 50 of the 2012 Regulations", "application for the review was made", "before the coming into operation"),
        "regulation/44/7": ("existing accreditation is revoked under these Regulations", "regulation 47", "as a civil debt"),
        "regulation/44/8": ("continue to apply by virtue of this regulation cease to apply on",),
        "regulation/45": ("regulations 38 and 39 apply", "the application for the review was made before the expiry"),
        "regulation/46": ("The following are revoked",),
        "regulation/46/a": ("the Renewable Heat Incentive Scheme Regulations (Northern Ireland) 2012",),
        "regulation/46/e": ("the Renewable Heat Incentive Scheme (Amendment) Regulations (Northern Ireland) 2017 (SR 2017/32)",),
        "regulation/46/f": ("the Renewable Heat Incentive Scheme (Amendment) Regulations (Northern Ireland) 2025 (SR 2025/195)",),
    })
    start, end = printed_date(clauses["regulation/9/2"])
    expiry, = printed_date(clauses["regulation/2"])
    cease, = printed_date(clauses["regulation/44/8"])
    act = sources.document(CLOSURE_ACT, "enacted")
    act_clauses = checked(act, CLOSURE_ACT, {
        "section/1/3": ("Regulations may be made under section 113 to close, partially or completely",),
        "section/1/11": ("take the same procedure for making",),
        "section/2/1": ("day after receiving Royal Assent",),
    })
    interpretation = sources.document("apni/1954/33/section/14", str(AS_OF))
    time_rule = checked(interpretation, "apni/1954/33", {
        "section/14/2": ("fixed or ascertained in any other manner", "expiration of the day before that particular day"),
    })
    uk_interpretation = sources.document("ukpga/1978/30", str(AS_OF))
    uk_time_rule = checked(uk_interpretation, "ukpga/1978/30", {
        "section/4/a": ("at the beginning of that day",),
        "section/23/1": ("apply, so far as applicable", "to subordinate legislation made after"),
    })
    return {"instrument": reference(original), "instrument_clauses": clauses, "first_quarter_end": start,
            "last_quarter_end": end, "former_rules_cease": cease, "expiry": expiry,
            "act": reference(act), "act_clauses": act_clauses, "act_assent": read_assent(act)["day"],
            "interpretation_act": reference(interpretation), "interpretation_clause": time_rule,
            "uk_interpretation_act": reference(uk_interpretation), "uk_interpretation_clauses": uk_time_rule}


def publisher_evidence(sources, feeds):
    def readings(item):
        return [effect_record(element, AS_OF) for *_, element in raw_effects(sources, feeds[item])]

    rows = readings(INSTRUMENT)
    require(rows and all(row["affecting_act"] == INSTRUMENT and row["type"] == "coming into force" for row in rows),
            "The closure rules' changes feed contains other effects requiring review")
    require(all(len(row["stages"]) == 1 and row["stages"][0]["day"] for row in rows),
            "A recorded commencement date is ambiguous")
    revocations = {}
    for item, clause in FORMER_RULES.items():
        revocation, = (row for row in readings(item) if row["type"] == "revoked" and row["affecting_act"] == INSTRUMENT
                       and row["affecting_label"] == clause and row["affected_label"] == "Regulations")
        require(len(revocation["stages"]) == 1 and revocation["stages"][0]["day"], "The revocation date is ambiguous")
        revocations[item] = {"feed": feeds[item], "revocation_record": revocation}
    ledger = EFFECT_LEDGER / "incoming-effects.jsonl.gz"
    coincides = revocations["nisr/2025/195"]["revocation_record"]
    cohort, = (row for row in json_gzip(ledger) if row["attributes"]["URI"] == coincides["attributes"]["URI"])
    require(cohort["stages"] == coincides["stages"], "The individual and cohort feeds disagree")
    act = readings(CLOSURE_ACT)
    require(sorted(row["affected_label"] for row in act) == ["s. 1", "s. 2"]
            and all(row["type"] == "coming into force" and len(row["stages"]) == 1
                    and row["stages"][0]["day"] == "2026-06-18" for row in act),
            "The enabling Act's changes need review")
    return {"own_effects_feed": feeds[INSTRUMENT], "commencements": rows, "former_regulations": revocations,
            "act_effects_feed": feeds[CLOSURE_ACT], "act_effects": act,
            "cohort_effects_sha256": digest(ledger)}


def proof_source(result):
    law, publisher = result["law"], result["publisher"]
    approval = day_term(result["assembly"]["day"])
    days = dict.fromkeys(row["stages"][0]["day"] for row in publisher["commencements"])
    require(len(days) == 1, "The commencement dates differ in the captured feed")
    published, = days
    dates = ", ".join(day_term(law[key]) for key in ("first_quarter_end", "last_quarter_end", "former_rules_cease", "expiry"))
    revocation_days = ", ".join(day_term(r["revocation_record"]["stages"][0]["day"])
                                for r in publisher["former_regulations"].values())
    assent = day_term(law["act_assent"])
    return f"""import UKLaw.Legislation.RenewableHeatClosure
import UKLaw.Interpretation.RemovalAuthority

open Std.Time UKLaw UKLaw.Legislation.RenewableHeatClosure UKLaw.Interpretation.RemovalAuthority

def closure : Dates := ⟨{approval}, {dates}⟩

theorem recordedDaysPrecedeLegalCommencement :
    closure.commences = {day_term('2026-09-08')} ∧
    {day_term(published)} = closure.approval ∧
    ([{revocation_days}] : List PlainDate).all (fun day => day == closure.approval &&
      compareEndingDate (some (.onDay closure.commences)) (some day) == .differentDay) = true := by decide +kernel

theorem enablingActStartedBeforeTheRegulations :
    ({assent} : PlainDate).addDays 1 = {day_term('2026-06-18')} ∧
    compare (({assent} : PlainDate).addDays 1) closure.commences = .lt := by decide +kernel

theorem conversionAndRevocationUseDifferentTriggers :
    accreditation closure .established .established .established .ruledOut
      (.payableQuarterEnded {day_term(law['last_quarter_end'])}) = .established (.convertEffective {day_term('2026-09-01')}) ∧
    accreditation closure .established .ruledOut .unverified .established .unverified =
      .established (.revokeEffective closure.commences) ∧
    accreditation closure .established .unverified .unverified .unverified .unverified =
      .needsEvidence .subjectMatter := by decide +kernel

theorem formerPaymentsNeedPreExistingEntitlementWithoutOverlap :
    savedFormerUse closure {day_term(str(AS_OF))} (.periodicPayment closure.approval .ruledOut) = .established .part5 ∧
    savedFormerUse closure {day_term(str(AS_OF))} (.periodicPayment closure.approval .established) = .outsideRule ∧
    savedFormerUse closure {day_term(str(AS_OF))} (.periodicPayment closure.commences .ruledOut) = .outsideRule := by decide +kernel

theorem formerProcedureSavingsHaveSeparateConditions :
    savedFormerUse closure {day_term(str(AS_OF))} (.processOwnership closure.approval) = .established .regulation24 ∧
    savedFormerUse closure {day_term(str(AS_OF))} (.processRelocation closure.commences) = .outsideRule ∧
    savedFormerUse closure {day_term(str(AS_OF))} (.review closure.approval) = .established .regulation50 ∧
    savedFormerUse closure {day_term(str(AS_OF))} (.recoverOverpaymentAsDebt .established) = .established .regulation47 ∧
    savedFormerUse closure (closure.savedRulesCease.addDays 1) (.review closure.approval) = .outsideRule := by decide +kernel

example : savesClosureReview closure (closure.expiry.addDays (-1)) (closure.expiry.addDays 1) = .established [38, 39] ∧
    savesClosureReview closure closure.expiry (closure.expiry.addDays 1) = .needsEvidence .endingDate := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "effects.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    feeds = json.loads(args.capture.read_bytes())
    result = {"audit_day": str(AS_OF), "assembly": assembly_approval(), "law": regulation_evidence(sources),
              "publisher": publisher_evidence(sources, feeds), "model_sha256": digest(MODEL)}
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.RenewableHeatClosure"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    manifest_write(args.output / "effects.json", {k: feeds[k] for k in (INSTRUMENT, *FORMER_RULES, CLOSURE_ACT)})
    result = json.loads(json.dumps(result))
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The closure rule replay differs")
    manifest_write(args.output / "sources.json", result)
    print(f"Verified the closure savings, {len(result['publisher']['commencements'])} commencement entries and "
          f"{len(FORMER_RULES)} revocation entries against the Assembly resolution.")


if __name__ == "__main__":
    main()
