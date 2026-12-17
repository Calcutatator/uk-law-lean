import UKLaw.Legislation.Societies2014

open UKLaw Std.Time UKLaw.Legislation.Societies2014

-- S.I. 2014/183 art. 3, section 154, S.I. 2014/1815 reg. 1(2), 2014/1822 art. 1(2).
private def sequenceOfStarts : List Start :=
  [⟨.sectionOneOf2010Act, ⟨2014, 8, 1, by decide +kernel⟩, none⟩,
   ⟨.consolidation, ⟨2014, 8, 1, by decide +kernel⟩, some .sectionOneOf2010Act⟩,
   ⟨.consequentialRegulations, ⟨2014, 8, 1, by decide +kernel⟩, some .consolidation⟩,
   ⟨.arrangementsOrder, ⟨2014, 8, 1, by decide +kernel⟩, some .consequentialRegulations⟩]

example : validSequence sequenceOfStarts = true ∧
    validSequence sequenceOfStarts.reverse = false ∧
    validSequence (sequenceOfStarts.map (fun r => {r with follows := none})) = false ∧
    sectionOne2010InForce .wales .sectionOneOf2010Act = true ∧
    sectionOne2010InForce .northernIreland .sectionOneOf2010Act = false ∧
    sectionOne2010InForce .wales .consolidation = false ∧
    lastStageOn ⟨2014, 7, 31, by decide +kernel⟩ = .beforeAppointment ∧
    lastStageOn consolidationDay = .arrangementsOrder := by decide +kernel

example : generalContinuation .established .established .established .ruledOut = .established ∧
    generalContinuation .established .established .established .established = .ruledOut ∧
    recognisedEarlierRecord .established .ruledOut .established = .established ∧
    readCorrespondingReference (.toNewProvisionForEarlierMatter .established)
      .established .established .ruledOut = .established ∧
    readCorrespondingReference (.toRepealedEnactmentInLaterDocument .ruledOut)
      .established .established .ruledOut = .ruledOut ∧
    unreproducedSaving .established .ruledOut .unverified = .unverified := by decide +kernel

private def rulesWithoutSeal : RulesEvidence :=
  ⟨.established, .established, .established, .established, .established,
   .established, .established, .established, .established, .established,
   .established, .established, .ruledOut, .ruledOut, .established⟩

private def ordinary : Application :=
  ⟨.communityBenefit .established, .established, 2, .established, rulesWithoutSeal, .established⟩

example : ordinary.sectionTwoConditions = .established ∧
    Application.sectionTwoConditions {ordinary with bothRegistered := .unverified} = .unverified ∧
    RulesEvidence.meetsSection14 {rulesWithoutSeal with willHaveSeal := .established} = .ruledOut ∧
    ordinaryApplicationDelivered .established .ruledOut .established .established true 1 = .established ∧
    ordinaryApplicationDelivered .established .ruledOut .ruledOut .established true 1 = .ruledOut ∧
    ordinaryDuties .established = .established [.register, .giveSealedAcknowledgement] ∧
    ordinaryDuties .unverified = .needsEvidence .subjectMatter ∧
    propertyVests .established .ruledOut = .ruledOut ∧
    proceedingsByOrAgainstSociety .established .established = .established ∧
    depositException 40000 40000 2 = true ∧ depositException 40000 40001 2 = false ∧
    depositException 40000 40000 1 = false ∧ bankingBar .established .unverified = .unverified := by decide +kernel

private def printedSection150_4 : String := "Schedule 3 contain provisions applying in relation to certain pre-commencement societies."

-- Text identity is machine checked. The grammatical assessment is editorial.
example : printedSection150_4.startsWith "Schedule 3 contain provisions" = true ∧
    printedSection150_4.startsWith "Schedule 3 contains provisions" = false := by decide +kernel

-- One independent result per original root and territory. Its original addresses
-- are listed in starts.json. Dated-only additions are excluded.

example : originalStart (.scheduleNumber 1) .england = .established consolidationDay ∧
    originalStart (.scheduleNumber 1) .wales = .established consolidationDay ∧
    originalStart (.scheduleNumber 1) .scotland = .established consolidationDay ∧
    originalStart (.scheduleNumber 1) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.scheduleNumber 2) .england = .established consolidationDay ∧
    originalStart (.scheduleNumber 2) .wales = .established consolidationDay ∧
    originalStart (.scheduleNumber 2) .scotland = .established consolidationDay ∧
    originalStart (.scheduleNumber 2) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.scheduleNumber 3) .england = .established consolidationDay ∧
    originalStart (.scheduleNumber 3) .wales = .established consolidationDay ∧
    originalStart (.scheduleNumber 3) .scotland = .established consolidationDay ∧
    originalStart (.scheduleNumber 3) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.scheduleNumber 4) .england = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 4) .wales = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 4) .scotland = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 4) .northernIreland = .needsEvidence .territorialExtent := by decide +kernel

