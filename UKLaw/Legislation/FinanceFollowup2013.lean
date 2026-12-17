import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Legislation.FinanceTiming2013

/-! Finance Act 2013. Source commencement is distinct from the period in
which the resulting change has effect. The Schedule 45 model concerns UK
residence as a whole for a supplied tax year, before split-year treatment. -/
namespace UKLaw.Legislation.FinanceFollowup2013

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def assent : PlainDate := ⟨2013,7,17,by decide⟩
def april : PlainDate := ⟨2013,4,6,by decide⟩
def video : PlainDate := ⟨2014,4,1,by decide⟩
def electronic : PlainDate := ⟨2013,10,31,by decide⟩
def autumn : PlainDate := ⟨2013,9,1,by decide⟩
def january : PlainDate := ⟨2014,1,1,by decide⟩
def february : PlainDate := ⟨2014,2,1,by decide⟩
def television : PlainDate := ⟨2013,7,19,by decide⟩
def reserve := StartReading.noWholeAuthorityLocated

/-- Only originally enacted addresses are in this domain. Zero indicates
the parent. A bounded group need not start uniformly. -/
def sectionStart (n sub : Nat) : StartReading :=
  if n == 0 || n > 236 then reserve
  else if n == 86 then .wholeStarted ⟨1993,3,20,by decide⟩
  else if n == 8 then .wholeStarted april
  else if n == 52 then
    if sub == 0 || sub == 6 then reserve
    else if sub == 2 then .wholeStarted ⟨2015,4,6,by decide⟩
    else if sub ≤ 9 then .wholeStarted april else .wholeStarted assent
  else if n == 219 && sub ≤ 1 then reserve
  else if n == 36 then .fullyStartedBy (if sub == 1 then television else video)
  else if n == 14 then .fullyStartedBy electronic
  else if n == 55 || n == 66 then .fullyStartedBy autumn
  else if [77,182,203].contains n then .fullyStartedBy january
  else if n == 192 then reserve
  else if [25,38,43,46,47,50,79,175,179,180,181,190,191,200,201,202,220,221,229].contains n then
    .fullyStartedBy assent
  else .wholeStarted assent

def scheduleStart (n p : Nat) : StartReading :=
  if n == 0 || n > 51 then reserve
  else if n == 2 && (p == 0 || p == 31) then .fullyStartedBy electronic
  else if n == 9 && (p == 0 || p == 6) then .fullyStartedBy assent
  else if n == 16 then .fullyStartedBy television
  else if n == 17 || n == 18 then .fullyStartedBy video
  else if n == 23 then .fullyStartedBy autumn
  else if n == 29 && (p == 0 || (3 ≤ p && p ≤ 50)) then .fullyStartedBy january
  else if n == 38 && (p == 0 || (2 ≤ p && p ≤ 4)) then reserve
  else if n == 38 && p == 6 then .fullyStartedBy assent
  else if n == 46 && (p == 0 || p == 116) then reserve
  else if [21,30,37,42,47,49].contains n then .fullyStartedBy assent
  else .wholeStarted assent

/-- Schedule 38 para.7(1). The threshold concerns a prescribed accounting
period. It is not exported as an unqualified whole-address start. -/
def fuelAmendments (prescribed : Bool) (start : PlainDate) : Bool :=
  prescribed && !(compare start february).isLT

/-- For section 58 IHTA 1984 only, s.86(5) changes the reference to
abandonment programmes until the commencement of Part 4 of the 1998 Act. -/
inductive Programme where
  | outside | act1987 | act1998
deriving DecidableEq, Repr

def programme (day partFourStart : PlainDate) : Programme :=
  if (compare day ⟨1993,3,20,by decide⟩).isLT then .outside
  else if (compare day partFourStart).isLT then .act1987 else .act1998

