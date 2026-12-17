import UKLaw.Legislation.CivilPartnershipCommencement

open Std.Time UKLaw.CivilPartnershipCommencement

private def judgment : PlainDate := ⟨2018, 6, 27, by decide +kernel⟩
private def ewOrder : PlainDate := ⟨2019, 12, 2, by decide +kernel⟩
private def deadline : PlainDate := ⟨2019, 12, 31, by decide +kernel⟩
private def niOrder : PlainDate := ⟨2020, 1, 13, by decide +kernel⟩
private def scottishOrder : PlainDate := ⟨2021, 6, 1, by decide +kernel⟩

example : (compare ewOrder deadline) != .gt ∧
    sexCondition .englandAndWales judgment .ruledOut = .ruledOut ∧
    sexCondition .englandAndWales (ewOrder.addDays (-1)) .ruledOut = .ruledOut ∧
    sexCondition .englandAndWales ewOrder .ruledOut = .established ∧
    sexCondition .northernIreland (niOrder.addDays (-1)) .ruledOut = .ruledOut ∧
    sexCondition .northernIreland niOrder .ruledOut = .established ∧
    sexCondition .scotland (scottishOrder.addDays (-1)) .ruledOut = .ruledOut ∧
    sexCondition .scotland scottishOrder .ruledOut = .established := by decide +kernel

private def interim : PlainDate := ⟨2021, 2, 1, by decide +kernel⟩

example : interimTreatmentAsMarriage (interim.addDays (-1)) .established = .ruledOut ∧
    interimTreatmentAsMarriage interim .established = .established ∧
    sexCondition .scotland interim .ruledOut = .ruledOut ∧
    interimTreatmentAsMarriage scottishOrder .established = .ruledOut ∧
    pendingScottishProceeding scottishOrder true true = .deemedMarriage ∧
    pendingScottishProceeding scottishOrder true false = .civilPartnership ∧
    pendingScottishProceeding scottishOrder false false = .outsideTransition := by decide +kernel

private def ageStart : PlainDate := ⟨2023, 2, 27, by decide +kernel⟩

example : minimumAge .englandAndWales (ageStart.addDays (-1)) = 16 ∧
    minimumAge .englandAndWales ageStart = 18 ∧
    minimumAge .scotland ageStart = 16 ∧ minimumAge .northernIreland ageStart = 16 ∧
    priorScheduleEffect (ageStart.addDays (-1)) false true false = .noticesAndScheduleVoid ∧
    priorScheduleEffect (ageStart.addDays (-1)) false true true = .noticesValidSigningDeferred ∧
    priorScheduleEffect (ageStart.addDays (-1)) true true false = .outsideAgeTransition := by decide +kernel
