import UKLaw.Core

/-! Bournemouth Borough Council Act 2010 and Manchester City Council Act 2010.
Sections 3 and 4. A statutory start, the continued force of a local resolution
and the application of Schedule 4 of the 1982 Act are distinct questions. -/
namespace UKLaw.Legislation.StreetTrading2010

open Std.Time

def assent : PlainDate := ⟨2010, 4, 8, by decide⟩
def reorganisation : PlainDate := ⟨2019, 4, 1, by decide⟩
def reviewed : PlainDate := ⟨2026, 12, 11, by decide⟩

inductive Act where
  | bournemouth | manchester
deriving DecidableEq, Repr

inductive Area where
  | oldBournemouth | christchurch | poole | manchester | elsewhere
deriving DecidableEq, Repr

inductive Council where
  | bournemouth | bcp | manchester
deriving DecidableEq, Repr

/-- SI 2018/648 arts.3–4 and SI 2008/2867 reg.3(3). -/
def council (a : Act) (d : PlainDate) : Council :=
  match a with
  | .manchester => .manchester
  | .bournemouth => if compare d reorganisation == .lt then .bournemouth else .bcp

/-- Reg.3(4). Only the former area can continue by this route.
Later extensions by other authorities or enactments are outside this model. -/
def originalArea : Act → Area → Bool
  | .bournemouth, .oldBournemouth | .manchester, .manchester => true
  | _, _ => false

/-- The basis immediately before reorganisation must be established.
Reg.3(4) preserves the old area. Reg.3(5)(a) deems a resolution to be
the successor's where application depended only on that resolution. -/
structure Continuity where
  appliedImmediatelyBefore : Finding
  byResolutionAlone : Finding
  noDisplacingProvision : Finding
deriving DecidableEq, Repr

def carried (area : Area) (c : Continuity) : Finding :=
  if originalArea .bournemouth area then
    c.appliedImmediatelyBefore.and (c.byResolutionAlone.and c.noDisplacingProvision)
  else .ruledOut

inductive RecordKind where
  | adoption | streetDesignation | licenceOrConsent
deriving DecidableEq, Repr

/-- For one candidate resolution on the queried day. A different question
from the date it was voted on, or the day specified for Schedule 4. -/
structure Record where
  kind : RecordKind
  madeBy : Council
  validForArea : Finding
  remainsInForce : Finding
  scheduleDay : Option PlainDate
deriving DecidableEq, Repr

def qualified (a : Act) (area : Area) (day : PlainDate) (c : Continuity) (r : Record) : Finding :=
  if r.kind != .adoption || !originalArea a area then .ruledOut
  else
    let maker := if r.madeBy = council a day then Finding.established
      else if r.madeBy = .bournemouth && council a day = .bcp then carried area c
      else Finding.ruledOut
    maker.and (r.validForArea.and r.remainsInForce)

/-- Section 3 of the 1982 Act specifies a separate day for Schedule 4.
A later resolution designating a street under paragraph 2 is a different act. -/
def scheduleReached (day : PlainDate) : Option PlainDate → Finding
  | none => .unverified
  | some start => if compare day start == .lt then .ruledOut else .established

/-- An empty or entirely negative record set rules out the condition only
where completeness is established. One qualifying record suffices. -/
def anyRecord (test : Record → Finding) (complete : Bool) : List Record → Finding
  | [] => if complete then .ruledOut else .unverified
  | r :: rs => (test r).or (anyRecord test complete rs)

structure Review where
  act : Act
  area : Area
  day : PlainDate
  transfer : Continuity
  records : List Record
  complete : Bool
  localActOtherwiseOperative : Finding
deriving DecidableEq, Repr

inductive Result where
  | beforeCommencement | beyondReview | outsideOriginalArea | condition (value : Finding)
deriving DecidableEq, Repr

def evaluate (q : Review) (requireSchedule : Bool) : Result :=
  if compare q.day assent == .lt then .beforeCommencement
  else if compare q.day reviewed == .gt then .beyondReview
  else if !originalArea q.act q.area then .outsideOriginalArea
  else
    let test := fun r =>
      let valid := qualified q.act q.area q.day q.transfer r
      if requireSchedule then valid.and (scheduleReached q.day r.scheduleDay) else valid
    .condition (q.localActOtherwiseOperative.and (anyRecord test q.complete q.records))

def application (q : Review) := evaluate q false
def modification (q : Review) := evaluate q true

/-- S.4(2), service limb only. A positive answer concerns inclusion in
the definition subject to Sch.4 para.1(2), never a licensing decision. -/
structure Service where
  suppliedOrOffered : Finding
  inStreet : Finding
  forGainOrReward : Finding
  noExclusion : Finding
deriving DecidableEq, Repr

def serviceLimb (q : Review) (s : Service) : Result :=
  match modification q with
  | .condition h => .condition (h.and (s.suppliedOrOffered.and
      (s.inStreet.and (s.forGainOrReward.and s.noExclusion))))
  | other => other

/-- The documents report adoption but supply no authenticated resolution
covering the review day. They cannot populate a complete register. -/
def evidenceAtReview (a : Act) : Review :=
  ⟨a, if a = .bournemouth then .oldBournemouth else .manchester, reviewed,
   ⟨.unverified, .unverified, .unverified⟩, [], false, .unverified⟩

theorem noAutomaticExpansion (c : Continuity) :
    carried .christchurch c = .ruledOut ∧ carried .poole c = .ruledOut := by
  constructor <;> rfl

theorem transferRequiresPriorApplication (c : Continuity)
    (h : carried .oldBournemouth c = .established) :
    c.appliedImmediatelyBefore = .established := by
  cases e : c.appliedImmediatelyBefore <;> simp [carried, originalArea, e, Finding.and] at h ⊢
  split at h <;> contradiction

theorem designationInsufficient (a : Act) (area : Area) (day : PlainDate) (c : Continuity) (r : Record) :
    qualified a area day c {r with kind := .streetDesignation} = .ruledOut := by rfl

theorem existential (test : Record → Finding) (r : Record) (rs : List Record) (complete : Bool)
    (h : test r = .established) : anyRecord test complete (r :: rs) = .established := by
  simp [anyRecord, h, Finding.or]

theorem incompleteCannotRuleOut (test : Record → Finding) (rs : List Record) :
    anyRecord test false rs ≠ .ruledOut := by
  induction rs with
  | nil => simp [anyRecord]
  | cons r rs ih =>
    rw [anyRecord]
    cases e : anyRecord test false rs <;> cases test r <;> simp_all [Finding.or]

theorem reviewOpen (a : Act) :
    application (evidenceAtReview a) = .condition .unverified ∧
    modification (evidenceAtReview a) = .condition .unverified := by
  cases a <;> decide +kernel

end UKLaw.Legislation.StreetTrading2010
