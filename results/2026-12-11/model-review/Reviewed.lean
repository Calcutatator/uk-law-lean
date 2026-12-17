namespace UKAudit

def leapYear (year : Nat) : Bool :=
  year % 400 == 0 || (year % 4 == 0 && year % 100 != 0)

def maxDays (month : Nat) : Nat :=
  if month == 2 then 29
  else if month == 4 || month == 6 || month == 9 || month == 11 then 30
  else if 1 ≤ month && month ≤ 12 then 31 else 0

def validCalendarDay (day month : Nat) (year : Option Nat) : Bool :=
  let bound := match year with
    | none => maxDays month
    | some y => if month == 2 && !leapYear y then 28 else maxDays month
  (match year with | none => true | some y => y > 0) && 1 ≤ day && day ≤ bound

def repeatedAtStart (words : List String) : Bool :=
  match words with
  | first :: second :: _ => first == second
  | _ => false

def repeatedPairAtStart (words : List String) : Bool :=
  match words with
  | first :: second :: third :: fourth :: _ => first == third && second == fourth
  | _ => false

def designationCount (labels : List String) (label : String) : Nat :=
  (labels.filter (· == label)).length

structure Day where
  year : Nat
  month : Nat
  day : Nat

def Day.valid (d : Day) : Bool := validCalendarDay d.day d.month (some d.year)

def Day.ordinal (d : Day) : Nat := d.year * 10000 + d.month * 100 + d.day

inductive TextCheck where
  | calendar (day month : Nat) (year : Option Nat)
  | repeatedWord (words : List String)
  | repeatedPair (words : List String)
  | beforeRecordedDate (deadline recorded : Day)

def TextCheck.isLead : TextCheck → Bool
  | .calendar day month year => !validCalendarDay day month year
  | .repeatedWord words => repeatedAtStart words
  | .repeatedPair words => repeatedPairAtStart words
  | .beforeRecordedDate deadline recorded => deadline.valid && recorded.valid && deadline.ordinal < recorded.ordinal

def removedBefore (eventDate reviewDate : Nat) : Bool :=
  eventDate ≤ reviewDate

end UKAudit

open UKAudit

namespace ScotlandRentArrearsContinuationLink
def published : String := "2020 (No.2)"
def taggedTarget : String := "ukcm/2020/2"
def printedTarget : String := "asp/2020/10"
theorem checked : published = "2020 (No.2)" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end ScotlandRentArrearsContinuationLink

namespace ScotlandRentArrearsDefinitionLink
def published : String := "2020 (No.2)"
def taggedTarget : String := "ukcm/2020/2"
def printedTarget : String := "asp/2020/10"
theorem checked : published = "2020 (No.2)" ∧ taggedTarget ≠ printedTarget := by decide +kernel
end ScotlandRentArrearsDefinitionLink
