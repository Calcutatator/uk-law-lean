import UKLaw.Interpretation.ProvisionLifecycle

/- Earlier scopes are intentionally broader than the operative text.
   Each inner list is a set of possible section numbers for one clause. -/
namespace UKLaw.CheckedLocalism2011
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def prior : List (List (Nat × Nat)) := [
  -- ukpga/2011/20/section/240/1
  [(25, 25), (38, 45), (47, 47), (71, 237)],
  -- ukpga/2011/20/section/240/5
  [(23, 37), (81, 241)],
  -- ukpga/2011/20/section/240/6
  [(114, 114)],
  -- uksi/2011/2896/article/2
  [(8, 22), (69, 79)],
  -- uksi/2012/57/article/2
  [(128, 142)],
  -- uksi/2012/57/article/3
  [(68, 69), (237, 237)],
  -- uksi/2012/57/article/4
  [(15, 36), (70, 237)],
  -- uksi/2012/57/article/5
  [(26, 30), (237, 237)],
  -- uksi/2012/411/article/2
  [(1, 14), (237, 237)],
  -- uksi/2012/628/article/2
  [(21, 22), (237, 237)],
  -- uksi/2012/628/article/3
  [(233, 233)],
  -- uksi/2012/628/article/4
  [(191, 195), (237, 237)]
]

def possible (ranges : List (Nat × Nat)) (n : Nat) : Bool :=
  ranges.any fun (lo, hi) => decide (lo ≤ n ∧ n ≤ hi)

def earlier (n : Nat) : Bool :=
  prior.any fun group => possible group n

theorem excluded46 : earlier 46 = false := by decide +kernel

/-- If every real earlier start is inside the reviewed upper set,
    there is no such start for section 46. -/
theorem noEarlierStart (real : Nat → Prop)
    (coverage : ∀ n, real n → earlier n = true) : ¬ real 46 := by
  intro h
  have contra := coverage 46 h
  rw [excluded46] at contra
  contradiction

def april : PlainDate := ⟨2012, 4, 1, by decide⟩
def snapshot : PlainDate := ⟨2026, 12, 11, by decide⟩

/-- SI 2012/628 art.5(a) and (b) are the only direct section appointments
    examined here. Art.10 preserves billing decisions under section 69. -/
def art5 (n : Nat) (complete : Bool) : StartReading :=
  if n = 46 ∨ n = 69 then
    if complete && !earlier n && n != 69 then .wholeStarted april
    else .fullyStartedBy april
  else .noWholeAuthorityLocated

theorem priorEvidenceRetainsBound (n : Nat) (h : earlier n = true) (verified : Bool) :
    art5 n verified ≠ .wholeStarted april := by
  unfold art5
  split <;> simp [h]

example : prior.length = 12 ∧ earlier 45 ∧ earlier 47 ∧ earlier 69 := by decide +kernel
example : art5 46 false = .fullyStartedBy april ∧ art5 69 true = .fullyStartedBy april ∧
    art5 237 true = .noWholeAuthorityLocated := by decide +kernel
example : art5 46 true = .wholeStarted april := by decide +kernel
example : readStart snapshot .insidePublishedExtent [] [april] = art5 46 false := by decide +kernel
example : readStart snapshot .insidePublishedExtent [april] [] = art5 46 true := by decide +kernel
example : readOrdinary snapshot (art5 46 false) none true = .laterEffectNeedsReview ∧
    readOrdinary snapshot (art5 46 true) none true = .laterEffectNeedsReview := by decide +kernel

end UKLaw.CheckedLocalism2011