example : originalStart (.scheduleNumber 5) .england = .established consolidationDay ∧
    originalStart (.scheduleNumber 5) .wales = .established consolidationDay ∧
    originalStart (.scheduleNumber 5) .scotland = .established consolidationDay ∧
    originalStart (.scheduleNumber 5) .northernIreland = .established consolidationDay := by decide +kernel

example : originalStart (.scheduleNumber 6) .england = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 6) .wales = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 6) .scotland = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 6) .northernIreland = .needsEvidence .territorialExtent := by decide +kernel

example : originalStart (.scheduleNumber 7) .england = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 7) .wales = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 7) .scotland = .needsEvidence .territorialExtent ∧
    originalStart (.scheduleNumber 7) .northernIreland = .needsEvidence .territorialExtent := by decide +kernel

example : originalStart (.sectionNumber 1) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 1) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 1) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 1) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 2) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 2) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 2) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 2) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 3) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 3) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 3) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 3) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 4) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 4) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 4) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 4) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 5) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 5) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 5) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 5) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 6) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 6) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 6) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 6) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 7) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 7) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 7) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 7) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 8) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 8) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 8) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 8) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 9) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 9) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 9) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 9) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 10) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 10) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 10) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 10) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 11) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 11) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 11) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 11) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 12) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 12) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 12) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 12) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 13) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 13) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 13) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 13) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 14) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 14) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 14) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 14) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 15) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 15) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 15) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 15) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 16) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 16) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 16) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 16) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 17) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 17) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 17) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 17) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 18) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 18) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 18) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 18) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 19) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 19) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 19) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 19) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 20) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 20) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 20) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 20) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 21) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 21) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 21) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 21) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 22) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 22) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 22) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 22) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 23) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 23) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 23) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 23) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 24) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 24) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 24) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 24) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 25) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 25) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 25) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 25) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 26) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 26) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 26) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 26) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 27) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 27) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 27) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 27) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 28) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 28) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 28) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 28) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 29) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 29) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 29) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 29) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 30) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 30) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 30) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 30) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 31) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 31) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 31) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 31) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 32) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 32) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 32) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 32) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 33) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 33) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 33) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 33) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 34) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 34) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 34) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 34) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 35) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 35) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 35) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 35) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 36) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 36) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 36) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 36) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 37) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 37) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 37) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 37) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 38) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 38) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 38) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 38) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 39) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 39) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 39) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 39) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 40) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 40) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 40) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 40) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 41) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 41) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 41) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 41) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 42) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 42) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 42) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 42) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 43) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 43) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 43) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 43) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 44) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 44) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 44) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 44) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 45) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 45) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 45) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 45) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 46) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 46) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 46) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 46) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 47) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 47) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 47) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 47) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 48) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 48) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 48) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 48) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 49) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 49) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 49) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 49) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 50) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 50) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 50) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 50) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 51) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 51) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 51) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 51) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 52) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 52) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 52) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 52) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 53) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 53) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 53) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 53) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 54) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 54) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 54) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 54) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 55) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 55) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 55) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 55) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 56) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 56) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 56) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 56) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 57) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 57) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 57) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 57) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 58) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 58) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 58) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 58) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 59) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 59) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 59) .scotland = .outsideRule ∧
    originalStart (.sectionNumber 59) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 60) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 60) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 60) .scotland = .outsideRule ∧
    originalStart (.sectionNumber 60) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 61) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 61) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 61) .scotland = .outsideRule ∧
    originalStart (.sectionNumber 61) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 62) .england = .outsideRule ∧
    originalStart (.sectionNumber 62) .wales = .outsideRule ∧
    originalStart (.sectionNumber 62) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 62) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 63) .england = .outsideRule ∧
    originalStart (.sectionNumber 63) .wales = .outsideRule ∧
    originalStart (.sectionNumber 63) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 63) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 64) .england = .outsideRule ∧
    originalStart (.sectionNumber 64) .wales = .outsideRule ∧
    originalStart (.sectionNumber 64) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 64) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 65) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 65) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 65) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 65) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 66) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 66) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 66) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 66) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 67) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 67) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 67) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 67) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 68) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 68) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 68) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 68) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 69) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 69) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 69) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 69) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 70) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 70) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 70) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 70) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 71) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 71) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 71) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 71) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 72) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 72) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 72) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 72) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 73) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 73) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 73) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 73) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 74) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 74) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 74) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 74) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 75) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 75) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 75) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 75) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 76) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 76) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 76) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 76) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 77) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 77) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 77) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 77) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 78) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 78) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 78) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 78) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 79) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 79) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 79) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 79) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 80) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 80) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 80) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 80) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 81) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 81) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 81) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 81) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 82) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 82) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 82) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 82) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 83) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 83) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 83) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 83) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 84) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 84) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 84) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 84) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 85) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 85) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 85) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 85) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 86) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 86) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 86) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 86) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 87) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 87) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 87) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 87) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 88) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 88) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 88) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 88) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 89) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 89) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 89) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 89) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 90) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 90) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 90) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 90) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 91) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 91) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 91) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 91) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 92) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 92) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 92) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 92) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 93) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 93) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 93) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 93) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 94) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 94) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 94) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 94) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 95) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 95) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 95) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 95) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 96) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 96) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 96) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 96) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 97) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 97) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 97) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 97) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 98) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 98) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 98) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 98) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 99) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 99) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 99) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 99) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 100) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 100) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 100) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 100) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 101) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 101) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 101) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 101) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 102) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 102) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 102) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 102) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 103) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 103) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 103) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 103) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 104) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 104) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 104) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 104) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 105) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 105) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 105) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 105) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 106) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 106) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 106) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 106) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 107) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 107) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 107) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 107) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 108) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 108) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 108) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 108) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 109) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 109) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 109) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 109) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 110) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 110) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 110) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 110) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 111) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 111) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 111) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 111) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 112) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 112) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 112) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 112) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 113) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 113) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 113) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 113) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 114) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 114) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 114) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 114) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 115) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 115) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 115) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 115) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 116) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 116) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 116) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 116) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 117) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 117) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 117) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 117) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 118) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 118) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 118) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 118) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 119) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 119) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 119) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 119) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 120) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 120) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 120) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 120) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 121) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 121) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 121) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 121) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 122) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 122) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 122) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 122) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 123) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 123) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 123) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 123) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 124) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 124) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 124) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 124) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 125) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 125) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 125) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 125) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 126) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 126) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 126) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 126) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 127) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 127) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 127) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 127) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 128) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 128) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 128) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 128) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 129) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 129) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 129) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 129) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 130) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 130) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 130) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 130) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 131) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 131) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 131) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 131) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 132) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 132) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 132) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 132) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 133) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 133) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 133) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 133) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 134) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 134) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 134) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 134) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 135) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 135) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 135) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 135) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 136) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 136) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 136) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 136) .northernIreland = .established consolidationDay := by decide +kernel

