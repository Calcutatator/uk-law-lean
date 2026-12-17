import UKLaw.Legislation.MiddleLevelNavigation

open Std.Time UKLaw UKLaw.MiddleLevelNavigation

example : assentDay = ⟨2018, 11, 1, by decide +kernel⟩ ∧ actStart = ⟨2018, 11, 29, by decide +kernel⟩ :=
  by decide +kernel

-- Competing rules evaluated on the same candidate confirmation date.
private def candidateConfirmation : PlainDate := ⟨2021, 5, 28, by decide +kernel⟩
example : ordinaryStart (.confirmed candidateConfirmation none) .established =
      .established ⟨2021, 6, 25, by decide +kernel⟩ ∧
    ordinaryStart (.confirmed candidateConfirmation none) .ruledOut = .established ⟨2021, 6, 29, by decide +kernel⟩ ∧
    ordinaryStart (.confirmed candidateConfirmation none) .unverified = .needsEvidence .commencementText ∧
    ordinaryStart (.confirmed candidateConfirmation (some candidateConfirmation)) .unverified =
      .established candidateConfirmation ∧ ordinaryStart .unresolved .unverified = .needsEvidence .instrumentAuthority :=
  by decide +kernel

example : directedSafetyStart (some candidateConfirmation) none = .needsEvidence .appointment ∧
    directedSafetyStart (some candidateConfirmation) (some ⟨2022, 5, 27, by decide +kernel⟩) =
      .needsEvidence .conflictingRules ∧
    directedSafetyStart (some candidateConfirmation) (some ⟨2022, 5, 28, by decide +kernel⟩) =
      .established ⟨2022, 5, 28, by decide +kernel⟩ := by decide +kernel

example : registrationSatisfied ⟨.ruledOut, .ruledOut, .established, .established, .established, .established⟩ =
      .established ∧
    registrationSatisfied ⟨.ruledOut, .ruledOut, .established, .established, .ruledOut, .established⟩ = .ruledOut ∧
    registrationSatisfied ⟨.ruledOut, .established, .ruledOut, .unverified, .unverified, .unverified⟩ = .established :=
  by decide +kernel
