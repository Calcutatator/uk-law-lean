import UKLaw.Legislation.BankingNumbering2009

open UKLaw UKLaw.Legislation.BankingNumbering2009 UKLaw.Legislation.RegisterScotland2010
set_option maxHeartbeats 0

private def words0 : List Limb := [⟨"a", "provides for the transfer of securities which were issued by the bank before the original instrument and have not been transferred by the original instrument or another supplemental share transfer instrument;"⟩, ⟨"a", "makes provision of a kind that a share transfer instrument may make under section 15(1)(b) (whether or not in connection with a transfer under the original instrument)."⟩]
example : resolve words0 "a" = none := by decide +kernel
example : (words0.filter (·.label == "a")).length = 2 := by decide +kernel
private def words1 : List Limb := [⟨"a", "provides for the transfer of securities which were issued by the bank before the original instrument and have not been transferred by the original instrument or another supplemental share transfer instrument;"⟩, ⟨"a", "makes provision of a kind that a share transfer instrument may make under section 15(1)(b) (whether or not in connection with a transfer under the original instrument)."⟩]
example : words1 = words0 := by decide +kernel
example : resolve words1 "a" = none := by decide +kernel
example : (words1.filter (·.label == "a")).length = 2 := by decide +kernel
private def words2 : List Limb := [⟨"a", "provides for the transfer of securities which were issued by the bank before the original instrument and have not been transferred by the original instrument or another supplemental share transfer instrument;"⟩, ⟨"a", "makes provision of a kind that a share transfer instrument may make under section 15(1)(b) (whether or not in connection with a transfer under the original instrument)."⟩]
example : words2 = words0 := by decide +kernel
example : resolve words2 "a" = none := by decide +kernel
example : (words2.filter (·.label == "a")).length = 2 := by decide +kernel
private def words3 : List Limb := [⟨"a", "provides for the transfer of securities which were issued by the bank before the original instrument and have not been transferred by the original instrument or another supplemental share transfer instrument;"⟩, ⟨"a", "makes provision of a kind that a share transfer instrument may make under section 15(1)(b) (whether or not in connection with a transfer under the original instrument)."⟩]
example : words3 = words0 := by decide +kernel
example : resolve words3 "a" = none := by decide +kernel
example : (words3.filter (·.label == "a")).length = 2 := by decide +kernel
example : (words0.map (·.wording)).eraseDups.length = 2 := by decide +kernel
example : "ukpga/2009/1/part/1/crossheading/transfer-of-securities/section/26/3/an1" ≠ "ukpga/2009/1/part/1/crossheading/transfer-of-securities/section/26/3/an2" := by decide +kernel
example : "section-26-3-a" = "section-26-3-a" := by decide +kernel
example : generalStart = ⟨2009, 2, 21, by decide +kernel⟩ := by decide +kernel
example : firstPurpose = ⟨2009, 2, 17, by decide +kernel⟩ := by decide +kernel
example : regulatorChange = ⟨2013, 4, 1, by decide +kernel⟩ := by decide +kernel
example : additionalRoute = ⟨2015, 1, 1, by decide +kernel⟩ := by decide +kernel
example : reviewDay = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
example : wholeStart 26 3 = some ⟨2009, 2, 21, by decide +kernel⟩ := by decide +kernel
example : wholeStart 26 2 = none := by decide +kernel
example : edition ⟨2009, 2, 12, by decide +kernel⟩ = none := by decide +kernel
example : earlyWindow firstPurpose .established .established = .established := by decide +kernel
example : earlyWindow firstPurpose .unverified .established = .unverified := by decide +kernel
example : earlyWindow generalStart .established .established = .ruledOut := by decide +kernel
example : edition firstPurpose = none := by decide +kernel
example : edition ⟨2009, 2, 21, by decide +kernel⟩ = some .fsa := by decide +kernel
example : edition ⟨2013, 4, 1, by decide +kernel⟩ = some .praFca := by decide +kernel
example : edition ⟨2015, 1, 1, by decide +kernel⟩ = some .extended := by decide +kernel
example : edition reviewDay = some .extended := by decide +kernel
example : originalRoute .praFca .ruledOut .established = .ruledOut := by decide +kernel
example : originalRoute .extended .ruledOut .established = .established := by decide +kernel
example : transferDescription .established .established .established .established = .established := by decide +kernel
example : transferDescription .established .established .established .unverified = .unverified := by decide +kernel
example : transferDescription .established .established .ruledOut .established = .ruledOut := by decide +kernel
example : provisionDescription .established .ruledOut = .established := by decide +kernel
example : consultation generalStart .established .established .ruledOut .ruledOut .established = .established := by decide +kernel
example : consultation regulatorChange .established .established .ruledOut .ruledOut .established = .ruledOut := by decide +kernel
example : consultation reviewDay .established .ruledOut .established .established .established = .established := by decide +kernel
example : consultation reviewDay .unverified .ruledOut .established .established .established = .unverified := by decide +kernel
example : edition ⟨2023, 8, 29, by decide +kernel⟩ = some .extended := by decide +kernel
example : atRevocation .established .established .established = .established := by decide +kernel
example : atRevocation .established .unverified .established = .unverified := by decide +kernel
