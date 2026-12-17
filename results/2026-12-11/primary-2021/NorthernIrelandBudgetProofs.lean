import UKLaw.Legislation.NorthernIrelandBudget2021

open Std.Time UKLaw.NorthernIrelandBudget2021 UKLaw.Interpretation.PrimaryCommencement

example : assent .budget2021 = ⟨2021, 3, 23, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .budget2021) .commencement .statutoryDefault = .dated .commencement ⟨2021, 3, 23, by decide +kernel⟩ := by decide +kernel
example : authority .budget2021 .issueAndAppropriation = some ⟨.budget2021, 4, some 10081611000⟩ := by decide +kernel
example : authority .budget2021 .resourcesExcludingAccruingResources = some ⟨.budget2021, 6, some 11194733000⟩ := by decide +kernel
example : authority .budget2021 .temporaryBorrowing = some ⟨.budget2021, 5, some 5040806000⟩ := by decide +kernel
example : assent .secondBudget2021 = ⟨2021, 8, 4, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .secondBudget2021) .commencement .statutoryDefault = .dated .commencement ⟨2021, 8, 4, by decide +kernel⟩ := by decide +kernel
example : authority .secondBudget2021 .issueAndAppropriation = some ⟨.secondBudget2021, 1, some 10342800000⟩ := by decide +kernel
example : authority .secondBudget2021 .resourcesExcludingAccruingResources = some ⟨.secondBudget2021, 3, some 11843690000⟩ := by decide +kernel
example : authority .secondBudget2021 .temporaryBorrowing = some ⟨.secondBudget2021, 2, some 5171400000⟩ := by decide +kernel
example : assent .budget2022 = ⟨2022, 3, 24, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .budget2022) .commencement .statutoryDefault = .dated .commencement ⟨2022, 3, 24, by decide +kernel⟩ := by decide +kernel
example : authority .budget2022 .issueAndAppropriation = some ⟨.budget2022, 1, some 21827567000⟩ := by decide +kernel
example : authority .budget2022 .resourcesExcludingAccruingResources = some ⟨.budget2022, 2, some 24645707000⟩ := by decide +kernel
example : repealedWholeActs = [(2018, 8), (2018, 20), (2019, 11), (2019, 30)] := by decide +kernel

example : (authoritiesForServiceYear yearEnd (assent .budget2022) .issueAndAppropriation).map Authority.act = [.budget2022] ∧
    (authoritiesForServiceYear yearEnd (assent .budget2022) .accruingResourceLimits).map Authority.act = [.budget2022] ∧
    (authoritiesForServiceYear yearEnd (assent .secondBudget2021) .resourcesExcludingAccruingResources).map Authority.act = [.budget2021, .secondBudget2021] ∧
    authoritiesForServiceYear (yearEnd.addYearsClip 1) (assent .budget2022) .issueAndAppropriation = [] ∧
    borrowingRepaymentLastDay .secondBudget2021 = some yearEnd := by decide +kernel
