import UKLaw.Interpretation.Periods

/-! Legal timing and the additional coroner-consent condition in 2013 anaw 5.
The model does not decide whether an underlying act is otherwise lawful. -/
namespace UKLaw.Legislation.WelshConsent2013

open Std.Time

structure Dates where
  assent : PlainDate
  made : PlainDate
  first : PlainDate
  second : PlainDate
deriving Repr, DecidableEq

/-- Section 21(2) restricts the day of commencement. Making the order
before this day is distinct from bringing a provision into force early. -/
def earliest (assent : PlainDate) : PlainDate :=
  (Interpretation.Periods.lastDayBeginningWith assent 24).addDays 1

def noEarlier (day first : PlainDate) : Bool := compare day first != .lt

inductive Scope where
  | immediate
  | first
  | second
  | split
  | coronerSection13
  | codeApproval
  | unknown
deriving Repr, DecidableEq

/-- Sections 14 and 15 require more specific addresses. Section 21(5)
permits different purposes to have different start days. -/
def sectionScope (n : Nat) (makingRegulations : Bool) : Scope :=
  if [1, 2, 21, 22].contains n then .immediate
  else if [7, 8, 9].contains n then if makingRegulations then .first else .second
  else if n == 20 then .first
  else if [3, 4, 5, 6, 10, 11, 12, 13, 16, 17, 18, 19].contains n then .second
  else if n == 14 || n == 15 then .split
  else .unknown

def section14 (sub : Nat) (paragraph : Option String) : Scope :=
  match sub, paragraph with
  | 3, some "b" => .coronerSection13
  | 3, some "a" => .second
  | 3, none => .split
  | 1, none | 2, none | 2, some "a" | 2, some "b" => .second
  | _, _ => .unknown

def section15 (sub : Nat) (paragraph : Option String) : Scope :=
  match sub, paragraph with
  | 4, some "e" => .codeApproval
  | 4, none => .split
  | 4, some p => if ["a", "b", "c", "d"].contains p then .first else .unknown
  | 2, some p => if ["a", "b", "c"].contains p then .first else .unknown
  | 3, some p => if ["a", "b", "c", "d", "e", "f"].contains p then .first else .unknown
  | 1, none | 2, none | 3, none | 5, none => .first
  | _, _ => .unknown

/-- A later hypothetical order under section 21 must independently
satisfy the two-year limit and, for section 14(3)(b), the UK trigger.
A prospective insertion supplies no established UK commencement date. -/
def meetsTimeLimits (assent : PlainDate) (scope : Scope) (proposed : PlainDate)
    (uk43 : Option PlainDate) : Bool :=
  let ageOK := noEarlier proposed (earliest assent)
  match scope with
  | .first | .second | .codeApproval => ageOK
  | .coronerSection13 => uk43.any (noEarlier proposed) && ageOK
  | _ => false

/-- Only the 2015 order as made. Its two express exclusions have no
appointment even if the separate condition later becomes satisfied. -/
def order2015 (dates : Dates) : Scope → Option PlainDate
  | .first => some dates.first
  | .second => some dates.second
  | _ => none

def start (dates : Dates) (scope : Scope) (uk43 : Option PlainDate) : Option PlainDate :=
  if scope == .immediate then some dates.assent
  else (order2015 dates scope).filter (fun d => meetsTimeLimits dates.assent scope d uk43)

theorem noUKTriggerNoPermission (assent proposed : PlainDate) :
    meetsTimeLimits assent .coronerSection13 proposed none = false := by
  rfl

theorem externalStartAloneInsufficient (dates : Dates) (uk43 : Option PlainDate) :
    start dates .coronerSection13 uk43 = none := by
  simp [start, order2015]

theorem separateCodeExclusion (dates : Dates) (uk43 : Option PlainDate) :
    start dates .codeApproval uk43 = none := by
  simp [start, order2015]

inductive Authority where
  | sectionThree | sectionThirteen
deriving Repr, DecidableEq

inductive ConsentQuestion where
  | outsideAct
  | dayNotEstablished
  | beforeStart
  | factsUnresolved
  | conditionNotTriggered
  | priorConsentNeeded
  | priorConsentShown
deriving Repr, DecidableEq

/-- Section 14 only. The inputs describe acts for or under a coroner,
knowledge or reason to believe the statutory possibility in s.14(2),
and evidence of prior consent. No outcome grants a general permission. -/
def coronerCondition (dates : Dates) (onDay : PlainDate) (basis : Authority)
    (forCoroner : Bool) (knowsOrHasReason priorConsent : Option Bool) : ConsentQuestion :=
  if forCoroner then .outsideAct
  else
    let route := section14 3 (some (if basis == .sectionThree then "a" else "b"))
    match start dates route none with
    | none => .dayNotEstablished
    | some d =>
      if !noEarlier onDay d then .beforeStart
      else match knowsOrHasReason, priorConsent with
      | none, _ | some true, none => .factsUnresolved
      | some false, _ => .conditionNotTriggered
      | some true, some false => .priorConsentNeeded
      | some true, some true => .priorConsentShown

theorem section13NotAssumed (dates : Dates) (onDay : PlainDate) (facts consent : Option Bool) :
    coronerCondition dates onDay .sectionThirteen false facts consent = .dayNotEstablished := by
  simp [coronerCondition, section14, externalStartAloneInsufficient]

/-- Literal matching of the words directed to be replaced, separate from
the question whether editors applied the instruction. -/
def matchesTarget (quoted target : String) : Bool := quoted == target

end UKLaw.Legislation.WelshConsent2013
