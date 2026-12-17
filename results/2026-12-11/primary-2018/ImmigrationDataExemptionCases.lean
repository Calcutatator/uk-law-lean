import UKLaw.Legislation.ImmigrationDataExemption

open Std.Time UKLaw UKLaw.ImmigrationDataExemption

example : originalStart = ⟨2018, 5, 25, by decide +kernel⟩ ∧
    amendmentStart ⟨2022, 1, 31, by decide +kernel⟩ ⟨2022, 1, 26, by decide +kernel⟩ = policyStart ∧
    amendmentStart ⟨2024, 3, 8, by decide +kernel⟩ ⟨2024, 3, 7, by decide +kernel⟩ = statutorySafeguardsStart ∧
    amendmentStart ⟨2024, 3, 8, by decide +kernel⟩ ⟨2024, 3, 10, by decide +kernel⟩ = ⟨2024, 3, 11, by decide +kernel⟩ :=
  by decide +kernel

example : printedRegime ⟨2022, 1, 30, by decide +kernel⟩ = some .original ∧
    printedRegime ⟨2022, 1, 31, by decide +kernel⟩ = some .policyDocument ∧
    printedRegime ⟨2024, 3, 7, by decide +kernel⟩ = some .policyDocument ∧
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
    restrictionConditions 15 1 {qualifying with freshOnThisOccasion := .ruledOut} = .ruledOut ∧
    restrictionConditions 15 1 {qualifying with riskOutweighsHarmToSubject := .unverified} = .unverified ∧
    restrictionConditions 15 1 {qualifying with processedBySecretaryOfState := .ruledOut} = .ruledOut :=
  by decide +kernel

example : relatedArticle5Restriction .established .ruledOut = .ruledOut ∧
    relatedArticle5Restriction .established .established = .established ∧
    dutiesAfterDecision .established .established = ⟨.established, .ruledOut⟩ ∧
    dutiesAfterDecision .established .ruledOut = ⟨.established, .established⟩ ∧
    dutiesAfterDecision .established .unverified = ⟨.established, .unverified⟩ :=
  by decide +kernel
