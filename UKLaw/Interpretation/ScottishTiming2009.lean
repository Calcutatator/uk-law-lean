import UKLaw.Interpretation.ScottishTiming2010

namespace UKLaw.Interpretation.ScottishTiming2009

open Std.Time ScottishTiming2010

/-- Enacted body sections. Section addresses use subsection zero, except for
five sections with different commencement rules within the same section. -/
def sectionCount (act : Nat) : Nat :=
  [0,6,10,15,5,12,97,26,3,62,3,2,100][act]?.getD 0

def splitSize (act sectionNo : Nat) : Nat :=
  match act, sectionNo with
  | 1, 1 | 4, 4 | 9, 17 => 3
  | 5, 6 | 9, 1 => 4
  | _, _ => 0

def units (act : Nat) : List (Nat × Nat) :=
  (List.range (sectionCount act)).flatMap fun i =>
    match splitSize act (i + 1) with
    | 0 => [(i + 1, 0)]
    | n => (List.range n).map fun j => (i + 1, j + 1)

/-- References count the commencement clauses in their printed order
within each Act. Zero means the 1999 Order default. For asp 1 only,
four denotes the two-part introduction under s.5(1) and (3). -/
def authority (act n k : Nat) : Nat :=
  match act with
  | 1 =>
    if n == 1 && (k == 1 || k == 3) then 4
    else if n == 3 then 2 else if n >= 4 then 1 else 3
  | 2 => 0
  | 3 => if n == 15 then 0 else 1
  | 4 => if n == 5 || (n == 4 && k == 1) then 0 else 1
  | 5 =>
    if n <= 3 then 1
    else if n == 6 && k >= 3 then 3
    else if n == 8 then 4 else 2
  | 6 => if [3,4,5,6,55,71,94,95,97].contains n then 0 else 1
  | 7 => if n >= 24 then 1 else 2
  | 8 => if n == 3 then 0 else 1
  | 9 =>
    if (n == 1 && k == 4) || (n == 17 && k == 3) ||
       [58,59,60,62].contains n then 0 else 1
  | 10 => if n == 3 then 1 else 2
  | 11 => 1
  | 12 =>
    if n == 100 || n == 96 then 0
    else if n == 70 then 3
    else if [27,28,29,30,31,32,56].contains n then 2 else 1
  | _ => 0

/-- Exact order and multiplicity, plus each body's reference to the rule
specific to that section or subsection. -/
def verifies (act count : Nat) (available : List Nat) (bands : List Band) : Bool :=
  1 ≤ act && act ≤ 12 && sectionCount act == count &&
    bands.all (fun b => b.count > 0 && available.contains b.reference &&
      b.units.all (fun u => authority act u.1 u.2 == b.reference)) &&
    bands.flatMap Band.units == units act

/-- Scottish Parliamentary Pensions Act s.5(3). Reject a missing
corresponding day. The computed first day follows the containing month. -/
def pensionsRest (assent : PlainDate) : Option PlainDate :=
  let six := assent.addMonthsClip 6
  let next := six.addMonthsClip 1
  if six.day == assent.day then some (PlainDate.ofYearMonthDayClip next.year next.month 1) else none

def pensionsSlice (assent : PlainDate) (introducesNamedRule : Finding) : Option PlainDate :=
  match introducesNamedRule with
  | .established => some assent
  | .ruledOut => pensionsRest assent
  | .unverified => none

/-- S.5(2) restricts who can move the motion in the interval. This checks
only that restriction, with a known effective date for the remaining rules. -/
def moverRestriction (day : PlainDate) (member : Finding) : Finding :=
  if compare day (⟨2009, 2, 25, by decide⟩ : PlainDate) == .lt then .ruledOut
  else if compare day (⟨2009, 9, 1, by decide⟩ : PlainDate) == .lt then member else .established

theorem noDateForUnknownSlice (assent : PlainDate) :
    pensionsSlice assent .unverified = none := rfl

/-- Health Boards Act s.6(2). The caller must establish the specified
event. A revocation after a roll-out cannot satisfy limb (a). -/
inductive PilotEvent where
  | revocation (day : PlainDate) (beforeRollOut : Finding)
  | rejectedQuestion (put : PlainDate)
  | unknown
deriving DecidableEq, Repr

