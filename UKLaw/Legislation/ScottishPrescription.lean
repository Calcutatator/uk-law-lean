import UKLaw.Evidence

namespace UKLaw.ScottishPrescription

open Std.Time

def assentDay : PlainDate := ⟨2018, 12, 18, by decide +kernel⟩
def discoveryAndAgreementDay : PlainDate := ⟨2022, 6, 1, by decide +kernel⟩
def remainingReformsDay : PlainDate := ⟨2025, 2, 28, by decide +kernel⟩

/-- Section 17 and S.S.I. 2022/78 regulation 2. -/
def sectionStart (number : Nat) : Option PlainDate :=
  match number with
  | 15 | 17 | 18 => some (assentDay.addDays 1)
  | 5 | 13 => some discoveryAndAgreementDay
  | _ => if 1 ≤ number && number ≤ 18 then some remainingReformsDay else none

/-- Regulation 3(2) prevents section 5 from reviving an already
    extinguished right or obligation. -/
def newDiscoveryRuleApplies (day : PlainDate) (extinguishedBeforeReform : Finding) : Finding :=
  if compare day discoveryAndAgreementDay == .lt then .ruledOut else extinguishedBeforeReform.not

private def laterDay (a b : PlainDate) : PlainDate := if compare a b == .lt then b else a

/-- Under the old section 11(3), the reviewed date of awareness concerns
    occurrence of loss. Morrison and Gordon govern what counts as that
    awareness. Dates can be based on actual or reasonably diligent knowledge. -/
def oldDiscoveryStart (baseDate awareOfLoss : PlainDate) : PlainDate :=
  laterDay baseDate awareOfLoss

structure DiscoveryDates where
  knowledgeOfLoss : PlainDate
  cause : PlainDate
  responsiblePerson : PlainDate
deriving Repr

/-- Section 11(3), (3A) and (3B) of the 1973 Act as amended by section 5.
    The three dates must reflect the earliest actual or imputed awareness
    of each fact. The base date comes from section 11(1) or (2).
    Legal actionability is immaterial. -/
def newDiscoveryStart (baseDate : PlainDate) (awareness : DiscoveryDates) : PlainDate :=
  [awareness.knowledgeOfLoss, awareness.cause, awareness.responsiblePerson].foldl laterDay baseDate

/-- Section 11(4), substituted by section 8 of the 2018 Act, fixes the
    section 7 long-stop starting point. For completed acts the date is
    that of the last relevant act. A continuing act uses its cessation. -/
inductive RelevantAct where
  | completed (lastAct : PlainDate)
  | continuing (ceased : PlainDate)
deriving Repr

def longStopStart : RelevantAct → PlainDate
  | .completed lastAct | .continuing lastAct => lastAct

/-- Regulations 3(1) and 4 protect existing extinction and prevent the
    other amendments from producing an earlier expiry than 27 February
    2025. The value supplied is the expiry the amendments would produce. -/
def applyRemainingExpiryReform (day revisedExpiry : PlainDate)
    (extinguishedBeforeReform : Finding) : Assessment PlainDate :=
  if compare day remainingReformsDay == .lt then .outsideRule else
    match extinguishedBeforeReform with
    | .established => .outsideRule
    | .unverified => .needsEvidence .previouslyInForce
    | .ruledOut => .established (laterDay revisedExpiry (remainingReformsDay.addDays (-1)))

inductive PrescriptivePeriod where
  | section6
  | section7
  | section8
  | section8A
  | other
deriving DecidableEq, Repr

/-- Section 13(1) and (2) of the 1973 Act as substituted. The agreed
    extension must be the first, no longer than one year and made during
    the running period. The agreement must be between creditor and debtor. -/
def agreementMayExtend (period : PrescriptivePeriod) (agreement : CivilInstant)
    (periodCommenced dueToExpire : CivilInstant) (creditorAndDebtorAgree
    priorExtension requestedExtensionIsPositiveAndAtMostOneYear : Finding) : Finding :=
  let applicable := match period with
    | .section6 => compare agreement.day discoveryAndAgreementDay != .lt
    | .section8A => compare agreement.day remainingReformsDay != .lt
    | _ => false
  if applicable && compare agreement periodCommenced == .gt && compare agreement dueToExpire == .lt then
    creditorAndDebtorAgree.and (priorExtension.not.and requestedExtensionIsPositiveAndAtMostOneYear)
  else .ruledOut

end UKLaw.ScottishPrescription
