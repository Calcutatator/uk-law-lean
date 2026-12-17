import UKLaw.Legislation.DoubleJeopardy2010
open UKLaw UKLaw.Legislation.DoubleJeopardy2010

example : original = [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩] := by decide +kernel
example : inserted = ⟨"iii", "3A", "4A"⟩ := by decide +kernel
example : originalDay = ⟨2011, 6, 6, by decide +kernel⟩ ∧ changeDay = ⟨2011, 11, 28, by decide +kernel⟩ := by decide +kernel
example : insertThird [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩] ⟨"iii", "3A", "4A"⟩ = some [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩, ⟨"iii", "3A", "4A"⟩] := by decide +kernel
example : original = [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩] := by decide +kernel
example : original = [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩] := by decide +kernel
example : numberingError [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩, ⟨"iii", "3A", "4A"⟩] [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩, ⟨"ii", "3A", "4A"⟩] := by decide +kernel
example : numberingError [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩, ⟨"iii", "3A", "4A"⟩] [⟨"i", "2", "3"⟩, ⟨"ii", "3", "4"⟩, ⟨"ii", "3A", "4A"⟩] := by decide +kernel
example : initialScope originalDay ∧ ¬ initialScope (originalDay.addDays (-1)) := by decide +kernel
example : assumeEarlierDisclosureRules (originalDay.addDays (-1)) ∧ ¬ assumeEarlierDisclosureRules originalDay := by decide +kernel
example : priorDisclosureException (changeDay.addDays (-1)) .established .ruledOut = .ruledOut := by decide +kernel
example : priorDisclosureException changeDay .established .ruledOut = .established := by decide +kernel
example : priorDisclosureException (changeDay.addDays (-1)) .established .unverified = .unverified := by decide +kernel
example : applicationDuty .established .established .established = .established := by decide +kernel
example : applicationDuty .established .ruledOut .established = .ruledOut := by decide +kernel
example : respondentHearing .established .established .ruledOut = .ruledOut := by decide +kernel
example : respondentHearing .established .unverified .established = .unverified := by decide +kernel
example : courtConditions .established .established .established .established .established = .established := by decide +kernel
example : alternative .established .unverified = .unverified := by decide +kernel
example : mayPrevent .established .established .ruledOut = .established := by decide +kernel
example : mayRequire .established .established = .established := by decide +kernel
