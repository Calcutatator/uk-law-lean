import UKLaw.Core

/-!
Damages (Asbestos-related Conditions) (Scotland) Act 2009. Scottish claims only.
The condition and its relationship to asbestos are supplied findings. Neither
a diagnosis nor a damages award is inferred. The ordinary limitation model
covers a single injured person, defender, claim and relevant start per clock.
-/
namespace UKLaw.Legislation.ScottishAsbestos2009

open Std.Time

def assent : PlainDate := ⟨2009, 4, 17, by decide⟩
def appointed : PlainDate := ⟨2009, 6, 17, by decide⟩
def rothwell : PlainDate := ⟨2007, 10, 17, by decide⟩
def review : PlainDate := ⟨2026, 12, 11, by decide⟩

inductive Provision where
  | plaques | thickeningOrAsbestosis | limitation | appointment | deeming | exceptions | titleAndCrown
deriving DecidableEq, Repr

def starts : Provision → PlainDate
  | .appointment | .titleAndCrown => assent
  | _ => appointed

def before (a b : PlainDate) : Bool := (compare a b).isLT
def later (a b : PlainDate) : PlainDate := if before a b then b else a

def inverse : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

inductive Condition where
  | asbestosPlaques | asbestosThickening | asbestosis | other | unresolved
deriving DecidableEq, Repr

structure Injury where
  condition : Condition
  causedImpairment : Finding
  causingImpairment : Finding
deriving DecidableEq, Repr

/-- S.1 has no impairment proviso. S.2(1) requires absence of both past
and present physical impairment caused by the condition. A negative answer
only removes this particular statutory basis for actionable harm. -/
def covered (i : Injury) : Finding :=
  match i.condition with
  | .asbestosPlaques => .established
  | .asbestosThickening | .asbestosis => inverse (i.causedImpairment.or i.causingImpairment)
  | .other => .ruledOut
  | .unresolved => .unverified

inductive Event where
  | absent | occurred (day : PlainDate) | unknown
deriving DecidableEq, Repr

def prior : Event → Finding
  | .absent => .ruledOut
  | .occurred d => if before d appointed then .established else .ruledOut
  | .unknown => .unverified

structure Claim where
  injury : Injury
  sustained : PlainDate
  assessment : PlainDate
  settlement : Event
  determination : Event
  crown : Bool
deriving DecidableEq, Repr

inductive Harm where
  | actionableUnderAct | ordinaryLaw | excludedByFinality | outsideReview | unresolved
deriving DecidableEq, Repr

/-- Ss.1–2 and 4(2)–(3). After commencement the deemed effect extends to
earlier injuries. Settlement can precede proceedings altogether. A later
settlement may independently affect recovery, outside this definition. -/
def harm (c : Claim) : Harm :=
  if before c.assessment appointed || before review c.assessment ||
      before c.assessment c.sustained then .outsideReview
  else match (prior c.settlement).or (prior c.determination) with
    | .established => .excludedByFinality
    | .unverified => .unresolved
    | .ruledOut => match covered c.injury with
      | .established => .actionableUnderAct
      | .ruledOut => .ordinaryLaw
      | .unverified => .unresolved

theorem crown_bound (c : Claim) : harm { c with crown := true } = harm { c with crown := false } := by rfl

theorem plaques_no_impairment_gate (past now : Finding) :
    covered ⟨.asbestosPlaques, past, now⟩ = .established := by rfl

theorem retrospective_effect (c : Claim) (inScope : covered c.injury = .established)
    (afterStart : before c.assessment appointed = false)
    (inWindow : before review c.assessment = false)
    (sustained : before c.assessment c.sustained = false)
    (openClaim : prior c.settlement = .ruledOut)
    (openProceedings : prior c.determination = .ruledOut) :
    harm c = .actionableUnderAct := by
  simp [harm, afterStart, inWindow, sustained, openClaim, openProceedings, Finding.or, inScope]

