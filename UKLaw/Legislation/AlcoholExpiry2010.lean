import UKLaw.Legislation.ScottishMinimumPrice2012

/-! Alcohol etc. (Scotland) Act 2010 s.1, the omission from SSI 2011/149,
and the repeal by Alcohol (Minimum Pricing) (Scotland) Act 2012 s.4. -/
namespace UKLaw.Legislation.AlcoholExpiry2010

open Std.Time

def assent : PlainDate := ⟨2010, 12, 15, by decide⟩

/-- S.1(1) selects amendments. S.1(5) selects the provision whose full
commencement starts both periods. Neither number appears in the print. -/
structure References where
  amending : Option Nat
  clock : Option Nat
deriving DecidableEq, Repr

def printed : References := ⟨none, none⟩

structure Periods where
  amendmentsBy : Nat
  lastFive : PlainDate
  lastSix : PlainDate
deriving DecidableEq, Repr

/-- An external start must be for the specified section, in full. -/
def periods (refs : References) (fullStart : Nat → Option PlainDate) : Option Periods := do
  let target ← refs.amending
  let anchor ← refs.clock
  let day ← fullStart anchor
  return ⟨target, Interpretation.Periods.lastDayBeginningWith day 60,
    Interpretation.Periods.lastDayBeginningWith day 72⟩

theorem absentReference (refs : References) (fullStart : Nat → Option PlainDate)
    (missing : refs.amending = none ∨ refs.clock = none) : periods refs fullStart = none := by
  rcases refs with ⟨a, c⟩
  cases a <;> cases c <;> simp_all [periods]

/-- Hypothetical operation assuming the clause itself is effective and
all other legal requirements met. An order under s.1(3) cannot extend
the period. Both powers require s.1(4) approval. -/
inductive Purpose where
  | continuation | consequential
deriving DecidableEq, Repr

structure Order where
  purpose : Purpose
  made : PlainDate
  ministersByInstrument : Finding
  draftLaid : Finding
  draftApproved : Finding
deriving DecidableEq, Repr

def form (o : Order) : Finding :=
  o.ministersByInstrument.and (o.draftLaid.and o.draftApproved)

def continuation (p : Periods) (o : Order) : Finding :=
  if o.purpose == .continuation && compare o.made p.lastFive == .gt &&
      compare o.made p.lastSix != .gt then form o
  else .ruledOut

theorem consequentialCannotContinue (p : Periods) (o : Order) :
    continuation p {o with purpose := .consequential} = .ruledOut := by
  simp [continuation]

theorem approvalRequired (p : Periods) (o : Order) :
    continuation p {o with draftApproved := .ruledOut} = .ruledOut := by
  rcases o with ⟨purpose, made, minister, laid, approved⟩
  cases minister <;> cases laid <;> simp [continuation, form, Finding.and]

inductive Outcome where
  | noIdentifiableExpiry | periodOpen | continued | unresolved | expired (sectionNo : Nat)
deriving DecidableEq, Repr

/-- End-of-day assessment. Only a complete record can exclude an
unseen order. An unverified statutory condition stays unresolved. -/
def expiry (refs : References) (fullStart : Nat → Option PlainDate)
    (orders : List Order) (complete : Bool) (atClose : PlainDate) : Outcome :=
  match periods refs fullStart with
  | none => .noIdentifiableExpiry
  | some p =>
    if compare atClose p.lastSix == .lt then .periodOpen
    else
      let findings := orders.map (continuation p)
      if findings.contains .established then .continued
      else if !complete || findings.contains .unverified then .unresolved
      else .expired p.amendmentsBy

/-- Even allowing any commencement lookup and any list of orders,
the references that were enacted give no computable expiry. -/
theorem noExpiryFromPrintedText (starts : Nat → Option PlainDate)
    (orders : List Order) (complete : Bool) (day : PlainDate) :
    expiry printed starts orders complete day = .noIdentifiableExpiry := by rfl

/-- Top-level section numbers in column 1 of SSI 2011/149. This is
membership only. Column 4 qualifies some of the actual appointments. -/
def listed : List Nat := [2,3,4,5,6,7,8,9,10,11,11,11,11,11,11,11,12,13,14,15,16]

theorem omitted : 1 ∉ listed := by decide

inductive History where
  | beforeAssent | noAppointmentFound | repealed | outsideReview
deriving DecidableEq, Repr

/-- No appointment found is an evidence limit. The earlier XML ellipsis
does not determine the day on which s.4 of the 2012 Act commenced. -/
def history (day : PlainDate) : History :=
  if compare day ScottishMinimumPrice2012.through == .gt then .outsideReview
  else if compare day assent == .lt then .beforeAssent
  else if ScottishMinimumPrice2012.commencement 4 day == .fullyStarted then .repealed
  else .noAppointmentFound

theorem repealRequiresSectionFour (day : PlainDate) (h : history day = .repealed) :
    ScottishMinimumPrice2012.commencement 4 day = .fullyStarted := by
  unfold history at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · exact eq_of_beq (by assumption)
  · contradiction

end UKLaw.Legislation.AlcoholExpiry2010
