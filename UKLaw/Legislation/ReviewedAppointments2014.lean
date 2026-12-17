import UKLaw.Interpretation.AppointedCommencement

/-! Historical date and purpose conditions in the 2014 cohort.
Passing a time test by itself never establishes entitlement or liability. -/
namespace UKLaw.Legislation.ReviewedAppointments2014

open Std.Time UKLaw.Interpretation.AppointedCommencement

def onOrAfter (day cutoff : PlainDate) : Bool := compare day cutoff != .lt

inductive Photography where
  | completed (day : PlainDate)
  | incomplete
  | unknown
deriving DecidableEq, Repr

inductive FilmRule where
  | before2014Changes
  | section32Both
  | section32TwoAnd2015Changes
deriving DecidableEq, Repr

/-- FA 2014 s.32(4),(6) and FA 2015 s.29(7)–(9). These are tests of the
principal photography date only. No assessment of other relief tests. -/
def filmRule (first second : PlainDate) : Photography → Option FilmRule
  | .unknown => none
  | .incomplete => some .section32TwoAnd2015Changes
  | .completed day =>
    if onOrAfter day second then some .section32TwoAnd2015Changes
    else if onOrAfter day first then some .section32Both else some .before2014Changes

/-- S.I. 2015/931 art. 2 applies only to s.18(2)–(4). -/
def section18Order (appointed day : PlainDate) (subsection : Nat) : Bool :=
  subsection >= 2 && subsection <= 4 && onOrAfter day appointed

theorem section18FirstUnaffected (appointed day : PlainDate) :
    section18Order appointed day 1 = false := by simp [section18Order]

/-- S.S.I. 2020/405 art. 3. Use the first day for a multi-day offence
or for an offence found to have occurred at some point in a period. -/
def scottishOffence (appointed first last : PlainDate) : Option Bool :=
  if onOrAfter last first then some (onOrAfter first appointed) else none

theorem crossingPeriodExcluded (appointed first last : PlainDate)
    (valid : onOrAfter last first = true) (prior : onOrAfter first appointed = false) :
    scottishOffence appointed first last = some false := by
  simp [scottishOffence, valid, prior]

/-- Tobacco Retailers Act (NI) s.23(1)–(2). The caller supplies the complete
list of mentioned offences. A missing date cannot establish that all qualify. -/
def tobaccoOffences (appointed : PlainDate) (days : List (Option PlainDate)) : Option Bool :=
  if days.any (fun d => d.any (fun day => !onOrAfter day appointed)) then some false
  else if days.isEmpty || days.any (·.isNone) then none else some true

theorem earlierOffenceExcludes (appointed first : PlainDate) (rest : List (Option PlainDate))
    (prior : onOrAfter first appointed = false) :
    tobaccoOffences appointed (some first :: rest) = some false := by
  simp [tobaccoOffences, prior, Option.any]

/-- S.I. 2015/987 art. 3 followed by S.I. 2021/1006 art. 3.
Only paragraph 113(3)–(6) and the corresponding part of s.181(1). -/
def paragraph113Day (first remaining : PlainDate) (territory : Territory)
    (subparagraph : Nat) : Option PlainDate :=
  if subparagraph >= 3 && subparagraph <= 6 then
    some (if territory == .scotland then remaining else first)
  else none

end UKLaw.Legislation.ReviewedAppointments2014
