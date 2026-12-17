import UKLaw.Legislation.ResidentialFireSafety

open Std.Time UKLaw.FireSafety UKLaw.ResidentialFireSafety

example : assent = ⟨2021, 4, 29, by decide +kernel⟩ := by decide +kernel
example : englandPremisesStart = ⟨2022, 5, 16, by decide +kernel⟩ := by decide +kernel
example : walesPremisesStart = ⟨2021, 10, 1, by decide +kernel⟩ := by decide +kernel
example : guidanceReform = ⟨2023, 10, 1, by decide +kernel⟩ := by decide +kernel
example : england2022Start = ⟨2023, 1, 23, by decide +kernel⟩ := by decide +kernel
example : evacuationPlansStart = ⟨2026, 4, 6, by decide +kernel⟩ := by decide +kernel

example : commencement .england .amendmentPower = some ⟨2021, 6, 29, by decide +kernel⟩ := by decide +kernel

example : (List.eraseDups ["http://www.legislation.gov.uk/id/uksi/2005/1541/article/6/1/an1", "http://www.legislation.gov.uk/id/uksi/2005/1541/article/6/1/bn1", "http://www.legislation.gov.uk/id/uksi/2005/1541/article/6/1/an1", "http://www.legislation.gov.uk/id/uksi/2005/1541/article/6/1/bn1"]).length = 2 := by decide +kernel
