import UKLaw.Interpretation.EventCommencement
import UKLaw.Interpretation.Wales

namespace UKLaw.Legislation.WelshSchoolFunding

open Std.Time Interpretation.EventCommencement

def early : PlainDate := ⟨2026, 4, 1, by decide +kernel⟩
def replacement : PlainDate := ⟨2027, 1, 31, by decide +kernel⟩
def planned : PlainDate := ⟨2027, 2, 1, by decide +kernel⟩
def firstYear : PlainDate := ⟨2027, 4, 1, by decide +kernel⟩

inductive Provision where
  | oldRegulationTwoTwo | oldRemainder | newRegulations
deriving DecidableEq, Repr

/-- As made on the snapshot. Activation records whether the provision
    ever started. It does not answer whether its effects have survived. -/
def startHistory (p : Provision) (asOf : PlainDate) : Activation :=
  match p with
  | .oldRegulationTwoTwo => activation early (some replacement) asOf
  | .oldRemainder => activation planned (some replacement) asOf
  | .newRegulations => activation replacement none asOf

theorem ordering :
    replacement.addDays 1 = planned ∧
    startHistory .oldRegulationTwoTwo planned = .commencedByDay ∧
    startHistory .oldRemainder planned = .revokedBeforeStart ∧
    startHistory .newRegulations planned = .commencedByDay := by decide +kernel

/-- Conditional on the 2019 Act applying without displacement, the
    subsequent revocation does not undo a previous operation. It remains
    a separate question whether any particular earlier operation occurred. -/
theorem priorOperationProtected :
    Interpretation.Wales.savings .established .ruledOut .ruledOut .repealOrRevocation
      (.beginningOfDay replacement) (.beginningOfDay planned)
      (.previousOperation (some (.beginningOfDay early))) =
        .established .previousEffectUnaffected := by decide +kernel

/-- A funding period is a financial year ending 31 March. Reject other
    dates as evidence of its first day. W.S.I. 2026/66 reg. 1(3) does
    not expressly address the early amendments in reg. 2(2). -/
def financialYearCondition (p : Provision) (relatesToWales : Finding) (first : PlainDate) : Finding :=
  if first.month.val != 4 || first.day.val != 1 then .unverified
  else if compare first firstYear == .lt then
    match p with
    | .oldRegulationTwoTwo => relatesToWales.and .unverified
    | _ => .ruledOut
  else relatesToWales

/-- W.S.I. 2026/111 regs. 5(1), 9(1), 37 and 38. The first two dates
    are inclusive. Both forms of publication must precede the third. -/
structure Deadlines where
  schoolsBudgetBy : PlainDate
  sharesBy : PlainDate
  outturnBefore : PlainDate
deriving DecidableEq, Repr

def deadlines (first : PlainDate) (relatesToWales : Finding) : Option Deadlines :=
  if financialYearCondition .newRegulations relatesToWales first == .established then
    some ⟨PlainDate.ofYearMonthDayClip first.year 2 14, first.addDays (-1),
          PlainDate.ofYearMonthDayClip (first.year + 1) 7 31⟩
  else none

def byDeadline (last : PlainDate) : Option PlainDate → Finding
  | none => .unverified
  | some day => if compare day last == .gt then .ruledOut else .established

/-- The order and content of acts are separately evidenced. The
    comparison concerns deadlines only. -/
def initialBudget (d : Deadlines) (decision notifiedMinisters notifiedAllBodies : Option PlainDate) : Finding :=
  let check := byDeadline d.schoolsBudgetBy
  (check decision).and ((check notifiedMinisters).and (check notifiedAllBodies))

def initialShares (d : Deadlines) (decision notice : Option PlainDate)
    (allSchools explained twoEstimates : Finding) : Finding :=
  let check := byDeadline d.sharesBy
  ((check decision).and (check notice)).and (allSchools.and (explained.and twoEstimates))

/-- The authority must send an email using notified software and
    publish free public access on its own website. The two dates may
    differ. Absence of the evidence for one limb cannot establish it. -/
def outturn (d : Deadlines) (emailed posted : Option PlainDate)
    (notifiedSoftware freePublicAuthoritySite : Finding) : Finding :=
  let before : Option PlainDate → Finding := fun date => match date with
    | none => Finding.unverified
    | some day => if compare day d.outturnBefore == .lt then .established else .ruledOut
  ((before emailed).and notifiedSoftware).and ((before posted).and freePublicAuthoritySite)

theorem neitherPublicationChannelAloneSuffices (d : Deadlines) (sent posted : Option PlainDate)
    (software website : Finding) :
    outturn d sent none software website ≠ .established ∧
    outturn d none posted software website ≠ .established := by
  have h (x z : Finding) : x.and (Finding.unverified.and z) ≠ .established ∧
      (Finding.unverified.and z).and x ≠ .established := by cases x <;> cases z <;> decide +kernel
  exact ⟨(h _ _).1, (h _ _).2⟩

theorem aFailureInEitherChannelPreventsCompliance (d : Deadlines)
    (sent posted : Option PlainDate) (software website : Finding)
    (h : software = .ruledOut ∨ website = .ruledOut) :
    outturn d sent posted software website = .ruledOut := by
  have aux (x y : Finding) : (x.and software).and (y.and website) = .ruledOut := by
    rcases h with h | h <;> rw [h] <;> cases x <;> cases y <;> first | rfl | cases software <;> rfl
  exact aux _ _

end UKLaw.Legislation.WelshSchoolFunding
