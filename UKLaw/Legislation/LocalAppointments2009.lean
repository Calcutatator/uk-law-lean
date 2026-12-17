import UKLaw.Legislation.LateTiming2009

/-! Supplemental timing only for 2009 c.20. The enacted text identifies
the original subjects. No conclusions about successor texts or survival.
The English petition rules include a statutory repeal boundary. -/
namespace UKLaw.Legislation.LocalAppointments2009

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def first : PlainDate := (⟨2009,11,24,by decide⟩ : PlainDate).addDays 1
def second : PlainDate := (⟨2009,12,16,by decide⟩ : PlainDate).addDays 1
def january : PlainDate := ⟨2010,1,12,by decide⟩
def april : PlainDate := ⟨2010,4,1,by decide⟩
def enabling : PlainDate := (⟨2010,3,19,by decide⟩ : PlainDate).addDays 1
def june : PlainDate := ⟨2010,6,15,by decide⟩
def december : PlainDate := ⟨2010,12,15,by decide⟩
def petitionsRepeal : PlainDate := ⟨2012,4,1,by decide⟩
def democracyRepeal : PlainDate := (⟨2011,11,15,by decide⟩ : PlainDate).addMonthsClip 2
def before (a b : PlainDate) : Bool := (compare a b).isLT

/-- Zero omits or does not select a subdivision. Letter indices start at one. -/
inductive Subject
  | body (n sub limb : Nat)
  | schedule (n paragraph : Nat)
deriving DecidableEq, Repr

def prior : Subject → UKLaw.Legislation.LateTiming2009.Clock
  | .body n sub _ => UKLaw.Legislation.LateTiming2009.localDemocracy (.body n sub)
  | .schedule n p => UKLaw.Legislation.LateTiming2009.localDemocracy (.schedule n p 0)

inductive Stage
  | previouslyCovered | reserved | november | december09 | january10 | april10 | completed
  | petitionJune | petitionAfterPower | petitionDecember | petitionSplit
deriving DecidableEq, Repr

/-- SI 2010/881, for England alone. A power stage concerns exercise by
the Secretary of State for the stated purposes. -/
def petitions (n sub limb : Nat) : Stage :=
  if n == 10 then
    if sub == 0 then .petitionSplit
    else if sub < 3 then .petitionDecember else .petitionJune
  else if n == 12 then
    if (sub == 1 && limb == 4) || (sub == 3 && limb == 2) then .petitionDecember
    else if sub == 0 || (limb == 0 && (sub == 1 || sub == 3)) then .petitionSplit
    else .petitionJune
  else if (n == 14 && (sub == 0 || sub == 4)) || (19 ≤ n && n ≤ 22) then .petitionAfterPower
  else .petitionJune

def candidate : Subject → Stage
  | .body n sub limb =>
    if n == 69 then
      if sub == 0 then .completed
      else if [3,6,7,8].contains sub then .november
      else if [1,2,4,5].contains sub then .april10 else .reserved
    else if [71,84,86,87].contains n then .november
    else if (88 ≤ n && n ≤ 113) || (118 ≤ n && n ≤ 120) then .december09
    else if 114 ≤ n && n ≤ 117 then .january10
    else if [23,24,31,55,56,57,58,59,60,61,63,65,66,67,70,85].contains n ||
        (72 ≤ n && n ≤ 83) then .april10
    else if 10 ≤ n && n ≤ 22 then petitions n sub limb
    else .reserved
  | .schedule n _ =>
    if n == 6 then .december09 else if [1,2,4,5].contains n then .april10 else .reserved

def stage (s : Subject) : Stage :=
  if prior s = .pending then candidate s else .previouslyCovered

/-- Only new, unrestricted appointments enter the supplemental ledger. -/
def additional : Stage → Option StartReading
  | .november => some (.wholeStarted first)
  | .december09 => some (.wholeStarted second)
  | .january10 => some (.wholeStarted january)
  | .april10 => some (.wholeStarted april)
  | .completed => some (.fullyStartedBy april)
  | _ => none

theorem no_double_registration (s : Subject) (h : prior s ≠ .pending) :
    additional (stage s) = none := by simp [stage,h,additional]

theorem no_english_promotion (n sub limb : Nat) :
    additional (petitions n sub limb) = none := by
  unfold petitions
  repeat first | rfl | split

theorem split_section :
    additional (stage (.body 69 3 0)) = some (.wholeStarted first) ∧
    additional (stage (.body 69 1 0)) = some (.wholeStarted april) ∧
    additional (stage (.body 69 0 0)) = some (.fullyStartedBy april) := by decide +kernel

