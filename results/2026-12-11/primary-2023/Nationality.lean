import UKLaw.Legislation.NationalityPastPractice
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw UKLaw.NationalityPastPractice UKLaw.Interpretation.PrimaryCommencement

example : nationalityActStart = ⟨1983, 1, 1, by decide +kernel⟩ ∧
    regularisationAssent = ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readTiming .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement regularisationAssent ∧
    remedialPeriod .greatBritainOrNorthernIreland = (⟨1983, 1, 1, by decide +kernel⟩, ⟨2000, 10, 1, by decide +kernel⟩) ∧
    remedialPeriod .guernsey = (⟨1993, 8, 1, by decide +kernel⟩, ⟨2004, 9, 30, by decide +kernel⟩) ∧
    remedialPeriod .jersey = (⟨1983, 1, 1, by decide +kernel⟩, ⟨2004, 2, 8, by decide +kernel⟩) ∧
    remedialPeriod .isleOfMan = (⟨1994, 10, 1, by decide +kernel⟩, ⟨2000, 10, 1, by decide +kernel⟩) := by decide +kernel

example : compare (remedialPeriod .greatBritainOrNorthernIreland).2 ⟨2000, 10, 20, by decide +kernel⟩ = .lt ∧
    disregardsRestriction ⟨2024, 3, 12, by decide +kernel⟩ ⟨2000, 10, 20, by decide +kernel⟩
      ⟨.greatBritainOrNorthernIreland, .enactmentOperatingForEuropeanCommunitiesActPurpose, .established⟩ =
        .ruledOut := by decide +kernel
