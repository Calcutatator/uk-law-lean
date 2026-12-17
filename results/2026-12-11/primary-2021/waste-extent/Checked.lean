import UKLaw.Legislation.EnvironmentAmendments2021
open UKLaw.Legislation.EnvironmentAmendments2021
open UKLaw.Interpretation.ProvisionLifecycle

-- 7 pairs
example : adjust 57 .northernIreland .established [some .greatBritain] (.wholeStarted ⟨2024, 5, 17, by decide +kernel⟩) = .outsidePublishedExtent := by decide +kernel
-- 1 pairs
example : adjust 58 .northernIreland .established [some .greatBritain] (.wholeStarted ⟨2022, 1, 9, by decide +kernel⟩) = .outsidePublishedExtent := by decide +kernel
-- 4 pairs
example : adjust 59 .england .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 4 pairs
example : adjust 59 .scotland .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 4 pairs
example : adjust 59 .wales .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 61 .england .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 61 .scotland .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 61 .wales .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 3 pairs
example : adjust 62 .northernIreland .established [some .greatBritain] (.wholeStarted ⟨2022, 1, 24, by decide +kernel⟩) = .outsidePublishedExtent := by decide +kernel
-- 6 pairs
example : adjust 64 .northernIreland .established [some .greatBritain] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 65 .england .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 65 .scotland .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 65 .wales .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 67 .england .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 67 .scotland .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 11 pairs
example : adjust 67 .wales .established [some .northernIreland] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 14 pairs
example : adjust 69 .northernIreland .established [some .greatBritain] (.noWholeAuthorityLocated) = .outsidePublishedExtent := by decide +kernel
-- 3 pairs
example : adjust 70 .northernIreland .established [some .greatBritain] (.wholeStarted ⟨2022, 1, 9, by decide +kernel⟩) = .outsidePublishedExtent := by decide +kernel
-- 53 pairs
example : adjust 72 .northernIreland .established [some .greatBritain] (.wholeStarted ⟨2022, 5, 1, by decide +kernel⟩) = .outsidePublishedExtent := by decide +kernel
example : 7 + 1 + 3 + 3 + 53 = 67 := by decide +kernel
example : 4 + 4 + 4 + 11 + 11 + 11 + 6 + 11 + 11 + 11 + 11 + 11 + 11 + 14 = 131 := by decide +kernel
example : 67 + 131 = 198 := by decide +kernel
