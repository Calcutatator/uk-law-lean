import UKLaw.Legislation.QualificationCharges

open UKLaw Std.Time UKLaw.Interpretation
open UKLaw.Legislation.QualificationCharges
set_option maxHeartbeats 0

-- uksi/2024/942 regulations 1 and 3–7
example : Instrument.original.start = ⟨2024, 10, 4, by decide +kernel⟩ := by decide +kernel
example : commencementFor .ukSubordinateLegislation .established none (.specifiedDay Instrument.original.start) = .established (.beginningOfDay ⟨2024, 10, 4, by decide +kernel⟩) := by decide +kernel
example : Instrument.original.extent = [.england, .wales, .scotland, .northernIreland] := by decide +kernel
example : Instrument.original.revocationExtent = [] := by decide +kernel
example : applicableText ⟨2024, 10, 4, by decide +kernel⟩ (some .england) = .established .original := by decide +kernel
example : applicableText ⟨2024, 10, 4, by decide +kernel⟩ (some .wales) = .established .original := by decide +kernel
example : applicableText ⟨2024, 10, 4, by decide +kernel⟩ (some .scotland) = .established .original := by decide +kernel
example : applicableText ⟨2024, 10, 4, by decide +kernel⟩ (some .northernIreland) = .established .original := by decide +kernel
example : rates .original = [
  (.comparability, .flat 4950),
  (.priority, .flat 17350),
  (.superPriority, .flat 22350),
  (.reference, .flat 4950),
  (.bundle .standard 5, .flat 40000),
  (.bundle .standard 10, .flat 75000),
  (.bundle .standard 20, .flat 140000),
  (.bundle .standard 30, .flat 195000),
  (.bundle .standard 40, .flat 240000),
  (.bundle .standard 50, .flat 300000),
  (.bundle .refugee 5, .flat 12500),
  (.bundle .refugee 10, .flat 25000),
  (.bundle .refugee 15, .flat 37500),
  (.bundle .refugee 20, .flat 50000),
  (.bundle .refugee 25, .flat 62500),
  (.bundle .refugee 30, .flat 75000),
  (.bundle .refugee 40, .flat 100000),
  (.bundle .refugee 50, .flat 125000),
  (.bundle .refugee 60, .flat 150000),
  (.bundle .reference 5, .flat 40000),
  (.bundle .reference 10, .flat 75000),
  (.bundle .reference 20, .flat 140000),
  (.bundle .reference 30, .flat 195000),
  (.bundle .reference 40, .flat 240000),
  (.bundle .reference 50, .flat 300000),
  (.fiveOneDatabase, .flat 92500),
  (.fiveFiveDatabases, .flat 130000),
  (.tenFiveDatabases, .flat 215000),
  (.thirtyFiveDatabases, .flat 320000),
  (.unlimitedFiveDatabases, .flat 480000),
  (.electronicSignature, .ancillary (some 750) 750),
  (.translationDispensation, .ancillary (some 4000) 4000),
  (.halfDayTraining, .ancillary (some 25500) 21000),
  (.fullDayTraining, .ancillary (some 35500) 31000),
  (.originalConference, .ancillary (some 54500) 49500)] := by decide +kernel

