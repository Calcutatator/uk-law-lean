import UKLaw.Legislation.CoronavirusMentalHealth

open Std.Time UKLaw UKLaw.CoronavirusMentalHealth

private def initialDay : PlainDate := ⟨2020, 4, 2, by decide +kernel⟩
private def stopped : PlainDate := ⟨2020, 8, 10, by decide +kernel⟩
private def restarted : PlainDate := ⟨2021, 1, 18, by decide +kernel⟩
private def stoppedAgain : PlainDate := ⟨2021, 5, 10, by decide +kernel⟩
private def finalDay : PlainDate := ⟨2022, 3, 25, by decide +kernel⟩

example : appointmentTerritory .welshRegulations = .wales ∧
    appointmentTime .welshRegulations = ⟨⟨2020, 3, 27, by decide +kernel⟩, 9 * 60 * 60⟩ ∧
    appointmentTerritory .northernIrelandOrder = .northernIreland := by decide +kernel

example : northernIrelandMentalHealthStart .wales = none ∧ northernIrelandMentalHealthStart .england = none ∧
    northernIrelandMentalHealthStart .scotland = none ∧
    northernIrelandMentalHealthStart .northernIreland = some (.beginningOfDay initialDay) := by decide +kernel

example : assentDay = ⟨2020, 3, 25, by decide +kernel⟩ ∧ expiry = finalDay ∧
    temporaryModifications (initialDay.addDays (-1)) = .beforeCommencement ∧
    temporaryModifications initialDay = .inOperation ∧ temporaryModifications stopped = .suspended ∧
    temporaryModifications restarted = .inOperation ∧ temporaryModifications stoppedAgain = .suspended ∧
    temporaryModifications finalDay = .expired := by decide +kernel

example : applicationProtectedAtSuspension .first initialDay .established = .established ∧
    applicationProtectedAtSuspension .first stopped .established = .ruledOut ∧
    applicationProtectedAtSuspension .second restarted .established = .established ∧
    applicationProtectedAtSuspension .second restarted .unverified = .unverified ∧
    applicationProtectedAtSuspension .second stoppedAgain .established = .ruledOut := by decide +kernel
