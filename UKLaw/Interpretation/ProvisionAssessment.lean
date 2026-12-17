import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Interpretation.ProvisionAssessment

open AppointedCommencement
open Std.Time

inductive ScopeQuality where
  | whole
  | remainder
  | qualified
deriving DecidableEq, Repr

structure StartAuthority where
  clause : String
  day : PlainDate
  provisions : Provisions
  territories : Option (List Territory)
  quality : ScopeQuality
deriving Repr

structure RecordedStart where
  target : Option String
  authorityClause : Option String
  day : Option PlainDate
  territories : Option (List Territory)
  quality : ScopeQuality
deriving Repr

inductive Agreement where
  | targetUnresolved
  | dateUnresolved
  | authorityUnreviewed
  | dateDisagreement
  | scopeUnresolved
  | wholeStartAgrees
  | remainderStartAgrees
deriving DecidableEq, Repr

private def covers (authority : StartAuthority) (path : String) (extent : Option (List Territory)) : Bool :=
  if authority.quality == .qualified || authority.provisions.coverage path != .entire then false
  else match extent with
  | none => false
  | some territories =>
    !territories.isEmpty && authority.territories.all (fun allowed => territories.all (allowed.contains ·))

/-- Compare a publisher's start record with a reviewed commencement clause.
    Agreement concerns the identified provision, the day and the recorded scope.
    Continuing operation and the effect of savings have their own evidence. -/
def reconcileStart (record : RecordedStart) (authorities : List StartAuthority) : Agreement :=
  match record.target, record.day with
  | none, _ => .targetUnresolved
  | _, none => .dateUnresolved
  | some path, some day =>
    let linked := authorities.filter fun a => record.authorityClause == some a.clause
    let sameDay := linked.filter (·.day == day)
    if linked.isEmpty then .authorityUnreviewed
    else if record.quality == .qualified then .scopeUnresolved
    else if sameDay.isEmpty then
      if linked.any (fun a => a.quality == record.quality && covers a path record.territories)
      then .dateDisagreement else .scopeUnresolved
    else if !sameDay.any (covers · path record.territories) then .scopeUnresolved
    else if record.quality == .whole &&
        sameDay.any (fun a => a.quality == .whole && covers a path record.territories) then .wholeStartAgrees
    else .remainderStartAgrees

theorem aQualifiedRecordCannotEstablishWholeAgreement (record : RecordedStart)
    (authorities : List StartAuthority) (qualified : record.quality = .qualified) :
    reconcileStart record authorities ≠ .wholeStartAgrees := by
  unfold reconcileStart
  split <;> try decide
  simp only [qualified]
  split <;> simp

/-- When a whole-start record cites a clause that covers its exact target
    and extent, the clause supplies its date independently of the feed date. -/
def reviewedWholeDays (record : RecordedStart) (authorities : List StartAuthority) : List PlainDate :=
  if record.quality != .whole then [] else
  match record.target with
  | none => []
  | some path =>
    ((authorities.filter fun a => record.authorityClause == some a.clause &&
      a.quality == .whole && covers a path record.territories).map (·.day)).eraseDups

inductive EditionReading where
  | displayed
  | prospective
  | displayedWithFutureAnnotation
  | outsideExtent
  | other
  | unavailable
deriving DecidableEq, Repr

inductive ProvisionReading where
  | noCorroboratedDate
  | dateAndWordingAgree
  | dateAndProspectiveWordingAgree
  | dateAndFutureAnnotationAgree
  | dateAndWordingDiffer
  | moreThanOneDate
  | laterEffectNeedsReview
  | datedAuthorityWithoutEdition
  | outsidePublishedExtent
deriving DecidableEq, Repr

/-- Assess the evidence for one provision and territory on a given day. A
    later textual or application effect can require review even when the
    original commencement date is established. -/
def compareWithEdition (asOf : PlainDate) (dates : List PlainDate)
    (edition : EditionReading) (laterEffect : Bool) : ProvisionReading :=
  if edition == .outsideExtent then .outsidePublishedExtent else
  match dates.eraseDups with
  | [] => .noCorroboratedDate
  | [day] =>
    if laterEffect then .laterEffectNeedsReview
    else match edition with
    | .unavailable => .datedAuthorityWithoutEdition
    | .displayed => if compare day asOf != .gt then .dateAndWordingAgree else .dateAndWordingDiffer
    | .prospective => if compare day asOf == .gt then .dateAndProspectiveWordingAgree else .dateAndWordingDiffer
    | .displayedWithFutureAnnotation =>
      if compare day asOf == .gt then .dateAndFutureAnnotationAgree else .dateAndWordingDiffer
    | .outsideExtent => .outsidePublishedExtent
    | .other => .dateAndWordingDiffer
  | _ => .moreThanOneDate

theorem aDisplayedEditionDoesNotSupplyACommencementDate (asOf : PlainDate) :
    compareWithEdition asOf [] .displayed false = .noCorroboratedDate := rfl

theorem aDifferentDatedEffectNeedsReview (asOf day : PlainDate) :
    compareWithEdition asOf [day] .displayed true = .laterEffectNeedsReview := rfl

end UKLaw.Interpretation.ProvisionAssessment