/-- Section 86(6) excludes only a charge that would arise solely from this change. -/
def section65Exclusion (ceasesBecauseOfSection86 otherGround : Bool) : Bool :=
  ceasesBecauseOfSection86 && !otherGround

namespace Residence

/-- Finance Act 2020 s.109 as enacted. For the second year the UK status in
2019–20 must already reflect the modification. Qualifying work and foreign
residence are legal findings. Section 109(4) includes both endpoint dates. -/
def emergencyDay (day : PlainDate) (previouslyResident qualifiedReason foreignResident : Bool) : Bool :=
  qualifiedReason && foreignResident &&
  !(compare day ⟨2020,3,1,by decide⟩).isLT && !(compare day ⟨2020,6,1,by decide⟩).isGT &&
  ((compare day ⟨2020,4,6,by decide⟩).isLT || !previouslyResident)

/-- Para.22. The inputs refer to a day with actual UK presence at its end. -/
def transit (arrivedOnlyAsPassenger leavesNextDay substantialUnrelatedActivity : Bool) : Bool :=
  arrivedOnlyAsPassenger && leavesNextDay && !substantialUnrelatedActivity

def exceptional (butForUncontrollableExceptionPreventingDeparture intendsPromptDeparture : Bool) : Bool :=
  butForUncontrollableExceptionPreventingDeparture && intendsPromptDeparture

/-- Aggregated distinct days, after any s.109 exclusions. The exceptional
and transit categories are disjoint here. Day visits exclude midnights. -/
structure Days where
  midnights : Nat
  passengerTransit : Nat
  exceptionalDays : Nat
  dayVisits : Nat
deriving DecidableEq, Repr

def ordinaryDays (d : Days) : Nat :=
  d.midnights - d.passengerTransit - min 60 d.exceptionalDays

theorem afterSixty (d : Days) (h : 60 ≤ d.exceptionalDays) :
    ordinaryDays d = d.midnights - d.passengerTransit - 60 := by
  simp [ordinaryDays, Nat.min_eq_left h]

/-- Paragraphs 31–38. Family status is supplied after paragraph 33. A work
day uses more than three hours subject to paragraph 36. The country tie
compares end-of-day presence, independently of paragraph 22 deductions. -/
structure Ties where
  family : Bool
  accommodation : Bool
  workDays : Nat
  priorNinetyWithoutDeeming : Bool
  priorNinetyWithDeeming : Bool
  greatestOtherMidnights : Nat
deriving DecidableEq, Repr

/-- Para.34. Availability includes intervening gaps shorter than 16 days
under para.34(2). The caller has already joined those intervals. -/
def accommodation (available nights : Nat) (closeRelative : Bool) : Bool :=
  available ≥ 91 && nights ≥ (if closeRelative then 16 else 1)

def ninety (last earlier : Nat) : Bool := last > 90 || earlier > 90

def tieCount (d : Days) (t : Ties) (recent gate : Bool) : Nat :=
  (if t.family then 1 else 0) + (if t.accommodation then 1 else 0) +
  (if t.workDays ≥ 40 then 1 else 0) +
  (if (if gate then t.priorNinetyWithoutDeeming else t.priorNinetyWithDeeming) then 1 else 0) +
  (if recent && d.midnights ≥ t.greatestOtherMidnights then 1 else 0)

/-- Para.23(5) prevents using previously deemed excess day visits to
satisfy the three-tie gate. Only visits after the first thirty count. -/
def countedDays (d : Days) (t : Ties) (recent : Bool) : Nat :=
  ordinaryDays d + (if recent && tieCount d t recent true ≥ 3 then d.dayVisits - 30 else 0)

theorem newcomer (d : Days) (t : Ties) : countedDays d t false = ordinaryDays d := by
  simp [countedDays]

/-- Paragraph 8. Witness a continuous qualifying 91-day period while P has
this UK home. The overseas limit is checked for each overseas home held
during that period, using its total relevant presence in the tax year. -/
structure Home where
  consecutive : Nat
  insideYear : Nat
  annualPresence : Nat
  foreignAnnualPresence : List Nat

