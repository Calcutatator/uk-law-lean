import UKLaw.Legislation.EnterpriseAppointments2013

namespace UKLaw.Legislation.EnterpriseReform2013

open Std.Time Interpretation.AppointedCommencement

/-! ## ERA 1996 s.47B, including the ERRA 2013 s.19 insertion

Each record concerns one act or omission and one alleged detriment in the
reviewed GB regime. The employee and Part X findings are distinct from
worker status and the causal test for s.47B. Worker, employer, contract and
employment have their s.43K extended meanings under s.47B(3). A separate
record is needed for each distinct detriment. No remedy or time bar is decided.
-/
structure Detriment where
  gbApplies : Finding := .unverified
  worker : Finding := .unverified
  employee : Finding := .unverified
  protectedDisclosure : Finding := .unverified
  /-- ERRA s.24(6) concerns the qualifying disclosure's date, even if the
      detriment arose later. This gate only applies to the s.19 insertion. -/
  disclosureOnOrAfter25June2013 : Finding := .unverified
  disclosureGround : Finding := .unverified
  detriment : Finding := .unverified
  /-- Substantive identity with a s.95 dismissal, regardless of unfairness.
  The caller must distinguish a separate earlier detriment. -/
  amountsToPartXDismissal : Finding := .unverified
  act : Finding := .unverified
  deliberateFailure : Finding := .unverified
  byEmployer : Finding := .unverified
  coworkerInCourse : Finding := .unverified
  authorisedAgent : Finding := .unverified
  employerKnewOrApproved : Finding := .unverified
  /-- The employer shows all reasonable steps to prevent that conduct or conduct
  of that description by the other worker. -/
  allReasonableSteps : Finding := .unverified
  /-- Reliance on an employer's statement that this conduct does not contravene the Act. -/
  reliedOnEmployerAssurance : Finding := .unverified
  reasonableReliance : Finding := .unverified
deriving Repr

private def opposite : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

def employeeDismissal (d : Detriment) : Finding :=
  d.employee.and d.amountsToPartXDismissal

private def common (d : Detriment) : Finding :=
  ((((d.gbApplies.and d.worker).and d.protectedDisclosure).and d.disclosureGround).and
    d.detriment).and (d.act.or d.deliberateFailure)

/-- Section 47B(2) excludes the whole section. Rice [2026] UKSC 39 [102]–[114]. -/
private def withinSection (d : Detriment) : Finding :=
  (opposite (employeeDismissal d)).and (common d)

def directEmployer (d : Detriment) : Finding :=
  (withinSection d).and d.byEmployer

/-- SI 2013/1455 art.2(a). The day happens to coincide with the two-month
    deadline for other sections, but s.19 is appointed independently. -/
def disclosureDate : Option PlainDate → Finding
  | none => .unverified
  | some day =>
    if compare day ⟨2013, 6, 25, by decide +kernel⟩ == .lt then .ruledOut else .established

private def withinInsertion (d : Detriment) : Finding :=
  (withinSection d).and d.disclosureOnOrAfter25June2013

def coworkerOrAgent (d : Detriment) : Finding :=
  (withinInsertion d).and (d.coworkerInCourse.or d.authorisedAgent)

/-- Under (1B) and (1C), attribution does not require knowledge or approval. -/
def attributed (d : Detriment) : Finding := coworkerOrAgent d

def personal (d : Detriment) : Finding :=
  (coworkerOrAgent d).and (opposite (d.reliedOnEmployerAssurance.and d.reasonableReliance))

/-- The (1D) defence applies specifically to the co-worker route in (1A)(a).
An independent (1A)(b) basis survives the defence. The personal defence in
(1E) does not remove attribution. -/
def employerViaAttribution (d : Detriment) : Finding :=
  (withinInsertion d).and
    ((d.coworkerInCourse.and (opposite d.allReasonableSteps)).or d.authorisedAgent)

def employer (d : Detriment) : Finding :=
  (directEmployer d).or (employerViaAttribution d)

