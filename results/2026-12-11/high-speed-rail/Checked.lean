import UKLaw.Legislation.HighSpeedRail
open UKLaw UKLaw.Legislation.HighSpeedRail Std.Time
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192
-- ukpga/2017/7 · noWholeAuthorityLocated · 16 territory results
example : start (.amendmentByCrewe) = ⟨2021, 2, 11, by decide +kernel⟩ := by decide +kernel
-- ukpga/2017/7 · noWholeAuthorityLocated · 100 territory results
example : start (.amendmentBySchedule14) = ⟨2017, 2, 24, by decide +kernel⟩ := by decide +kernel
-- ukpga/2017/7 · extentUnresolved · 296 territory results
example : start (.atPassage .london) = ⟨2017, 2, 23, by decide +kernel⟩ := by decide +kernel
-- ukpga/2017/7 · noWholeAuthorityLocated · 10792 territory results
example : start (.atPassage .london) = ⟨2017, 2, 23, by decide +kernel⟩ := by decide +kernel
-- ukpga/2017/7 · noWholeAuthorityLocated · 96 territory results
example : start (.section11OrSchedule14) = ⟨2017, 2, 24, by decide +kernel⟩ := by decide +kernel
-- ukpga/2021/2 · extentUnresolved · 104 territory results
example : start (.atPassage .crewe) = ⟨2021, 2, 11, by decide +kernel⟩ := by decide +kernel
-- ukpga/2021/2 · noWholeAuthorityLocated · 104 territory results
example : start (.atPassage .crewe) = ⟨2021, 2, 11, by decide +kernel⟩ := by decide +kernel
example : 16 + 100 + 296 + 10792 + 96 + 104 + 104 = 11508 := by decide +kernel
example : ordinaryLastDay .london = ⟨2022, 2, 22, by decide +kernel⟩ := by decide +kernel
example : ordinaryLastDay .crewe = ⟨2026, 2, 10, by decide +kernel⟩ := by decide +kernel
example : woodlandDeadline none = ⟨2022, 2, 10, by decide +kernel⟩ := by decide +kernel
example : woodlandDeadline (some ⟨2024, 2, 29, by decide +kernel⟩) = ⟨2025, 2, 28, by decide +kernel⟩ := by decide +kernel
example : responseDeadline ⟨2023, 11, 30, by decide +kernel⟩ = ⟨2024, 2, 29, by decide +kernel⟩ := by decide +kernel
private def first : PlainDate := ⟨2026, 2, 11, by decide +kernel⟩
private def cap : PlainDate := ⟨2031, 2, 10, by decide +kernel⟩
private def lease (n : Nat) : Interest := ⟨.ruledOut, .ruledOut, .established, some n⟩
private def order : Extension := ⟨.ruledOut, .established, cap⟩
private def request (n : Nat) : Request := ⟨lease 21, .established, some n, .established⟩
private def omitted : Omission := ⟨.established, .established, .disputed first,
    some (first.addMonthsClip 6), .established, .established⟩
private def last := responseDeadline first
private def history : History := ⟨first, last.addDays 1, [], .established, .ruledOut, .ruledOut⟩
example : timeBar .crewe (ordinaryLastDay .crewe) .noExtension = .ruledOut := by decide +kernel
example : timeBar .crewe first .noExtension = .established := by decide +kernel
example : timeBar .crewe first .unknown = .unverified := by decide +kernel
example : timeBar .crewe cap (.reviewed order) = .ruledOut := by decide +kernel
example : timeBar .crewe (cap.addDays 1) .unknown = .established := by decide +kernel
example : extensionWithinLimits .crewe {order with finalDay := cap.addDays 1} = .ruledOut := by decide +kernel
example : timeBar .crewe first (.reviewed {order with earlierExtensionOfThisLand := .established}) = .unverified := by decide +kernel
example : undisturbedPossession omitted = .established := by decide +kernel
example : undisturbedPossession {omitted with clock := .unresolved} = .unverified := by decide +kernel
example : undisturbedPossession {omitted with completedOn := some ((first.addMonthsClip 6).addDays 1)} = .ruledOut := by decide +kernel
example : qualifies (lease 20) = .ruledOut := by decide +kernel
example : qualifies (lease 21) = .established := by decide +kernel
example : qualifies ⟨.established, .established, .ruledOut, none⟩ = .ruledOut := by decide +kernel
example : qualifies ⟨.established, .ruledOut, .ruledOut, none⟩ = .established := by decide +kernel
example : responseRequired .crewe order (request 9000) = .established := by decide +kernel
example : responseRequired .crewe order (request 9001) = .ruledOut := by decide +kernel
example : failure {history with asOf := last} = .ruledOut := by decide +kernel
example : failure {history with completeThroughAsOf := .unverified} = .unverified := by decide +kernel
example : failure history = .established := by decide +kernel
example : failure {history with replies := [(last, .agreedWholeOrPart)]} = .ruledOut := by decide +kernel
example : failure {history with replies := [(last.addDays 1, .agreedWholeOrPart)]} = .established := by decide +kernel
example : ceased .established {history with replies := [(last, .declinedAllByNotice)]} .ruledOut = .established := by decide +kernel
example : ceased .established {history with replies := [(last, .exercisedPowersWholeOrPart)], acquiredOnlyPartInPursuanceOfResponse := .established} .ruledOut = .ruledOut := by decide +kernel
example : woodlandOmission .ruledOut .ruledOut .ruledOut = .ruledOut := by decide +kernel
example : woodlandOmission .established .established .unverified = .unverified := by decide +kernel
