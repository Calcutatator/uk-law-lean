import UKLaw.Core

/-!
Health and Social Care (Reform) Act (Northern Ireland) 2009 s.32, Sch.6 para.3.
One printed label identifies two different amendment instructions. Model the
list of bodies in Article 18 and the removal of Article 19 of the 1972 Order.
-/
namespace UKLaw.Legislation.NorthernIrelandNumbering2009

open Std.Time

def appointed : PlainDate := ⟨2009, 4, 1, by decide⟩
def transfer : PlainDate := ⟨2022, 4, 1, by decide⟩
def reviewed : PlainDate := ⟨2026, 12, 11, by decide⟩

structure Instruction where
  number : Nat
  article : Nat
deriving DecidableEq, Repr

def window : List Instruction := [⟨8, 17⟩, ⟨9, 18⟩, ⟨9, 19⟩, ⟨10, 21⟩]

def candidates (entries : List Instruction) (label : Nat) : List Nat :=
  (entries.filter (fun i => i.number == label)).map Instruction.article

def uniqueTarget (entries : List Instruction) (label : Nat) : Option Nat :=
  match candidates entries label with
  | [article] => some article
  | _ => none

theorem ambiguous_label :
    candidates window 9 = [18, 19] ∧ uniqueTarget window 9 = none := by decide

inductive Body where
  | servicesBoard | regionalBoard | localCommissioningGroup | regionalAgency
deriving DecidableEq, Repr

structure TextState where
  schemes : List Body
  jointCommitteeArticle : Bool
deriving DecidableEq, Repr

def previous : TextState := ⟨[.servicesBoard], true⟩

/-- Sch.6 para.3 first (9)(a)–(d), abstracting the Article 18 substitutions
and the added list into their combined effect on the named bodies. -/
def amendSchemes (t : TextState) : TextState :=
  { t with schemes := [.regionalBoard, .localCommissioningGroup, .regionalAgency] }

/-- Sch.6 para.3 second (9) and the separate s.33, Sch.7 repeal each
remove Article 19. Neither is used to infer which label was intended. -/
def removeJoint (t : TextState) : TextState := { t with jointCommitteeArticle := false }

def applyInstruction (t : TextState) (article : Nat) : TextState :=
  if article = 18 then amendSchemes t else if article = 19 then removeJoint t else t

def commenced : TextState := removeJoint ((candidates window 9).foldl applyInstruction previous)

theorem order_independent (t : TextState) :
    applyInstruction (applyInstruction t 18) 19 =
      applyInstruction (applyInstruction t 19) 18 := by rfl

theorem repeal_idempotent (t : TextState) :
    removeJoint (removeJoint t) = removeJoint t := by rfl

theorem taking_only_second_loses_amendment :
    removeJoint (applyInstruction previous 19) ≠ commenced := by decide

/-- 2022 Act Sch.1 para.11 changes the target's list directly. Its
para.242(a) omits different provisions of the 2009 amending Schedule. -/
def transferred (t : TextState) : TextState :=
  { t with schemes := t.schemes.filter (fun b => b != .regionalBoard && b != .localCommissioningGroup) }

theorem reduced_list :
    transferred commenced = ⟨[.regionalAgency], false⟩ := by decide

/-- Only the reviewed NI route. The historical starting state is attested
at 31 March 2009. Do not project it indefinitely backwards or forwards. -/
def atDay (d : PlainDate) : Option TextState :=
  if d = ⟨2009, 3, 31, by decide⟩ then some previous
  else if (compare d appointed).isLT || (compare d reviewed).isGT then none
  else if (compare d transfer).isLT then some commenced else some (transferred commenced)

inductive Scheme where
  | initial | replacement
deriving DecidableEq, Repr

/-- Article 18(1),(4). An initial scheme is mandatory. Replacement
is discretionary unless directed. A negative result means no duty on
this text alone. The authority's deadline is a separate finding. -/
def required (d : PlainDate) (b : Body) (kind : Scheme) (directed : Finding) : Finding :=
  match atDay d with
  | none => .unverified
  | some t =>
    if !t.schemes.contains b then .ruledOut
    else match kind with
      | .initial => .established
      | .replacement => directed

/-- Article 18(5). Failure within the specified period permits the
Ministry to make the scheme. No actual exercise is inferred. -/
def mayMake (d : PlainDate) (b : Body) (kind : Scheme)
    (directed missedSpecifiedPeriod : Finding) : Finding :=
  (required d b kind directed).and missedSpecifiedPeriod

theorem no_direction_no_default (d : PlainDate) (b : Body) (missed : Finding) :
    mayMake d b .replacement .ruledOut missed ≠ .established := by
  unfold mayMake required
  cases atDay d with
  | none => cases missed <;> simp [Finding.and]
  | some t =>
    simp only
    split <;> cases missed <;> decide

theorem direction_alone_insufficient (d : PlainDate) (b : Body) :
    mayMake d b .replacement .established .unverified ≠ .established := by
  unfold mayMake
  cases required d b .replacement .established <;> decide

end UKLaw.Legislation.NorthernIrelandNumbering2009
