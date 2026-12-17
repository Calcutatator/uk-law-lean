import UKLaw.Legislation.IncomeTaxRates
open UKLaw.Legislation.IncomeTaxRates

-- ukpga/2015/11/section/1
example : rates 2015 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2016/24/section/1
example : rates 2016 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2017/10/section/2
example : rates 2017 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2017/10/section/3/1
example : rates 2017 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2017/10/section/3/2
example : rates 2017 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2018/3/section/3
example : rates 2018 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2018/3/section/4/1
example : rates 2018 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2018/3/section/4/2
example : rates 2018 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2019/1/section/3
example : rates 2019 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2019/1/section/4/1
example : rates 2019 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2019/1/section/4/2
example : rates 2019 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2020/14/section/2
example : rates 2020 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2020/14/section/3/1
example : rates 2020 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2020/14/section/3/2
example : rates 2020 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2021/26/section/2
example : rates 2021 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2021/26/section/3/1
example : rates 2021 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2021/26/section/3/2
example : rates 2021 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2022/3/section/2
example : rates 2022 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2022/3/section/3/1
example : rates 2022 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2022/3/section/3/2
example : rates 2022 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2023/30/section/2
example : rates 2023 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2023/30/section/3/1
example : rates 2023 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2023/30/section/3/2
example : rates 2023 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2024/12/section/2
example : rates 2024 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2024/12/section/3/1
example : rates 2024 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2024/12/section/3/2
example : rates 2024 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2025/8/section/2
example : rates 2025 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2025/8/section/3/1
example : rates 2025 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2025/8/section/3/2
example : rates 2025 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2026/11/section/2
example : rates 2026 .main = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2026/11/section/3/1
example : rates 2026 .defaultRates = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2026/11/section/3/2
example : rates 2026 .savings = some ⟨20, 40, 45⟩ := by decide +kernel
-- ukpga/2026/11/section/5
example : rates 2027 .savings = some ⟨22, 42, 47⟩ := by decide +kernel
-- ukpga/2026/11/section/7
example : rates 2027 .property = some ⟨22, 42, 47⟩ := by decide +kernel

-- Adjusted net income in pence, personal allowance in whole pounds.
example : personal 10000199 = 12570 ∧ personal 10000200 = 12569 ∧
    personal 12513999 = 1 ∧ personal 12514000 = 0 := by decide +kernel
example : allowance .established .unverified 5000000 = none ∧
    allowance .ruledOut .established 5000000 = some 0 := by decide +kernel

-- After Step 3, in pence until the tax calculation.
example : savingsAllowance 3770000 = 100000 ∧ savingsAllowance 3770001 = 50000 ∧
    savingsAllowance 12514000 = 50000 ∧ savingsAllowance 12514001 = 0 := by decide +kernel
example : split ⟨300000, 400000⟩ = ⟨200000, 100000, 100000, 0, 0⟩ := by decide +kernel
example : split ⟨3770000, 50001⟩ = ⟨0, 50000, 0, 1, 0⟩ := by decide +kernel
example : split ⟨12513999, 2⟩ = ⟨0, 0, 0, 1, 1⟩ := by decide +kernel

-- Exact combined tax in hundredths of a penny before any further steps.
example : stepFour 2026 .established ⟨300000, 400000⟩ = some 8000000 ∧
    stepFour 2026 .unverified ⟨300000, 400000⟩ = none ∧
    stepFour 2027 .established ⟨300000, 400000⟩ = none := by decide +kernel
