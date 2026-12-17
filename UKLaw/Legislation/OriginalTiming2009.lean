import UKLaw.Legislation.ChurchAppointments2009

/-! Composition of the 2009 original-address reviews.
    Each result is conditional on the cited timing authorities, their
    application and the absence of an overriding change to those dates. -/
namespace UKLaw.Legislation.OriginalTiming2009
open Std.Time UKLaw.Legislation.ChurchAppointments2009

inductive Position
  | exactStart (day : PlainDate)
  | startedBy (day : PlainDate)
  | neverStarted
  | unresolved
deriving DecidableEq, Repr

def church (a : Appointment) : Position :=
  match a with
  | .named day => .exactStart day
  | .remainderOnly day => .startedBy day
  | _ => .unresolved

inductive MeasureSubject
  | first (subject : Target)
  | sectionEleven
  | scheduleOne
  | scheduleTwo
  | pensions
deriving DecidableEq, Repr

/-- 2010/8 appoints all remaining provisions other than four specific
    Schedule 2 paragraphs. Section 11 has two dates. The second Measure
    follows its express passage clause, section 2(4). -/
def measure : MeasureSubject → Position
  | .first t => church (appointment t)
  | .sectionEleven | .scheduleOne => .startedBy remaining
  | .scheduleTwo => .unresolved
  | .pensions => .exactStart ⟨2009,4,2,by decide⟩

/-- Finance (No. 2) Act 2015 Schedule 7 paragraph 101. The caller
    first identifies the original Corporation Tax Act 2009 Schedule 2. -/
def neverOperative (paragraph : Nat) : Bool := paragraph == 71 || paragraph == 99

def refine (before later : Position) : Option Position :=
  match before, later with
  | .unresolved, .exactStart d => some (.exactStart d)
  | .unresolved, .startedBy d => some (.startedBy d)
  | _, _ => none

theorem preservesEstablished (b a : Position) (h : b ≠ .unresolved) :
    refine b a = none := by cases b <;> cases a <;> simp_all [refine]

theorem neverIsNotMissing (p : Position) : refine .neverStarted p = none := by cases p <;> rfl

theorem reservedSchedule :
    measure .scheduleTwo = .unresolved ∧
    measure (.first (.secondSchedule 13)) = .unresolved ∧
    measure (.first (.secondSchedule 14)) = .startedBy remaining := by decide +kernel

structure Counts where
  exactDates : Nat
  bounds : Nat
  never : Nat
  unresolved : Nat
deriving DecidableEq, Repr

def Counts.total (c : Counts) : Nat := c.exactDates + c.bounds + c.never + c.unresolved

def Counts.add (c d : Counts) : Counts :=
  ⟨c.exactDates + d.exactDates, c.bounds + d.bounds, c.never + d.never, c.unresolved + d.unresolved⟩

def Counts.resolve (c : Counts) (exactDates bounds : Nat) : Option Counts :=
  if exactDates + bounds ≤ c.unresolved then
    some ⟨c.exactDates + exactDates, c.bounds + bounds, c.never, c.unresolved - (exactDates + bounds)⟩
  else none

theorem resolveConserves (c d : Counts) (e b : Nat) (h : c.resolve e b = some d) :
    d.total = c.total ∧ d.never = c.never := by
  unfold Counts.resolve at h
  split at h
  · simp only [Option.some.injEq] at h
    subst d
    simp [Counts.total]
    omega
  · contradiction

end UKLaw.Legislation.OriginalTiming2009
