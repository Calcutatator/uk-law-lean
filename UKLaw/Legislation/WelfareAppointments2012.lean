import UKLaw.Interpretation.EventCommencement

namespace UKLaw.Legislation.WelfareAppointments2012

open Std.Time UKLaw.Interpretation.EventCommencement

structure Record where
  amendment : PlainDate
  june : PlainDate
  revocation : PlainDate
  interviews : PlainDate
  superseded : PlainDate
  sanctions : PlainDate
  audit : PlainDate

/-- Only the June appointment in article 2(2) is tested here. A missing
    section may have independent commencement evidence elsewhere. -/
def juneSubjects (r : Record) (sectionNo : Nat) : Option Bool :=
  if compare r.amendment r.june == .lt then some ([122, 123, 125].contains sectionNo)
  else none

inductive Limb where
  | interviews
  | sanctionsSubsectionFour
deriving DecidableEq, Repr

def appointed (r : Record) : Limb → PlainDate
  | .interviews => r.interviews
  | .sanctionsSubsectionFour => r.sanctions

/-- Only SI 2012/2530 article 2(1) and 2(2)(c) supply new whole dates
    here. Article 2(2)(b) concerns the remainder of section 46(3). -/
def replacement (r : Record) (limb : Limb) : Option PlainDate :=
  let day := appointed r limb
  if activation r.superseded (some r.revocation) r.audit == .revokedBeforeStart &&
      compare r.revocation day == .lt && activation day none r.audit == .commencedByDay
  then some day else none

theorem noEarlyRevocationNoConclusion (r : Record) (limb : Limb)
    (h : activation r.superseded (some r.revocation) r.audit ≠ .revokedBeforeStart) :
    replacement r limb = none := by simp [replacement, h]

theorem onlyTheAppointedDay (r : Record) (limb : Limb) (day : PlainDate)
    (h : replacement r limb = some day) : day = appointed r limb := by
  unfold replacement at h
  dsimp only at h
  split at h
  · exact (Option.some.inj h).symm
  · contradiction

theorem removedSectionIsNeverAppointedByThisAmendedList (r : Record) :
    juneSubjects r 124 ≠ some true := by
  unfold juneSubjects
  split <;> decide

end UKLaw.Legislation.WelfareAppointments2012
