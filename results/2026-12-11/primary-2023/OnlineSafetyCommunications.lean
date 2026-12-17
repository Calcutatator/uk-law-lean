import UKLaw.Legislation.OnlineSafetyCommunications

open Std.Time UKLaw UKLaw.OnlineSafetyCommunications

private def publisher : IndependentPublisher :=
  ⟨.established, .established, .established, .established, .established, .established,
   .established, .established, .established, .ruledOut, .ruledOut⟩

private def ordinaryExemptions : Exemption :=
  ⟨.other { publisher with principallyPublishesNews := .ruledOut }, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩

private def facts : FalseInformation :=
  ⟨.established, likelyAudience true .ruledOut .established, .established, .ruledOut, ordinaryExemptions⟩

private def message : Message :=
  ⟨.online (some ⟨2024, 1, 31, by decide +kernel⟩), .inEnglandWalesOrNorthernIreland,
   .electronic .ruledOut, .directlyAccessedByHyperlink⟩

example : part10Start = ⟨2024, 1, 31, by decide +kernel⟩ ∧ section179 message facts = .established ∧
    section179 { message with sending := .online (some ⟨2024, 1, 30, by decide +kernel⟩) } facts = .ruledOut ∧
    section179 { message with sending := .online none } facts = .unverified := by decide +kernel

example : section179 { message with location := .inScotland } facts = .ruledOut ∧
    section179 { message with location := .outsideUK .established } facts = .established ∧
    section179 { message with location := .outsideUK .unverified } facts = .unverified ∧
    overseasOffenceVenue .northernIreland = true ∧ overseasOffenceVenue .scotland = false := by decide +kernel

example : recognisedNewsPublisher (.other publisher) = .established ∧
    recognisedNewsPublisher (.other { publisher with designatedUnderSanctionsRegulations := .established }) = .ruledOut ∧
    section179 message { facts with exemption := { ordinaryExemptions with publisher := .bbc } } = .ruledOut ∧
    section179 message { facts with reasonableExcuse := .established } = .ruledOut := by decide +kernel

example : section179 { message with dispatch := .electronic .established } facts = .ruledOut ∧
    section179 { message with dispatch := .physical } facts = .ruledOut ∧
    likelyAudience false .ruledOut .established = .ruledOut := by decide +kernel

example : reasonableDemandDefence .established .ruledOut = .ruledOut ∧
    section181 message ⟨.seriousFinancialLoss, .ruledOut, .established⟩ (.issueRaised false) = .ruledOut ∧
    section181 message ⟨.seriousFinancialLoss, .ruledOut, .established⟩ (.issueRaised true) = .established ∧
    corporateOfficerOffence .established .established .ruledOut .ruledOut .established = .established := by decide +kernel

private def learned : PlainDate := ⟨2024, 8, 31, by decide +kernel⟩

example : sufficientEvidenceDate (some learned) false none = some learned ∧
    sufficientEvidenceDate (some learned) true none = none ∧
    section179SpecialPeriod part10Start ⟨2025, 2, 28, by decide +kernel⟩ (some learned) .unverified = .established ∧
    section179SpecialPeriod part10Start ⟨2025, 3, 1, by decide +kernel⟩ (some learned) .unverified = .ruledOut := by decide +kernel

example : section179SpecialPeriod part10Start ⟨2027, 2, 1, by decide +kernel⟩
      (some ⟨2026, 12, 31, by decide +kernel⟩) .unverified = .ruledOut ∧
    section179SpecialPeriod part10Start ⟨2027, 1, 31, by decide +kernel⟩
      (some ⟨2026, 12, 31, by decide +kernel⟩) .unverified = .unverified := by decide +kernel
