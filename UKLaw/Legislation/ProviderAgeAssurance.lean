import UKLaw.Evidence

namespace UKLaw.ProviderAgeAssurance

open Std.Time

def regulationPowerStart : PlainDate := ⟨2017, 7, 31, by decide +kernel⟩
def digitalEconomyPart3Repeal : PlainDate := ⟨2023, 10, 26, by decide +kernel⟩
def onlineSafetySection81Start : PlainDate := ⟨2025, 1, 17, by decide +kernel⟩

/-- S.I. 2017/765 regulation 2(d) commenced only the power to make
    regulations under section 14(2). The effects record and section 212
    of the Online Safety Act establish the boundary at repeal. -/
def formerRegulationPowerInForce (day : PlainDate) : Bool :=
  compare day regulationPowerStart != .lt && compare day digitalEconomyPart3Repeal == .lt

/-- The source review locates no appointment for the ordinary duty under
    section 14(1). The commencement of section 14(2) leaves this value absent. -/
def formerDutyStart : Option PlainDate := none

structure CoveredServiceFacts where
  providerPublishesOrDisplaysPornographicContent : Finding
  contentExcludedBySection79 : Finding
  serviceExemptUnderSection80 : Finding
  significantNumberOfUKUsers : Finding
  targetsUKUsers : Finding
  servicePartExcludedUnderSection80_6 : Finding
  concernsServiceInUK : Finding
deriving Repr

/-- Sections 79 and 80, including the 2024 amendment already in force
    when section 81 began. The service-part exclusion is a separate
    condition from the exemption of the service as a whole. -/
def dutyApplies (day : PlainDate) (facts : CoveredServiceFacts) : Finding :=
  if compare day onlineSafetySection81Start == .lt then .ruledOut else
    let linkedToUK := facts.significantNumberOfUKUsers.or facts.targetsUKUsers
    [facts.providerPublishesOrDisplaysPornographicContent, facts.contentExcludedBySection79.not,
     facts.serviceExemptUnderSection80.not, linkedToUK, facts.servicePartExcludedUnderSection80_6.not,
     facts.concernsServiceInUK].foldl Finding.and .established

structure DutyEvidence where
  childrenCannotNormallyEncounterCoveredContent : Finding
  ageVerificationOrEstimationUsed : Finding
  highlyEffectiveAsUsed : Finding
  retainedUnderstandableWrittenRecordOfMethodsAndUse : Finding
  recordedRegardForRelevantPrivacyRules : Finding
  publishedSummaryOfMethodsAndUse : Finding
deriving Repr

/-- Whether the evidence establishes the requirements in section
    81(2)–(5) for a service part to which section 81 applies. -/
def requirementsMet (evidence : DutyEvidence) : Finding :=
  [evidence.childrenCannotNormallyEncounterCoveredContent, evidence.ageVerificationOrEstimationUsed,
   evidence.highlyEffectiveAsUsed, evidence.retainedUnderstandableWrittenRecordOfMethodsAndUse,
   evidence.recordedRegardForRelevantPrivacyRules, evidence.publishedSummaryOfMethodsAndUse].foldl Finding.and .established

end UKLaw.ProviderAgeAssurance
