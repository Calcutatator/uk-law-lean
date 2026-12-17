import UKLaw.Legislation.PrivyCouncilProcedure

open Std.Time UKLaw UKLaw.Legislation.PrivyCouncilProcedure

set_option maxRecDepth 4096

namespace PrivyCouncilSourceChecks

theorem checkedTransition :
    oldRulesStart = ⟨2009, 4, 21, by decide +kernel⟩ ∧
    orderStart ⟨2024, 10, 2, by decide +kernel⟩ = ⟨2024, 10, 3, by decide +kernel⟩ ∧
    newRulesStart = ⟨2024, 12, 2, by decide +kernel⟩ := by decide

theorem bermudaIssueAndJudgmentBracketChange :
    compare (⟨2024, 11, 19, by decide +kernel⟩ : PlainDate) newRulesStart = .lt ∧
    compare (⟨2026, 3, 19, by decide +kernel⟩ : PlainDate) newRulesStart = .gt := by decide

theorem bermudaDocketAloneLeavesLaterDirectionAndSavingsUnresolved :
    rulesEdition ⟨2026, 3, 19, by decide +kernel⟩ ⟨.unverified, .unverified, .unverified⟩ =
      .unverified := by decide

theorem sinclairOrdinaryIntentionDay :
    compare (⟨2025, 4, 10, by decide +kernel⟩ : PlainDate) newRulesStart = .gt ∧
    rulesEdition ⟨2025, 7, 14, by decide +kernel⟩ ⟨.ruledOut, .ruledOut, .unverified⟩ = .rules2024 ∧
    nominalLastDay (.proceedAfterCommitteeGrant ⟨2025, 12, 10, by decide +kernel⟩) =
      some ⟨2025, 12, 24, by decide +kernel⟩ := by decide

theorem sinclairFilingTimeAndLaterRefusalAreUnresolved :
    nominalLastDay (.requestPermission ⟨2025, 4, 10, by decide +kernel⟩ .unverified) = none ∧
    filingBeforeBoundary none (some (CivilInstant.beginningOfDay ⟨2025, 12, 25, by decide +kernel⟩)) =
      .unverified := by decide

theorem laterRefusalControlsPermissionClock :
    nominalLastDay (.requestPermission ⟨2025, 1, 3, by decide +kernel⟩ (.refusedOn ⟨2025, 1, 15, by decide +kernel⟩)) =
      some ⟨2025, 3, 12, by decide +kernel⟩ := by decide

theorem nextRegistryOpeningAndLocalMidnight :
    registryDeadlineExclusive (.appealAsOfRightOnFinalLeave ⟨2025, 1, 4, by decide +kernel⟩)
      [.ruledOut, .ruledOut, .established] .ordinary =
      some (CivilInstant.beginningOfDay ⟨2025, 3, 4, by decide +kernel⟩) := by decide

theorem deadlineAtLocalMidnightIsExclusive :
    let midnight := CivilInstant.beginningOfDay ⟨2025, 3, 4, by decide +kernel⟩
    filingBeforeBoundary (some midnight) (some midnight) = .ruledOut := by decide

theorem unknownOpeningDayLeavesDeadlineUnverified :
    registryDeadlineExclusive (.appealOnLowerDiscretionaryGrant ⟨2025, 1, 4, by decide +kernel⟩)
      [.ruledOut, .unverified, .established] .ordinary = none := by decide

theorem trackedDeliveryUsesTheConfirmedDelivery :
    let delivered := CivilInstant.beginningOfDay ⟨2025, 3, 3, by decide +kernel⟩
    ordinaryFilingInstant false (.deliveredByTrackedService delivered) = some delivered ∧
    ordinaryFilingInstant true (.deliveredByTrackedService delivered) = none := by decide

end PrivyCouncilSourceChecks
