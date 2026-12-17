import UKLaw.Legislation.Primary2024Events
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw.Primary2024Events UKLaw.Interpretation.PrimaryCommencement

example : readTiming .welshAct ⟨2024, 6, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) =
      .dated .commencement ⟨2024, 8, 24, by decide +kernel⟩ ∧
    (⟨2024, 8, 24, by decide +kernel⟩ : PlainDate) ≠ ⟨2024, 6, 25, by decide +kernel⟩ ∧
    readTiming .scottishParliamentAct ⟨2024, 3, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) =
      .dated .commencement ⟨2024, 3, 29, by decide +kernel⟩ ∧
    compare (⟨2023, 3, 29, by decide +kernel⟩ : PlainDate) ⟨2024, 3, 28, by decide +kernel⟩ = .lt := by decide +kernel

example : HospitalParking.originalBanDay.addDays 5 = HospitalParking.firstPostponementDay ∧
    compare HospitalParking.originalBanDay ⟨2026, 5, 12, by decide +kernel⟩ = .lt := by decide +kernel

example : (2 : Nat) ≠ 3 ∧
    compare (⟨2025, 7, 4, by decide +kernel⟩ : PlainDate)
      ⟨2026, 4, 6, by decide +kernel⟩ = .lt := by decide +kernel
