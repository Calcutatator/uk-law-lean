import UKLaw.Interpretation.ProvisionLifecycle

/-! Initial appointments under Marine and Coastal Access Act 2009 s.324.
    Inputs represent original addresses still open after the direct-clause reading.
    This does not decide the territorial extent or subsequent effect of a provision. -/
namespace UKLaw.Legislation.MarineAppointments2009
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

inductive Subject
  | body (n : Nat) (limb : String)
  | schedule (n paragraph subparagraph : Nat)
deriving DecidableEq, Repr

inductive Step
  | first | april | january | transfer | october | fisheries | licensing | zone
deriving DecidableEq, Repr

def Step.day : Step → PlainDate
  | .first => ⟨2010, 1, 12, by decide⟩
  | .april | .transfer => ⟨2010, 4, 1, by decide⟩
  | .october => ⟨2010, 10, 1, by decide⟩
  | .january => ⟨2011, 1, 1, by decide⟩
  | .fisheries => ⟨2011, 4, 1, by decide⟩
  | .licensing => ⟨2011, 4, 6, by decide⟩
  | .zone => ⟨2014, 3, 31, by decide⟩

/-- Year, SI number, operative article. -/
def Step.authority : Step → Nat × Nat × Nat
  | .first => (2009, 3345, 2)
  | .april => (2010, 298, 2)
  | .january => (2010, 298, 3)
  | .transfer => (2010, 907, 2)
  | .october => (2010, 2195, 3)
  | .fisheries => (2011, 556, 2)
  | .licensing => (2011, 556, 3)
  | .zone => (2013, 3055, 2)

inductive Route
  | exactDay (s : Step)
  | byDay (s : Step)
  | held
deriving DecidableEq, Repr

open Route

/-- The order of 2009 covers only named parts of the migratory fisheries
    provisions. SI 2010/298 art.3 brings the remainder into force a year later. -/
def migratory : Subject → Route
  | .body 217 "3" | .body 217 "4" | .body 223 "2" | .body 223 "6"
  | .body 233 "2" => byDay .first
  | .body n _ =>
    if [217,218,219,223,233].contains n then byDay .january else byDay .first
  | .schedule 16 p s =>
    if [12,13,15].contains p ∨ (18 ≤ p ∧ p ≤ 26) ∨ (p = 3 ∧ s = 3) ∨
       (p = 14 ∧ s = 2) ∨ (p = 16 ∧ [2,3,5,6,9].contains s) ∨
       (p = 17 ∧ [2,4,5].contains s) then byDay .first
    else byDay .january
  | _ => held

/-- The direct power provisions in s.324(1)(c) can predate an order.
    A later full appointment can supply a bound even without a unique first day. -/
def body (n : Nat) (limb : String) : Route :=
  if (n = 12 ∧ ["","5","5/c"].contains limb) ∨
      (n = 75 ∧ ["","1"].contains limb) ∨
      (n = 158 ∧ ["","6","6/d"].contains limb) then held
  else if (1 ≤ n ∧ n ≤ 3) ∨ [24,26,27,28,31,42,235,237,238,239,243,244,311,312,313].contains n ∨
      (245 ≤ n ∧ n ≤ 262) ∨ (264 ≤ n ∧ n ≤ 292) then exactDay .first
  else if (14 ≤ n ∧ n ≤ 22) ∨ (32 ≤ n ∧ n ≤ 40) ∨ n = 43 ∨
      (194 ≤ n ∧ n ≤ 214) ∨ (293 ≤ n ∧ n ≤ 295) ∨ n = 315 then byDay .first
  else if 215 ≤ n ∧ n ≤ 233 then migratory (.body n limb)
  else if (9 ≤ n ∧ n ≤ 13) ∨ [23,25,29,30,234].contains n then exactDay .april
  else if 4 ≤ n ∧ n ≤ 7 then exactDay .transfer
  else if n = 8 then byDay .transfer
  else if [150,165,174,177,179,181,182].contains n ∨ (n = 176 ∧ limb = "1") then exactDay .october
  else if n = 151 ∨ n = 180 then byDay .october
  else if [159,160,166,168,184,186].contains n ∨ (n = 176 ∧ limb = "") then byDay .fisheries
  else if (153 ≤ n ∧ n ≤ 173) ∨ [175,176,178,183,185].contains n then exactDay .fisheries
  else if [236,240,241,242,263].contains n then exactDay .licensing
  else if (65 ≤ n ∧ n ≤ 115) ∨ n = 314 then byDay .licensing
  else if n = 41 then byDay .zone
  else held

def route : Subject → Route
  | .body n limb => body n limb
  | .schedule 2 _ _ | .schedule 17 _ _ | .schedule 18 _ _ => exactDay .first
  | .schedule 1 _ _ | .schedule 3 _ _ | .schedule 4 6 _ | .schedule 15 _ _
  | .schedule 21 _ _ => byDay .first
  | .schedule 4 _ _ => byDay .zone
  | .schedule 8 7 _ | .schedule 8 8 _ => byDay .april
  | .schedule 7 _ _ | .schedule 8 _ _ | .schedule 9 _ _ => byDay .licensing
  | .schedule 14 p _ =>
    if [9,12,13,14,15,19].contains p then exactDay .october else byDay .fisheries
  | .schedule 16 p s => migratory (.schedule 16 p s)
  | _ => held

def assess (cutoff : PlainDate) : Route → StartReading
  | .exactDay s => readStart cutoff .insidePublishedExtent [s.day] []
  | .byDay s => readStart cutoff .insidePublishedExtent [] [s.day]
  | .held => .noWholeAuthorityLocated

theorem upperBoundOnly (step : Step) :
    assess step.day (.byDay step) = .fullyStartedBy step.day :=
  aRemainderSuppliesAnUpperBound step.day

theorem twoDifferentAccountsDates :
    route (.body 176 "1") = .exactDay .october ∧
    route (.body 176 "2") = .exactDay .fisheries ∧
    route (.body 176 "") = .byDay .fisheries := by decide +kernel

theorem secondPartNeedsArticleThree :
    Step.january.authority = (2010, 298, 3) ∧ Step.january.authority ≠ Step.april.authority ∧
    Step.january.day ≠ Step.april.day := by decide +kernel

theorem partialRepealDoesNotDateSection321 (limb : String) :
    route (.body 321 limb) = .held := by simp [route, body]

theorem restrictedWelshEvidence :
    route (.body 187 "") = .held ∧ route (.schedule 22 0 0) = .held := by decide +kernel

end UKLaw.Legislation.MarineAppointments2009