/-- Historical alternative for comparison only. The Osipov construction of
the employee exclusion, discussed and rejected in Rice [100]–[103]. -/
def rejectedOsipovRoute (d : Detriment) : Finding :=
  ((common d).and d.disclosureOnOrAfter25June2013).and
    (d.coworkerInCourse.or d.authorisedAgent)

theorem earlierDisclosure (d : Detriment)
    (before : d.disclosureOnOrAfter25June2013 = .ruledOut) :
    personal d = .ruledOut ∧ attributed d = .ruledOut ∧
      employerViaAttribution d = .ruledOut ∧ employer d = directEmployer d := by
  have h : withinInsertion d = .ruledOut := by
    unfold withinInsertion
    rw [before]
    cases withinSection d <;> rfl
  unfold employer
  simp only [personal, attributed, employerViaAttribution, coworkerOrAgent, h]
  cases directEmployer d <;> exact ⟨rfl, rfl, rfl, rfl⟩

theorem dismissalExcludesSection (d : Detriment)
    (employee : d.employee = .established)
    (dismissal : d.amountsToPartXDismissal = .established) :
    directEmployer d = .ruledOut ∧ coworkerOrAgent d = .ruledOut ∧
    attributed d = .ruledOut ∧ personal d = .ruledOut ∧
    employerViaAttribution d = .ruledOut ∧ employer d = .ruledOut := by
  simp [employer, directEmployer, employerViaAttribution, personal, attributed,
    coworkerOrAgent, withinInsertion, withinSection, employeeDismissal, employee, dismissal, opposite,
    Finding.and, Finding.or]

theorem knowledgeImmaterial (d : Detriment) (v : Finding) :
    attributed { d with employerKnewOrApproved := v } = attributed d ∧
    employerViaAttribution { d with employerKnewOrApproved := v } =
      employerViaAttribution d := ⟨rfl, rfl⟩

theorem personalDefenceOnly (d : Detriment)
    (relied : d.reliedOnEmployerAssurance = .established)
    (reasonable : d.reasonableReliance = .established) :
    personal d = .ruledOut ∧
    employerViaAttribution d =
      employerViaAttribution { d with reliedOnEmployerAssurance := .ruledOut } := by
  refine ⟨?_, rfl⟩
  unfold personal
  rw [relied, reasonable]
  cases coworkerOrAgent d <;> rfl

theorem stepsDefence (d : Detriment)
    (steps : d.allReasonableSteps = .established)
    (noAgency : d.authorisedAgent = .ruledOut) :
    employerViaAttribution d = .ruledOut := by
  unfold employerViaAttribution
  rw [steps, noAgency]
  cases withinInsertion d <;> cases d.coworkerInCourse <;> rfl

theorem independentAgency (d : Detriment) (v : Finding)
    (agency : d.authorisedAgent = .established) :
    employerViaAttribution { d with allReasonableSteps := v } =
      employerViaAttribution d := by
  simp only [employerViaAttribution, agency]
  change (withinInsertion d).and ((d.coworkerInCourse.and (opposite v)).or .established) = _
  cases d.coworkerInCourse <;> cases v <;> cases d.allReasonableSteps <;> rfl

/-- Assumed predicates for testing the exclusion in the two appeals.
This supplies no factual finding that a protected disclosure occurred. -/
def pleaded : Detriment :=
  { gbApplies := .established, worker := .established, employee := .established,
    protectedDisclosure := .established, disclosureOnOrAfter25June2013 := .established,
    disclosureGround := .established,
    detriment := .established, amountsToPartXDismissal := .established, act := .established,
    byEmployer := .ruledOut, coworkerInCourse := .established, authorisedAgent := .ruledOut }

def distinctHarm : Detriment :=
  { pleaded with amountsToPartXDismissal := .ruledOut }

theorem conjoinedAppeals :
    rejectedOsipovRoute pleaded = .established ∧
    coworkerOrAgent pleaded = .ruledOut ∧ employer pleaded = .ruledOut ∧
    coworkerOrAgent distinctHarm = .established ∧
    coworkerOrAgent { pleaded with employee := .ruledOut } = .established ∧
    coworkerOrAgent { pleaded with employee := .unverified } = .unverified := by decide +kernel

