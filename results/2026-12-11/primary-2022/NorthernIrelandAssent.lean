import UKLaw.Interpretation.PrimaryCommencement

open UKLaw.Interpretation.PrimaryCommencement

-- nia/2022/28/section/2/1
example : readTiming .northernIrelandAct ⟨2022, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) =
      .dated .commencement ⟨2022, 6, 7, by decide +kernel⟩ ∧
    readTiming .northernIrelandAct ⟨2022, 6, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) =
      .dated .commencement ⟨2022, 6, 23, by decide +kernel⟩ := by decide +kernel

-- nia/2022/29/section/2/1
example : readTiming .northernIrelandAct ⟨2022, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) =
      .dated .commencement ⟨2022, 6, 7, by decide +kernel⟩ ∧
    readTiming .northernIrelandAct ⟨2022, 6, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) =
      .dated .commencement ⟨2022, 6, 23, by decide +kernel⟩ := by decide +kernel
