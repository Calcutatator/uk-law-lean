import UKLaw.Legislation.TraffickingOffenceSchedule

open UKLaw UKLaw.Legislation.TraffickingDefences Std.Time

private def auditDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def childCausation : DefenceFacts :=
  ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩

private def adultCompulsion : DefenceFacts :=
  ⟨.established, .ruledOut, .established, .established, .ruledOut, .ruledOut⟩

-- A direct causal link is sufficient on the selected Northern Ireland
-- child facts. England and Wales also require the objective comparator.
example : northernIrelandDefence auditDay .beforeAttainingEighteen .interpretationUnresolved
      .other (.termMonths 24) childCausation = .established ∧
    englandWalesDefence auditDay .beforeAttainingEighteen .ruledOut childCausation = .ruledOut := by
  decide +kernel

private def birthday : PlainDate := ⟨2026, 10, 4, by decide +kernel⟩

example : ageAtAct birthday (.beginningOfDay birthday) = .atAttainment ∧
    englandWalesDefence auditDay .atAttainment .ruledOut adultCompulsion = .established ∧
    northernIrelandDefence auditDay .atAttainment .interpretationUnresolved
      .other (.termMonths 12) adultCompulsion = .unverified ∧
    northernIrelandDefence auditDay .atAttainment .inclusiveAdultThreshold
      .other (.termMonths 12) adultCompulsion = .established := by decide +kernel

example : northernIrelandStart = (⟨2015, 1, 14, by decide +kernel⟩ : PlainDate) ∧
    northernIrelandDefence northernIrelandAssent .afterAttainment .interpretationUnresolved
      .other (.termMonths 12) adultCompulsion = .ruledOut ∧
    northernIrelandDefence northernIrelandStart .afterAttainment .interpretationUnresolved
      .other (.termMonths 12) adultCompulsion = .established := by decide +kernel

example : northernIrelandExclusion auditDay .other (.termMonths 59) = .ruledOut ∧
    northernIrelandExclusion auditDay .other (.termMonths 60) = .established ∧
    northernIrelandExclusion (northernIrelandAmendmentStart.addDays (-1))
      (.misuseOfDrugsPossession .classA) (.termMonths 84) = .established ∧
    northernIrelandExclusion northernIrelandAmendmentStart
      (.misuseOfDrugsPossession .classA) (.termMonths 84) = .ruledOut := by decide +kernel

private def criminalDamage (path : String) (arson : Finding) : ChargedOffence :=
  ⟨.statutory "Criminal Damage Act 1971" path, arson, .unverified⟩

set_option maxRecDepth 8192
set_option maxHeartbeats 0

example : listedPrincipalOffence onAuditDay (criminalDamage "section/1/1" .established) = .established ∧
    listedPrincipalOffence onAuditDay (criminalDamage "section/1/1" .ruledOut) = .ruledOut ∧
    listedPrincipalOffence onAuditDay (criminalDamage "section/1/2" .unverified) = .established := by
  decide +kernel

private def newSecurityCharge : ChargedOffence :=
  ⟨.statutory "National Security Act 2023" "section/13", .unverified, .unverified⟩

example : listedPrincipalOffence asEnacted newSecurityCharge = .ruledOut ∧
    scheduleFourExclusion (listedPrincipalOffence onAuditDay) (.conspiracy newSecurityCharge) =
      .established := by decide +kernel

private def aggravatedOffence (path : String) : ChargedOffence :=
  ⟨.statutory "Crime and Disorder Act 1998" path, .unverified, .unverified⟩

example : listedPrincipalOffence onAuditDay (aggravatedOffence "section/31/1/a") = .established ∧
    listedPrincipalOffence onAuditDay (aggravatedOffence "section/31/1/b") = .established ∧
    listedPrincipalOffence onAuditDay (aggravatedOffence "section/31/1/c") = .ruledOut := by decide +kernel

private def importCharge (prohibited : Finding) : ChargedOffence :=
  ⟨.statutory "Customs and Excise Management Act 1979" "section/170", .unverified, prohibited⟩

example : listedPrincipalOffence onAuditDay (importCharge .established) = .established ∧
    listedPrincipalOffence onAuditDay (importCharge .unverified) = .unverified ∧
    listedPrincipalOffence onAuditDay (importCharge .ruledOut) = .ruledOut := by decide +kernel

-- MK [2018] EWCA Crim 667, paragraphs 44–45.
example : benefitOfDoubtAboutAdultAge .established .ruledOut = .established ∧
    englandWalesDefenceFinding .established .established .ruledOut = .established ∧
    englandWalesDefenceFinding .established .established .established = .ruledOut ∧
    englandWalesDefenceFinding .established .ruledOut .unverified = .ruledOut := by decide +kernel

-- Brecani [2021] EWCA Crim 731, paragraphs 59–61, and AAD [2022]
-- EWCA Crim 106, paragraphs 81–82.
example : conclusiveGroundsDecisionEvidence .trial .unverified = .ruledOut ∧
    conclusiveGroundsDecisionEvidence .leaveOrAppeal .established = .established ∧
    conclusiveGroundsDecisionEvidence .leaveOrAppeal .unverified = .unverified := by decide +kernel

private def scottishEvidence : ScotlandProsecutionFacts :=
  ⟨.established, .established, .ruledOut, .ruledOut, .established⟩

example : scotlandPresumption auditDay .beforeAttainingEighteen scottishEvidence = .established ∧
    scotlandPresumption auditDay .atAttainment scottishEvidence = .ruledOut ∧
    scotlandPresumption scotlandInstructionsStart .beforeAttainingEighteen
      scottishEvidence = .unverified := by decide +kernel
