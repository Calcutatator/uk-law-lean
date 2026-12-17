import UKLaw.Core
import UKLaw.SourceDates

namespace UKLaw.Arbitration

open Std.Time

inductive Jurisdiction where
  | englandAndWales
  | northernIreland
  | scotland
deriving DecidableEq, Repr

inductive CourtConnection where
  | noConnection
  | arbitration (began : Option PlainDate)
  | awardInArbitration (arbitrationBegan : Option PlainDate)
  | unverified
deriving DecidableEq, Repr

inductive Proceeding where
  | arbitration (began : Option PlainDate)
  | court (began : Option PlainDate) (connection : CourtConnection)
deriving DecidableEq, Repr

inductive TextVersion where
  | former
  | amended
deriving DecidableEq, Repr

/-- Arbitration Act 2025 s. 13 was appointed to come into force by S.I. 2025/905 reg. 2. -/
def amendmentDay : PlainDate := SourceDates.arbitrationAmendment

private def act1996CommencementDay : PlainDate := SourceDates.arbitrationAct1996Start

private def beforeAmendment (date : PlainDate) : Bool := compare date amendmentDay == .lt

private def arbitrationWasEarlier (started : Option PlainDate) : Assessment Bool :=
  match started with
  | some day => .established (beforeAmendment day)
  | none => .needsEvidence .proceedingsCommencement

private def connectedToEarlierArbitration (connection : CourtConnection) : Assessment Bool :=
  match connection with
  | .noConnection => .established false
  | .arbitration started | .awardInArbitration started => arbitrationWasEarlier started
  | .unverified => .needsEvidence .connectionToArbitration

private def isSaved : Proceeding → Assessment Bool
  | .arbitration started => arbitrationWasEarlier started
  | .court (some day) connection =>
    if beforeAmendment day then .established true else connectedToEarlierArbitration connection
  | .court none connection =>
    match connectedToEarlierArbitration connection with
    | .established true => .established true
    | _ => .needsEvidence .proceedingsCommencement

/-- Arbitration Act 2025 s. 17(4). The default can be displaced by transitional regulations
    under s. 17(3). The date of making a qualifying arbitration agreement never selects the
    version under s. 17(4)(b). A court case may be saved by the date of the connected arbitration
    or award even if the court case began after the amendment. -/
def versionAt (asOf : PlainDate) (proceeding : Proceeding) (transitionOverride : Finding) :
    Assessment TextVersion :=
  if beforeAmendment asOf then .established .former
  else match transitionOverride with
    | .established => .displaced
    | .unverified => .needsEvidence .transitionalRegulations
    | .ruledOut =>
      match isSaved proceeding with
      | .established saved => .established (if saved then .former else .amended)
      | .needsEvidence fact => .needsEvidence fact
      | .outsideRule => .outsideRule
      | .displaced => .displaced

/-- A legal classification of the decision on the evidence. The latter cases require
    evidence of whether Part 1 makes provision about appeals from the decision. -/
inductive HighCourtDecision where
  | stayUnderSection9
  | otherUnderPartOne (partOneMakesAppealProvision : Finding)
  | outsidePartOne
deriving DecidableEq, Repr

inductive AppealRestriction where
  | doesNotRestrictOrdinaryAppeals
  | onlyInAccordanceWithPartOne
deriving DecidableEq, Repr

structure AppealAssessment where
  version : TextVersion
  restriction : AppealRestriction
deriving DecidableEq, Repr

private def restrictionUnder (jurisdiction : Jurisdiction) (version : TextVersion)
    (decision : HighCourtDecision) : Assessment AppealAssessment :=
  match jurisdiction, version, decision with
  | _, _, .outsidePartOne => .outsideRule
  | .englandAndWales, .former, .stayUnderSection9 =>
    .established ⟨.former, .doesNotRestrictOrdinaryAppeals⟩
  | _, .former, _ => .needsEvidence .appealProvision
  | _, .amended, .stayUnderSection9 =>
    .established ⟨.amended, .doesNotRestrictOrdinaryAppeals⟩
  | _, .amended, .otherUnderPartOne .established =>
    .established ⟨.amended, .onlyInAccordanceWithPartOne⟩
  | _, .amended, .otherUnderPartOne .ruledOut =>
    .established ⟨.amended, .doesNotRestrictOrdinaryAppeals⟩
  | _, .amended, .otherUnderPartOne .unverified => .needsEvidence .appealProvision

/-- Former Senior Courts Act 1981 s. 18(1)(g) as applied in Inco, and the replacement rule
    inserted by Arbitration Act 2025 s. 13 in England and Wales and in Northern Ireland.
    This assesses the special statutory restriction. Ordinary permission, time limits and
    any other bar to appeal must be assessed separately. -/
def appealRestrictionAt (asOf : PlainDate) (jurisdiction : Jurisdiction) (proceeding : Proceeding)
    (decision : HighCourtDecision) (transitionOverride : Finding) : Assessment AppealAssessment :=
  match jurisdiction, proceeding, decision with
  | .scotland, _, _ | _, .arbitration _, _ | _, _, .outsidePartOne => .outsideRule
  | _, .court _ _, _ =>
    if compare asOf act1996CommencementDay == .lt then .outsideRule
    else match versionAt asOf proceeding transitionOverride with
      | .established version => restrictionUnder jurisdiction version decision
      | .needsEvidence fact => .needsEvidence fact
      | .displaced => .displaced
      | .outsideRule => .outsideRule

end UKLaw.Arbitration
