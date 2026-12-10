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
  1 ≤ day && day ≤ bound

def repeatedAtStart (words : List String) : Bool :=
  match words with
  | first :: second :: _ => first == second
  | _ => false

def removedBefore (eventDate reviewDate : Nat) : Bool :=
  eventDate ≤ reviewDate

end UKAudit
