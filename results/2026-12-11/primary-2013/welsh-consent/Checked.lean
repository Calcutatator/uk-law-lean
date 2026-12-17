import UKLaw.Legislation.WelshConsent2013

open Std.Time UKLaw.Legislation.WelshConsent2013

namespace UKLaw.CheckedWelshConsent2013

def calendar : Dates := ⟨⟨2013, 9, 10, by decide +kernel⟩, ⟨2015, 9, 9, by decide +kernel⟩, ⟨2015, 9, 12, by decide +kernel⟩, ⟨2015, 12, 1, by decide +kernel⟩⟩

theorem coverage01 : earliest calendar.assent = ⟨2015, 9, 10, by decide +kernel⟩ := by decide +kernel
theorem coverage02 : noEarlier calendar.made ⟨2015, 9, 10, by decide +kernel⟩ = false := by decide +kernel
theorem coverage03 : meetsTimeLimits calendar.assent .first calendar.made none = false := by decide +kernel
theorem coverage04 : meetsTimeLimits calendar.assent .first ⟨2015, 9, 10, by decide +kernel⟩ none = true := by decide +kernel
theorem coverage05 : meetsTimeLimits calendar.assent .coronerSection13 calendar.second none = false := by decide +kernel
theorem coverage06 : start calendar (sectionScope 1 false) none = some ⟨2013, 9, 10, by decide +kernel⟩ := by decide +kernel
theorem coverage07 : start calendar (sectionScope 2 false) none = some ⟨2013, 9, 10, by decide +kernel⟩ := by decide +kernel
theorem coverage08 : start calendar (sectionScope 3 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage09 : start calendar (sectionScope 4 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage10 : start calendar (sectionScope 5 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage11 : start calendar (sectionScope 6 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage12 : start calendar (sectionScope 7 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage13 : start calendar (sectionScope 7 true) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage14 : start calendar (sectionScope 8 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage15 : start calendar (sectionScope 8 true) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage16 : start calendar (sectionScope 9 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage17 : start calendar (sectionScope 9 true) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage18 : start calendar (sectionScope 10 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage19 : start calendar (sectionScope 11 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage20 : start calendar (sectionScope 12 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage21 : start calendar (sectionScope 13 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage22 : start calendar (sectionScope 14 false) none = none := by decide +kernel
theorem coverage23 : start calendar (sectionScope 15 false) none = none := by decide +kernel
theorem coverage24 : start calendar (sectionScope 16 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage25 : start calendar (sectionScope 17 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage26 : start calendar (sectionScope 18 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage27 : start calendar (sectionScope 19 false) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage28 : start calendar (sectionScope 20 false) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage29 : start calendar (sectionScope 21 false) none = some ⟨2013, 9, 10, by decide +kernel⟩ := by decide +kernel
theorem coverage30 : start calendar (sectionScope 22 false) none = some ⟨2013, 9, 10, by decide +kernel⟩ := by decide +kernel
theorem coverage31 : start calendar (section14 1 none) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage32 : start calendar (section14 2 (some "a")) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage33 : start calendar (section14 2 (some "b")) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage34 : start calendar (section14 3 (some "a")) none = some ⟨2015, 12, 1, by decide +kernel⟩ := by decide +kernel
theorem coverage35 : start calendar (section14 3 (some "b")) none = none := by decide +kernel
theorem coverage36 : start calendar (section14 3 none) none = none := by decide +kernel
theorem coverage37 : start calendar (section15 1 none) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage38 : start calendar (section15 2 (some "a")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage39 : start calendar (section15 2 (some "b")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage40 : start calendar (section15 2 (some "c")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage41 : start calendar (section15 3 (some "a")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage42 : start calendar (section15 3 (some "b")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage43 : start calendar (section15 3 (some "c")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage44 : start calendar (section15 3 (some "d")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage45 : start calendar (section15 3 (some "e")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage46 : start calendar (section15 3 (some "f")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage47 : start calendar (section15 4 (some "a")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage48 : start calendar (section15 4 (some "b")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage49 : start calendar (section15 4 (some "c")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage50 : start calendar (section15 4 (some "d")) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage51 : start calendar (section15 4 (some "e")) none = none := by decide +kernel
theorem coverage52 : start calendar (section15 5 none) none = some ⟨2015, 9, 12, by decide +kernel⟩ := by decide +kernel
theorem coverage53 : start calendar (section15 4 none) none = none := by decide +kernel

theorem consent01 : coronerCondition calendar calendar.second .sectionThree true none none = .outsideAct := by decide +kernel
theorem consent02 : coronerCondition calendar calendar.second .sectionThree false none none = .factsUnresolved := by decide +kernel
theorem consent03 : coronerCondition calendar calendar.second .sectionThree false (some false) none = .conditionNotTriggered := by decide +kernel
theorem consent04 : coronerCondition calendar calendar.second .sectionThree false (some true) none = .factsUnresolved := by decide +kernel
theorem consent05 : coronerCondition calendar calendar.second .sectionThree false (some true) (some false) = .priorConsentNeeded := by decide +kernel
theorem consent06 : coronerCondition calendar calendar.second .sectionThree false (some true) (some true) = .priorConsentShown := by decide +kernel
theorem consent07 : coronerCondition calendar calendar.second .sectionThirteen false (some true) (some true) = .dayNotEstablished := by decide +kernel
theorem consent08 : coronerCondition calendar calendar.first .sectionThree false none none = .beforeStart := by decide +kernel

theorem hypothetical01 : meetsTimeLimits calendar.assent .coronerSection13 calendar.first (some calendar.second) = false := by decide +kernel
theorem hypothetical02 : meetsTimeLimits calendar.assent .coronerSection13 calendar.second (some calendar.first) = true := by decide +kernel
theorem hypothetical03 : start calendar .coronerSection13 (some calendar.first) = none := by decide +kernel
theorem hypothetical04 : start calendar .codeApproval (some calendar.first) = none := by decide +kernel

theorem wording01 : matchesTarget "section 2(7)(b)(ii) or 3(6)(c)" "section 2(7)(b)(ii) or 3(6)(c)" = true := by decide +kernel
theorem wording02 : matchesTarget "section 2(7)(b)(ii) or 3(6)(c)" "sections 2(7)(b)(ii) and 3(6)(c)" = false := by decide +kernel

end UKLaw.CheckedWelshConsent2013
