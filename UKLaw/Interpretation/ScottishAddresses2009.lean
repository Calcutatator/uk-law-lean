import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.ScottishTiming2009

namespace UKLaw.Interpretation.ScottishAddresses2009

open Std.Time ProvisionLifecycle ScottishTiming2009

/-- A zero subdivision stands for the enclosing address. A zero Schedule
number stands for the sole, unnumbered Schedule. Only the original addresses
identified by the reader are inputs. Letters a to i are encoded as 1 to 9. -/
inductive Subject where
  | body (n sub letter : Nat)
  | schedule (n paragraph : Nat)
deriving DecidableEq, Repr

/-- An appointed remainder cannot fix an earlier start of a constituent
provision. Whole coverage by a date is weaker than an exact date. -/
inductive Reading where
  | implicitAssent
  | direct (day : PlainDate)
  | byDay (day : PlainDate)
  | limited
  | contingent
  | missing
deriving DecidableEq, Repr

def evaluate (cutoff assent : PlainDate) : Reading → StartReading
  | .implicitAssent => readStart cutoff .insidePublishedExtent [assent] []
  | .direct d => readStart cutoff .insidePublishedExtent [d] []
  | .byDay d => readStart cutoff .insidePublishedExtent [] [d]
  | .limited | .contingent | .missing => .noWholeAuthorityLocated

theorem noDateForPartial (cutoff assent : PlainDate) :
    evaluate cutoff assent .limited = .noWholeAuthorityLocated := rfl

theorem noDateForContingency (cutoff assent : PlainDate) :
    evaluate cutoff assent .contingent = .noWholeAuthorityLocated := rfl

private def pensions (assent : PlainDate) (early mixed : Bool) : Reading :=
  if early then .direct assent else
  match pensionsRest assent with
  | none => .missing
  | some d => if mixed then .byDay d else .direct d

private def floodFirst : PlainDate := ⟨2009,11,26,by decide⟩
private def floodNov : PlainDate := ⟨2010,11,29,by decide⟩
private def floodDec : PlainDate := ⟨2010,12,24,by decide⟩
private def floodLast : PlainDate := ⟨2011,6,1,by decide⟩

private def floodBody (n sub letter : Nat) : Reading :=
  if authority 6 n sub == 0 then .implicitAssent
  else if n == 79 then
    if sub == 0 || (sub == 2 && letter == 0) then .byDay floodLast
    else if sub != 2 || letter ≤ 4 then .direct floodFirst
    else if letter == 8 then .direct floodLast else .direct floodDec
  else if n == 82 then
    if sub == 0 || (sub == 2 && letter == 0) then .byDay floodDec
    else if sub == 1 || letter == 6 then .direct floodFirst else .direct floodDec
  else if n == 96 then .byDay floodDec
  else if n == 60 then .direct floodNov
  else if n == 59 then .direct floodLast
  else if [56,57,58,61,65,66,67,68,69,70].contains n then .direct floodDec
  else if (1 ≤ n && n ≤ 2) || (7 ≤ n && n ≤ 41) || (43 ≤ n && n ≤ 54) ||
      (72 ≤ n && n ≤ 78) || (80 ≤ n && n ≤ 83) || (91 ≤ n && n ≤ 93) then .direct floodFirst
  else .missing

private def ninthBody (n sub letter : Nat) : Reading :=
  let first : PlainDate := ⟨2010,12,1,by decide⟩
  let last : PlainDate := ⟨2013,12,16,by decide⟩
  if authority 9 n sub == 0 then .implicitAssent
  else if n == 52 then .direct last
  else if n == 53 && (sub == 0 || (sub == 2 && letter == 0)) then .byDay last
  else if n == 53 && sub == 2 && 1 ≤ letter && letter ≤ 4 then .direct last
  else .byDay first

private def climateBody (assent : PlainDate) (n : Nat) : Reading :=
  match authority 12 n 0 with
  | 0 => .implicitAssent
  | 2 => .contingent
  | 3 => .direct (assent.addDays 1)
  | _ =>
    if n == 25 then .missing
    else if n == 99 then .limited
    else if 44 ≤ n && n ≤ 52 then .direct ⟨2011,1,1,by decide⟩
    else if 63 ≤ n && n ≤ 73 then .direct ⟨2010,4,1,by decide⟩
    else .direct ⟨2009,10,31,by decide⟩

private def bodyRule (act : Nat) (assent : PlainDate) (n sub letter : Nat) : Reading :=
  match act with
  | 1 => pensions assent (3 ≤ n) (n == 1 && sub != 2)
  | 2 => .implicitAssent
  | 3 => if n == 15 then .implicitAssent else .direct (assent.addMonthsClip 6)
  | 4 =>
    if authority 4 n sub == 0 then .implicitAssent
    else if n == 4 && sub == 0 then .byDay ⟨2009,6,17,by decide⟩
    else .direct ⟨2009,6,17,by decide⟩
  | 5 =>
    if n ≤ 3 then .limited
    else if n == 8 then .missing
    else if n == 6 && sub != 1 && sub != 2 then .contingent
    else .direct assent
  | 6 => floodBody n sub letter
  | 7 =>
    if n ≥ 24 then .direct assent
    else if (n == 1 && sub == 5) || [12,16,20].contains n then .direct ⟨2010,4,2,by decide⟩
    else if n == 23 then .direct ⟨2010,11,14,by decide⟩
    else .byDay ⟨2010,11,14,by decide⟩
  | 8 => if n == 3 then .implicitAssent else .limited
  | 9 => ninthBody n sub letter
  | 10 => if n == 3 then .direct assent else .byDay ⟨2010,4,30,by decide⟩
  | 11 => .direct (assent.addDays 1)
  | 12 => climateBody assent n
  | _ => .missing

private def scheduleRule (act : Nat) (assent : PlainDate) (n p : Nat) : Reading :=
  match act with
  | 1 =>
    let early := (n == 1 && [4,8,9,10,11].contains p) || (n == 3 && [1,4,9].contains p)
    pensions assent early (p == 0 && n != 2)
  | 2 => .implicitAssent
  | 3 => .direct (assent.addMonthsClip 6)
  | 5 => if p == 1 then .direct ⟨2010,1,8,by decide⟩ else .missing
  | 6 =>
    if n == 1 then .direct floodFirst
    else if n == 2 then
      if p == 13 || p == 14 then .direct floodNov else .byDay floodDec
    else if n == 3 then
      if [2,7,14].contains p then .direct floodFirst else .byDay floodDec
    else .missing
  | 9 => .byDay ⟨2010,12,1,by decide⟩
  | 10 => .byDay ⟨2010,4,30,by decide⟩
  | 12 =>
    if n == 2 && [1,2,7].contains p then .direct ⟨2009,10,31,by decide⟩
    else .missing
  | _ => .missing

def select (act : Nat) (assent : PlainDate) : Subject → Reading
  | .body n sub letter =>
    if n == 0 || n > sectionCount act then .missing else bodyRule act assent n sub letter
  | .schedule n p => scheduleRule act assent n p

theorem pilotAreaCannotGiveWhole (a : PlainDate) :
    select 5 a (.body 2 0 0) = .limited := by rfl

theorem deadlineDoesNotResolveDesignation (a : PlainDate) :
    select 12 a (.body 27 0 0) = .contingent := by rfl

theorem introducedTableHasNoAutomaticStart (a : PlainDate) :
    select 6 a (.schedule 4 0) = .missing := by rfl

theorem orderForFirstParagraphCannotDateWhole (a : PlainDate) :
    select 5 a (.schedule 0 0) = .missing := by rfl

end UKLaw.Interpretation.ScottishAddresses2009
