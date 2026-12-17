import UKLaw.Interpretation.ParliamentaryScrutiny
import UKLaw.Legislation.HealthProtectionMeasures

open Std.Time UKLaw UKLaw.Interpretation.ParliamentaryScrutiny
open UKLaw.Legislation.HealthProtectionMeasures

private def londonLaying : LayingDays := ⟨none, some (⟨2000, 2, 8, by decide +kernel⟩ : PlainDate)⟩
private def limitedCalendar : CalendarEvidence := ⟨[], none⟩

theorem londonElectionRules :
    madeNegativeResolutionInTime .bothHouses londonLaying .lords (⟨2000, 2, 22, by decide +kernel⟩ : PlainDate) limitedCalendar = .established ∧
    madeNegativeBarOn .bothHouses londonLaying .lords (⟨2000, 2, 22, by decide +kernel⟩ : PlainDate) (⟨2000, 2, 22, by decide +kernel⟩ : PlainDate) limitedCalendar = .ruledOut ∧
    madeNegativeBarOn .bothHouses londonLaying .lords (⟨2000, 2, 22, by decide +kernel⟩ : PlainDate) (⟨2000, 2, 29, by decide +kernel⟩ : PlainDate) limitedCalendar = .established ∧
    compare (⟨2000, 2, 22, by decide +kernel⟩ : PlainDate) (⟨2000, 2, 29, by decide +kernel⟩ : PlainDate) = .lt ∧
    compare (⟨2000, 2, 29, by decide +kernel⟩ : PlainDate) (⟨2000, 3, 15, by decide +kernel⟩ : PlainDate) = .lt := by decide +kernel

private def approvalCalendar : CalendarEvidence :=
  ⟨[⟨(⟨2020, 3, 26, by decide +kernel⟩ : PlainDate), (⟨2020, 4, 21, by decide +kernel⟩ : PlainDate), .bothHousesAdjourned⟩, ⟨(⟨2020, 5, 7, by decide +kernel⟩ : PlainDate), (⟨2020, 5, 11, by decide +kernel⟩ : PlainDate), .bothHousesAdjourned⟩],
    some ((⟨2020, 3, 26, by decide +kernel⟩ : PlainDate), (⟨2020, 5, 18, by decide +kernel⟩ : PlainDate))⟩
private def madeInstant : CivilInstant := ⟨⟨2020, 3, 26, by decide +kernel⟩, 46800⟩
private def layingInstant : CivilInstant := ⟨⟨2020, 3, 26, by decide +kernel⟩, 52200⟩

theorem urgentRestrictionsApproval :
    urgentEnglishHealthApprovalsInTime (⟨2020, 3, 26, by decide +kernel⟩ : PlainDate) (⟨2020, 5, 4, by decide +kernel⟩ : PlainDate)
      (⟨2020, 5, 14, by decide +kernel⟩ : PlainDate) approvalCalendar = .established ∧
    periodExpiredBefore approvalCalendar 28 (⟨2020, 3, 26, by decide +kernel⟩ : PlainDate) (⟨2020, 5, 18, by decide +kernel⟩ : PlainDate) = .ruledOut ∧
    periodExpiredBefore approvalCalendar 28 (⟨2020, 3, 26, by decide +kernel⟩ : PlainDate) (⟨2020, 5, 19, by decide +kernel⟩ : PlainDate) = .established ∧
    madeLayingBeforeOperation .bothHouses (some layingInstant) (some layingInstant) madeInstant = .ruledOut ∧
    section4LayingRequirementMet .ruledOut .unverified .unverified = .unverified :=
  by decide +kernel

theorem domesticHealthRestrictionConditions :
    restrictionConditions45CAndD .established .established .placesOrContacts
      (.direct .established) = .established ∧
    restrictionConditions45D .isolationOrQuarantine (.direct .established) = .ruledOut ∧
    restrictionConditions45D .isolationOrQuarantine (.enables .established .ruledOut .established) = .established ∧
    restrictionConditions45D .placesOrContacts (.enables .established .ruledOut .unverified) = .unverified ∧
    restrictionConditions45D .ordinary (.enables .ruledOut .established .established) = .ruledOut :=
  by decide +kernel

private def draftExample : LayingDays := ⟨some ⟨2020, 1, 1, by decide +kernel⟩, some ⟨2020, 1, 3, by decide +kernel⟩⟩
private def draftCalendar : CalendarEvidence :=
  ⟨[], some (⟨2020, 1, 1, by decide +kernel⟩, ⟨2020, 2, 14, by decide +kernel⟩)⟩

theorem scrutinyBoundaryExamples :
    draftNegativeWaitingPeriodElapsed .bothHouses draftExample ⟨2020, 2, 11, by decide +kernel⟩
      draftCalendar = .ruledOut ∧
    draftNegativeWaitingPeriodElapsed .bothHouses draftExample ⟨2020, 2, 12, by decide +kernel⟩
      draftCalendar = .established ∧
    draftNegativeResolutionInTime .bothHouses draftExample .lords ⟨2020, 2, 12, by decide +kernel⟩
      limitedCalendar = .unverified ∧
    draftNegativeResolutionInTime .commonsOnly draftExample .lords ⟨2020, 2, 1, by decide +kernel⟩
      draftCalendar = .ruledOut ∧
    section7DisplacesMadeProcedure true false = true := by decide +kernel