theorem distinctDefences :
    personal distinctHarm = .unverified ∧ employerViaAttribution distinctHarm = .unverified ∧
    employer { distinctHarm with allReasonableSteps := .established } = .ruledOut ∧
    employer { distinctHarm with allReasonableSteps := .established,
                                  authorisedAgent := .established, coworkerInCourse := .ruledOut } = .established ∧
    personal { distinctHarm with reliedOnEmployerAssurance := .ruledOut } = .established ∧
    employer { distinctHarm with allReasonableSteps := .ruledOut, reliedOnEmployerAssurance := .established,
                                  reasonableReliance := .established, employerKnewOrApproved := .ruledOut } = .established ∧
    coworkerOrAgent { distinctHarm with act := .ruledOut, deliberateFailure := .established } = .established ∧
    coworkerOrAgent { distinctHarm with act := .ruledOut, deliberateFailure := .ruledOut } = .ruledOut ∧
    directEmployer { distinctHarm with byEmployer := .established } = .established ∧
    attributed { distinctHarm with gbApplies := .ruledOut } = .ruledOut := by decide +kernel

/-! ## Original competition schedules

Scope at the level of a printed paragraph. No inference about cross-border
activity, later amendments or the territory of the business concerned. -/
inductive Area where
  | uk | gb | ew | scotland | northernIreland
deriving Repr, DecidableEq

def competitionArea (schedule paragraph : Nat) : Option Area :=
  let p := paragraph
  if p == 0 then none
  else if schedule == 6 && p <= 209 then
    if (15 <= p && p <= 44) || (69 <= p && p <= 84) || (101 <= p && p <= 107) then some .gb
    else if (52 <= p && p <= 68) || p == 96 || (108 <= p && p <= 123) ||
        (127 <= p && p <= 139) then some .ew
    else if (9 <= p && p <= 14) || (45 <= p && p <= 51) ||
        (171 <= p && p <= 180) || (192 <= p && p <= 209) then some .scotland
    else if (149 <= p && p <= 170) || (181 <= p && p <= 191) then some .northernIreland
    else some .uk
  else if schedule == 14 && p <= 29 then
    if p <= 7 || (11 <= p && p <= 14) then some .gb
    else if p <= 10 || (20 <= p && p <= 22) then some .ew
    else if p >= 23 then some .northernIreland else some .uk
  else if schedule == 15 && p <= 55 then
    if p ∈ [2,3,7,13,41] then some .gb
    else if (4 <= p && p <= 6) || (47 <= p && p <= 49) then some .ew
    else if p >= 53 then some .northernIreland else some .uk
  else none

/-- SI 2014/416 art.2(1)(e) gives no appointment for the three health
    paragraphs. A later omission cannot supply this missing appointment. -/
def aprilSchedule14 (p : Nat) : Bool :=
  (1 <= p && p <= 19) || (23 <= p && p <= 29)

theorem healthGap (p : Nat) (first : 20 ≤ p) (last : p ≤ 22) :
    aprilSchedule14 p = false ∧ competitionArea 14 p = some .ew := by
  have h : p = 20 ∨ p = 21 ∨ p = 22 := by omega
  rcases h with rfl | rfl | rfl <;> decide +kernel

/-! ## CMA expedition, s.25(5) and Schedule 4A

