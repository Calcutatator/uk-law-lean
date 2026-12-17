import UKLaw.Evidence
import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.Legislation.TimingReferences2012
open Std.Time

/-- Two readings of Finance Act 2012 Schedule 24 paragraph 28(1).
    Inputs describe only the reviewed orders. The test has no premise
    that all potentially relevant instruments have been found. -/
inductive Trigger where
  | oneOrder
  | regimeInOperation
deriving DecidableEq

structure Order where
  day : PlainDate
  sections : List Nat
  appliesToDuty : Bool

def generalRate : Order := ⟨⟨2011, 10, 6, by decide +kernel⟩, [103], true⟩
def dutySpecific : Order := ⟨⟨2013, 2, 1, by decide +kernel⟩, [101, 102], true⟩

def triggerMet (reading : Trigger) (orders : List Order) (day : PlainDate) : Bool :=
  let applicable := orders.filter fun o => o.appliesToDuty && compare o.day day != .gt
  let required := [101, 102, 103]
  match reading with
  | .oneOrder => applicable.any fun o => required.all o.sections.contains
  | .regimeInOperation => required.all fun sectionNo => applicable.any fun o => o.sections.contains sectionNo

theorem differentConsequences :
    triggerMet .oneOrder [generalRate, dutySpecific] dutySpecific.day = false ∧
    triggerMet .regimeInOperation [generalRate, dutySpecific] dutySpecific.day = true ∧
    triggerMet .regimeInOperation [generalRate, dutySpecific] ⟨2013, 1, 31, by decide +kernel⟩ = false := by
  decide +kernel

/-- The order covering two sections alone cannot satisfy even the
    combined-operation reading. -/
theorem incompleteWithoutRate (day : PlainDate) :
    triggerMet .regimeInOperation [dutySpecific] day = false := by
  unfold triggerMet
  simp only [List.filter_cons, List.filter_nil]
  split <;> decide +kernel

/-- Pensions Act (NI) 2012 s 27(6) adopts the commencement of s 78 of
    the earlier Act. The status of a specific purpose is an input.
    Unknown scope cannot justify selecting the later date. -/
def pensionsDay (withinEarlierPurpose : Finding) : Option PlainDate :=
  match withinEarlierPurpose with
  | .established => some ⟨2008, 12, 15, by decide +kernel⟩
  | .ruledOut => some ⟨2010, 7, 5, by decide +kernel⟩
  | .unverified => none

theorem pensionsDependsOnScope :
    pensionsDay .unverified = none ∧
    pensionsDay .established != pensionsDay .ruledOut := by decide +kernel

/-- Welfare Reform Act 2012 s 108(4). The earlier-proceedings exception
    displaces this particular direction to give retrospective effect. -/
def retrospectiveDirection (proceedingsAlreadyBrought : Finding) : Finding :=
  match proceedingsAlreadyBrought with
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

theorem earlierProceedingsReserved :
    retrospectiveDirection .established = .ruledOut ∧
    retrospectiveDirection .unverified = .unverified := by decide +kernel

end UKLaw.Legislation.TimingReferences2012
