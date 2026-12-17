import UKLaw.Interpretation.ProvisionLifecycle

/-! Environment Act 2021 section 146(3)–(5). Extent and application
are separate. The scope of each amendment must be identified from the Act,
including the extent of the amended or repealed provisions. -/
namespace UKLaw.Legislation.EnvironmentAmendments2021

open UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionLifecycle

inductive Area where
  | uk | greatBritain | englandWalesNI | englandWales | northernIreland
deriving Repr, DecidableEq

def Area.includes : Area → Territory → Bool
  | .uk, _ => true
  | .greatBritain, t => t != .northernIreland
  | .englandWalesNI, t => t != .scotland
  | .englandWales, t => t == .england || t == .wales
  | .northernIreland, t => t == .northernIreland

/-- Use the section introducing a Schedule only where s.146 specifies
the same scope for both. Numbers refer to the 2021 Act. -/
def express (sectionNo : Nat) : Option Area :=
  if [50, 51, 52, 53, 63, 74, 75, 76, 77, 89, 93].contains sectionNo then some .uk
  else if [54, 55].contains sectionNo then some .englandWalesNI
  else if [60, 66, 68, 73, 84, 90].contains sectionNo then some .englandWales
  else if [71, 91].contains sectionNo then some .northernIreland
  else if sectionNo == 92 then some .greatBritain
  else none

/-- A nonempty, fully reviewed list is required to exclude the entire
address. Any part reaching the territory prevents exclusion of the whole.
Inclusion of one part does not establish full coverage or commencement. -/
def allOutside (t : Territory) (targets : List (Option Area)) : Bool :=
  !targets.isEmpty && targets.all (fun a => a.any (fun region => !region.includes t))

def excluded (sectionNo : Nat) (t : Territory) (complete : Finding)
    (targets : List (Option Area)) : Bool :=
  match express sectionNo with
  | some region => !region.includes t
  | none => 50 ≤ sectionNo && sectionNo ≤ 97 &&
      complete == .established && allOutside t targets

/-- Only confirmed exclusions change the historical assessment in this
pass. A date for one part cannot override a statutory territorial limit. -/
def adjust (sectionNo : Nat) (t : Territory) (complete : Finding)
    (targets : List (Option Area)) (prior : StartReading) : StartReading :=
  if excluded sectionNo t complete targets then .outsidePublishedExtent else prior

theorem express_controls (n : Nat) (a : Area) (h : express n = some a)
    (t : Territory) (f : Finding) (xs : List (Option Area)) :
    excluded n t f xs = !a.includes t := by simp [excluded, h]

theorem incomplete (n : Nat) (h : express n = none) (t : Territory)
    (xs : List (Option Area)) (prior : StartReading) :
    adjust n t .unverified xs prior = prior := by simp [adjust, excluded, h]

theorem every_target_excluded (n : Nat) (t : Territory) (h : express n = none)
    (xs : List (Option Area)) (f : Finding) (ex : excluded n t f xs = true) :
    f = .established ∧ xs ≠ [] ∧ ∀ x ∈ xs, ∃ a, x = some a ∧ a.includes t = false := by
  simp [excluded, h, allOutside, List.all_eq_true] at ex
  obtain ⟨⟨⟨_, _⟩, rfl⟩, hxs, rest⟩ := ex
  refine ⟨rfl, hxs, ?_⟩
  intro x hx
  specialize rest x hx
  cases x <;> simp_all

theorem mixed_parent (n : Nat) (t : Territory) (h : express n = none)
    (xs : List (Option Area)) (f : Finding) (a : Area) (member : some a ∈ xs)
    (inside : a.includes t = true) (prior : StartReading) :
    adjust n t f xs prior = prior := by
  unfold adjust
  split
  · rename_i ex
    obtain ⟨b, hb, no⟩ := (every_target_excluded n t h xs f ex).2.2 _ member
    cases hb
    simp [inside] at no
  · rfl

example : excluded 56 .scotland .established [some .englandWalesNI] = true ∧
    excluded 56 .wales .established [some .englandWalesNI] = false := by decide +kernel
example : excluded 63 .northernIreland .established [some .greatBritain] = false ∧
    excluded 86 .scotland .established [some .englandWales, none] = false := by decide +kernel

end UKLaw.Legislation.EnvironmentAmendments2021