-- uksi/2025/256 regulations 1 and 3–9
example : Instrument.englandWalesNI.start = ⟨2025, 3, 28, by decide +kernel⟩ := by decide +kernel
example : commencementFor .ukSubordinateLegislation .established none (.specifiedDay Instrument.englandWalesNI.start) = .established (.beginningOfDay ⟨2025, 3, 28, by decide +kernel⟩) := by decide +kernel
example : Instrument.englandWalesNI.extent = [.england, .wales, .northernIreland] := by decide +kernel
example : Instrument.englandWalesNI.revocationExtent = [.england, .wales, .northernIreland] := by decide +kernel
example : applicableText ⟨2025, 3, 28, by decide +kernel⟩ (some .england) = .established .englandWalesNI := by decide +kernel
example : applicableText ⟨2025, 3, 28, by decide +kernel⟩ (some .wales) = .established .englandWalesNI := by decide +kernel
example : applicableText ⟨2025, 3, 28, by decide +kernel⟩ (some .northernIreland) = .established .englandWalesNI := by decide +kernel
example : rates .englandWalesNI = [
  (.comparability, .flat 5800),
  (.priority, .flat 18600),
  (.superPriority, .flat 23700),
  (.reference, .flat 5800),
  (.bundle .standard 5, .flat 41200),
  (.bundle .standard 10, .flat 77300),
  (.bundle .standard 20, .flat 144200),
  (.bundle .standard 30, .flat 200900),
  (.bundle .standard 40, .flat 247200),
  (.bundle .standard 50, .flat 309100),
  (.bundle .refugee 5, .flat 12800),
  (.bundle .refugee 10, .flat 25600),
  (.bundle .refugee 15, .flat 38400),
  (.bundle .refugee 20, .flat 51300),
  (.bundle .refugee 25, .flat 64100),
  (.bundle .refugee 30, .flat 76900),
  (.bundle .refugee 40, .flat 102500),
  (.bundle .refugee 50, .flat 128100),
  (.bundle .refugee 60, .flat 153800),
  (.bundle .reference 5, .flat 41000),
  (.bundle .reference 10, .flat 76900),
  (.bundle .reference 20, .flat 143500),
  (.bundle .reference 30, .flat 199900),
  (.bundle .reference 40, .flat 246000),
  (.bundle .reference 50, .flat 307500),
  (.fiveOneDatabase, .flat 95300),
  (.fiveFiveDatabases, .flat 133900),
  (.tenFiveDatabases, .flat 221500),
  (.thirtyFiveDatabases, .flat 329600),
  (.unlimitedFiveDatabases, .flat 494400),
  (.translationDispensation, .ancillary (some 4100) 4100),
  (.halfDayTraining, .ancillary (some 26300) 21600),
  (.fullDayTraining, .ancillary (some 36600) 31900),
  (.twoDayConference, .ancillary (some 55800) 50700),
  (.oneDayConference, .ancillary (some 35500) 31000),
  (.fiveDaySupport, .ancillary none 90000),
  (.twoDaySupport, .ancillary none 200000)] := by decide +kernel

-- ssi/2025/67 regulations 1 and 3–9
example : Instrument.scotland.start = ⟨2025, 3, 28, by decide +kernel⟩ := by decide +kernel
example : commencementFor .scottishInstrument .established none (.specifiedDay Instrument.scotland.start) = .established (.beginningOfDay ⟨2025, 3, 28, by decide +kernel⟩) := by decide +kernel
example : Instrument.scotland.extent = [.scotland] := by decide +kernel
example : Instrument.scotland.revocationExtent = [.scotland] := by decide +kernel
example : applicableText ⟨2025, 3, 28, by decide +kernel⟩ (some .scotland) = .established .scotland := by decide +kernel
example : rates .scotland = [
  (.comparability, .flat 5800),
  (.priority, .flat 18600),
  (.superPriority, .flat 23700),
  (.reference, .flat 5800),
  (.bundle .standard 5, .flat 41200),
  (.bundle .standard 10, .flat 77300),
  (.bundle .standard 20, .flat 144200),
  (.bundle .standard 30, .flat 200900),
  (.bundle .standard 40, .flat 247200),
  (.bundle .standard 50, .flat 309100),
  (.bundle .refugee 5, .flat 12800),
  (.bundle .refugee 10, .flat 25600),
  (.bundle .refugee 15, .flat 38400),
  (.bundle .refugee 20, .flat 51300),
  (.bundle .refugee 25, .flat 64100),
  (.bundle .refugee 30, .flat 76900),
  (.bundle .refugee 40, .flat 102500),
  (.bundle .refugee 50, .flat 128100),
  (.bundle .refugee 60, .flat 153800),
  (.bundle .reference 5, .flat 41000),
  (.bundle .reference 10, .flat 76900),
  (.bundle .reference 20, .flat 143500),
  (.bundle .reference 30, .flat 199900),
  (.bundle .reference 40, .flat 246000),
  (.bundle .reference 50, .flat 307500),
  (.fiveOneDatabase, .flat 95300),
  (.fiveFiveDatabases, .flat 133900),
  (.tenFiveDatabases, .flat 221500),
  (.thirtyFiveDatabases, .flat 329600),
  (.unlimitedFiveDatabases, .flat 494400),
  (.translationDispensation, .ancillary (some 4100) 4100),
  (.halfDayTraining, .ancillary (some 26300) 21600),
  (.fullDayTraining, .ancillary (some 36600) 31900),
  (.twoDayConference, .ancillary (some 55800) 50700),
  (.oneDayConference, .ancillary (some 35500) 31000),
  (.fiveDaySupport, .ancillary none 90000),
  (.twoDaySupport, .ancillary none 200000)] := by decide +kernel

