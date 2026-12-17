import UKLaw.Legislation.GamblingContinuationLicences

open UKLaw Std.Time UKLaw.Legislation.GamblingContinuationLicences

example : transitionOrderStart = ⟨2014, 7, 16, by decide +kernel⟩ ∧
    originalApplicationCutoff = ⟨2014, 9, 16, by decide +kernel⟩ ∧
    extendedApplicationCutoff = ⟨2014, 10, 23, by decide +kernel⟩ ∧
    determinationCutoff = ⟨2014, 11, 1, by decide +kernel⟩ ∧
    firstRecurringFeeCutoff = ⟨2015, 11, 1, by decide +kernel⟩ := by decide +kernel

private def timely : ApplicationEvidence :=
  ⟨.established, some extendedApplicationCutoff, .established, .established, .established, .ruledOut⟩

example : continuationLicenceRequired timely = .established ∧
    continuationLicenceRequired { timely with appliedOn := some (extendedApplicationCutoff.addDays 1) } = .ruledOut ∧
    continuationLicenceRequired { timely with finallyDeterminedByAppointmentCutoff := .established } = .ruledOut ∧
    continuationLicenceRequired { timely with qualifyingProviderRelationship := .unverified } = .unverified ∧
    isRelevantState .isleOfMan = true := by decide +kernel

example : annualFeeMustBePaidBefore .afterNewLicenceUnderArticle5 2026 .established =
      .established (PlainDate.ofYearMonthDayClip 2026 11 1) ∧
    annualFeeMustBePaidBefore .afterRefusalOfVariationUnderArticle6 2026 .established =
      .established (PlainDate.ofYearMonthDayClip 2026 11 1) ∧
    annualFeeMustBePaidBefore .variationWithoutContinuationLicenceUnderArticle7 2026 .established =
      .needsEvidence .anniversaryDate := by decide +kernel

private def existingLicenceWording : String := "“existing licence” means a remote operating licence held by a person immediately prior to making an advance application”; and"

theorem existingLicenceDefinitionHasAnExtraClosingQuote :
    existingLicenceWording.toList.count '“' = 1 ∧ existingLicenceWording.toList.count '”' = 2 := by decide +kernel
