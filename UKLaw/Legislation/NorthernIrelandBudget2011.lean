import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.NorthernIrelandPeriods

namespace UKLaw.Legislation.NorthernIrelandBudget2011

open Std.Time UKLaw.Interpretation UKLaw.Interpretation.NorthernIrelandPeriods

inductive Act where
  | march | july | revision | repeal
deriving Repr, DecidableEq

def assent : Act → PlainDate
  | .march => ⟨2011, 3, 22, by decide +kernel⟩
  | .july => ⟨2011, 7, 25, by decide +kernel⟩
  | .revision => ⟨2012, 3, 20, by decide +kernel⟩
  | .repeal => ⟨2014, 7, 16, by decide +kernel⟩

inductive Budget where
  | first | second
deriving Repr, DecidableEq

def Budget.act : Budget → Act
  | .first => .march
  | .second => .july

inductive Status where
  | beforeAssent | commenced | repealed
deriving Repr, DecidableEq

/-- 2014 c. 10 s 5 and Schedule 3. The year of service does not set the
    day of statutory commencement or repeal. -/
def status (b : Budget) (day : PlainDate) : Status :=
  if (compare day (assent .repeal)).isGE then .repealed
  else if (compare day (assent b.act)).isGE then .commenced else .beforeAssent

theorem bothRepealed (day : PlainDate) (h : (compare day (assent .repeal)).isGE = true)
    (b : Budget) : status b day = .repealed := by
  simp [status, h]

inductive Head where
  | supply | resources | accruing | borrowing
deriving Repr, DecidableEq

structure Figure where
  source : Act
  sectionNo : Nat
  yearEnding : Nat
  head : Head
  pence : Nat
deriving Repr, DecidableEq

/-- Aggregate amounts in pence, including sums of limits on directions.
    Purpose restrictions remain attached to each schedule entry. -/
def figures : List Figure := [
  ⟨.march, 1, 2011, .supply, 1534541700000⟩,
  ⟨.march, 2, 2011, .resources, 1623323600000⟩,
  ⟨.march, 3, 2011, .accruing, 235622600000⟩,
  ⟨.march, 4, 2012, .supply, 665466300000⟩,
  ⟨.march, 5, 2012, .borrowing, 332733100000⟩,
  ⟨.march, 6, 2012, .resources, 733643200000⟩,
  ⟨.july, 1, 2012, .supply, 814169500000⟩,
  ⟨.july, 2, 2012, .borrowing, 407084700000⟩,
  ⟨.july, 3, 2012, .resources, 865646800000⟩,
  ⟨.july, 4, 2012, .accruing, 211627200000⟩,
  ⟨.july, 5, 2010, .supply, 2327878113⟩,
  ⟨.july, 6, 2010, .resources, 1783699470⟩,
  ⟨.revision, 1, 2012, .supply, 1524404000000⟩,
  ⟨.revision, 2, 2012, .resources, 1622094400000⟩,
  ⟨.revision, 3, 2012, .accruing, 222132100000⟩]

/-- Only the sections identified by 2012 c. 2 ss 1(3), 2(4), 3(3). -/
def replaced (day : PlainDate) (f : Figure) : Bool :=
  (compare day (assent .revision)).isGE &&
    match f.source with
    | .march => [4, 6].contains f.sectionNo
    | .july => [1, 3, 4].contains f.sectionNo
    | _ => false

/-- Historical accounting for the named enactments, excluding superseded
    figures. This does not confer continuing authority to make payments. -/
def forYear (asOf : PlainDate) (year : Nat) (head : Head) : List Figure :=
  figures.filter fun f => f.yearEnding == year && f.head == head &&
    (compare asOf (assent f.source)).isGE && !replaced asOf f

theorem borrowingNotReplaced (day : PlainDate) :
    figures.all (fun f => f.head != .borrowing || !replaced day f) = true := by
  simp [figures, replaced]

inductive Department where
  | agricultureAndRuralDevelopment | education | other
deriving Repr, DecidableEq

/-- 2011 c. 29 s 6, Sch 4. Education covers the teachers' superannuation
    entry. The purpose test for each entry is supplied separately. -/
