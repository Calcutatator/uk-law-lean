import UKLaw.Legislation.LocalPenalties2013

open UKLaw Std.Time UKLaw.Legislation.LocalPenalties2013

-- Hypothetical dates and local facts. No assertion of actual council implementation.
private def day : PlainDate := ⟨2024, 3, 1, by decide +kernel⟩
private def officer : Issuer := .councilOfficer .established .established
private def occasion : Occasion :=
  ⟨day, day, .paragraph10, officer, .established, .established, .established, .established⟩
private def notice : Notice :=
  ⟨.established, .established, .established, .established, .established, .established⟩
private def publicOfficer : Issuer := .communitySupport .established .established
private def touting : Occasion := {occasion with allegation := .readingTouting}

-- ukla/2013/1, enacted, Canterbury City Council Act 2013
example : sections .canterbury = ⟨5, 6, 7, 8, 12, some 13⟩ ∧
    issuerPower .canterbury .constable = .established ∧ issuerPower .canterbury publicOfficer = .established ∧
    issuerPower .canterbury (.communitySupport .established .ruledOut) = .ruledOut ∧
    issuerPower .canterbury (.councilOfficer .established .unverified) = .unverified ∧
    mayOffer .canterbury occasion = .established ∧ mayOffer .canterbury touting = .ruledOut ∧
    protections .canterbury occasion notice .established = .established := by decide +kernel

example : proceedingsBarred .established day (day.addDays 14) = .established ∧
    proceedingsBarred .established day (day.addDays 15) = .ruledOut ∧
    convictionBarred .established day (.letter (day.addDays 14) .established) = .established ∧
    convictionBarred .established day (.letter (day.addDays 15) .established) = .ruledOut ∧
    furtherSettingBarred day ((afterMonths day 12).addDays (-1)) = .established ∧
    furtherSettingBarred day (afterMonths day 12) = .ruledOut := by decide +kernel

-- ukla/2013/2, enacted, Leeds City Council Act 2013
example : sections .leeds = ⟨5, 6, 7, 8, 12, none⟩ ∧
    issuerPower .leeds .constable = .ruledOut ∧ issuerPower .leeds publicOfficer = .ruledOut ∧
    issuerPower .leeds (.communitySupport .established .ruledOut) = .ruledOut ∧
    issuerPower .leeds (.councilOfficer .established .unverified) = .unverified ∧
    mayOffer .leeds occasion = .established ∧ mayOffer .leeds touting = .ruledOut ∧
    protections .leeds occasion notice .established = .established := by decide +kernel

example : proceedingsBarred .established day (day.addDays 14) = .established ∧
    proceedingsBarred .established day (day.addDays 15) = .ruledOut ∧
    convictionBarred .established day (.letter (day.addDays 14) .established) = .established ∧
    convictionBarred .established day (.letter (day.addDays 15) .established) = .ruledOut ∧
    furtherSettingBarred day ((afterMonths day 12).addDays (-1)) = .established ∧
    furtherSettingBarred day (afterMonths day 12) = .ruledOut := by decide +kernel

-- ukla/2013/3, enacted, Nottingham City Council Act 2013
example : sections .nottingham = ⟨6, 7, 8, 9, 13, none⟩ ∧
    issuerPower .nottingham .constable = .ruledOut ∧ issuerPower .nottingham publicOfficer = .ruledOut ∧
    issuerPower .nottingham (.communitySupport .established .ruledOut) = .ruledOut ∧
    issuerPower .nottingham (.councilOfficer .established .unverified) = .unverified ∧
    mayOffer .nottingham occasion = .established ∧ mayOffer .nottingham touting = .ruledOut ∧
    protections .nottingham occasion notice .established = .established := by decide +kernel

example : proceedingsBarred .established day (day.addDays 14) = .established ∧
    proceedingsBarred .established day (day.addDays 15) = .ruledOut ∧
    convictionBarred .established day (.letter (day.addDays 14) .established) = .established ∧
    convictionBarred .established day (.letter (day.addDays 15) .established) = .ruledOut ∧
    furtherSettingBarred day ((afterMonths day 12).addDays (-1)) = .established ∧
    furtherSettingBarred day (afterMonths day 12) = .ruledOut := by decide +kernel