example : originalStart (.sectionNumber 137) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 137) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 137) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 137) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 138) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 138) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 138) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 138) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 139) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 139) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 139) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 139) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 140) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 140) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 140) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 140) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 141) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 141) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 141) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 141) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 142) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 142) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 142) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 142) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 143) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 143) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 143) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 143) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 144) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 144) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 144) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 144) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 145) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 145) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 145) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 145) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 146) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 146) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 146) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 146) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 147) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 147) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 147) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 147) .northernIreland = .established consolidationDay := by decide +kernel

example : originalStart (.sectionNumber 148) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 148) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 148) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 148) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 149) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 149) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 149) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 149) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 150) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 150) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 150) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 150) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 151) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 151) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 151) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 151) .northernIreland = .outsideRule := by decide +kernel

example : originalStart (.sectionNumber 152) .england = .needsEvidence .territorialExtent ∧
    originalStart (.sectionNumber 152) .wales = .needsEvidence .territorialExtent ∧
    originalStart (.sectionNumber 152) .scotland = .needsEvidence .territorialExtent ∧
    originalStart (.sectionNumber 152) .northernIreland = .needsEvidence .territorialExtent := by decide +kernel

example : originalStart (.sectionNumber 153) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 153) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 153) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 153) .northernIreland = .established consolidationDay := by decide +kernel

example : originalStart (.sectionNumber 154) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 154) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 154) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 154) .northernIreland = .established consolidationDay := by decide +kernel

example : originalStart (.sectionNumber 155) .england = .established consolidationDay ∧
    originalStart (.sectionNumber 155) .wales = .established consolidationDay ∧
    originalStart (.sectionNumber 155) .scotland = .established consolidationDay ∧
    originalStart (.sectionNumber 155) .northernIreland = .established consolidationDay := by decide +kernel
