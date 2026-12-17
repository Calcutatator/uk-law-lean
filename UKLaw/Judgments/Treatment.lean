import UKLaw.Judgments.Authority

namespace UKLaw.Judgments

open Std.Time

structure YoungFacts where
  incompatibleBindingHigherDecision : Finding
  priorDecisionPerIncuriam : Finding
  conflictingOwnDecision : Finding
deriving DecidableEq, Repr

inductive YoungOutcome where
  | followEarlier
  | followHigherCourt
  | chooseBetweenOwnDecisions
  | mayDepartPerIncuriam
  | needsEvidence
deriving DecidableEq, Repr

/-- Young v Bristol Aeroplane, as approved and described in Willers
    [2016] UKSC 44 para. 8. This concerns an appellate court's own prior
    decision where the Young rules apply. Per incuriam is a reviewed finding
    with a legal basis. A later panel's disagreement supplies no such finding. -/
def youngOutcome (facts : YoungFacts) : YoungOutcome :=
  match facts.incompatibleBindingHigherDecision, facts.priorDecisionPerIncuriam, facts.conflictingOwnDecision with
  | .established, _, _ => .followHigherCourt
  | .ruledOut, .established, _ => .mayDepartPerIncuriam
  | .ruledOut, .ruledOut, .established => .chooseBetweenOwnDecisions
  | .ruledOut, .ruledOut, .ruledOut => .followEarlier
  | _, _, _ => .needsEvidence

inductive LaterTreatment where
  | followed
  | distinguished
  | questioned
  | overruledOnPoint
  | replacedByExpressDirectionOnPoint
  | unverified
deriving DecidableEq, Repr

inductive TemporalReach where
  | ordinary
  | eventsOnOrAfter (cutoff : PlainDate)
  | speciallyLimited (withinLimit : Finding)
  | unverified
deriving DecidableEq, Repr

/-- A replacement must have authority to displace the earlier proposition
    in the forum and for the particular legal issue. Decisions that merely
    distinguish or question it supply no such displacement. -/
structure Treatment where
  kind : LaterTreatment
  authorizedOnPoint : Finding
  handedDown : PlainDate
  reach : TemporalReach
deriving DecidableEq, Repr

inductive TreatmentResult where
  | noDisplacementByThisDecision
  | displacedOnPoint
  | suitAlreadyFinal
  | needsEvidence
deriving DecidableEq, Repr

/-- Spectrum Plus [2005] UKHL 41 paras. 4–11 distinguishes the ordinary
    application to unresolved matters concerning past events from a court's
    specially limited ruling. A concluded case stays a separate question.
    The availability of a decision on the same day requires sequence evidence. -/
def displacementIn (change : Treatment) (onDay : PlainDate) (eventDay : Option PlainDate)
    (finalBeforeChange : Finding) (sameDayEarlier : Finding := .unverified) : TreatmentResult :=
  if change.kind == .followed || change.kind == .distinguished || change.kind == .questioned then
    .noDisplacementByThisDecision
  else
    let order := compare change.handedDown onDay
    if order == .gt || (order == .eq && sameDayEarlier == .ruledOut) then
      .noDisplacementByThisDecision
    else if order == .eq && sameDayEarlier != .established then .needsEvidence
    else match change.kind, change.authorizedOnPoint, finalBeforeChange with
    | .unverified, _, _ => .needsEvidence
    | _, .ruledOut, _ => .noDisplacementByThisDecision
    | _, .unverified, _ | _, _, .unverified => .needsEvidence
    | _, .established, .established => .suitAlreadyFinal
    | _, .established, .ruledOut =>
      match change.reach with
      | .ordinary => .displacedOnPoint
      | .eventsOnOrAfter cutoff =>
        match eventDay with
        | some day => if (compare day cutoff).isGE then .displacedOnPoint else .noDisplacementByThisDecision
        | none => .needsEvidence
      | .speciallyLimited .established => .displacedOnPoint
      | .speciallyLimited .ruledOut => .noDisplacementByThisDecision
      | .speciallyLimited .unverified | .unverified => .needsEvidence

end UKLaw.Judgments
