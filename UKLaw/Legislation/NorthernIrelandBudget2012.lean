import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.NorthernIrelandPeriods

namespace UKLaw.Legislation.NorthernIrelandBudget2012

open Std.Time UKLaw.Interpretation UKLaw.Interpretation.NorthernIrelandPeriods

inductive Act where
  | march | july | revision | repeal
deriving DecidableEq, Repr

def assent : Act → PlainDate
  | .march => ⟨2012, 3, 20, by decide +kernel⟩
  | .july => ⟨2012, 7, 20, by decide +kernel⟩
  | .revision => ⟨2013, 3, 14, by decide +kernel⟩
  | .repeal => ⟨2015, 7, 24, by decide +kernel⟩

inductive Budget where
  | first | second
deriving DecidableEq, Repr

def Budget.act : Budget → Act
  | .first => .march
  | .second => .july

inductive Status where
  | beforeAssent | commenced | repealed
deriving DecidableEq, Repr

/-- 2015 c. 7 s 6 and Schedule 4 repeal the whole of both Acts at the start
    of the assent day. This is the statutory text status, independent of the
    financial year to which a particular authorisation relates. -/
def status (b : Budget) (day : PlainDate) : Status :=
  if (compare day (assent .repeal)).isGE then .repealed
  else if (compare day (assent b.act)).isGE then .commenced else .beforeAssent

theorem afterRepeal (b : Budget) (d : PlainDate)
    (h : (compare d (assent .repeal)).isGE = true) : status b d = .repealed := by
  simp [status, h]

/-- July Act s 6 and Sch 4. Revocation of the repealing Act does
    not itself revive the two 2009 Acts under 1954 s 28(2)(a). -/
def earlierRepealOccurred (day : PlainDate) (chapter2009 : Nat) : Bool :=
  (compare day (assent .july)).isGE && [5, 7].contains chapter2009

inductive Head where
  | supply | resources | accruing | borrowing
deriving DecidableEq, Repr

structure Grant where
  source : Act
  sectionNo : Nat
  serviceYearEnding : Nat
  head : Head
  pence : Nat
deriving DecidableEq, Repr

/-- Entries in pence. For accruing resources the total sums the per-purpose
    limits on directions. The sum is not independently spendable. -/
def grants : List Grant := [
  ⟨.march, 1, 2012, .supply, 1524404000000⟩,
  ⟨.march, 2, 2012, .resources, 1622094400000⟩,
  ⟨.march, 3, 2012, .accruing, 222132100000⟩,
  ⟨.march, 4, 2013, .supply, 698746900000⟩,
  ⟨.march, 5, 2013, .borrowing, 349373400000⟩,
  ⟨.march, 6, 2013, .resources, 745134600000⟩,
  ⟨.july, 1, 2013, .supply, 820378700000⟩,
  ⟨.july, 2, 2013, .borrowing, 410189300000⟩,
  ⟨.july, 3, 2013, .resources, 842415600000⟩,
  ⟨.july, 4, 2013, .accruing, 216005400000⟩,
  ⟨.july, 5, 2011, .resources, 1300491826⟩,
  ⟨.revision, 1, 2013, .supply, 1545975800000⟩,
  ⟨.revision, 2, 2013, .resources, 1657296500000⟩,
  ⟨.revision, 3, 2013, .accruing, 227097700000⟩]

/-- 2013 c. 4 ss 1(3), 2(4), 3(3). The filter is for historical accounting
    purposes as at the specified date. It does not authorise present spending. -/
def superseded (g : Grant) (asOf : PlainDate) : Bool :=
  (compare asOf (assent .revision)).isGE && g.serviceYearEnding == 2013 &&
    g.head != .borrowing && [Act.march, .july].contains g.source

def forService (asOf : PlainDate) (year : Nat) (head : Head) : List Grant :=
  grants.filter fun g => g.serviceYearEnding == year && g.head == head &&
    (compare asOf (assent g.source)).isGE && !superseded g asOf

theorem borrowingNotReplaced (day : PlainDate) (g : Grant) (h : g.head = .borrowing) :
    superseded g day = false := by simp [superseded, h]

def yearEnd : PlainDate := ⟨2013, 3, 31, by decide +kernel⟩

/-- March s 5 and July s 2 set independent aggregate caps. This checks only
    the ceiling on the relevant credit, assuming all other conditions hold. -/
def withinBorrowingCap (b : Budget) (already proposed : Nat) : Bool :=
  grants.any fun g => g.source == b.act && g.head == .borrowing && already + proposed <= g.pence

/-- Interest and principal are due together. Under s 39(4), the first
    eligible following day depends on the applicability of the extension
    and the holiday calendar. The stated date is retained under a contrary
    intention. Financial year end itself is an automatic event. -/
def repaymentDeadline (extensionApplies : Finding) (holiday : PlainDate → Finding) : Option PlainDate :=
  match extensionApplies with
  | .ruledOut => some yearEnd
  | _ => applyExtension .deadlineForAct extensionApplies yearEnd holiday 7

def repaidInTime (deadline : Option PlainDate) (paidOn : PlainDate)
    (principal interest paid : Nat) : Finding :=
  if paid < principal + interest then .ruledOut else
  match deadline with
  | none => .unverified
  | some last => if (compare paidOn last).isLE then .established else .ruledOut

inductive Matter where
  | previousOperation | dulyDone | accrued | incurredPenalty | relatedRemedy
  | revival | freshGrant | continuingInstrument
deriving DecidableEq, Repr

/-- Effect attributable to 1954 s 28 alone. A remedy can be brought after
    repeal. Its basis must be a qualifying matter under s 28(2). A separate
    source would be needed for continued operation of an instrument. -/
def protectedBySaving (day : PlainDate) (matter : Matter)
    (qualifyingBasisBeforeRepeal contraryIntention : Finding) : Finding :=
  if (compare day (assent .repeal)).isLT then .ruledOut else
  match matter with
  | .revival | .freshGrant | .continuingInstrument => .ruledOut
  | _ => (defaultsApply .established contraryIntention).and qualifyingBasisBeforeRepeal

theorem noFreshGrant (day : PlainDate) (prior contrary : Finding) :
    protectedBySaving day .freshGrant prior contrary = .ruledOut := by
  simp [protectedBySaving]

/-- Scope of an NI order. A purpose-limited stage provides no whole start.
    For the remainder, earlier commencement of some purposes stays open. -/
inductive Scope where
  | whole | remainder | qualified
deriving DecidableEq, Repr

inductive Evidence where
  | firstOn (day : PlainDate) | byDay (day : PlainDate) | partialOnly | notYet
deriving DecidableEq, Repr

def orderEvidence (asOf appointed : PlainDate) (scope : Scope) : Evidence :=
  if (compare asOf appointed).isLT then .notYet else
  match scope with
  | .whole => .firstOn appointed
  | .remainder => .byDay appointed
  | .qualified => .partialOnly

theorem qualifiedNeverWhole (day start : PlainDate) :
    orderEvidence day start .qualified ≠ .firstOn start := by
  unfold orderEvidence
  split <;> simp

end UKLaw.Legislation.NorthernIrelandBudget2012
