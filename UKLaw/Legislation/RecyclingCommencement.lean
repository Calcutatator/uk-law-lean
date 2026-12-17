import UKLaw.Evidence

namespace UKLaw.Legislation.RecyclingCommencement

open Std.Time

def financeActAssent : PlainDate := ⟨2026, 3, 18, by decide +kernel⟩
def ordinaryChangeDay : PlainDate := ⟨2027, 4, 1, by decide +kernel⟩

inductive Purpose where
  | makingRegulations
  | relatedExerciseOfPower
  | other
deriving DecidableEq, Repr

/-- Section 107(1)(b) and (2)(a). A reviewed finding identifies whether the
    amendment confers a power to make regulations or relates to its exercise. -/
def attributionAmendmentCommenced (purpose : Purpose) (day : PlainDate)
    (relatesToRegulatoryPower : Finding) : Finding :=
  if compare day ordinaryChangeDay != .lt then .established
  else if compare day financeActAssent == .lt then .ruledOut
  else match purpose with
  | .makingRegulations | .relatedExerciseOfPower => relatesToRegulatoryPower
  | .other => .ruledOut

def preConsumerOmissionCommenced (day : PlainDate) : Bool :=
  compare day ordinaryChangeDay != .lt

structure MaterialFacts where
  isPlastic : Finding
  recoveredFromManufacturingWaste : Finding
  processedByReprocessingFacility : Finding
  reusedInSameProcessAsGeneratedAndRecovered : Finding
  generatedByEndUsers : Finding
  noLongerUsableForIntendedPurpose : Finding
  returnedFromDistributionChain : Finding
  recoveredAsInputInPlaceOfPrimaryMaterial : Finding
  wouldOtherwiseBeWasteOrEnergyRecovery : Finding

def MaterialFacts.preConsumer (facts : MaterialFacts) : Finding :=
  ((facts.isPlastic.and facts.recoveredFromManufacturingWaste).and facts.processedByReprocessingFacility).and
    facts.reusedInSameProcessAsGeneratedAndRecovered.not

def MaterialFacts.postConsumer (facts : MaterialFacts) : Finding :=
  facts.isPlastic.and ((facts.generatedByEndUsers.and facts.noLongerUsableForIntendedPurpose).or
    facts.returnedFromDistributionChain)

/-- Finance Act 2021 section 49(4)–(6), with the omissions in Finance Act
    2026 section 106 applied on the day specified by section 107(2)(b). -/
def recoveredMaterialUnderSection49 (day : PlainDate) (facts : MaterialFacts) : Finding :=
  let origin := if preConsumerOmissionCommenced day then facts.postConsumer
    else facts.preConsumer.or facts.postConsumer
  (origin.and facts.recoveredAsInputInPlaceOfPrimaryMaterial).and facts.wouldOtherwiseBeWasteOrEnergyRecovery

private def manufacturingWaste : MaterialFacts :=
  ⟨.established, .established, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
    .established, .established⟩

theorem earlyScopeDoesNotApplyToOrdinaryTaxTreatment :
    attributionAmendmentCommenced .makingRegulations financeActAssent .established = .established ∧
    attributionAmendmentCommenced .makingRegulations financeActAssent .unverified = .unverified ∧
    attributionAmendmentCommenced .other financeActAssent .established = .ruledOut ∧
    attributionAmendmentCommenced .other ordinaryChangeDay .ruledOut = .established ∧
    preConsumerOmissionCommenced financeActAssent = false := by
  decide +kernel

theorem recoveredMaterialChangesOnTheStatutoryDay :
    recoveredMaterialUnderSection49 (ordinaryChangeDay.addDays (-1)) manufacturingWaste = .established ∧
    recoveredMaterialUnderSection49 ordinaryChangeDay manufacturingWaste = .ruledOut ∧
    recoveredMaterialUnderSection49 financeActAssent
      { manufacturingWaste with reusedInSameProcessAsGeneratedAndRecovered := .established } = .ruledOut ∧
    recoveredMaterialUnderSection49 ordinaryChangeDay
      { manufacturingWaste with returnedFromDistributionChain := .established } = .established := by
  decide +kernel

end UKLaw.Legislation.RecyclingCommencement
