import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.NorthernIrelandPeriods

/-! Three Northern Ireland Budget Acts of 2010. Civil-day, historical readings.
Conditional operation is separate from the Act's default commencement clock.
Amounts are pence. -/
namespace UKLaw.Legislation.NorthernIrelandBudget2010

open Std.Time UKLaw.Interpretation UKLaw.Interpretation.NorthernIrelandPeriods

inductive Act where
  | march | justice | june | revision | repeal
deriving Repr, DecidableEq

def assent : Act → PlainDate
  | .march => ⟨2010, 3, 12, by decide +kernel⟩
  | .justice => ⟨2010, 3, 26, by decide +kernel⟩
  | .june => ⟨2010, 6, 28, by decide +kernel⟩
  | .revision => ⟨2011, 3, 22, by decide +kernel⟩
  | .repeal => ⟨2013, 7, 18, by decide +kernel⟩

inductive Budget where
  | first | second | third
deriving Repr, DecidableEq

def Budget.act : Budget → Act
  | .first => .march
  | .second => .justice
  | .third => .june

inductive Status where
  | beforeAssent | commenced | repealed
deriving Repr, DecidableEq

/-- 2013 c. 9 s.5 and Schedule 3. This is the framework status only. -/
def status (b : Budget) (day : PlainDate) : Status :=
  if (compare day (assent .repeal)).isGE then .repealed
  else if (compare day (assent b.act)).isGE then .commenced else .beforeAssent

theorem allRepealed (day : PlainDate) (h : (compare day (assent .repeal)).isGE = true)
    (b : Budget) : status b day = .repealed := by
  simp [status, h]

def yearStart : PlainDate := ⟨2010, 4, 1, by decide⟩
def yearEnd : PlainDate := ⟨2011, 3, 31, by decide⟩

structure Transfer where
  underSectionFour : Finding
  removesReservation : Finding
  made : PlainDate
  day : PlainDate

/-- SI 2010/977, arts 1(2), 2 and 5, read with 1998 c.47 s.4. -/
def actual : Transfer :=
  ⟨.established, .established, ⟨2010, 3, 31, by decide⟩, ⟨2010, 4, 12, by decide⟩⟩

/-- 2010 c.8 s.1(1). The date tested against the year is the effective date. -/
def condition (e : Transfer) : Finding :=
  if (compare e.day yearStart).isLT || (compare e.day yearEnd).isGT then .ruledOut
  else e.underSectionFour.and e.removesReservation

/-- Section 1(2) covers powers, appropriations, authorities and limits.
The revision on 22 March 2011 supersedes all three money sections. -/
def justiceAuthority (e : Transfer) (day : PlainDate) : Finding :=
  if (compare day e.day).isLT || (compare day e.made).isLT ||
    (compare day (assent .revision)).isGE || status .second day != .commenced then .ruledOut
  else condition e

theorem noEarlyAuthority (e : Transfer) (day : PlainDate) (h : (compare day e.day).isLT = true) :
    justiceAuthority e day = .ruledOut := by simp [justiceAuthority, h]

theorem supersessionEndsAuthority (e : Transfer) (day : PlainDate)
    (h : (compare day (assent .revision)).isGE = true) :
    justiceAuthority e day = .ruledOut := by simp [justiceAuthority, h]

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

def figures : List Figure := [
  ⟨.march, 1, 2010, .supply, 1377205400000⟩,
  ⟨.march, 2, 2010, .resources, 1556707100000⟩,
  ⟨.march, 3, 2010, .accruing, 271542800000⟩,
  ⟨.march, 4, 2011, .supply, 619797100000⟩,
  ⟨.march, 5, 2011, .borrowing, 309898500000⟩,
  ⟨.march, 6, 2011, .resources, 666211400000⟩,
  ⟨.justice, 2, 2011, .supply, 143277800000⟩,
  ⟨.justice, 3, 2011, .resources, 136987100000⟩,
  ⟨.justice, 4, 2011, .accruing, 4400600000⟩,
  ⟨.june, 1, 2011, .supply, 701916300000⟩,
  ⟨.june, 2, 2011, .borrowing, 350958100000⟩,
  ⟨.june, 3, 2011, .resources, 756948300000⟩,
  ⟨.june, 4, 2011, .accruing, 239872100000⟩,
  ⟨.june, 5, 2009, .supply, 1627204974⟩,
  ⟨.revision, 1, 2011, .supply, 1534541700000⟩,
  ⟨.revision, 2, 2011, .resources, 1623323600000⟩,
  ⟨.revision, 3, 2011, .accruing, 235622600000⟩]

