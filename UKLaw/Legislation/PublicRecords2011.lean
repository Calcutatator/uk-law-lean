import UKLaw.Core

namespace UKLaw.Legislation.PublicRecords2011
open Std.Time

/- Scottish public records, at the end of a civil day. Inputs describe the authority,
   its records and the applicable plan at that time. The Keeper's assessments are facts
   to establish independently. No deemed approval or fixed statutory filing date. -/
def assent : PlainDate := ⟨2011, 4, 20, by decide +kernel⟩
def power : PlainDate := assent.addDays 1
def correction : PlainDate := ⟨2012, 2, 23, by decide +kernel⟩
def first : PlainDate := ⟨2012, 2, 24, by decide +kernel⟩
def remainder : PlainDate := ⟨2013, 1, 1, by decide +kernel⟩
def forum : PlainDate := ⟨2014, 7, 1, by decide +kernel⟩
def dissolution : PlainDate := ⟨2021, 6, 28, by decide +kernel⟩

def reached (day since : PlainDate) : Bool := compare day since != .lt

inductive Duty where
  | outsideScope | unresolved | required | permitted
deriving DecidableEq, Repr

def obligation (active : Bool) (applies : Finding) : Duty :=
  if !active then .outsideScope else
    match applies with
    | .established => .required
    | .ruledOut => .outsideScope
    | .unverified => .unresolved

/-- Sections 1(4), 8(1) start before the authority's own s.1(1) obligation.
    The input to authorityDuty must resolve the Schedule in force on that day. -/
def keeperGuidance (day : PlainDate) : Duty := obligation (reached day first) .established
def initialModel := keeperGuidance
def authorityDuty (day : PlainDate) (scheduled : Finding) : Duty :=
  obligation (reached day remainder) scheduled

theorem uncertainListing (d : PlainDate) (h : reached d remainder = true) :
    authorityDuty d .unverified = .unresolved := by simp [authorityDuty, obligation, h]

theorem staggered :
    correction.addDays 1 = first ∧ keeperGuidance correction = .outsideScope ∧
    keeperGuidance first = .required ∧ initialModel first = .required ∧
    authorityDuty first .established = .outsideScope ∧
    authorityDuty remainder .established = .required := by decide +kernel

/-- Section 3. Creation and receipt routes each require the connection with
    the authority's functions. Delegation can occur without a contract. -/
structure RecordEvidence where
  linkedToFunctions : Finding
  createdByOrForAuthority : Finding
  createdByOrForDelegate : Finding
  otherCreatorAndReceivedByAuthorityOrDelegate : Finding

def publicRecord (r : RecordEvidence) : Finding :=
  r.linkedToFunctions.and ((r.createdByOrForAuthority.or r.createdByOrForDelegate).or
    r.otherCreatorAndReceivedByAuthorityOrDelegate)

theorem delegatedRecords (a b : Finding) :
    publicRecord ⟨.established, a, .established, b⟩ = .established := by
  cases a <;> cases b <;> rfl

/-- Sections 1(6), 8(2) and 8(5). These are prerequisites for a proposed
    publication, not evidence that the Keeper has issued it. -/
inductive Publication where
  | guidance | initialPlan | revisedPlan
deriving DecidableEq

def publicationStart : Publication → PlainDate
  | .revisedPlan => remainder
  | _ => first

structure Consultation (α : Type) where
  authority : α → Prop
  keeperConsidersAffected : α → Prop
  otherPersonConsideredAppropriate : α → Prop
  consultedOnDraft : α → Prop
  regardToResponses : Prop

def Consultation.ready {α : Type} (c : Consultation α) (stage : Publication) : Prop :=
  (∀ a, c.authority a → (stage = .initialPlan ∨ c.keeperConsidersAffected a) →
    c.consultedOnDraft a) ∧
  (∀ a, c.otherPersonConsideredAppropriate a → c.consultedOnDraft a) ∧ c.regardToResponses

theorem initialRequiresEveryAuthority {α : Type} (c : Consultation α)
    (h : c.ready .initialPlan) (a : α) (listed : c.authority a) : c.consultedOnDraft a :=
  h.1 a listed (Or.inl rfl)

theorem initialConsultationSufficesForSameDraftInputs {α : Type} (c : Consultation α)
    (h : c.ready .initialPlan) (stage : Publication) : c.ready stage :=
  ⟨fun a listed _ => initialRequiresEveryAuthority c h a listed, h.2⟩

theorem guidanceTestIsWeaker :
    ∃ c : Consultation Unit, c.ready .guidance ∧ ¬ c.ready .initialPlan := by
  let c : Consultation Unit := ⟨fun _ => True, fun _ => False, fun _ => False, fun _ => False, True⟩
  exact ⟨c, by simp [Consultation.ready, c]⟩

/-- Sections 1(1)-(3), 1(7), 8(3). A single person may have both roles.
    Regard to guidance does not require verbatim adoption of a model. -/
structure Preparation where
  properArrangements : Finding
  managerIdentified : Finding
  sameComplianceOfficer : Finding
  complianceOfficerIdentified : Finding
  procedures : Finding
  security : Finding
  archivingAndDisposal : Finding
  consideredGuidance : Finding
  consideredModel : Finding

def preparation (p : Preparation) : Finding :=
  let officers := p.managerIdentified.and (p.sameComplianceOfficer.or p.complianceOfficerIdentified)
  let controls := (p.procedures.and p.security).and p.archivingAndDisposal
  ((p.properArrangements.and officers).and controls).and
    (p.consideredGuidance.and p.consideredModel)

