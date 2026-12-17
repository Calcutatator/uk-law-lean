import UKLaw.Legislation.FinancialServicesRevocations

namespace UKLaw.FinancialServicesSavings

open Std.Time AssimilatedLaw FinancialServicesRevocations Interpretation.ProvisionChanges

def november2025 : PlainDate := ⟨2025, 11, 28, by decide +kernel⟩
def prospectusCutoff : PlainDate := ⟨2026, 1, 19, by decide +kernel⟩
def organisationalRevocationDay : PlainDate := ⟨2025, 10, 23, by decide +kernel⟩
def piscesLongstop : PlainDate := ⟨2030, 6, 5, by decide +kernel⟩

inductive EquivalenceMeasure where
  | legacyDirections2020
  | otherDirection
  | decision
  | application
deriving DecidableEq, Repr

/-- S.I. 2025/873 reg. 5 and S.I. 2026/682 regs. 1(3), 3.
    The evidence input concerns the corresponding class in S.I. 2020/1055 reg. 8. -/
def equivalenceSaved (day : PlainDate) (measure : EquivalenceMeasure) (matchingClass : Finding) : Finding :=
  if !(onOrAfter day november2025) then .ruledOut
  else if onOrAfter day january2027 && measure == .legacyDirections2020 then .ruledOut
  else matchingClass

example : equivalenceSaved currentReview .legacyDirections2020 .established = .established := by decide +kernel
example : equivalenceSaved january2027 .legacyDirections2020 .established = .ruledOut := by decide +kernel
example : equivalenceSaved january2027 .otherDirection .established = .established := by decide +kernel

inductive PermissionResult where
  | outsideSaving
  | deemedSection138BA
  | deemedNotification
  | verifyGrant
deriving DecidableEq, Repr

def permissionsBecomingWaivers : List Location :=
  [["article", "26", "3"], ["article", "31", "1"], ["article", "41", "1"], ["article", "73", "1"],
    ["article", "76", "2"], ["article", "77", "1"], ["article", "78", "1"]]

/-- S.I. 2025/873 reg. 6 as replaced by S.I. 2025/1293 reg. 2.
    The operative basis must belong to the named CRR provision. -/
def savedPermission (onDay granted : PlainDate) (praGrant : Finding) (basis : Location) : PermissionResult :=
  if !(onOrAfter onDay january2026) || onOrAfter granted january2026 then .outsideSaving
  else
    let result := if basis == ["article", "26", "2"] then .deemedNotification
      else if permissionsBecomingWaivers.contains basis then .deemedSection138BA
      else .outsideSaving
    if result == .outsideSaving then result else
      match praGrant with
      | .established => result
      | .ruledOut => .outsideSaving
      | .unverified => .verifyGrant

example : savedPermission currentReview ⟨2025, 12, 31, by decide +kernel⟩ .established ["article", "26", "2"] =
    .deemedNotification := by decide +kernel
example : savedPermission currentReview ⟨2025, 12, 31, by decide +kernel⟩ .established ["article", "26", "3"] =
    .deemedSection138BA := by decide +kernel
example : savedPermission currentReview january2026 .established ["article", "26", "3"] =
    .outsideSaving := by decide +kernel

inductive ReplacementEvidence where
  | operativeOn (day : PlainDate)
  | noReplacementThrough (day : PlainDate)
  | unverified
deriving Repr

/-- S.I. 2025/1078 reg. 11(1). The event must be the commencement of an
    applicable replacement made under FSMA 2000. -/
def piscesOperatorSaving (day : PlainDate) (inOperation : Finding)
    (replacement : ReplacementEvidence) : Finding :=
  if !(onOrAfter day organisationalRevocationDay) || onOrAfter day piscesLongstop then .ruledOut
  else
    let stillWaiting := match replacement with
      | .operativeOn start => if onOrAfter day start then .ruledOut else .established
      | .noReplacementThrough through => if onOrAfter through day then .established else .unverified
      | .unverified => .unverified
    inOperation.and stillWaiting

def piscesDefinitionSaving (onDay : PlainDate) (forDefinitionInRelationToOperatorSaving : Finding) : Finding :=
  if onOrAfter onDay organisationalRevocationDay then forDefinitionInRelationToOperatorSaving else .ruledOut

example : piscesOperatorSaving currentReview .established (.operativeOn currentReview) = .ruledOut := by
  decide +kernel
example : piscesOperatorSaving currentReview .established (.noReplacementThrough currentReview) =
    .established := by decide +kernel
example : piscesDefinitionSaving currentReview .established = .established := by decide +kernel

/-- S.I. 2025/1078 reg. 12(1). The input date is the first offer or the
    request for admission, using the category and venue specified there. -/
def prospectusExistingTransactionSaving (onDay firstDate : PlainDate) (qualifies : Finding) : Finding :=
  if onOrAfter onDay prospectusCutoff && !(onOrAfter firstDate prospectusCutoff) then qualifies else .ruledOut

inductive ProspectusApproval where
  | underEarlierRegime (approvalDay : PlainDate) (underPart6AndProspectusRegulation : Finding)
  | underTribunalDirection (withinTransitionalCase : Finding) (approvedByFCAAsDirected : Finding)
  | unverified
deriving Repr

/-- S.I. 2025/1078 reg. 12(2), (3)(b). The period of validity is measured
    under Article 12 of the EU Prospectus Regulation 2017. -/
def prospectusRelianceSaving (onDay : PlainDate) (approval : ProspectusApproval)
    (reliantOfferOrRequest validAtUse : Finding) : Finding :=
  if !(onOrAfter onDay prospectusCutoff) then .ruledOut else
    let earlierEligible : Finding := match approval with
      | .underEarlierRegime approved correctRegime =>
        if onOrAfter approved prospectusCutoff then .ruledOut else correctRegime
      | .underTribunalDirection withinCase asDirected => withinCase.and asDirected
      | .unverified => .unverified
    (earlierEligible.and reliantOfferOrRequest).and validAtUse

def tribunalReferenceSaving (onDay : PlainDate) (withinReg49Case : Finding) : Finding :=
  if onOrAfter onDay prospectusCutoff then withinReg49Case else .ruledOut

example : prospectusExistingTransactionSaving currentReview ⟨2026, 1, 18, by decide +kernel⟩
    .established = .established := by decide +kernel
example : prospectusExistingTransactionSaving currentReview prospectusCutoff .established = .ruledOut := by
  decide +kernel
example : prospectusRelianceSaving currentReview (.underTribunalDirection .established .established)
    .established .ruledOut = .ruledOut := by decide +kernel

/-- S.I. 2026/45 reg. 8 keeps Article 522 for these earlier decision types. -/
def earlierDecisionSaving (day : PlainDate) (point : String) : Bool :=
  onOrAfter day january2027 && ["a", "b", "c", "d", "e", "f", "i"].contains point

example : earlierDecisionSaving january2027 "i" := by decide +kernel
example : earlierDecisionSaving january2027 "g" = false := by decide +kernel

end UKLaw.FinancialServicesSavings