/-- English appointments for petitions. A mixed subject can contain some
earlier material but this gives only a bound on the general stage. -/
def englandOnly : Stage → Option StartReading
  | .petitionJune => some (.wholeStarted june)
  | .petitionAfterPower => some (.fullyStartedBy june)
  | .petitionDecember => some (.wholeStarted december)
  | .petitionSplit => some (.fullyStartedBy december)
  | _ => none

theorem disjoint (s : Stage) (h : englandOnly s ≠ none) : additional s = none := by
  cases s <;> first | rfl | exact False.elim (h rfl)

/-- Article 2 as applied to the named unit or a child, conditional on its
relevance to making orders, giving guidance or directions. No general s.14 grant. -/
def articleTwo (unit : Subject) (secretaryPurpose : Finding) (day : PlainDate) : Finding :=
  match unit with
  | .body n sub _ =>
    if ((n == 14 && sub == 4) || (19 ≤ n && n ≤ 22)) && !before day enabling && before day june
    then secretaryPurpose else .ruledOut
  | _ => .ruledOut

/-- Principal local authority types under s.69(3),(8) as originally enacted.
Non-unitary district councils are excluded from the direct assessment duty.
Their separate cooperation duty can still arise under subsection (5). -/
inductive Council
  | county | districtUnitary | districtNonUnitary | londonBorough | cityCommon | scilly | other
deriving DecidableEq

def principal (c : Council) : Bool :=
  c != .districtNonUnitary && c != .other

/-- Stop at the recorded 2026 rewrite. No independent conclusion on its
legal commencement or on any earlier modifications for particular cases. -/
def reviewCutoff : PlainDate := ⟨2026,4,29,by decide⟩

def prepare (c : Council) (inEngland : Finding) (day : PlainDate) : Finding :=
  if !before day reviewCutoff then .unverified
  else if principal c && !before day april then inEngland else .ruledOut

/-- Section 69(5). The relationship includes a district council for an area
for which the county council discharges these assessment functions. -/
def cooperate (c : Council) (inEngland districtRelationship discharging : Finding)
    (day : PlainDate) : Finding :=
  if !before day reviewCutoff then .unverified
  else if c = .county then ((prepare c inEngland day).and districtRelationship).and discharging
  else .ruledOut

theorem county_only (c : Council) (e d f : Finding) (t : PlainDate)
    (h : cooperate c e d f t = .established) : c = .county := by
  unfold cooperate at h
  split at h
  · contradiction
  · split at h
    · assumption
    · contradiction

/-- Section 12 under SI 2010/881. The count supplied must already meet
the signature, name, address, authentication and local connection tests.
The threshold comes from the applicable scheme. Other orders and lawful
adjustments of the scheme are an independent condition. -/
structure Petition where
  englishPrincipal : Finding
  requestsAction : Finding
  qualifyingSignatures : Option Nat
  requiredByScheme : Option Nat
  outsideOtherEnactment : Finding
  electronic : Bool
  viaFacility : Finding
  otherControls : Finding
  relevant : Finding
  acceptableInAuthorityOpinion : Finding
  publicationAppropriate : Finding

def petitionGate (day : PlainDate) (p : Petition) : Finding :=
  if before day june || !before day petitionsRepeal then .ruledOut
  else
    let hasSignatures : Finding := match p.qualifyingSignatures, p.requiredByScheme with
      | some actual, some minimum => if minimum ≤ actual then .established else .ruledOut
      | _, _ => .unverified
    let facility := if p.electronic && !before day december then p.viaFacility else .established
    (((((p.englishPrincipal.and p.requestsAction).and hasSignatures).and
      p.outsideOtherEnactment).and facility).and p.otherControls)

/-- Scheme requirements for new petitions in England only. The statutory
periods in ss.13(2) and 14(8) are supplied separately by the scheme.
No conclusion on pre-repeal petitions surviving into a later day. -/
structure Requirements where
  acknowledgement : Finding
  takeSteps : Finding
  writtenReasons : Finding
  website : Finding
deriving DecidableEq

def duties (day : PlainDate) (p : Petition) : Requirements :=
  let applies := petitionGate day p
  let active := (applies.and p.relevant).and p.acceptableInAuthorityOpinion
  ⟨applies,active,active,active.and p.publicationAppropriate⟩

theorem steps_require_ack (day : PlainDate) (p : Petition)
    (h : (duties day p).takeSteps = .established) :
    (duties day p).acknowledgement = .established := by
  unfold duties at *
  dsimp only at *
  cases a : petitionGate day p <;> cases b : p.relevant <;>
    cases c : p.acceptableInAuthorityOpinion <;> simp [a,b,c,Finding.and] at *

theorem fresh_petition_after_repeal (day : PlainDate) (p : Petition)
    (h : before day petitionsRepeal = false) :
    petitionGate day p = .ruledOut := by simp [petitionGate,h]

end UKLaw.Legislation.LocalAppointments2009
