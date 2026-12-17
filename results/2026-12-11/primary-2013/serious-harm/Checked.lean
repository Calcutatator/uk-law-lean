import UKLaw.Legislation.SeriousHarm2013

open Std.Time UKLaw UKLaw.Judgments UKLaw.Legislation.SeriousHarm2013

example : royalAssent = ⟨2013, 4, 25, by decide +kernel⟩ ∧
    commencement = ⟨2014, 1, 1, by decide +kernel⟩ ∧
    handedDown = ⟨2019, 6, 12, by decide +kernel⟩ ∧
    edition = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel

private def prior := commencement.addDays (-1)
private def exact (day : PlainDate) : Option Accrual := some ⟨day, day⟩

example : scope (some .england) (exact prior) = .savedEarlierCause ∧
    scope (some .england) (exact commencement) = .inScope ∧
    scope (some .wales) (exact edition) = .inScope ∧
    scope (some .wales) (some ⟨prior, commencement⟩) = .needsAccrual ∧
    scope (some .england) (some ⟨edition, prior⟩) = .needsAccrual ∧
    scope (some .wales) (exact (edition.addDays 1)) = .beyondEdition := by decide +kernel

example : scope (some .scotland) (exact edition) = .outsideExtent ∧
    scope (some .northernIreland) (exact edition) = .outsideExtent ∧
    scope none (exact edition) = .needsTerritory ∧
    scope (some .england) none = .needsAccrual := by decide +kernel

-- Paragraphs 2, 11, 18 and 21–26. These reviewed findings are case inputs.
private def reviewed : AppealRecord := {
  accrual := ⟨⟨2014, 1, 1, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩⟩
  material := [.scaleOfPublication, .knownReaderReached, .probableReachToOthers, .gravityOfWords]
  thirdParty := .established -- para 21
  judgeFoundHistoricSeriousHarm := .established -- para 11
  courtOfAppealUpheldFinding := .established -- para 11
  supremeCourtEndorsedCourtOfAppealAnalysis := .ruledOut -- para 20
  supremeCourtAcceptedInference := .established -- para 21
  challengesRejected := .established -- para 22
}

example : reviewed = lachaux ∧ reviewed.issue = (.inScope, some .established) ∧
    reviewed.supportsDismissal = true ∧
    ({ reviewed with material := [.gravityOfWords] } : AppealRecord).supportsDismissal = false ∧
    ({ reviewed with supremeCourtAcceptedInference := .unverified } : AppealRecord).supportsDismissal = false ∧
    ({ reviewed with challengesRejected := .unverified } : AppealRecord).supportsDismissal = false := by
  decide +kernel

private def ordinary : Claimant := .ordinary .established .unverified
private def observed : Record := ⟨.established, [.otherImpactFacts], ordinary⟩

example : assess (some .wales) (exact prior) observed = (.savedEarlierCause, none) ∧
    assess (some .scotland) (exact commencement) observed = (.outsideExtent, none) ∧
    assess (some .england) (exact commencement) observed = (.inScope, some .established) ∧
    threshold { observed with communicatedToThirdParty := .unverified } = .unverified ∧
    threshold { observed with findings := .unclassified } = .unverified := by decide +kernel

example : threshold ⟨.established, [.gravityOfWords, .reportingAnotherAllegation,
      .earlierSameMatterHarmByOthers, .specialDamageAlone], ordinary⟩ = .unverified ∧
    threshold ⟨.established, [.scaleOfPublication], .ordinary .unverified .unverified⟩ = .unverified ∧
    threshold ⟨.established, [.evidenceFromReaders], .ordinary .ruledOut .ruledOut⟩ = .ruledOut ∧
    threshold ⟨.established, [.probableReachToOthers], .ordinary .ruledOut .established⟩ = .established := by
  decide +kernel

private def financial (past future : Loss) : Finding :=
  threshold { observed with findings := .bodyTradingForProfit past future }

private def linked : Loss := ⟨.established, .established⟩
private def unrelated : Loss := ⟨.established, .ruledOut⟩
private def minor : Loss := ⟨.ruledOut, .established⟩
private def unknown : Loss := ⟨.unverified, .unverified⟩

example : financial linked unknown = .established ∧ financial minor linked = .established ∧
    financial unrelated minor = .ruledOut ∧ financial unrelated unknown = .unverified ∧
    financial ⟨.established, .unverified⟩ minor = .unverified := by decide +kernel

-- Conditional authority in another case. No absence of displacement is inferred.
private def later : Context := {
  decidingCourt := .ewHighCourtSingleJudge, onDay := edition,
  relevance := .established, displacedOnPoint := .unverified
}

example : authorityAt impactHolding later = .needsEvidence .treatmentOnPoint ∧
    authorityAt impactHolding { later with onDay := commencement } = .notYetGiven ∧
    authorityAt impactHolding { later with onDay := handedDown } = .needsEvidence .earlierOnSameDay ∧
    authorityAt impactHolding { later with displacedOnPoint := .ruledOut } = .binding ∧
    authorityAt impactHolding { later with displacedOnPoint := .established } = .displaced ∧
    authorityAt disposal { later with displacedOnPoint := .ruledOut } = .nonPrecedential := by decide +kernel
