import UKLaw.Legislation.CriminalFinancesCommencement

open Std.Time UKLaw.CriminalFinancesCommencement

example : octoberAppointment = ⟨2017, 10, 31, by decide +kernel⟩ ∧ januaryAppointment = ⟨2018, 1, 31, by decide +kernel⟩ ∧
    northernIrelandAppointment = ⟨2021, 6, 28, by decide +kernel⟩ ∧ compare octoberAppointment januaryAppointment = .lt := by decide +kernel

example : wholeCommencement .six .england = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .six .wales = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .six .scotland = none ∧
    wholeCommencement .six .northernIreland = none ∧
    wholeCommencement .fourteen .england = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .fourteen .wales = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .fourteen .scotland = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .fourteen .northernIreland = some ⟨2021, 6, 28, by decide +kernel⟩ ∧
    wholeCommencement .twentyFour .england = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .twentyFour .wales = some ⟨2017, 10, 31, by decide +kernel⟩ ∧
    wholeCommencement .twentyFour .scotland = none ∧
    wholeCommencement .twentyFour .northernIreland = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

example : applicableAppointments .fourteen .scotland = [octoberAppointment, januaryAppointment] ∧
    applicableAppointments .fourteen .northernIreland = [northernIrelandAppointment] ∧
    applicableAppointments .twentyFour .scotland = [] := by decide +kernel
