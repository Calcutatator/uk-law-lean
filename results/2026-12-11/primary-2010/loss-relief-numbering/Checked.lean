import UKLaw.Legislation.LossRelief2010

open UKLaw UKLaw.Legislation.LossRelief2010
open UKLaw.Legislation.RegisterScotland2010 UKLaw.Interpretation.PrimaryCommencement
set_option maxHeartbeats 0

private def words0 : List Limb := [⟨"a", "it entered administration under Schedule B1 to the Insolvency Act 1986, or Schedule B1 to the Insolvency (Northern Ireland) Order 1989, at a time when its assets were insufficient for the payment of its debts and other liabilities and the expenses of the administration, or"⟩, ⟨"a", "under the law of a country or territory outside the United Kingdom circumstances corresponding to those mentioned in paragraph (a) exist."⟩]
example : resolve words0 "a" = none := by decide +kernel
private def words1 : List Limb := [⟨"a", "it entered administration under Schedule B1 to the Insolvency Act 1986, or Schedule B1 to the Insolvency (Northern Ireland) Order 1989, at a time when its assets were insufficient for the payment of its debts and other liabilities and the expenses of the administration, or"⟩, ⟨"a", "under the law of a country or territory outside the United Kingdom circumstances corresponding to those mentioned in paragraph (a) exist."⟩]
example : words1 = words0 := by decide +kernel
example : resolve words1 "a" = none := by decide +kernel
private def words2 : List Limb := [⟨"a", "it entered administration under Schedule B1 to the Insolvency Act 1986, or Schedule B1 to the Insolvency (Northern Ireland) Order 1989, at a time when its assets were insufficient for the payment of its debts and other liabilities and the expenses of the administration, or"⟩, ⟨"a", "under the law of a country or territory outside the United Kingdom circumstances corresponding to those mentioned in paragraph (a) exist."⟩]
example : words2 = words0 := by decide +kernel
example : resolve words2 "a" = none := by decide +kernel
private def words3 : List Limb := [⟨"a", "it entered administration under Schedule B1 to the Insolvency Act 1986, or Schedule B1 to the Insolvency (Northern Ireland) Order 1989, at a time when its assets were insufficient for the payment of its debts and other liabilities and the expenses of the administration, or"⟩, ⟨"a", "under the law of a country or territory outside the United Kingdom circumstances corresponding to those mentioned in paragraph (a) exist."⟩]
example : words3 = words0 := by decide +kernel
example : resolve words3 "a" = none := by decide +kernel
example : (words0.map (·.wording)).eraseDups.length = 2 := by decide +kernel
example : (words0.map (·.wording)).eraseDups.length = 2 := by decide +kernel
example : assent = ⟨2017, 11, 16, by decide +kernel⟩ := by decide +kernel
example : boundary = ⟨2017, 4, 1, by decide +kernel⟩ := by decide +kernel
example : readTiming .parliamentAct assent .commencement .statutoryDefault = .dated .commencement assent := by decide +kernel
example : (Reading.dated .commencement assent).isDueBy ⟨2026, 12, 11, by decide +kernel⟩ = some true := by decide +kernel
example : (Reading.dated .temporalApplication boundary).isDueBy assent = none := by decide +kernel
example : timeScope boundary boundary boundary = .unverified := by decide +kernel
example : timeScope assent boundary boundary = .fromBoundary := by decide +kernel
example : timeScope assent assent boundary = .unverified := by decide +kernel
example : timeScope assent ⟨2017, 3, 31, by decide +kernel⟩ ⟨2017, 3, 31, by decide +kernel⟩ = .before := by decide +kernel
example : timeScope assent ⟨2017, 3, 31, by decide +kernel⟩ boundary = .split := by decide +kernel
example : ordinaryApportionment .established .unverified .ruledOut = .unverified := by decide +kernel
example : ordinaryApportionment .established .established .ruledOut = .ruledOut := by decide +kernel
example : conditionY .established .established .ruledOut .unverified .established .established = .established := by decide +kernel
example : conditionY .established .established .ruledOut .unverified .unverified .established = .unverified := by decide +kernel
example : conditionY .unverified .established .established .established .established .established = .unverified := by decide +kernel