-- ukla/2013/4, enacted, Reading Borough Council Act 2013
example : sections .reading = ⟨7, 8, 9, 10, 14, some 15⟩ ∧
    issuerPower .reading .constable = .established ∧ issuerPower .reading publicOfficer = .established ∧
    issuerPower .reading (.communitySupport .established .ruledOut) = .ruledOut ∧
    issuerPower .reading (.councilOfficer .established .unverified) = .unverified ∧
    mayOffer .reading occasion = .established ∧ mayOffer .reading touting = .established ∧
    protections .reading occasion notice .established = .established := by decide +kernel

example : proceedingsBarred .established day (day.addDays 14) = .established ∧
    proceedingsBarred .established day (day.addDays 15) = .ruledOut ∧
    convictionBarred .established day (.letter (day.addDays 14) .established) = .established ∧
    convictionBarred .established day (.letter (day.addDays 15) .established) = .ruledOut ∧
    furtherSettingBarred day ((afterMonths day 12).addDays (-1)) = .established ∧
    furtherSettingBarred day (afterMonths day 12) = .ruledOut := by decide +kernel

private def january : PlainDate := ⟨2024, 1, 31, by decide +kernel⟩
private def february : PlainDate := ⟨2024, 2, 29, by decide +kernel⟩
private def first : InitialLevels :=
  ⟨.established, january, .statutory, .noneToThisLevel, day, .established, .unverified⟩

example : afterMonths january 1 = day ∧
    reserveClearance january february .statutory .noneToThisLevel = .ruledOut ∧
    reserveClearance january day .statutory (.notified february .ruledOut) = .ruledOut ∧
    reserveClearance january day .statutory (.notified day .ruledOut) = .established ∧
    reserveClearance january day .statutory (.notified february .established) = .established ∧
    reserveClearance january day .statutory .unknown = .unverified ∧
    reserveClearance january february (.shorter february .established) .noneToThisLevel = .established ∧
    reserveClearance january february (.shorter february .ruledOut) .noneToThisLevel = .ruledOut
    := by decide +kernel

example : first.publicationDutyMet = .unverified ∧
    offerUnderInitialLevels .leeds occasion first = .established ∧
    offerUnderInitialLevels .leeds occasion {first with notificationGiven := .ruledOut} = .ruledOut ∧
    offerUnderInitialLevels .leeds occasion {first with objection := .notified february .ruledOut} = .ruledOut ∧
    offerUnderInitialLevels .leeds occasion {first with activation := day.addDays 1} = .ruledOut ∧
    reserveRegulation .established .established .established 100 101 = .ruledOut ∧
    reserveRegulation .established .established .established 100 100 = .established := by decide +kernel

example : effects .canterbury occasion first notice .established (day.addDays 14) .none =
      ⟨.established, .ruledOut⟩ ∧
    effects .nottingham occasion first notice .established (day.addDays 15)
      (.letter (day.addDays 14) .established) = ⟨.ruledOut, .established⟩ ∧
    effects .reading touting first notice .established (day.addDays 10)
      (.direct day) = ⟨.unverified, .unverified⟩ := by decide +kernel

example : relevantOffence day february .paragraph10 = .ruledOut ∧
    relevantOffence day day .accessory = .established ∧
    relevantOffence day day .readingTouting = .ruledOut ∧
    protections .reading touting notice .established = .unverified ∧
    protections .reading occasion {notice with amountStated := .ruledOut} .established = .unverified ∧
    convictionBarred .established day .unknown = .unverified ∧
    proceedingsBarred .established day (day.addDays 1) = .established ∧
    convictionBarred .established day .none = .ruledOut := by decide +kernel

private def place : Designation :=
  ⟨day, day.addDays 28, day.addDays 29, day.addDays 30, day.addDays 58,
   .established, .established, .established, .established⟩

example : designationConditions place (day.addDays 58) = .established ∧
    designationConditions {place with objectionDeadline := day.addDays 27} (day.addDays 58) = .ruledOut ∧
    designationConditions {place with specifiedStart := day.addDays 57} (day.addDays 58) = .ruledOut ∧
    designationConditions {place with resolutionAfterConsideringObjections := .unverified}
      (day.addDays 58) = .unverified ∧
    readingGround .established .established .established = .ruledOut ∧
    readingGround .established .established .ruledOut = .established := by decide +kernel
