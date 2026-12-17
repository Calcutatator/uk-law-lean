import UKLaw.Interpretation.PrimaryInventory

open Std.Time UKLaw.Interpretation.PrimaryInventory

abbrev Events := PlainDate × PlainDate

/-- Only the original preambles supply passage and approval. The absence
    of a matching witness leaves the date open even if CLML has metadata. -/
private def agreed : Option Events → Option Events → Option Events
  | some en, some cy =>
    if en == cy && compare en.1 en.2 != .gt then some en else none
  | _, _ => none

private def differs (answer : Option Events) (metadata : Option PlainDate) : Option Bool :=
  answer.bind fun dates => metadata.map fun d => d != dates.2

private theorem missingWelsh (en : Option Events) : agreed en none = none := by
  cases en <;> rfl

private theorem missingEnglish (cy : Option Events) : agreed none cy = none := by rfl

private theorem conflict (en cy : Events) (h : (en == cy) = false) :
    agreed (some en) (some cy) = none := by simp [agreed, h]

example : routeName (registeredRoute "mwa/2011/1" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2010, 12, 7, by decide +kernel⟩, ⟨2011, 2, 9, by decide +kernel⟩)) (some (⟨2010, 12, 7, by decide +kernel⟩, ⟨2011, 2, 9, by decide +kernel⟩)) = (some (⟨2010, 12, 7, by decide +kernel⟩, ⟨2011, 2, 9, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 2, 21, by decide +kernel⟩), (some ⟨2011, 2, 21, by decide +kernel⟩), (some ⟨2011, 2, 21, by decide +kernel⟩), none, (some ⟨2011, 2, 21, by decide +kernel⟩)].map (differs (some (⟨2010, 12, 7, by decide +kernel⟩, ⟨2011, 2, 9, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel

example : routeName (registeredRoute "mwa/2011/2" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2011, 1, 18, by decide +kernel⟩, ⟨2011, 3, 16, by decide +kernel⟩)) (some (⟨2011, 1, 18, by decide +kernel⟩, ⟨2011, 3, 16, by decide +kernel⟩)) = (some (⟨2011, 1, 18, by decide +kernel⟩, ⟨2011, 3, 16, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 3, 23, by decide +kernel⟩), (some ⟨2011, 3, 23, by decide +kernel⟩), (some ⟨2011, 3, 23, by decide +kernel⟩), none, (some ⟨2011, 3, 23, by decide +kernel⟩)].map (differs (some (⟨2011, 1, 18, by decide +kernel⟩, ⟨2011, 3, 16, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel

example : routeName (registeredRoute "mwa/2011/3" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2011, 2, 16, by decide +kernel⟩, ⟨2011, 4, 7, by decide +kernel⟩)) (some (⟨2011, 2, 16, by decide +kernel⟩, ⟨2011, 4, 7, by decide +kernel⟩)) = (some (⟨2011, 2, 16, by decide +kernel⟩, ⟨2011, 4, 7, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 4, 14, by decide +kernel⟩), (some ⟨2011, 4, 14, by decide +kernel⟩), (some ⟨2011, 4, 14, by decide +kernel⟩), none, (some ⟨2011, 4, 14, by decide +kernel⟩)].map (differs (some (⟨2011, 2, 16, by decide +kernel⟩, ⟨2011, 4, 7, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel

example : routeName (registeredRoute "mwa/2011/4" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2011, 3, 15, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) (some (⟨2011, 3, 15, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) = (some (⟨2011, 3, 15, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), none, (some ⟨2011, 5, 17, by decide +kernel⟩)].map (differs (some (⟨2011, 3, 15, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel

example : routeName (registeredRoute "mwa/2011/5" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) = (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), none, (some ⟨2011, 5, 17, by decide +kernel⟩)].map (differs (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel

example : routeName (registeredRoute "mwa/2011/6" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) = (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), none, (some ⟨2011, 5, 17, by decide +kernel⟩)].map (differs (some (⟨2011, 3, 22, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel

example : routeName (registeredRoute "mwa/2011/7" true .unverified .unverified) =
    "interpretation_act_1978_section_23b" := by decide +kernel
example : agreed (some (⟨2011, 3, 29, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) (some (⟨2011, 3, 29, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) = (some (⟨2011, 3, 29, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩)) := by decide +kernel
example : [(some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), (some ⟨2011, 5, 17, by decide +kernel⟩), none, (some ⟨2011, 5, 17, by decide +kernel⟩)].map (differs (some (⟨2011, 3, 29, by decide +kernel⟩, ⟨2011, 5, 10, by decide +kernel⟩))) =
    [some true, some true, some true, none, some true] := by decide +kernel
