import UKLaw.Interpretation.Scope

namespace UKLaw.WelshInterpretationCommencement

open Std.Time

def assentDay : PlainDate := ⟨2019, 9, 10, by decide +kernel⟩
def nextDay : PlainDate := assentDay.addDays 1
def fullPart2Start : PlainDate := UKLaw.Interpretation.Scope.walesCutover.day

inductive Scope where
  | part1Or3Or4
  | definitionAmendmentPowers
  | part2ApplicationToThisAct
  | otherPart2Application
deriving DecidableEq, Repr

/-- Legislation (Wales) Act 2019 s. 44 and W.S.I. 2019/1333 art. 2.
    The early application to the Act itself is a purpose-limited start. -/
def commencement : Scope → PlainDate
  | .part1Or3Or4 | .definitionAmendmentPowers | .part2ApplicationToThisAct => nextDay
  | .otherPart2Application => fullPart2Start

def appliesToOtherWelshLegislation (enactedOrMade : PlainDate) : Bool :=
  compare enactedOrMade fullPart2Start != .lt

end UKLaw.WelshInterpretationCommencement
