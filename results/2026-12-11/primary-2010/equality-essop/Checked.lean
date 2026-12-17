import UKLaw.Legislation.EqualityEssop2010

open UKLaw.Legislation.EqualityEssop2010
open UKLaw

private def rejected : Defence := ⟨.established, .ruledOut⟩
private def resolved := resolvedLinks (essop .from35)
private def differentReason : Context := ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩
private def substantive : Comparison := { resolved with substantivelySame := .established }
private def job : EmploymentEvidence := ⟨.established, .ruledOut, .established, .established⟩
private def salary : EmploymentEvidence := ⟨.established, .established, .ruledOut, .established⟩

example : UKLaw.Legislation.EqualityDirect2010.appointed = ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : UKLaw.Legislation.EqualityDirect2010.reviewed = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
example : amendment = ⟨2024, 1, 1, by decide +kernel⟩ := by decide +kernel
example : payDay = ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : route ⟨2010, 10, 1, by decide +kernel⟩ .england .established = .section19 := by decide +kernel
example : route ⟨2010, 10, 1, by decide +kernel⟩ .wales .ruledOut = .reserved := by decide +kernel
example : route ⟨2010, 10, 1, by decide +kernel⟩ .northernIreland .established = .reserved := by decide +kernel
example : route ⟨2011, 4, 1, by decide +kernel⟩ .england .established = .section19 := by decide +kernel
example : route ⟨2011, 4, 1, by decide +kernel⟩ .wales .ruledOut = .reserved := by decide +kernel
example : route ⟨2011, 4, 1, by decide +kernel⟩ .northernIreland .established = .reserved := by decide +kernel
example : route ⟨2017, 4, 5, by decide +kernel⟩ .england .established = .section19 := by decide +kernel
example : route ⟨2017, 4, 5, by decide +kernel⟩ .wales .ruledOut = .reserved := by decide +kernel
example : route ⟨2017, 4, 5, by decide +kernel⟩ .northernIreland .established = .reserved := by decide +kernel
example : route ⟨2023, 12, 31, by decide +kernel⟩ .england .established = .section19 := by decide +kernel
example : route ⟨2023, 12, 31, by decide +kernel⟩ .wales .ruledOut = .reserved := by decide +kernel
example : route ⟨2023, 12, 31, by decide +kernel⟩ .northernIreland .established = .reserved := by decide +kernel
example : route ⟨2024, 1, 1, by decide +kernel⟩ .england .established = .section19 := by decide +kernel
example : route ⟨2024, 1, 1, by decide +kernel⟩ .wales .ruledOut = .section19A := by decide +kernel
example : route ⟨2024, 1, 1, by decide +kernel⟩ .northernIreland .established = .reserved := by decide +kernel
example : route ⟨2026, 12, 11, by decide +kernel⟩ .england .established = .section19 := by decide +kernel
example : route ⟨2026, 12, 11, by decide +kernel⟩ .wales .ruledOut = .section19A := by decide +kernel
example : route ⟨2026, 12, 11, by decide +kernel⟩ .northernIreland .established = .reserved := by decide +kernel
example : route ⟨2010, 9, 30, by decide +kernel⟩ .scotland .established = .reserved := by decide +kernel
example : route ⟨2026, 12, 12, by decide +kernel⟩ .scotland .established = .reserved := by decide +kernel
example : route amendment .scotland .ruledOut = .section19A := by decide +kernel
example : route amendment .england .unverified = .reserved := by decide +kernel
example : route amendment .other .established = .reserved := by decide +kernel
example : passRatio .from35 = 374 ∧ passRatio .from35 < 1000 := by decide +kernel
example : (essop .from35).basis = .age ∧ (essop .from35).employment = .promotion := by decide +kernel
example : (essop .from35).matches = .established := by decide +kernel
example : assess (essop .from35) openDefence .section19 = .openQuestions := by decide +kernel
example : essopAppeal .from35 = .allowAndRemit := by decide +kernel
example : section39 job (essop .from35) openDefence .section19 = .unverified := by decide +kernel
example : passRatio .pooledEthnicity = 403 ∧ passRatio .pooledEthnicity < 1000 := by decide +kernel
example : (essop .pooledEthnicity).basis = .race ∧ (essop .pooledEthnicity).employment = .promotion := by decide +kernel
example : (essop .pooledEthnicity).matches = .established := by decide +kernel
example : assess (essop .pooledEthnicity) openDefence .section19 = .openQuestions := by decide +kernel
example : essopAppeal .pooledEthnicity = .allowAndRemit := by decide +kernel
example : section39 job (essop .pooledEthnicity) openDefence .section19 = .unverified := by decide +kernel
example : lowerTest resolved = .unverified ∧ resolved.elements .section19 = .established := by decide +kernel
example : assess { resolved with context := differentReason } rejected .section19 = .indirect := by decide +kernel
example : assess { resolved with employee := ⟨.failsAssessment, false, .ruledOut⟩ } rejected .section19 = .missingElement := by decide +kernel
example : assess { resolved with employee := ⟨.lowerPay, false, .established⟩ } rejected .section19 = .missingElement := by decide +kernel
example : assess { resolved with group := ⟨.failsAssessment, true, .unverified⟩ } rejected .section19 = .openQuestions := by decide +kernel
example : assess { resolved with appliedToEmployee := .ruledOut } rejected .section19 = .missingElement := by decide +kernel
example : assess { resolved with appliesOrWouldToNonSharers := .ruledOut } rejected .section19 = .missingElement := by decide +kernel
example : assess { resolved with comparable := .ruledOut } rejected .section19 = .missingElement := by decide +kernel
example : assess { resolved with groupDisparity := .ruledOut } rejected .section19 = .missingElement := by decide +kernel
example : assess resolved openDefence .section19 = .openQuestions := by decide +kernel
example : section39 job resolved rejected .section19 = .established := by decide +kernel
example : section39 salary resolved rejected .section19 = .ruledOut := by decide +kernel
example : section39 { job with noExceptionApplies := .unverified } resolved rejected .section19 = .unverified := by decide +kernel
example : section39 { job with employeeOfRespondent := .ruledOut } resolved rejected .section19 = .ruledOut := by decide +kernel
example : dated amendment .england .ruledOut substantive rejected = .indirect := by decide +kernel
example : dated amendment .england .ruledOut resolved rejected = .openQuestions := by decide +kernel
example : dated ⟨2017, 4, 5, by decide +kernel⟩ .england .ruledOut substantive rejected = .reserved := by decide +kernel
example : dated amendment .england .ruledOut { substantive with appliesOrWouldToSharers := .ruledOut } rejected = .missingElement := by decide +kernel
example : dated amendment .england .ruledOut { substantive with appliesOrWouldToNonSharers := .ruledOut } rejected = .missingElement := by decide +kernel
example : dated amendment .england .ruledOut { substantive with substantivelySame := .ruledOut } rejected = .missingElement := by decide +kernel
example : mustInfer .established .ruledOut = .established := by decide +kernel
example : mustInfer .established .established = .ruledOut := by decide +kernel
example : mustInfer .established .unverified = .unverified := by decide +kernel
example : mustInfer .unverified .ruledOut = .unverified := by decide +kernel
example : muslimMean = 31847 ∧ christianMean = 33811 ∧ christianMean - muslimMean = 1964 := by decide +kernel
example : affected ⟨true, 2001⟩ = true ∧ restrictedPool ⟨true, 2001⟩ = false := by decide +kernel
example : affected ⟨false, 2001⟩ = false ∧ affected ⟨true, 2004⟩ = true := by decide +kernel
example : naeem.basis = .religion ∧ naeem.employment = .terms := by decide +kernel
example : naeem.groupTest = .established ∧ naeem.individualTest .section19 = .established := by decide +kernel
example : peculiarCauseTest naeem = .ruledOut ∧ naeem.elements .section19 = .established := by decide +kernel
example : dated payDay .england .established naeem transition.tribunal = .justified := by decide +kernel
example : section39 salary naeem transition.tribunal .section19 = .ruledOut := by decide +kernel
example : afterTrial naeem (route payDay .england .established) transition = .dismiss := by decide +kernel
example : afterTrial naeem .section19 { transition with otherLegalError := .established } = .reviewRequired := by decide +kernel
example : afterTrial naeem .section19 { transition with alternatives := .omissionHeldError } = .reviewRequired := by decide +kernel
example : afterTrial naeem .section19 { transition with alternatives := .unresolved } = .reserved := by decide +kernel
example : afterTrial naeem .section19 { transition with transitionAtIssue := false } = .reserved := by decide +kernel
example : afterTrial naeem .section19 { transition with appellateViewOfMerits := .ruledOut } = .dismiss := by decide +kernel
example : section39 salary naeem rejected .section19 = .established := by decide +kernel
