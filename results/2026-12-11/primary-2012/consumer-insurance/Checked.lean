import UKLaw.Legislation.ConsumerInsurance2012

open Std.Time UKLaw UKLaw.Legislation.ConsumerInsurance2012

example : assent = ⟨2012, 3, 8, by decide +kernel⟩ ∧
    orderMade = ⟨2013, 2, 27, by decide +kernel⟩ ∧
    commencement = ⟨2013, 4, 6, by decide +kernel⟩ ∧
    insuranceActAssent = ⟨2015, 2, 12, by decide +kernel⟩ ∧
    earliestAppointment = ⟨2013, 3, 8, by decide +kernel⟩ ∧
    omissionDay = ⟨2016, 8, 12, by decide +kernel⟩ := by decide +kernel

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

/- DRN-3444940, pp. 3–4. Take the Ombudsman's factual findings as inputs.
   The issue tested is the proportional remedy before the policy excess.
   No inference about the contract entry date from the date of the loss. -/
private def actual := 17093
private def higher := 24696
private def base := 14955
private def published := 10351
private def deduction := 4604
private def displayTenths := 308

private def award : Assessment (Option Fraction) :=
  (rights failure .higherOnly .ruledOut).map fun r =>
    adjustedClaim r ⟨false, true⟩ (some base) none (some (actual, higher))

example : award = .established (some ⟨base * actual, higher⟩) ∧
    base * actual * 8232 = 85208605 * higher ∧
    published + deduction = base := by decide +kernel

/-- Check the reported rounding without imposing a statutory rounding rule. -/
example : (2 * published - 1) * higher < 2 * base * actual ∧
    2 * base * actual < (2 * published + 1) * higher ∧
    (2 * displayTenths - 1) * higher < 2000 * (higher - actual) ∧
    2000 * (higher - actual) < (2 * displayTenths + 1) * higher ∧
    (base * (1000 - displayTenths) + 500) / 1000 ≠ published := by decide +kernel
