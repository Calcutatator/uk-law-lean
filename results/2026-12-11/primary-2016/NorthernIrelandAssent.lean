import UKLaw.Interpretation.PrimaryCommencement

open Std.Time
open UKLaw.Interpretation.PrimaryCommencement

-- nia/2016/5, Interpretation Act (Northern Ireland) 1954 sections 13–14.
example : readTiming .northernIrelandAct ⟨2016, 2, 29, by decide +kernel⟩ .commencement .statutoryDefault =
      .dated .commencement ⟨2016, 2, 29, by decide +kernel⟩ ∧
    compare (⟨2016, 2, 22, by decide +kernel⟩ : PlainDate) ⟨2016, 2, 29, by decide +kernel⟩ = .lt := by decide +kernel

-- nia/2016/30, Interpretation Act (Northern Ireland) 1954 sections 13–14.
example : readTiming .northernIrelandAct ⟨2016, 7, 29, by decide +kernel⟩ .commencement .statutoryDefault =
      .dated .commencement ⟨2016, 7, 29, by decide +kernel⟩ ∧
    compare (⟨2016, 7, 25, by decide +kernel⟩ : PlainDate) ⟨2016, 7, 29, by decide +kernel⟩ = .lt := by decide +kernel

-- Departments Act section 3(2) and S.R. 2016/89 article 2.
example : readTiming .northernIrelandAct ⟨2016, 2, 29, by decide +kernel⟩ .commencement .byAppointment =
      .delegatedAppointment ∧
    compare (⟨2016, 2, 29, by decide +kernel⟩ : PlainDate) ⟨2016, 5, 8, by decide +kernel⟩ = .lt := by decide +kernel

-- Budget (No. 3) Act (Northern Ireland) 2020, section 7 and Schedule 5.
example : compare (⟨2016, 7, 29, by decide +kernel⟩ : PlainDate) ⟨2020, 11, 25, by decide +kernel⟩ = .lt := by decide +kernel