theorem prior_settlement_blocks_deeming (c : Claim) (h : prior c.settlement = .established) :
    harm c ≠ .actionableUnderAct := by
  simp [harm, h, Finding.or]
  split <;> decide

/-- Ss.1(4), 2(5). This is only the selected delict route. The remaining
requirements include the causal link, any defences and other applicable law.
A failure of this route is not an adjudication under ordinary law. -/
def delictRoute (c : Claim) (duty breach causation otherRequirements : Finding) : Finding :=
  if harm c = .actionableUnderAct then duty.and (breach.and (causation.and otherRequirements))
  else .unverified

theorem harm_insufficient (c : Claim) (d b other : Finding) :
    delictRoute c d b .ruledOut other ≠ .established := by
  unfold delictRoute
  split
  · cases d <;> cases b <;> cases other <;> decide
  · decide

structure Action where
  personalInjuryDamages : Finding
  claimed : List Injury
  commenced : PlainDate
  determination : Event
deriving DecidableEq, Repr

/-- S.3(1) concerns the action, including a mixed damages claim.
For an earlier action determined on the appointed day reserve the meaning
of “by that date”. Do not copy s.4(3)'s separate settlement test here. -/
def ongoing (a : Action) : Finding :=
  if !before a.commenced appointed then .established
  else match a.determination with
    | .absent => .established
    | .unknown => .unverified
    | .occurred d =>
      if before d appointed then .ruledOut
      else if d = appointed then .unverified else .established

def pauseApplies (a : Action) : Finding :=
  a.personalInjuryDamages.and <|
    (a.claimed.foldr (fun i r => (covered i).or r) .ruledOut).and (ongoing a)

theorem mixed_claim (a : Action) (past now : Finding) :
    pauseApplies { a with claimed := ⟨.asbestosPlaques, past, now⟩ :: a.claimed } =
    a.personalInjuryDamages.and (ongoing a) := by
  simp [pauseApplies, covered, Finding.or]
  change a.personalInjuryDamages.and (Finding.established.and (ongoing a)) = _
  cases ongoing a <;> rfl

/-- S.3(2). Work with closed day intervals. Count from the day after the
trigger through the date of commencement of the action, incl. both endpoints
of the statutory omission but only within elapsed time. -/
structure Span where
  first : Int
  last : Int
deriving DecidableEq, Repr

def ordinal (d : PlainDate) := d.toEpochDay.val
def span (a b : PlainDate) : Span := ⟨ordinal a, ordinal b⟩
def pause : Span := span rothwell appointed
def empty : Span := ⟨1, 0⟩
def Span.days (s : Span) := (s.last - s.first + 1).toNat
def Span.intersect (x y : Span) : Span := ⟨max x.first y.first, min x.last y.last⟩

def omittedDays (elapsed holiday disability : Span) : Nat :=
  let a := elapsed.intersect holiday
  let b := elapsed.intersect disability
  a.days + b.days - (a.intersect b).days

theorem same_interval_once (e a : Span) : omittedDays e a a = (e.intersect a).days := by
  simp [omittedDays, Span.intersect]

theorem omission_commutes (e a b : Span) : omittedDays e a b = omittedDays e b a := by
  simp only [omittedDays]
  have swap : ∀ x y : Span, x.intersect y = y.intersect x := by
    intro x y
    simp [Span.intersect, Int.max_comm, Int.min_comm]
  rw [swap (e.intersect a) (e.intersect b), Nat.add_comm]

theorem bounded_omission (e a b : Span) : omittedDays e a b ≤ e.days := by
  simp only [omittedDays, Span.days, Span.intersect]
  omega

theorem before_pause_unaffected (e d : Span) (h : e.last < pause.first) :
    omittedDays e pause d = omittedDays e empty d := by
  simp only [omittedDays, empty, Span.days, Span.intersect]
  omega

theorem full_pause : pause.days = 610 := by decide +kernel