def trigger : PilotEvent → Option PlainDate
  | .revocation day .established => some day
  | .rejectedQuestion day => some (day.addDays 1)
  | _ => none

inductive BoardArea where
  | fife | dumfriesAndGalloway | other | unknown
deriving DecidableEq, Repr

/-- SSI 2009/242 art.2 and SSI 2013/364 art.3(3) name the same areas. -/
def pilotArea : BoardArea → Finding
  | .fife | .dumfriesAndGalloway => .established
  | .other => .ruledOut
  | .unknown => .unverified

/-- SSI 2013/364 art.3(1) continues only these limbs of section 1.
No conclusion on other powers or independent appointments. -/
def savedByRevocation (area : BoardArea) (subsection : Nat) : Finding :=
  if [1,2,3,4,5,7].contains subsection then pilotArea area else .ruledOut

theorem earlierRollOutBlocksTrigger (day : PlainDate) :
    trigger (.revocation day .ruledOut) = none := rfl

theorem unknownRollOutCannotGiveExactStart (day : PlainDate) :
    trigger (.revocation day .unverified) = none := rfl

theorem noExtensionToOtherAreas (n : Nat) :
    savedByRevocation .other n = .ruledOut := by
  simp [savedByRevocation, pilotArea]

/-- Climate Change Act s.26(1), under s.100(3), subject to the 2009 text.
"laterDay" assumes affirmative evidence of a specified later day.
The effective-order alternative assumes no later day is specified. -/
inductive Designation where
  | noLaterDay (operative : PlainDate)
  | laterDay (operative specified : PlainDate)
  | unresolved
deriving DecidableEq, Repr

def advisoryDay : Designation → Option PlainDate
  | .noLaterDay operative => some operative
  | .laterDay operative specified =>
      if compare operative specified == .lt then some specified else none
  | .unresolved => none

theorem designationRequired :
    advisoryDay .unresolved = none := rfl

/-- The eighteen-month limit concerns the day appointed for ss.44–52,
not the date an order is made. It supplies no automatic start. -/
def climateLatest : PlainDate :=
  (⟨2009,8,4,by decide⟩ : PlainDate).addMonthsClip 18

def climateLimit (n : Nat) (appointment : Option PlainDate) : Finding :=
  if n < 44 || n > 52 then .unverified else
  match appointment with
  | none => .unverified
  | some d => if compare d climateLatest == .gt then .ruledOut else .established

theorem limitCannotSupplyAppointment (n : Nat) : climateLimit n none = .unverified := by
  simp [climateLimit]

/-- Enumerate substitutions at all occurrences, including overlaps.
References in parentheses, words and commas are separate tokens.
This intentionally does not model layout and spaces. -/
def placements (oldText newText : List String) : List String → List (List String)
  | [] => []
  | x :: xs =>
    let later := (placements oldText newText xs).map (x :: ·)
    if oldText.isPrefixOf (x :: xs) then
      (newText ++ (x :: xs).drop oldText.length) :: later
    else later

def substituteOnce (body oldText newText : List String) : Option (List String) :=
  if oldText.isEmpty then none else
    match placements oldText newText body with
    | [result] => some result
    | _ => none

/-- 2009 asp 7 ss.19(2) and 18(2), both amending 2004 asp 4 s.19(3). -/
def firstEducationEdit (body : List String) : Option (List String) :=
  substituteOnce body ["or","(d)","(ii)","or","(iii)"]
    [",","(d)","(ii)","or","(iii)","or","(g)"]

def secondEducationEdit (body : List String) : Option (List String) :=
  substituteOnce body ["(d)","(ii)"] ["(d)","(ia)",",","(ii)"]

/-- SSI 2010/277 art.2(3) orders the two substitutions on a single day.
This assumes a source fragment extracted from the target subsection. -/
def educationEdits (body : List String) : Option (List String) :=
  (firstEducationEdit body).bind secondEducationEdit

theorem firstFailureStopsEdits (body : List String) (h : firstEducationEdit body = none) :
    educationEdits body = none := by simp [educationEdits, h]

/-- SSI 2010/115 art.2. Restrict application to offences committed on or
after the appointed day. The date of the proceedings is no substitute. -/
def offenceDay (committed : Option PlainDate) : Finding :=
  match committed with
  | none => .unverified
  | some day =>
    if compare day (⟨2010,3,24,by decide⟩ : PlainDate) == .lt then .ruledOut else .established