def lineCap : Department → Option Nat
  | .agricultureAndRuralDevelopment => some 1414014257
  | .education => some 369685213
  | .other => none

structure Allocation where
  department : Department
  yearEnding : Nat
  matchesSchedulePurpose : Finding
  accruing : Bool
  alreadyChargedToSectionSix : Nat
  furtherPence : Nat

/-- Section 6(3) makes the limits additional. Only the amounts charged to
    this authority consume its limits. Section 8 excludes accruing resources.
    This checks the enacted allocation for the historical year. -/
def fitsSectionSix (a : Allocation) : Finding :=
  if a.yearEnding != 2010 || a.accruing then .ruledOut else
  match lineCap a.department with
  | none => .ruledOut
  | some cap =>
    if a.alreadyChargedToSectionSix + a.furtherPence > cap then .ruledOut
    else a.matchesSchedulePurpose

theorem lineLimitNecessary (a : Allocation) (cap : Nat) (h : lineCap a.department = some cap)
    (ok : fitsSectionSix a = .established) :
    a.alreadyChargedToSectionSix + a.furtherPence ≤ cap := by
  unfold fitsSectionSix at ok
  rw [h] at ok
  split at ok
  · contradiction
  · dsimp at ok
    split at ok
    · contradiction
    · omega

theorem combinedCeiling (agriculture education : Allocation)
    (ha : agriculture.department = .agricultureAndRuralDevelopment)
    (he : education.department = .education)
    (a : fitsSectionSix agriculture = .established)
    (e : fitsSectionSix education = .established) :
    agriculture.alreadyChargedToSectionSix + agriculture.furtherPence +
      education.alreadyChargedToSectionSix + education.furtherPence ≤ 1783699470 := by
  have x := lineLimitNecessary agriculture 1414014257 (by rw [ha]; rfl) a
  have y := lineLimitNecessary education 369685213 (by rw [he]; rfl) e
  omega

/-- March s 5 and July s 2. Each credit has its own aggregate ceiling. -/
def withinCredit (b : Budget) (already proposed : Nat) : Bool :=
  figures.any fun g => g.source == b.act && g.head == .borrowing && already + proposed <= g.pence

def yearEnd : PlainDate := ⟨2012, 3, 31, by decide +kernel⟩

/-- Section 39(4) of the 1954 Act. Saturday alone triggers no extension.
    Any special holiday and contrary intention are separate evidence. -/
def repaymentDeadline (extensionApplies : Finding) (holiday : PlainDate → Finding) : Option PlainDate :=
  match extensionApplies with
  | .ruledOut => some yearEnd
  | _ => applyExtension .deadlineForAct extensionApplies yearEnd holiday 7

def repayment (last : Option PlainDate) (paidOn : PlainDate) (fromConsolidatedFund : Finding)
    (principal interest paid : Nat) : Finding :=
  if paid < principal + interest then .ruledOut else
  let timing := if (compare paidOn yearEnd).isLE then Finding.established else
    match last with
    | none => .unverified
    | some day => if (compare paidOn day).isLE then .established else .ruledOut
  fromConsolidatedFund.and timing

inductive Matter where
  | previousOperation | dulyDone | accruedRight | incurredObligation | penalty | relatedRemedy
  | reviveEarlierAct | newGrant | continuingInstrument
deriving Repr, DecidableEq

/-- Protection by the default in 1954 s 28 alone. A remedy can be brought
    later if its underlying basis qualifies. -/
def saved (asOf : PlainDate) (matter : Matter) (priorBasis contraryIntention : Finding) : Finding :=
  if (compare asOf (assent .repeal)).isLT then .ruledOut else
  match matter with
  | .reviveEarlierAct | .newGrant | .continuingInstrument => .ruledOut
  | _ => (defaultsApply .established contraryIntention).and priorBasis

theorem noRevival (day : PlainDate) (prior contrary : Finding) :
    saved day .reviveEarlierAct prior contrary = .ruledOut := by
  simp [saved]

end UKLaw.Legislation.NorthernIrelandBudget2011