/-- One complete legal-disability interval, or none. Multiple disjoint
periods are reserved. These are periods of legal disability by reason of
nonage or unsoundness of mind as found under the applicable law. -/
inductive Disability where
  | none | period (first last : PlainDate) | unresolved
deriving DecidableEq, Repr

def disabilitySpan : Disability → Option Span
  | .none => some empty
  | .unresolved => none
  | .period a b => if before b a then none else some (span a b)

structure Awareness where
  actualAll : Event
  practicableAll : Event
  legalActionabilityKnown : Finding
deriving DecidableEq, Repr

/-- Snapshot of the facts required for actual or reasonably practicable
awareness. Seriousness assumes an undisputed, enforceable claim. The
identified defender can also be the employer or principal. -/
structure KnowledgeFacts where
  sufficientlySerious : Finding
  attributableAtLeastInPart : Finding
  responsibleDefenderOrPrincipal : Finding
deriving DecidableEq, Repr

def deathKnowledge (k : KnowledgeFacts) : Finding :=
  k.attributableAtLeastInPart.and k.responsibleDefenderOrPrincipal

def injuryKnowledge (k : KnowledgeFacts) : Finding :=
  k.sufficientlySerious.and (deathKnowledge k)

/-- S.17(2)(b) requires all three facts, including sufficient seriousness.
S.18(2)(b) instead requires both attribution facts. The supplied dates are
for *all* applicable facts, including the court's assessment of reasonable
practicability. Use the assignor's dates where s.22(2) applies. -/
def trigger (base : PlainDate) (k : Awareness) : Option PlainDate :=
  match k.actualAll, k.practicableAll with
  | .occurred a, .occurred b => some (later base (if before a b then a else b))
  | .occurred a, .absent | .absent, .occurred a => some (later base a)
  | .occurred a, .unknown | .unknown, .occurred a => if before base a then none else some base
  | _, _ => none

theorem knowledge_of_law_irrelevant (base : PlainDate) (a b : Event) (x y : Finding) :
    trigger base ⟨a,b,x⟩ = trigger base ⟨a,b,y⟩ := by rfl

structure Clock where
  base : PlainDate
  personalKnowledge : Awareness
  assignation : Finding
  assignorKnowledge : Awareness
  disability : Disability
deriving DecidableEq, Repr

def Clock.start (c : Clock) : Option PlainDate :=
  match c.assignation with
  | .established => trigger c.base c.assignorKnowledge
  | .ruledOut => trigger c.base c.personalKnowledge
  | .unverified =>
    let personal := trigger c.base c.personalKnowledge
    if personal = trigger c.base c.assignorKnowledge then personal else none

/-- S.17(2)(a). A continuing act uses the later of cessation and injury.
'absent' here means no continuing act, not an act still in progress. -/
def injuryBase (injury : PlainDate) : Event → Option PlainDate
  | .absent => some injury
  | .occurred ended => some (later injury ended)
  | .unknown => none

/-- S.18(3) only excludes disability of a relative pursuer. -/
def onDeath (death : PlainDate) (relative : Finding) (c : Clock) : Clock :=
  { c with base := death, disability := match relative, c.disability with
    | .ruledOut, _ | _, .none => .none
    | .established, d => d
    | _, _ => .unresolved }

inductive RelativeDefinition where
  | priorProceedings | preMay2006 | transitional | damages2011
deriving DecidableEq, Repr

/-- 2011 Act s.17 and S.S.I. 2011/268 art.4. This chooses the applicable
definition, not membership or entitlement for any relative. -/
def relativeDefinition (commenced death : PlainDate) : RelativeDefinition :=
  let newAct : PlainDate := ⟨2011, 7, 7, by decide⟩
  if before commenced newAct then .priorProceedings
  else if before death ⟨2006, 5, 4, by decide⟩ then .preMay2006
  else if before death newAct then .transitional else .damages2011

