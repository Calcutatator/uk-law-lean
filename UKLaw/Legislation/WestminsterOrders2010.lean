import UKLaw.Core
import UKLaw.Interpretation.EventCommencement

/-! Initial dates and selected application conditions from commencement
orders under the 2010 public general Acts. Date-only findings concern a
specified purpose in the original order. They imply no continuing force. -/
namespace UKLaw.Legislation.WestminsterOrders2010
open Std.Time UKLaw.Interpretation.EventCommencement

inductive Extent | whole | remainder | qualified | removed
deriving Repr, DecidableEq

inductive Result | firstDay (day : PlainDate) | byDay (day : PlainDate) | withheld
deriving Repr, DecidableEq

def project (scope : Extent) (day : Option PlainDate) : Result :=
  match scope, day with
  | .whole, some d => .firstDay d
  | .remainder, some d => .byDay d
  | _, _ => .withheld

theorem exact_requires_whole (scope : Extent) (day : Option PlainDate) (d : PlainDate) :
    project scope day = .firstDay d ↔ scope = .whole ∧ day = some d := by
  cases scope <;> cases day <;> simp [project]

theorem no_bound_without_date (scope : Extent) : project scope none = .withheld := by
  cases scope <;> rfl

/-- SI 2010/1937 art.4 and Schedule 3 as made. SI 2010/3037 art.2 removes
only the entry for s.12(4). SI 2011/1149 art.2 appoints it subsequently. -/
def academy (asOf : PlainDate) : Activation × Activation :=
  (activation ⟨2011, 1, 1, by decide⟩ (some ⟨2010, 12, 22, by decide⟩) asOf,
   activation ⟨2011, 8, 1, by decide⟩ none asOf)

theorem academy_cancelled (d : PlainDate)
    (h : (compare (⟨2010, 12, 22, by decide⟩ : PlainDate) d).isLE = true) :
    (academy d).1 = .revokedBeforeStart :=
  revocationBeforeStartPrecludesActivation _ _ d (by decide +kernel) h

/-- SI 2011/46 arts.2 and 4. Assumes a request and authority within
those definitions. The date is receipt, not the date of the decision. -/
def earlierFOI (received : Option PlainDate) : Finding :=
  match received with
  | none => .unverified
  | some d => if compare d ⟨2011, 1, 19, by decide⟩ = .lt then .established else .ruledOut

/-- SI 2010/2480 art.4. The saving concerns the warning notice. -/
def warningSaved (given : Option PlainDate) : Finding :=
  match given with
  | none => .unverified
  | some d => if compare d ⟨2010, 10, 12, by decide⟩ = .lt then .established else .ruledOut

/-- SI 2011/2391 art.3(1). This tests the scope of arts.2(a),(b).
No amount or penalty is determined. -/
def construction (itemSix : Finding) (filingDate : Option PlainDate) : Finding :=
  itemSix.and (match filingDate with
    | none => .unverified
    | some d => if compare d ⟨2011, 10, 19, by decide⟩ = .gt then .established else .ruledOut)

theorem different_return (d : Option PlainDate) : construction .ruledOut d = .ruledOut := by
  simp [construction, Finding.and]

theorem filing_cutoff (item : Finding) :
    construction item (some ⟨2011, 10, 19, by decide⟩) = .ruledOut := by
  cases item <;> decide +kernel

/-- 2010 c.24 s.19 and SI 2023/792 arts.2–3. Earlier stage covers
consulting on and making regulations. Later stage covers the rest. -/
def registry (regulationPurpose : Finding) : Option PlainDate :=
  match regulationPurpose with
  | .established => some ⟨2023, 7, 17, by decide⟩
  | .ruledOut => some ⟨2024, 4, 6, by decide⟩
  | .unverified => none

theorem missing_purpose (p : Finding) : registry p = none ↔ p = .unverified := by
  cases p <;> simp [registry]

/-- SI 2010/1931 arts.4–5. The supplied fact concerns whether the
Committee had been constituted at the time of the relevant first step. -/
def mustConsult (underlyingDuty constitutedByRelevantTime : Finding) : Finding :=
  underlyingDuty.and constitutedByRelevantTime

theorem absent_committee (duty : Finding) : mustConsult duty .ruledOut = .ruledOut := by
  cases duty <;> rfl

end UKLaw.Legislation.WestminsterOrders2010