/-- Plain dates do not capture the precedence between s.19(2) and s.18(2).
A missing priority determination is therefore not interchangeable with evidence
that the edits take effect in the order required by SSI 2010/277. -/
def checkedEdits (priority : Finding) (body : List String) : Option (List String) :=
  match priority with
  | .established => educationEdits body
  | _ => none

theorem unknownPriorityBlocksEdits (body : List String) : checkedEdits .unverified body = none := rfl

/-- Original body addresses for which a Ministerial appointment is
directed. Contingent events in Acts 5 and 12 are separate routes. -/
def requiresOrder (act ref : Nat) : Bool :=
  match act with
  | 4 | 6 | 8 | 9 | 12 => ref == 1
  | 5 => ref == 1 || ref == 4
  | 7 | 10 => ref == 2
  | _ => false

/-- Which appointment directions have been located for a unit. Even a
named direction concerns a provision as it stands at the relevant time.
No conclusion on the survival of the original text follows. -/
inductive Direction where
  | named (day : PlainDate)
  | remainder (day : PlainDate)
  | staged (first last : PlainDate)
  | pilotOnly (day : PlainDate)
  | purposeOnly (day : PlainDate)
  | untraced
deriving DecidableEq, Repr

private def flood (n : Nat) : Direction :=
  let first : PlainDate := ⟨2009,11,26,by decide⟩
  let second : PlainDate := ⟨2010,12,24,by decide⟩
  let last : PlainDate := ⟨2011,6,1,by decide⟩
  if n == 79 then .staged first last
  else if n == 82 || n == 96 then .staged first second
  else if n == 60 then .named ⟨2010,11,29,by decide⟩
  else if n == 59 then .named last
  else if [56,57,58,61,65,66,67,68,69,70].contains n then .named second
  else if (1 ≤ n && n ≤ 2) || (7 ≤ n && n ≤ 41) || (43 ≤ n && n ≤ 54) ||
      (72 ≤ n && n ≤ 78) || (80 ≤ n && n ≤ 83) || (91 ≤ n && n ≤ 93) then .named first
  else .untraced

private def climate (n : Nat) : Direction :=
  let first : PlainDate := ⟨2009,10,31,by decide⟩
  if n == 99 then .purposeOnly first
  else if (1 ≤ n && n ≤ 24) || n == 26 || (33 ≤ n && n ≤ 43) ||
      (53 ≤ n && n ≤ 55) || (57 ≤ n && n ≤ 62) || (74 ≤ n && n ≤ 95) ||
      n == 97 || n == 98 then .named first
  else if (63 ≤ n && n ≤ 69) || (71 ≤ n && n ≤ 73) then .named ⟨2010,4,1,by decide⟩
  else if 44 ≤ n && n ≤ 52 then .named ⟨2011,1,1,by decide⟩
  else .untraced

/-- Only use this over units filtered through requiresOrder. The dates
for staged sections bound the reviewed directions, without claiming that
all purposes started together. In Act 7 the two edits have a further
same-day priority rule. Act 8 has a separate application condition. -/
private def direction (act n : Nat) : Direction :=
  match act with
  | 4 => .named ⟨2009,6,17,by decide⟩
  | 5 => if n ≤ 3 then .pilotOnly ⟨2009,6,24,by decide⟩ else .untraced
  | 6 => flood n
  | 7 =>
    let first : PlainDate := ⟨2010,4,2,by decide⟩
    let last : PlainDate := ⟨2010,11,14,by decide⟩
    if n == 1 then .staged first last
    else if [12,16,20].contains n then .named first
    else if n == 23 then .named last
    else .remainder last
  | 8 => .remainder ⟨2010,3,24,by decide⟩
  | 9 =>
    let first : PlainDate := ⟨2010,12,1,by decide⟩
    let last : PlainDate := ⟨2013,12,16,by decide⟩
    if n == 53 then .staged first last
    else if n == 52 then .named last
    else .remainder first
  | 10 => .remainder ⟨2010,4,30,by decide⟩
  | 12 => climate n
  | _ => .untraced

def directions (act : Nat) : List (Nat × Nat × Direction) :=
  ((units act).filter fun u => requiresOrder act (authority act u.1 u.2)).map
    fun u => (u.1, u.2, direction act u.1)

end UKLaw.Interpretation.ScottishTiming2009
