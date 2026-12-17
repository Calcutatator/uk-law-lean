import UKLaw.Legislation.OlympicAmendment2011
open UKLaw.Legislation.OlympicAmendment2011
open UKLaw.Legislation.OlympicTrading2012 (begins london)
set_option maxHeartbeats 2000000
example : royalAssent = ⟨2011, 12, 14, by decide +kernel⟩ := by decide +kernel
example : precedingStart = ⟨2012, 2, 14, by decide +kernel⟩ := by decide +kernel
example : begins london = ⟨2012, 6, 29, by decide +kernel⟩ := by decide +kernel
example : finalDay = ⟨2012, 9, 14, by decide +kernel⟩ := by decide +kernel
example : firstRepealedDay = ⟨2012, 9, 15, by decide +kernel⟩ := by decide +kernel
example : ordinaryWindow 4 (precedingStart.addDays (-1)) = some false := by decide +kernel
example : ordinaryWindow 4 precedingStart = some true := by decide +kernel
example : ordinaryWindow 4 finalDay = some true := by decide +kernel
example : ordinaryWindow 4 firstRepealedDay = some false := by decide +kernel
example : ordinaryWindow 5 (precedingStart.addDays (-1)) = some false := by decide +kernel
example : ordinaryWindow 5 precedingStart = some true := by decide +kernel
example : ordinaryWindow 5 finalDay = some true := by decide +kernel
example : ordinaryWindow 5 firstRepealedDay = some false := by decide +kernel
example : ordinaryWindow 6 (precedingStart.addDays (-1)) = some false := by decide +kernel
example : ordinaryWindow 6 precedingStart = some true := by decide +kernel
example : ordinaryWindow 6 finalDay = some true := by decide +kernel
example : ordinaryWindow 6 firstRepealedDay = some false := by decide +kernel
example : ordinaryWindow 7 (precedingStart.addDays (-1)) = some false := by decide +kernel
example : ordinaryWindow 7 precedingStart = some true := by decide +kernel
example : ordinaryWindow 7 finalDay = some true := by decide +kernel
example : ordinaryWindow 7 firstRepealedDay = some false := by decide +kernel
example : ordinaryWindow 8 (precedingStart.addDays (-1)) = some false := by decide +kernel
example : ordinaryWindow 8 precedingStart = some true := by decide +kernel
example : ordinaryWindow 8 finalDay = some true := by decide +kernel
example : ordinaryWindow 8 firstRepealedDay = some false := by decide +kernel
example : ordinaryWindow 9 (precedingStart.addDays (-1)) = some false := by decide +kernel
example : ordinaryWindow 9 precedingStart = some true := by decide +kernel
example : ordinaryWindow 9 finalDay = some true := by decide +kernel
example : ordinaryWindow 9 firstRepealedDay = some false := by decide +kernel
example : ordinaryWindow 3 firstRepealedDay = none := by decide +kernel
example : ordinaryWindow 10 firstRepealedDay = none := by decide +kernel
example : contravention .londonTraffic .greaterLondon .notice14_5B .established .established .ruledOut = .established := by decide +kernel
example : contravention .busLane .outsideLondonBusLane .eventOrder16 .established .established .unverified = .unverified := by decide +kernel
example : contravention .busLane .outsideLondonOther .order14_4 .established .established .ruledOut = .ruledOut := by decide +kernel
example : englishConnection .ruledOut .established = .established := by decide +kernel
example : (afterRepeal .established .established .unverified 8).chargeAsIfUnrepealed = .established := by decide +kernel
example : (afterRepeal .established .unverified .established 7).liabilityPreserved = .unverified := by decide +kernel
example : (afterRepeal .ruledOut .established .unverified 7).liabilityPreserved = .ruledOut := by decide +kernel
example : qualifies .established .established .unverified .established = .unverified := by decide +kernel
example : qualifies .established .established .established .ruledOut = .ruledOut := by decide +kernel
example : (consequences .established .ruledOut .established .established .established).publicationWaived = .ruledOut := by decide +kernel
example : (consequences .established .established .ruledOut .established .established).inquiryRuleModified = .ruledOut := by decide +kernel
example : variation ((begins london).addDays (-1)) .established = .ruledOut := by decide +kernel
example : variation (begins london) .established = .established := by decide +kernel
example : variation finalDay .unverified = .unverified := by decide +kernel
example : variation firstRepealedDay .established = .ruledOut := by decide +kernel