def homeTest (h : Home) : Bool :=
  h.consecutive ≥ 91 && h.insideYear ≥ 30 && h.annualPresence ≥ 30 &&
    h.foreignAnnualPresence.all (· < 30)

/-- Paragraphs 9 and 14. Minutes are net of disregarded days. The caller
has computed the reference days after paragraph 28 and any adjustments. -/
structure Work where
  referenceDays : Nat
  netMinutes : Nat
  significantBreak : Bool
  transportExclusion : Bool
deriving DecidableEq, Repr

def hours (w : Work) : Bool := w.netMinutes ≥ 35 * 60 * max 1 (w.referenceDays / 7)

/-- One candidate 365-day window. UK days, all days and overlap days
are work days of more than three hours in the relevant place. -/
def ukWork (w : Work) (uk allDays overlap : Nat) : Bool :=
  hours w && !w.significantBreak && !w.transportExclusion &&
  4 * uk > 3 * allDays && overlap > 0

def overseasWork (w : Work) (overThreeHoursUK : Nat) (d : Days) : Bool :=
  hours w && !w.significantBreak && !w.transportExclusion &&
  overThreeHoursUK < 31 && ordinaryDays d < 91

/-- Paragraph 20. The whole months after the month of death are zero for
a death on or after 1 March. Round the reduction, not the result. -/
def band (threshold months : Nat) : Nat :=
  threshold - (threshold * months + 6) / 12

def sufficient (recent died : Bool) (days ties months : Nat) : Bool :=
  let m := if died then months else 0
  if days > band 120 m then ties ≥ (if recent then 1 else 2)
  else if days > band 90 m then ties ≥ (if recent then 2 else 3)
  else if days > band 45 m then ties ≥ (if recent then 3 else 4)
  else recent && (died || days > 15) && ties ≥ 4

/-- Death-specific findings under paragraphs 10, 15 and 16 require facts
about previous split years and prior automatic tests. They are conditional
inputs and cannot apply when no death is recorded. -/
structure Death where
  months : Nat
  ukFourth : Bool
  overseasFourthHistory : Bool
  overseasFifth : Bool

structure Facts where
  recent : Bool
  days : Days
  ties : Ties
  homes : List Home
  anyUKWorkWindow : Bool
  overseas : Work
  ukDaysOverThreeHours : Nat
  death : Option Death

inductive Outcome where
  | automaticOverseas | automaticUK | enoughTies | insufficientTies
deriving DecidableEq, Repr

/-- Paragraphs 3–19. The overseas work test expressly ignores deemed
days. The other threshold tests use the count including any deemed days. -/
def decideYear (f : Facts) : Outcome :=
  let n := countedDays f.days f.ties f.recent
  let died := f.death.isSome
  let uk := n ≥ 183 || f.homes.any homeTest || f.anyUKWorkWindow ||
    f.death.any (·.ukFourth)
  let away := (f.recent && n < 16 && !died) || (!f.recent && n < 46) ||
    overseasWork f.overseas f.ukDaysOverThreeHours f.days ||
    f.death.any (fun d => (d.overseasFourthHistory && n < 46) || d.overseasFifth)
  if away then .automaticOverseas
  else if uk then .automaticUK
  else if sufficient f.recent died n (tieCount f.days f.ties f.recent false)
    ((f.death.map (·.months)).getD 0) then .enoughTies else .insufficientTies

def resident (f : Facts) : Bool := match decideYear f with
  | .automaticUK | .enoughTies => true
  | _ => false

theorem overseasPriority (f : Facts) (h : overseasWork f.overseas f.ukDaysOverThreeHours f.days = true) :
    decideYear f = .automaticOverseas := by
  simp [decideYear, h]

end Residence
end UKLaw.Legislation.FinanceFollowup2013