/-- S.14(1), paragraph (d) only. S.S.I. 2011/268 art.4(2) omits the
acceptance alternatives for this band of deaths. Other relationships and
the different 1976 definition remain separate questions. -/
def grandparentLimb (band : RelativeDefinition) (kinship acceptedAsGrandchild : Finding) : Finding :=
  match band with
  | .priorProceedings | .preMay2006 => .unverified
  | .transitional => kinship
  | .damages2011 => kinship.or acceptedAsGrandchild

theorem transitional_grandparent (k a b : Finding) :
    grandparentLimb .transitional k a = grandparentLimb .transitional k b := by rfl

def elapsed (start finish : PlainDate) : Span := ⟨ordinal start + 1, ordinal finish⟩

def countedDays (start finish : PlainDate) (pauseOn : Bool) (disability : Span) : Nat :=
  let elapsedTime := elapsed start finish
  elapsedTime.days - omittedDays elapsedTime (if pauseOn then pause else empty) disability

/-- Conditional whole-day screening for the 3-year limit. Without exclusions
use the corresponding anniversary. Reserve a leap-day origin at the edge.
With any omitted days, reserve the boundary where 1,095 and 1,096 days
would disagree. No choice of a 365-day year is imposed. -/
def withinThree (start finish : PlainDate) (pauseOn : Bool) (disability : Span) : Finding :=
  if before finish start then .unverified else
  let count := countedDays start finish pauseOn disability
  if count = 1095 && start.month.val == 2 && start.day.val == 29 then .unverified
  else if count < 1096 then .established
  else if count > 1096 then .ruledOut
  else if count < (elapsed start finish).days || (start.month.val == 2 && start.day.val == 29)
    then .unverified
  else if before (start.addMonthsClip 36) finish then .ruledOut else .established

def agree (x y : Finding) : Finding := if x = y then x else .unverified

def within (c : Clock) (finish : PlainDate) (applicable : Finding) : Finding :=
  match c.start, disabilitySpan c.disability with
  | some start, some d =>
    match applicable with
    | .established => withinThree start finish true d
    | .ruledOut => withinThree start finish false d
    | .unverified => agree (withinThree start finish true d) (withinThree start finish false d)
  | _, _ => .unverified

/-- S.18(4). The deceased must have died *after* expiry of the s.17 period.
The time at death and whether a qualifying action was already brought
are separate evidence. A death within the period cannot trigger this bar. -/
def derivativeBar (withinAtDeath timelyLifetimeAction : Finding) : Finding :=
  (inverse withinAtDeath).and (inverse timelyLifetimeAction)

theorem timely_lifetime_action (clock : Finding) : derivativeBar clock .established = .ruledOut := by
  cases clock <;> decide

inductive OrdinaryRoute where
  | injury (clock : Clock)
  | death (date : PlainDate) (relative : Finding) (deathClock : Clock)
      (withinAtDeath timelyLifetimeAction : Finding)
  | specialOrUnresolved
deriving DecidableEq, Repr

/-- Use the death route only for death from the injuries with damages
claimed for the injuries or death. The relevant s.17 counterfactual for
s.18(4) must be independently established. -/
def ordinary (a : Action) : OrdinaryRoute → Finding
  | .injury c => within c a.commenced (pauseApplies a)
  | .death d relative c withinAtDeath timely =>
    if before a.commenced d then .unverified else
    (within (onDeath d relative c) a.commenced (pauseApplies a)).and
      (inverse (derivativeBar withinAtDeath timely))
  | .specialOrUnresolved => .unverified

/-- Construct the death route given a separate lifetime clock and a
finding about application of s.3 to that clock. Do not assume a death
claim automatically adopts the deceased's cause of action. -/
def deathRoute (death : PlainDate) (relative : Finding) (postDeath lifetime : Clock)
    (lifetimePause timelyLifetimeAction : Finding) : OrdinaryRoute :=
  .death death relative postDeath (within lifetime death lifetimePause) timelyLifetimeAction