Each constructor presupposes an identified statutory function in that Part
or Schedule. Numbers refer to the provision conferring that function, not
a provision merely mentioned in the matter. Supply capitalised suffixes.
An unidentified legal basis is represented by none. -/
inductive FunctionSource where
  | mergers (sectionId : String)       -- Enterprise Act 2002 Part 3
  | markets (sectionId : String)       -- Enterprise Act 2002 Part 4
  | cartel (sectionId : String)        -- Enterprise Act 2002 Part 6
  | competition (sectionId : String)   -- Competition Act 1998 Part 1
  | water (sectionId : String)         -- Water Industry Act 1991
  | consumerEnforcement (sectionId : String) -- DMCC Act Part 3
  | unfairTrading                      -- DMCC Act Part 4 Chapter 1
  | unfairTerms (paragraph : String) (sub : Option Nat) -- CRA Schedule 3
  | investigatory (paragraph : String) -- CRA Schedule 5
  | misleading (regulation : String) (sub : Option Nat) -- SI 2008/1276
  | digital (sectionId : String)       -- DMCC Act Part 1
  | other
deriving Repr

private def exceptFor (label : String) (excluded : List String) : Finding :=
  if label.isEmpty then .unverified
  else if label ∈ excluded then .ruledOut else .established

private def specific (label target : String) (sub : Option Nat) (excluded : List Nat) : Finding :=
  if label.isEmpty then .unverified
  else if label != target then .established
  else match sub with
    | none => .unverified
    | some n => if n ∈ excluded then .ruledOut else .established

def scheduled : FunctionSource → Finding
  | .mergers s => exceptFor s ["94B", "106", "116"]
  | .markets s => exceptFor s ["166", "167C", "171", "174E"]
  | .cartel s => exceptFor s ["190A"]
  | .competition s => exceptFor s ["31D", "35C", "38", "40B", "51", "52", "54"]
  | .water s => if s.isEmpty then .unverified else
      if s ∈ ["32", "33", "34", "35"] then .established else .ruledOut
  | .consumerEnforcement s => exceptFor s ["199", "210", "211", "212"]
  | .unfairTrading => .established
  | .unfairTerms p sub => specific p "7" sub [2,3,4,5]
  | .investigatory p => exceptFor p ["16F"]
  | .misleading r sub => specific r "20" sub [2]
  | .digital s => exceptFor s ["60", "67", "91", "114"]
  | .other => .ruledOut

def january : PlainDate := ⟨2025, 1, 1, by decide +kernel⟩
def april : PlainDate := ⟨2025, 4, 6, by decide +kernel⟩

/-- SI 2024/1226 reg.2(5)(b) and SI 2025/272 reg.2(4). -/
def scheduleDay (paragraph : Nat) : Option PlainDate :=
  if paragraph == 0 || paragraph > 11 then none
  else if 7 <= paragraph && paragraph <= 10 then some april else some january

def functionDay : FunctionSource → PlainDate
  | .consumerEnforcement _ | .unfairTrading | .unfairTerms .. | .investigatory _ |
      .misleading .. => april
  | _ => january

def liveFunction (day : PlainDate) : Option FunctionSource → Finding
  | none => if compare day january == .lt then .ruledOut else .unverified
  | some f => if compare day (functionDay f) == .lt then .ruledOut else scheduled f

structure CMAAction where
  day : PlainDate
  /-- The CMA makes a decision or otherwise takes action for this function. -/
  actionForFunction : Finding := .unverified
  source : Option FunctionSource := none
  /-- Any remaining issues of applicability, including transitional rules. -/
  applies : Finding := .unverified
  hadRegardToNeedForExpedition : Finding := .unverified
deriving Repr

def duty (a : CMAAction) : Finding :=
  (liveFunction a.day a.source).and (a.actionForFunction.and a.applies)

/-- An elapsed duration by itself does not establish a failure to have regard. -/
def failureToHaveRegard (a : CMAAction) : Finding :=
  (duty a).and (opposite a.hadRegardToNeedForExpedition)

theorem noFailureWhereConsidered (a : CMAAction)
    (h : a.hadRegardToNeedForExpedition = .established) :
    failureToHaveRegard a = .ruledOut := by
  unfold failureToHaveRegard
  rw [h]
  cases duty a <;> rfl

theorem excludedEvenAfterStart (day : PlainDate) (f : FunctionSource)
    (h : scheduled f = .ruledOut) : liveFunction day (some f) = .ruledOut := by
  simp [liveFunction, h]

end UKLaw.Legislation.EnterpriseReform2013