/-- Express replacement under 2011 c.14 ss.1(3), 2(4), 3(3). -/
def replaced (day : PlainDate) (f : Figure) : Bool :=
  (compare day (assent .revision)).isGE &&
    match f.source with
    | .march => [4, 6].contains f.sectionNo
    | .justice => [2, 3, 4].contains f.sectionNo
    | .june => [1, 3, 4].contains f.sectionNo
    | _ => false

/-- Historical accounting for the named enactments, excluding superseded
figures. The service year may precede the date of the grant. -/
def forYear (asOf : PlainDate) (year : Nat) (head : Head) : List Figure :=
  figures.filter fun f => f.yearEnding == year && f.head == head &&
    (compare asOf (assent f.source)).isGE && !replaced asOf f &&
    (f.source != .justice || justiceAuthority actual asOf == .established)

theorem borrowingNotReplaced (day : PlainDate) :
    figures.all (fun f => f.head != .borrowing || !replaced day f) = true := by
  simp [figures, replaced]

inductive Office where
  | departmentOfJustice | firstAndDeputyFirstMinister | prosecutionService
deriving Repr, DecidableEq

/-- 2010 c.8 Schedule 2. Section 3 resource amounts exclude accruing
resources. Section 4 only limits what may be directed. -/
def lineCap (office : Office) (accruing : Bool) : Nat :=
  match office with
  | .departmentOfJustice => if accruing then 4054900000 else 128493000000
  | .firstAndDeputyFirstMinister => if accruing then 337600000 else 4755500000
  | .prosecutionService => if accruing then 8100000 else 3738600000

structure Charge where
  day : PlainDate
  office : Office
  matchesSchedulePurpose : Finding
  accruing : Bool
  validDirection : Finding
  alreadyCharged : Nat
  furtherPence : Nat

def fitsCharge (a : Charge) : Finding :=
  if a.alreadyCharged + a.furtherPence > lineCap a.office a.accruing then .ruledOut
  else ((justiceAuthority actual a.day).and a.matchesSchedulePurpose).and
    (if a.accruing then a.validDirection else .established)

theorem withinLine (a : Charge) (ok : fitsCharge a = .established) :
    a.alreadyCharged + a.furtherPence ≤ lineCap a.office a.accruing := by
  unfold fitsCharge at ok
  split at ok
  · contradiction
  · omega

theorem directionNecessary (a : Charge) (h : a.accruing = true) (ok : fitsCharge a = .established) :
    a.validDirection = .established := by
  unfold fitsCharge at ok
  rw [h] at ok
  split at ok
  · contradiction
  · cases hh : (justiceAuthority actual a.day).and a.matchesSchedulePurpose <;>
      rw [hh] at ok <;> cases hd : a.validDirection <;> simp [hd, Finding.and] at ok ⊢

/-- Credit ceilings for 2010 c.6 s.5 and c.11 s.2. The second Act has no
such credit. This tests the ceiling separately from repayment and actual drawdown. -/
def withinCredit (b : Budget) (already proposed : Nat) : Bool :=
  figures.any fun g => g.source == b.act && g.head == .borrowing && already + proposed <= g.pence

theorem noJusticeCredit (already proposed : Nat) : withinCredit .second already proposed = false := by
  rfl

/-- Section 39(4) of the 1954 Act. Leave contrary intention and any
special holiday as inputs. -/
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

/-- Joint checks on a draw and its repayment. The borrower and the link
to the statutory credit require independent evidence. The 2011 substitution
does not name the credit sections. Its effect on a fresh draw against
superseded supply stays open unless that link is established. -/
def borrowing (b : Budget) (draw paidOn : PlainDate) (last : Option PlainDate)
    (properBorrower creditLink fromFund : Finding)
    (previous principal interest paid : Nat) : Finding :=
  if status b draw != .commenced || (compare paidOn draw).isLT ||
      !withinCredit b previous principal then .ruledOut
  else (properBorrower.and creditLink).and (repayment last paidOn fromFund principal interest paid)

theorem drawRequiresCommencement (b : Budget) (draw paidOn : PlainDate) (last : Option PlainDate)
    (borrower link fund : Finding) (prior principal interest paid : Nat)
    (ok : borrowing b draw paidOn last borrower link fund prior principal interest paid = .established) :
    status b draw = .commenced := by
  cases h : status b draw <;> simp [borrowing, h] at ok ⊢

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

end UKLaw.Legislation.NorthernIrelandBudget2010