example : assent = ⟨2025, 12, 2, by decide +kernel⟩ := by decide +kernel
example : cutoff = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel

example : charge (changeDay.addDays (-1)) (some .wales) .comparability .established .unverified = .established 4950 ∧
    charge changeDay (some .wales) .comparability .established .unverified = .established 5800 ∧
    charge changeDay (some .scotland) .electronicSignature .established .established = .outsideRule ∧
    charge cutoff (some .northernIreland) .twoDaySupport .established .ruledOut = .outsideRule ∧
    charge cutoff (some .england) .fiveDaySupport .established .established = .established 90000 ∧
    charge cutoff (some .scotland) .twoDayConference .established .unverified = .needsEvidence .subjectMatter ∧
    charge cutoff (some .scotland) (.bundle .refugee 25) .established .unverified = .established 64100 ∧
    charge cutoff (some .wales) (.bundle .standard 25) .established .unverified = .outsideRule ∧
    charge originalStart (some .scotland) (.bundle .refugee 5) .unverified .unverified =
      .needsEvidence .subjectMatter := by decide +kernel

example : atRequiredTimeAndToRecipient .englandWalesNI .secretary ⟨changeDay, 0⟩ ⟨changeDay, 0⟩ = .established ∧
    atRequiredTimeAndToRecipient .scotland .secretary ⟨changeDay, 0⟩ ⟨changeDay, 0⟩ = .ruledOut ∧
    atRequiredTimeAndToRecipient .scotland .secretaryUnderScottishArrangements
      ⟨changeDay, 0⟩ ⟨changeDay, 0⟩ = .established ∧
    atRequiredTimeAndToRecipient .original .providerOnBehalfOfSecretary
      ⟨originalStart, 0⟩ ⟨originalStart, 1⟩ = .ruledOut := by decide +kernel

example : withinRefundPower changeDay originalStart (some .england) .original .secretary 4950 4950 = .established ∧
    withinRefundPower changeDay originalStart (some .scotland) .original .scottishMinisters 4950 4950 = .ruledOut ∧
    withinRefundPower cutoff changeDay (some .england) .original .secretary 4950 100 = .ruledOut ∧
    withinRefundPower cutoff changeDay (some .scotland) .scotland .scottishMinisters 5800 100 = .established ∧
    withinRefundPower cutoff changeDay (some .scotland) .scotland .scottishMinisters 5800 5801 = .ruledOut :=
  by decide +kernel

private def international : ValidationFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩

example : validation assent (assent.addDays (-1)) international = .established ∧
    validation cutoff assent international = .ruledOut ∧
    validation (assent.addDays (-1)) originalStart international = .ruledOut ∧
    validation cutoff originalStart { international with secretaryOrPersonChargingByArrangement := .unverified }
      = .unverified ∧
    validation cutoff originalStart ⟨.established, .ruledOut, .established, .established,
      .ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut := by decide +kernel
