import UKLaw.Legislation.RegisterScotland2010
import UKLaw.Interpretation.PrimaryCommencement

/-! Corporation Tax Act 2010 s.269ZY(9), as inserted by 2017 c.32 Sch.4 para.16.
The two tests are indexed by their position. A reference to the shared
printed label alone does not determine the comparison in the second test. -/
namespace UKLaw.Legislation.LossRelief2010

open Std.Time UKLaw.Interpretation UKLaw.Legislation.RegisterScotland2010

def labelTarget (label domestic overseas : String) : Option Limb :=
  resolve [⟨label, domestic⟩, ⟨label, overseas⟩] label

theorem labelAloneInsufficient (label domestic overseas : String) :
    labelTarget label domestic overseas = none := repeated_is_ambiguous label domestic overseas

/-- Conditional reading of the second limb. The reader must supply independent
support for the domestic comparator and its application under the foreign law.
A failure to establish the comparator cannot rule out the overseas route. -/
def overseasRoute (domesticComparator correspondingCircumstances : Finding) : Finding :=
  match domesticComparator with
  | .established => correspondingCircumstances
  | _ => .unverified

/-- S.269ZY(7), condition Y only. Ordinary text excludes the separate
special-administration modifications. No other condition or relief follows. -/
def conditionY (ordinaryText inAdministration entryUnderEitherB1 assetsInsufficientAtEntry
    domesticComparator correspondingCircumstances : Finding) : Finding :=
  match ordinaryText with
  | .established =>
    inAdministration.and ((entryUnderEitherB1.and assetsInsufficientAtEntry).or
      (overseasRoute domesticComparator correspondingCircumstances))
  | _ => .unverified

theorem domesticRouteSuffices (reading foreignFacts : Finding) :
    conditionY .established .established .established .established reading foreignFacts =
      .established := rfl

theorem unresolvedComparator (facts : Finding) :
    conditionY .established .established .ruledOut .unverified .unverified facts =
      .unverified := rfl

theorem modifiedRegimeReserved (a b c d e : Finding) :
    conditionY .ruledOut a b c d e = .unverified := rfl

def assent : PlainDate := ⟨2017, 11, 16, by decide +kernel⟩
def boundary : PlainDate := ⟨2017, 4, 1, by decide +kernel⟩

inductive Period where
  | unverified | before | split | fromBoundary
deriving Repr, DecidableEq

/-- General timing under Sch.4 para.190(1)–(2)(a), given an accounting
period. Specific modifications and eligibility are separate questions. -/
def timeScope (asOf first last : PlainDate) : Period :=
  if compare asOf assent == .lt || compare first last == .gt then .unverified
  else if compare last boundary == .lt then .before
  else if compare first boundary == .lt then .split
  else .fromBoundary

theorem preEnactment (asOf first last : PlainDate) (h : compare asOf assent = .lt) :
    timeScope asOf first last = .unverified := by simp [timeScope, h]

/-- Test only for using para.190(2)(b) in a split period. The exceptional
apportionment rules in paras.191–192 are outside the ordinary method. -/
def ordinaryApportionment (needed para191 para192 : Finding) : Finding :=
  match para191.or para192 with
  | .established => .ruledOut
  | .ruledOut => needed
  | .unverified => needed.and .unverified

theorem exception192 (needed other : Finding) :
    ordinaryApportionment needed other .established = .ruledOut := by
  cases other <;> rfl

end UKLaw.Legislation.LossRelief2010
