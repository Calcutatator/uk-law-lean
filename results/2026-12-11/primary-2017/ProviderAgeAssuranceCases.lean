import UKLaw.Legislation.ProviderAgeAssurance

open Std.Time UKLaw UKLaw.ProviderAgeAssurance

example : regulationPowerStart = ⟨2017, 7, 31, by decide +kernel⟩ ∧
    digitalEconomyPart3Repeal = ⟨2023, 10, 26, by decide +kernel⟩ ∧
    formerRegulationPowerInForce ⟨2023, 10, 25, by decide +kernel⟩ = true ∧
    formerRegulationPowerInForce digitalEconomyPart3Repeal = false ∧ formerDutyStart = none :=
  by decide +kernel

private def covered : CoveredServiceFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut, .established⟩

example : onlineSafetySection81Start = ⟨2025, 1, 17, by decide +kernel⟩ ∧
    dutyApplies ⟨2025, 1, 16, by decide +kernel⟩ covered = .ruledOut ∧
    dutyApplies onlineSafetySection81Start covered = .established ∧
    dutyApplies onlineSafetySection81Start {covered with servicePartExcludedUnderSection80_6 := .established} = .ruledOut ∧
    dutyApplies onlineSafetySection81Start {covered with targetsUKUsers := .unverified} = .unverified :=
  by decide +kernel

example : requirementsMet ⟨.established, .established, .established, .established, .established, .established⟩ =
      .established ∧
    requirementsMet ⟨.established, .established, .established, .established, .established, .ruledOut⟩ = .ruledOut ∧
    requirementsMet ⟨.established, .established, .unverified, .established, .established, .established⟩ = .unverified :=
  by decide +kernel
