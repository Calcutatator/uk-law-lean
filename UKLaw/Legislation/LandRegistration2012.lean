import UKLaw.Core

/-! Land Registration etc. (Scotland) Act 2012 ss.120, 122 and 123.
Original subjects and four instruments as made. Historical timing does
not establish that later amended wording applies to a particular deed. -/
namespace UKLaw.Legislation.LandRegistration2012

open Std.Time

def assent : PlainDate := ⟨2012, 7, 10, by decide⟩
def immediate := assent.addDays 1
def first : PlainDate := ⟨2012, 11, 1, by decide⟩
def second : PlainDate := ⟨2014, 3, 22, by decide⟩
def electronic : PlainDate := ⟨2014, 5, 11, by decide⟩
def made : PlainDate := ⟨2014, 5, 14, by decide⟩
def orderEffective : PlainDate := ⟨2014, 5, 28, by decide⟩
def designated : PlainDate := ⟨2014, 12, 8, by decide⟩
def third : PlainDate := ⟨2022, 4, 1, by decide⟩

/-- S.122. A sufficient check for this order, strictly beyond the
corresponding day. Reserve the exact boundary and any missing day. -/
def designationEvidence (signed effective selected : PlainDate) : Finding :=
  let six := signed.addMonthsClip 6
  if six.day != signed.day || compare effective signed == .lt ||
      compare selected effective == .lt then .unverified
  else match compare selected six with
    | .lt => .ruledOut
    | .eq => .unverified
    | .gt => .established

inductive Start where
  | whole (day : PlainDate)
  | split
  | limitedPurposes
  | outside
deriving DecidableEq, Repr

/-- The section-level result for each original section. Only the listed
parts of ss.96–98 have dates under the orders reviewed. -/
def start (n : Nat) : Start :=
  if n == 0 || n > 124 then .outside
  else if n == 53 || n == 114 then .split
  else if [113, 116, 117, 122, 123, 124].contains n then .whole immediate
  else if n == 64 || (107 <= n && n <= 110) then .whole first
  else if n == 99 || n == 100 then .whole second
  else if 96 <= n && n <= 98 then .limitedPurposes
  else .whole designated

def subdivision : Nat → Nat → Start
  | 53, 4 => .whole first
  | 53, 1 | 53, 2 | 53, 3 | 53, 5 => .whole designated
  | 114, 1 => .whole immediate
  | 114, 2 => .whole designated
  | _, _ => .outside

inductive Purpose97 where
  | regulations
  | ordinaryNonTestamentary
  | insertSection9G6
  | testamentaryOnly
deriving DecidableEq, Repr

/-- The ordinary category excludes the separately listed amendment.
None means no appointment identified here for that purpose. -/
def section97 : Purpose97 → Option PlainDate
  | .regulations => some second
  | .ordinaryNonTestamentary => some electronic
  | .insertSection9G6 => some third
  | .testamentaryOnly => none

/-- SSI 2014/41 arts.3–4. A limitation on application to electronic
communications within ARTL, the automated registration system. -/
def inTransition (day : PlainDate) : Bool :=
  compare day electronic != .lt && compare day designated == .lt

def transitionalExclusion (day : PlainDate) (partTwoChange artl : Finding) : Finding :=
  if inTransition day then partTwoChange.and artl else .ruledOut

theorem afterTransition (day : PlainDate) (h : compare day designated ≠ .lt) (p a : Finding) :
    transitionalExclusion day p a = .ruledOut := by
  simp [transitionalExclusion, inTransition, h]

/-- S.120(1) saves continuous periods expired before the designated day
from the amendments in Sch.5 para.18(2) and (4). A missing expiry
date here represents an unknown expiry, never a finding of non-expiry. -/
def excludedPeriod (amendment : Nat) (expired : Option PlainDate) : Finding :=
  if amendment != 2 && amendment != 4 then .ruledOut
  else match expired with
    | none => .unverified
    | some day => if compare day designated == .lt then .established else .ruledOut

/-- Limited audit of whether original wording survived until the general
appointment. Reserve a coincident repeal and questions of construction
under the 2014 Act, including its schedules 5 and 6. -/
def originalSurvived (removed : PlainDate) : Finding :=
  match compare removed designated with
    | .lt => .ruledOut
    | .eq => .unverified
    | .gt => .established

theorem priorRemovalBlocksOriginal (d : PlainDate) (h : compare d designated = .lt) :
    originalSurvived d = .ruledOut := by
  simp [originalSurvived, h]

end UKLaw.Legislation.LandRegistration2012
