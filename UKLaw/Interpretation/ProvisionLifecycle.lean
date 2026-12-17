import UKLaw.Evidence
import UKLaw.Interpretation.ProvisionAssessment

namespace UKLaw.Interpretation.ProvisionLifecycle

open Std.Time AppointedCommencement ProvisionAssessment

inductive TerritorialEvidence where
  | insidePublishedExtent
  | outsidePublishedExtent
  | unresolvedExtent
deriving DecidableEq, Repr

/-- This check asks whether a reviewed commencement clause covers the entire
    address. The caller separately establishes the provision's extent. -/
def authorityCovers (authority : StartAuthority) (path : String) (territory : Territory) : Bool :=
  authority.quality != .qualified && authority.provisions.coverage path == .entire &&
    authority.territories.all (·.contains territory)

/-- Canonical provision addresses are sequences of slash-delimited labels.
    A scope rooted at an address covers addresses with that prefix. -/
def addressPrefix [BEq α] : List α → List α → Bool
  | [], _ => true
  | _, [] => false
  | root :: more, label :: tail => root == label && addressPrefix more tail

theorem addressPrefix_map [BEq α] [BEq β] (encode : α → β)
    (same : ∀ a b, (encode a == encode b) = (a == b)) (root path : List α) :
    addressPrefix (root.map encode) (path.map encode) = addressPrefix root path := by
  induction root generalizing path with
  | nil => simp [addressPrefix]
  | cons label tail ih =>
    cases path with
    | nil => simp [addressPrefix]
    | cons child rest => simp [addressPrefix, same, ih]

def coversAddress [BEq α] (included excluded : List (List α)) (path : List α) : Bool :=
  included.any (fun root => addressPrefix root path) &&
    !excluded.any (fun root => addressPrefix root path || addressPrefix path root)

/-- Encoding the labels by their identifiers preserves inclusions and
    exceptions whenever the dictionary preserves label equality. -/
theorem coversAddress_map [BEq α] [BEq β] (encode : α → β)
    (same : ∀ a b, (encode a == encode b) = (a == b))
    (included excluded : List (List α)) (path : List α) :
    coversAddress (included.map (List.map encode)) (excluded.map (List.map encode)) (path.map encode) =
      coversAddress included excluded path := by
  simp [coversAddress, List.any_map, Function.comp_def, addressPrefix_map encode same]

structure IndexedScope where
  included : List (List Nat)
  excluded : List (List Nat)
  territories : Option (List Territory)
  quality : ScopeQuality
deriving Repr

def IndexedScope.covers (scope : IndexedScope) (path : List Nat) (territory : Territory) : Bool :=
  scope.quality != .qualified && coversAddress scope.included scope.excluded path &&
    scope.territories.all (·.contains territory)

theorem nestedExceptionPreventsWholeCoverage :
    coversAddress [["ukpga", "2026", "28"]] [["ukpga", "2026", "28", "section", "1", "2"]]
      ["ukpga", "2026", "28", "section", "1"] = false := by
  decide +kernel

inductive StartReading where
  | outsidePublishedExtent
  | extentUnresolved
  | noWholeAuthorityLocated
  | conflictingWholeDates
  | conflictingWholeAndRemainderDates
  | wholeStartScheduled (day : PlainDate)
  | wholeStarted (day : PlainDate)
  | remainderScheduled (day : PlainDate)
  | fullyStartedBy (day : PlainDate)
deriving DecidableEq, Repr

private def earliest : List PlainDate → Option PlainDate :=
  List.foldl (fun found day =>
    match found with
    | none => some day
    | some earlier => some (if compare earlier day == .gt then day else earlier)) none

/-- This is a day-level reading of the competent authorities. A remainder
    can establish a date by which the whole had started, leaving the first
    day open. An unreviewed purpose-limited stage supplies neither result. -/
def readStart (asOf : PlainDate) (extent : TerritorialEvidence)
    (wholeDates remainderDates : List PlainDate) : StartReading :=
  match extent with
  | .outsidePublishedExtent => .outsidePublishedExtent
  | .unresolvedExtent => .extentUnresolved
  | .insidePublishedExtent =>
    let remaining := earliest remainderDates
    match wholeDates.eraseDups with
    | [] =>
      match remaining with
      | none => .noWholeAuthorityLocated
      | some day => if compare day asOf == .gt then .remainderScheduled day else .fullyStartedBy day
    | [day] =>
      if remaining.any (fun byDay => compare byDay day == .lt) then .conflictingWholeAndRemainderDates
      else if compare day asOf == .gt then .wholeStartScheduled day
      else .wholeStarted day
    | _ => .conflictingWholeDates

inductive DayBoundary where
  | beginsDay (day : PlainDate)
  | endsDay (day : PlainDate)
  | onDay (day : PlainDate)
deriving DecidableEq, Repr

/-- A source that specifies a day but leaves the instant of ending open
    supports a conclusion about days strictly before or after it. -/
def DayBoundary.hasEndedBy (boundary : DayBoundary) (day : PlainDate) : Finding :=
  match boundary with
  | .beginsDay endDay => if compare day endDay == .lt then .ruledOut else .established
  | .endsDay endDay => if compare day endDay == .gt then .established else .ruledOut
  | .onDay endDay =>
    match compare day endDay with
    | .lt => .ruledOut
    | .eq => .unverified
    | .gt => .established

inductive OrdinaryReading where
  | outsidePublishedExtent
  | startNeedsReview
  | wholeStartScheduled
  | laterEffectNeedsReview
  | startedWithNoApplicableEndingLocated
  | scheduledEnding (boundary : DayBoundary)
  | endingBoundaryNeedsReview
  | endedUnderReviewedRule
deriving DecidableEq, Repr

/-- Applies a reviewed general ending without deciding savings, the
    requirements of a substantive rule or changes outside the source review. -/
def readOrdinary (asOf : PlainDate) (start : StartReading)
    (ending : Option DayBoundary) (potentialChange : Bool) : OrdinaryReading :=
  match start with
  | .outsidePublishedExtent => .outsidePublishedExtent
  | .wholeStartScheduled _ =>
    if potentialChange then .laterEffectNeedsReview else .wholeStartScheduled
  | .wholeStarted _ | .fullyStartedBy _ =>
    if potentialChange then .laterEffectNeedsReview else
    match ending with
    | none => .startedWithNoApplicableEndingLocated
    | some boundary =>
      match boundary.hasEndedBy asOf with
      | .established => .endedUnderReviewedRule
      | .ruledOut => .scheduledEnding boundary
      | .unverified => .endingBoundaryNeedsReview
  | _ => .startNeedsReview

theorem aRemainderSuppliesAnUpperBound (day : PlainDate) :
    readStart day .insidePublishedExtent [] [day] = .fullyStartedBy day := by
  simp [readStart, earliest, Std.ReflOrd.compare_self]

theorem aDateInTheFeedDoesNotRemoveALaterEffectReview (asOf begun : PlainDate) :
    readOrdinary asOf (.wholeStarted begun) none true = .laterEffectNeedsReview := rfl

end UKLaw.Interpretation.ProvisionLifecycle
