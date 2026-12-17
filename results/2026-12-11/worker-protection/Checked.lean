import UKLaw.Legislation.DisclosureReports
open UKLaw UKLaw.Legislation Std.Time
open WorkerStatus ProtectedDisclosures
set_option maxRecDepth 8192
-- [2011] UKSC 41 (2011-07-27)
example : Case.day .autoclenz = ⟨2011, 7, 27, by decide +kernel⟩ := by decide +kernel
-- [2014] UKSC 32 (2014-05-21)
example : Case.day .bates = ⟨2014, 5, 21, by decide +kernel⟩ := by decide +kernel
-- [2018] UKSC 29 (2018-06-13)
example : Case.day .pimlico = ⟨2018, 6, 13, by decide +kernel⟩ := by decide +kernel
-- [2019] UKSC 44 (2019-10-16)
example : Case.day .gilham = ⟨2019, 10, 16, by decide +kernel⟩ := by decide +kernel
-- [2019] UKSC 55 (2019-11-27)
example : Case.day .jhuti = ⟨2019, 11, 27, by decide +kernel⟩ := by decide +kernel
-- [2021] UKSC 5 (2021-02-19)
example : Case.day .uber = ⟨2021, 2, 19, by decide +kernel⟩ := by decide +kernel
-- [2023] UKSC 43 (2023-11-21)
example : Case.day .iwgb = ⟨2023, 11, 21, by decide +kernel⟩ := by decide +kernel
-- [2026] UKSC 39 (2026-12-02)
example : Case.day .rice = ⟨2026, 12, 2, by decide +kernel⟩ := by decide +kernel
example : harassmentStart = ⟨2026, 4, 6, by decide +kernel⟩ := by decide +kernel
example : snapshot = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
example : harassmentStart.addDays (-1) = ⟨2026, 4, 5, by decide +kernel⟩ := by decide +kernel
