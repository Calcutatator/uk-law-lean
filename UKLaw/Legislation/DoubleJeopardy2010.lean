import UKLaw.Core

/-! Criminal Justice and Licensing (Scotland) Act 2010 ss 141–145,
as amended by the Double Jeopardy (Scotland) Act 2011 Schedule paras 19–22.
The numbering review is separate from questions about individual cases. -/
namespace UKLaw.Legislation.DoubleJeopardy2010

open Std.Time

structure Limb where
  label : String
  application : String
  conditions : String
  deriving BEq, DecidableEq, Repr

def original : List Limb := [⟨"i","2","3"⟩, ⟨"ii","3","4"⟩]

/-- Schedule paragraph 22(a)(ii) inserts one limb after the original (ii).
The conjunction and punctuation are outside this comparison. -/
def insertThird (before : List Limb) (extra : Limb) : Option (List Limb) :=
  if before == original then some (before ++ [extra]) else none

def inserted : Limb := ⟨"iii","3A","4A"⟩

def sameSubjects (a b : List Limb) : Bool :=
  let keys := fun (xs : List Limb) => xs.map fun l => (l.application, l.conditions)
  keys a == keys b

def numberingError (expected shown : List Limb) : Bool :=
  sameSubjects expected shown && decide (expected.map Limb.label).Nodup &&
    !(decide (shown.map Limb.label).Nodup)

theorem correctInsertion :
    insertThird original inserted = some [⟨"i","2","3"⟩,⟨"ii","3","4"⟩,⟨"iii","3A","4A"⟩] := by
  decide +kernel

def originalDay : PlainDate := ⟨2011,6,6,by decide⟩
def changeDay : PlainDate := ⟨2011,11,28,by decide⟩

/-- SSI 2011/178 art 3. Use the first solemn appearance or the recording
of the summary not-guilty plea in the originating criminal proceedings,
including when assessing an appeal arising from those proceedings. -/
def initialScope (originatingEvent : PlainDate) : Bool := compare originatingEvent originalDay != .lt

/-- SSI 2011/365 art 4, for 2011 Act proceedings only. Determines whether
the specified Part 6 provisions are assumed for s 140B(3). -/
def assumeEarlierDisclosureRules (firstAppearance : PlainDate) : Bool :=
  compare firstAppearance originalDay == .lt

/-- SSI 2011/365 art 5. Only the prior-disclosure exception is considered.
Use the original conviction or acquittal date. -/
def priorDisclosureException (disposition : PlainDate) (alreadyDisclosed withholdingFair : Finding) : Finding :=
  if compare disposition changeDay == .lt then alreadyDisclosed.and withholdingFair else alreadyDisclosed

/-- Sections 141(1),(3A),(4),(5). The duty concerns the identified
respondent, item, and proceedings, including applicable transitions. -/
def applicationDuty (disclosureRequired unlikelyEvidence prosecutorConsidersRisk : Finding) : Finding :=
  (disclosureRequired.and unlikelyEvidence).and prosecutorConsidersRisk

/-- Sections 145(1) and (2) assume all ancillary applications have been
determined, including the case of no such application. Section 142(8)
includes the respondent within "accused" on the s 141(3A) route. -/
def respondentHearing (applied ancillaryDetermined noExclusionOrder : Finding) : Finding :=
  (applied.and ancillaryDetermined).and noExclusionOrder

/-- Section 145(4A). The court assesses risk even when the prosecutor has
already considered it. No inference of fairness is made from public interest. -/
def courtConditions (disclosureRequired unlikelyEvidence substantialRisk
    withholdingCompatible orderNecessary : Finding) : Finding :=
  (((disclosureRequired.and unlikelyEvidence).and substantialRisk).and
    withholdingCompatible).and orderNecessary

/-- Section 145(5), read with s 143(11)(b). Both findings must relate
to the same proposed way of disclosing the item or part of it. -/
def alternative (removesRisk consistentWithFairHearing : Finding) : Finding :=
  removesRisk.and consistentWithFairHearing

/-- Sections 145(6),(7). Whether any form satisfying subsection (5)
exists is a separate finding. Rejecting one form cannot settle it. -/
def mayPrevent (ready conditions anyAlternative : Finding) : Finding :=
  (ready.and conditions).and (match anyAlternative with
    | .established => .ruledOut
    | .ruledOut => .established
    | .unverified => .unverified)

def mayRequire (ready anyAlternative : Finding) : Finding := ready.and anyAlternative

theorem availableAlternativeBarsPrevention (ready conditions : Finding) :
    mayPrevent ready conditions .established = .ruledOut := by
  cases ready <;> cases conditions <;> rfl

theorem exclusivePowers (ready conditions anyAlternative : Finding) :
    mayPrevent ready conditions anyAlternative = .established →
      mayRequire ready anyAlternative ≠ .established := by
  cases ready <;> cases conditions <;> cases anyAlternative <;> decide

theorem noAutomaticPrevention :
    mayPrevent .established .established .unverified = .unverified := rfl

theorem failureOfFairness (a b c e : Finding) :
    courtConditions a b c .ruledOut e = .ruledOut := by
  cases a <;> cases b <;> cases c <;> cases e <;> rfl

end UKLaw.Legislation.DoubleJeopardy2010