inductive Outcome where
  | withinOrdinaryTime | overrideAllowed | barredOnThisRoute | needsCourtDecision | reserved
deriving DecidableEq, Repr

/-- S.19A requires a court decision. Reserve overseas armed forces cases,
s.18ZA automated vehicle actions, abuse claims and other special regimes. -/
def screening (assessment : PlainDate) (a : Action) (r : OrdinaryRoute)
    (ordinaryRegime otherwiseEntitled courtAllowed : Finding) : Outcome :=
  if before assessment appointed || before review assessment || before assessment a.commenced ||
      ordinaryRegime != .established || a.personalInjuryDamages != .established then .reserved
  else match ordinary a r with
    | .established => .withinOrdinaryTime
    | .unverified => .reserved
    | .ruledOut => match otherwiseEntitled, courtAllowed with
      | .established, .established => .overrideAllowed
      | .established, .unverified => .needsCourtDecision
      | .established, .ruledOut => .barredOnThisRoute
      | _, _ => .reserved

/-- Only the bars to jury trial under ss.19A(4) and 22(4).
The second question is whether the later knowledge date was necessary. -/
def juryExcluded (outcome : Outcome) (butForKnowledge : Finding) : Finding :=
  match outcome with
  | .overrideAllowed => .established
  | .withinOrdinaryTime => butForKnowledge
  | _ => .unverified

/-! AXA [2011] UKSC 46. These are findings from the validity challenge.
They are deliberately independent of any pursuer's delict or time bar. -/

structure PropertyChallenge where
  victim : Finding
  interference : Finding
  lawful : Finding
  legitimateAim : Finding
  fairBalance : Finding
deriving DecidableEq, Repr

inductive Challenge where
  | standingNotShown | rejected | succeeds | reserved
deriving DecidableEq, Repr

def propertyResult (p : PropertyChallenge) : Challenge :=
  match p.victim, p.interference with
  | .ruledOut, _ => .standingNotShown
  | .established, .ruledOut => .rejected
  | .established, .established =>
    match p.lawful.and (p.legitimateAim.and p.fairBalance) with
    | .established => .rejected
    | .ruledOut => .succeeds
    | .unverified => .reserved
  | _, _ => .reserved

inductive Ground where
  | ordinaryIrrationality | fundamentalLegality | other
deriving DecidableEq, Repr

/-- Scottish primary legislation challenged on ordinary irrationality
grounds. AXA [52,154] does not eliminate all common law control. -/
def commonLaw : Ground → Challenge
  | .ordinaryIrrationality => .rejected
  | _ => .reserved

structure Appeal where
  dismissInsurers : Finding
  allowClaimantParticipation : Finding
deriving DecidableEq, Repr

def rejectedGround : Challenge → Finding
  | .rejected => .established
  | .succeeds => .ruledOut
  | .standingNotShown | .reserved => .unverified

/-- The two renewed challenges only, and the then rule 58.8(2) question.
The Article 6 argument below was not renewed ([17]). -/
def hearing (property : PropertyChallenge) (ground : Ground) (directlyAffected : Finding) : Appeal :=
  ⟨(rejectedGround (propertyResult property)).and (rejectedGround (commonLaw ground)), directlyAffected⟩

def axa : PropertyChallenge := ⟨.established, .established, .established, .established, .established⟩

theorem axaResult :
    hearing axa .ordinaryIrrationality .established = ⟨.established, .established⟩ := by decide

/-- Wales reference [2015] UKSC 3 [60–71]. The majority assessed the
different Bill separately. The Scottish outcome cannot supply a finding
of proportionality for other retrospective provisions. -/
theorem differentBalance :
    propertyResult { axa with fairBalance := .ruledOut } = .succeeds ∧
    propertyResult { axa with fairBalance := .unverified } = .reserved := by decide

end UKLaw.Legislation.ScottishAsbestos2009
