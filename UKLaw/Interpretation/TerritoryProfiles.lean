import UKLaw.Interpretation.ProvisionLifecycle

/-! Compare the historical commencement evidence for one address across
territories. The caller supplies verified calendar days in increasing ordinal
order. We compare only reported past whole starts. A common day consistent
with the reported constraints is not evidence that the starts were simultaneous. -/
namespace UKLaw.Interpretation.TerritoryProfiles

open ProvisionLifecycle

inductive Reading where
  | exact (day : Nat)
  | upper (day : Nat)
  | outside
  | scheduled
  /-- The Act leaves the start to an appointed day and the official record appoints none. -/
  | unappointed
  | missingAuthority
  | missingExtent
deriving Repr, DecidableEq

/-- Conflicts need their own review before making a profile. -/
def project (ordinal : Std.Time.PlainDate → Nat) : StartReading → Option Reading
  | .wholeStarted d => some (.exact (ordinal d))
  | .fullyStartedBy d => some (.upper (ordinal d))
  | .wholeStartScheduled _ | .remainderScheduled _ => some .scheduled
  | .noWholeAuthorityLocated => some .missingAuthority
  | .extentUnresolved => some .missingExtent
  | .outsidePublishedExtent => some .outside
  | .conflictingWholeDates | .conflictingWholeAndRemainderDates => none

def Reading.permits (d : Nat) : Reading → Bool
  | .exact y => d == y
  | .upper y => d ≤ y
  | _ => true

def firstExact : List Reading → Option Nat
  | [] => none
  | .exact d :: _ => some d
  | _ :: tail => firstExact tail

/-- An exact day fixes the only possible common day. Without one there
are only upper bounds and no lower bound in this comparison. -/
def compatible (rs : List Reading) : Bool :=
  match firstExact rs with
  | none => true
  | some d => rs.all (Reading.permits d)

theorem exact_forces_day (rs : List Reading) (d x : Nat)
    (first : firstExact rs = some d) (accepted : rs.all (Reading.permits x) = true) :
    x = d := by
  induction rs with
  | nil => simp [firstExact] at first
  | cons r rs ih =>
    simp only [List.all_cons, Bool.and_eq_true] at accepted
    cases r with
    | exact y =>
      simp [firstExact] at first
      simpa [Reading.permits, first] using accepted.1
    | _ => exact ih first accepted.2

/-- Zero is a formal lower endpoint in the ordinal constraint system.
No earliest legal date is inferred in the absence of an exact day. -/
theorem bounds_share_lower_endpoint (rs : List Reading) (h : firstExact rs = none) :
    rs.all (Reading.permits 0) = true := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    cases r with
    | exact y => simp [firstExact] at h
    | _ => simp [Reading.permits, ih h]

theorem compatible_iff (rs : List Reading) :
    compatible rs = true ↔ ∃ d, rs.all (Reading.permits d) = true := by
  unfold compatible
  cases h : firstExact rs with
  | none => exact ⟨fun _ => ⟨0, bounds_share_lower_endpoint rs h⟩, fun _ => rfl⟩
  | some d =>
    constructor
    · exact fun accept => ⟨d, accept⟩
    · rintro ⟨x, hx⟩
      exact (exact_forces_day rs d x h hx) ▸ hx

theorem distinct_required_iff (rs : List Reading) :
    compatible rs = false ↔ ∀ d, rs.all (Reading.permits d) = false := by
  simp only [← Bool.not_eq_true, compatible_iff, not_exists]

def Reading.pastDay : Reading → Option Nat
  | .exact x | .upper x => some x
  | _ => none

/-- Not in force at the review date: a later day is fixed, or none has been appointed. -/
def Reading.ahead : Reading → Bool
  | .scheduled | .unappointed => true
  | _ => false

def Reading.pending : Reading → Bool
  | .missingAuthority | .missingExtent => true
  | _ => false

structure Profile where
  england : Reading
  wales : Reading
  scotland : Reading
  northernIreland : Reading

def Profile.list (p : Profile) : List Reading :=
  [p.england, p.wales, p.scotland, p.northernIreland]

def differing [BEq α] : List α → Bool
  | [] => false
  | r :: rs => rs.any (· != r)

structure Comparison where
  unresolved : Nat
  positive : Bool
  scheduled : Bool
  differentReadings : Bool
  differentDays : Bool
  requiresDifferentStarts : Bool
deriving Repr, DecidableEq

def classify (p : Profile) : Comparison :=
  let rs := p.list
  let past := rs.filter (fun r => r.pastDay.isSome)
  ⟨(rs.filter Reading.pending).length, !past.isEmpty, rs.any Reading.ahead,
   differing past, differing (rs.filterMap Reading.pastDay), !compatible rs⟩

theorem requiresDifferentStarts_iff (p : Profile) :
    (classify p).requiresDifferentStarts = true ↔
      ∀ d, p.list.all (Reading.permits d) = false := by
  simp only [classify, Bool.not_eq_true', distinct_required_iff]

/-- Selection of territories must precede comparison. A pending reading can
coexist with two incompatible known starts at the same address. -/
example : classify ⟨.exact 1, .exact 1, .missingAuthority, .exact 2⟩ =
    ⟨1, true, false, true, true, true⟩ := by decide +kernel

example : classify ⟨.upper 2, .exact 1, .outside, .outside⟩ =
    ⟨0, true, false, true, true, false⟩ := by decide +kernel

example : classify ⟨.upper 1, .exact 2, .outside, .outside⟩ =
    ⟨0, true, false, true, true, true⟩ := by decide +kernel

example : classify ⟨.upper 1, .exact 1, .outside, .outside⟩ =
    ⟨0, true, false, true, false, false⟩ := by decide +kernel

end UKLaw.Interpretation.TerritoryProfiles