def managementAfterAgreement (hasAgreedPlan conforms : Finding) : Finding :=
  match hasAgreedPlan with
  | .established => conforms
  | _ => .unverified

/-- Sections 4(1), (2), (7) and (8). This tests the deadline only, for a
    qualifying submission in the prescribed form and manner. Outstanding means
    positively known unsubmitted through the end of the observation day. -/
inductive Submission where
  | unconfirmed | outstanding | filed (onDay : PlainDate)
deriving DecidableEq, Repr

inductive Timing where
  | notEngaged | unknown | timeRemaining | late | timely
deriving DecidableEq, Repr

def deadline (today : PlainDate) (listed : Finding) (due : Option PlainDate)
    (submission : Submission) : Timing :=
  match authorityDuty today listed, due, submission with
  | .outsideScope, _, _ => .notEngaged
  | .required, some limit, .outstanding =>
      if reached today limit then .late else .timeRemaining
  | .required, some limit, .filed d =>
      if !reached today d then .unknown
      else if reached limit d then .timely else .late
  | _, _, _ => .unknown

theorem noDateNoLateness (day : PlainDate) (listed : Finding) (s : Submission) :
    deadline day listed none s ≠ .late := by
  unfold deadline
  cases authorityDuty day listed <;> simp

theorem onDeadline (d : PlainDate) (h : reached d remainder = true) :
    deadline d .established (some d) (.filed d) = .timely := by
  have self : reached d d = true := by simp [reached, Std.ReflOrd.compare_self]
  simp [deadline, authorityDuty, obligation, h, self]

/-- Sections 4(3)-(8). Necessary conditions for an actual decision on receipt.
    The Keeper decides adequacy. A contemplated return requires notice and
    opportunity even if the eventual decision is to agree. -/
structure Decision where
  consideredGuidanceAndModel : Prop
  consideredAuthorityAndRecords : Prop
  consideredRepresentations : Prop
  consideredReturn : Prop
  notifiedPossibilityAndReasons : Prop
  gaveOpportunity : Prop
  foundInadequate : Prop
  statedReturnReasons : Prop

def Decision.conditions (d : Decision) (returned : Bool) : Prop :=
  d.consideredGuidanceAndModel ∧ d.consideredAuthorityAndRecords ∧ d.consideredRepresentations ∧
  (d.consideredReturn → d.notifiedPossibilityAndReasons ∧ d.gaveOpportunity) ∧
  (returned = true → d.consideredReturn ∧ d.foundInadequate ∧ d.statedReturnReasons)

theorem returnNeedsOpportunity (d : Decision) (h : d.conditions true) :
    d.notifiedPossibilityAndReasons ∧ d.gaveOpportunity :=
  h.2.2.2.1 (h.2.2.2.2 rfl).1

theorem reconsiderationStillNeedsNotice (d : Decision) (h : d.conditions false)
    (thought : d.consideredReturn) : d.notifiedPossibilityAndReasons :=
  (h.2.2.2.1 thought).1

/-- Sections 1(8) and (9). The group route presupposes two or more authorities.
    A direction creates a duty without separate agreement. -/
def arrangement (eligible : Finding) (required agreed : Finding) : Duty :=
  match eligible, required, agreed with
  | .ruledOut, _, _ => .outsideScope
  | .established, .established, _ => .required
  | .established, .ruledOut, .established => .permitted
  | .established, .ruledOut, .ruledOut => .outsideScope
  | _, _, _ => .unresolved

def commonPlan (count : Nat) (required agreed : Finding) : Duty :=
  if count < 2 then .outsideScope else arrangement .established required agreed

/-- A special s.1(8A) route for the Mental Welfare Commission and public records
    created in exercising National Confidential Forum functions before dissolution.
    No inference about other records can be drawn from this route alone. -/
inductive ForumBasis where
  | none | original | continuing
deriving DecidableEq, Repr

def forumBasis (d : PlainDate) : ForumBasis :=
  if reached d dissolution then .continuing else if reached d forum then .original else .none

def specialSeparatePlan (day : PlainDate) (commission formerForumRecords : Finding) : Duty :=
  obligation (forumBasis day != .none) (commission.and formerForumRecords)

def separatePlan (day : PlainDate) (special listed required agreed : Finding) : Duty :=
  if !reached day remainder then .outsideScope else
    arrangement listed (special.or required) agreed

def planForFunctions (day : PlainDate) (listed commission formerForumRecords
    required agreed : Finding) : Duty :=
  let special := if forumBasis day == .none then Finding.ruledOut
                 else commission.and formerForumRecords
  separatePlan day special listed required agreed

theorem continuedSpecialDuty (r a : Finding) :
    planForFunctions dissolution .established .established .established r a = .required := by
  cases r <;> rfl

theorem noAutomaticCommonDuty (n : Nat) :
    commonPlan (n + 2) .ruledOut .established = .permitted := by
  unfold commonPlan
  split
  · omega
  · rfl

theorem specialOverridesDiscretion (d : PlainDate) (r a : Finding)
    (started : reached d remainder = true) :
    separatePlan d .established .established r a = .required := by
  cases r <;> simp [separatePlan, started, Finding.or, arrangement]

theorem survivesDissolution :
    specialSeparatePlan forum .established .established = .required ∧
    specialSeparatePlan dissolution .established .established = .required ∧
    specialSeparatePlan dissolution .established .unverified = .unresolved ∧
    commonPlan 1 .established .established = .outsideScope := by decide +kernel

end UKLaw.Legislation.PublicRecords2011
