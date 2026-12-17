import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.PrimaryCommencement

/-!
Energy Act 2023, historical dates for the reviewed provisions and enforcement
undertakings under s.284 and Schedule 20. Source matching and factual findings
(e.g. reasonable grounds, satisfaction or exercise of a discretion) are inputs.
-/
namespace UKLaw.Legislation.Energy2023

open Std.Time UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.PrimaryCommencement

def assent : PlainDate := ⟨2023,10,26,by decide +kernel⟩
def december : PlainDate := ⟨2023,12,26,by decide +kernel⟩
def january : PlainDate := ⟨2024,1,11,by decide +kernel⟩
def januaryEnd : PlainDate := ⟨2024,1,31,by decide +kernel⟩
def september : PlainDate := ⟨2024,9,10,by decide +kernel⟩
def october : PlainDate := ⟨2024,10,1,by decide +kernel⟩
def disposal : PlainDate := ⟨2025,12,2,by decide +kernel⟩
def plans : PlainDate := ⟨2025,12,18,by decide +kernel⟩
def accession : PlainDate := ⟨2026,1,1,by decide +kernel⟩
def fees : PlainDate := ⟨2026,9,30,by decide +kernel⟩

theorem twoMonths :
    readTiming .parliamentAct assent .commencement (.monthsFromAssent 2) =
      .dated .commencement december := by decide +kernel

/-- Only the reviewed roots. For sections, a limb is a subsection.
    For schedules, a limb is a paragraph. Zero denotes the root itself. -/
inductive Address where
  | sectionOf (n limb : Nat)
  | scheduleOf (n limb : Nat)
  | inserted165A
deriving Repr, DecidableEq

inductive Evidence where
  | exact (day : PlainDate)
  | upper (day : PlainDate)
  | openQuestion
deriving Repr, DecidableEq

/-- SI 2024/98 removed reg.3(b) before 31 January. The earlier limited
    purpose of s.304(3) does not activate the whole of s.304. -/
def nuclear (removed : Bool) (later : Option PlainDate) (sectionNumber limb : Nat) : Evidence :=
  let clock := if removed then later else some januaryEnd
  match sectionNumber, clock with
  | 303, _ => if removed then .openQuestion else .exact januaryEnd
  | 304, some day => if limb == 0 || limb == 3 then .upper day else .exact day
  | _, _ => .openQuestion

theorem noRevival (later : Option PlainDate) (limb : Nat) :
    nuclear true later 303 limb = .openQuestion := by rfl

/-- The Convention date is an external event. The publication day of
    the later notice is not an input. -/
def convention : Option PlainDate → Evidence
  | some day => .exact day
  | none => .openQuestion

def sectionClock (n limb : Nat) : Evidence :=
  if [56,65,66,174,175,218].contains n || (143 ≤ n && n ≤ 152) ||
      (254 ≤ n && n ≤ 263) || n == 266 || (311 ≤ n && n ≤ 329) then .exact assent
  else if [57,58,81,83,85,88].contains n then
    if n == 81 && limb == 4 then .exact december else .upper december
  else if (59 ≤ n && n ≤ 102) || (107 ≤ n && n ≤ 128) || [160,202].contains n ||
      (290 ≤ n && n ≤ 295) then .exact december
  else if (103 ≤ n && n ≤ 106) || (245 ≤ n && n ≤ 249) || n == 284 ||
      (296 ≤ n && n ≤ 298) || [300,301].contains n then .exact january
  else if [166,168].contains n then
    if limb == 0 then .upper october else .exact (if limb == 2 then october else januaryEnd)
  else if n == 178 then if limb == 1 then .exact januaryEnd else .upper januaryEnd
  else if [179,310].contains n then .exact januaryEnd
  else if [200,201].contains n then .exact september
  else if n == 299 then
    if limb == 0 then .upper fees else .exact (if limb ≤ 2 then january else fees)
  else if n == 305 then convention (some accession)
  else nuclear true (some disposal) n limb

def timing : Address → Evidence
  | .sectionOf n limb => sectionClock n limb
  | .inserted165A => .exact plans
  | .scheduleOf n limb =>
    if [1,2,3,4,5,7,8].contains n then .exact december
    else if [9,10,15,16,18].contains n then .exact assent
    else if [6,19,20,21].contains n then .exact january
    else if n == 11 then
      if [3,6,7,8].contains limb then .exact januaryEnd
      else if [1,2,4,5].contains limb then .exact october
      else if limb == 0 then .upper october else .openQuestion
    else if [12,13,14].contains n then .exact september
    else if n == 22 then convention (some accession)
    else .openQuestion

def result (day : PlainDate) (address : Address) : StartReading :=
  match timing address with
  | .exact d => readStart day .insidePublishedExtent [d] []
  | .upper d => readStart day .insidePublishedExtent [] [d]
  | .openQuestion => readStart day .insidePublishedExtent [] []

/-- s.333(5)-(6) overlay on the reviewed amendments. The Boolean is Northern Ireland.
    Inputs are limited to the addresses and territories of the checked ledger. -/
def territoryResult (day : PlainDate) (ni : Bool) (a : Address) : StartReading :=
  if !ni then result day a else
  match a with
  | .sectionOf 80 1 | .sectionOf 91 13 | .scheduleOf 5 2 | .scheduleOf 5 3
  | .scheduleOf 5 5 | .scheduleOf 16 35 => .outsidePublishedExtent
  | .sectionOf 80 _ | .sectionOf 91 0 | .scheduleOf 5 0 | .scheduleOf 5 1
  | .scheduleOf 16 0 => .extentUnresolved
  | _ => result day a

theorem expressException :
    territoryResult december true (.scheduleOf 5 4) = .wholeStarted december ∧
    territoryResult december true (.scheduleOf 5 5) = .outsidePublishedExtent := by decide +kernel

namespace Undertaking

inductive Offence where
  | direction271 | information275 | statement280
  | regulations272 (summaryOnly : Bool)
  | regulations276 (summaryOnly : Bool)
  | other
deriving DecidableEq, Repr

def eligible : Offence → Bool
  | .direction271 | .information275 | .statement280 => true
  | .regulations272 summary | .regulations276 summary => !summary
  | .other => false

/-- s.284(3)-(6). These fields describe the terms and purposes of the
    undertaking. Performance is assessed separately. The promised
    action need not achieve its purpose to qualify. Any applicable
    regulatory description must have a valid
    legal basis. The beneficiary of a payment must be affected. -/
structure Action where
  promisedWithinSpecifiedPeriod : Bool
  aimsToPreventContinuationOrRecurrence : Bool := false
  aimsToRestoreSoFarAsPossible : Bool := false
  aimsToBenefitAffectedPerson : Bool := false
  paysAffectedPersonForBenefit : Bool := false
  prescribedByValidRegulations : Bool := false
deriving Repr

def qualifies (a : Action) : Bool :=
  a.promisedWithinSpecifiedPeriod && (a.aimsToPreventContinuationOrRecurrence || a.aimsToRestoreSoFarAsPossible ||
    a.aimsToBenefitAffectedPerson || a.paysAffectedPersonForBenefit || a.prescribedByValidRegulations)

structure Offer where
  offence : Offence
  groundsForSuspicion : Bool
  offeredForRelevantConduct : Bool
  accepted : Bool
  action : Action
deriving Repr

def protectedOffer (u : Offer) : Bool :=
  eligible u.offence && u.groundsForSuspicion && u.offeredForRelevantConduct &&
    u.accepted && qualifies u.action

inductive Performance where
  | noFailure | partlyCompliedAndFailed | failedEntirely
deriving DecidableEq, Repr

structure Information where
  satisfiedDefective : Bool
  exercisesDiscretion : Bool
  certificateGiven : Bool
deriving Repr

/-- Sch.20 para.4. The defect alone does not establish a failure. -/
def treatedFailure (i : Information) := i.satisfiedDefective && i.exercisesDiscretion

def mustRevokeByNotice (i : Information) := treatedFailure i && i.certificateGiven

/-- Conviction of the same person for the same offence and conduct only.
    False never entails that a conviction or prosecution is permitted. -/
def convictionBar (u : Offer) (sameMatter : Bool) (p : Performance) (i : Information) : Bool :=
  protectedOffer u && sameMatter && p == .noFailure && !treatedFailure i

/-- s.284(7) concerns the decision whether to institute proceedings.
    The input is actual partial performance of an accepted undertaking. -/
def accountForPart (acceptedForOffence : Bool) (p : Performance) : Bool :=
  acceptedForOffence && p == .partlyCompliedAndFailed

theorem failureRemovesThisBar (u : Offer) (same : Bool) (i : Information)
    (p : Performance) (h : p ≠ .noFailure) : convictionBar u same p i = false := by
  cases p <;> simp_all [convictionBar]

theorem partialHasTwoConsequences (u : Offer) (same : Bool) (i : Information) :
    convictionBar u same .partlyCompliedAndFailed i = false ∧
    accountForPart true .partlyCompliedAndFailed = true :=
  ⟨failureRemovesThisBar u same i _ (by decide), rfl⟩

theorem inaccurateAlone (u : Offer) (given : Bool) :
    convictionBar u true .noFailure ⟨true,false,given⟩ = protectedOffer u ∧
    mustRevokeByNotice ⟨true,false,given⟩ = false := by simp [convictionBar, treatedFailure, mustRevokeByNotice]

theorem electedFailure (u : Offer) (same : Bool) (p : Performance) :
    convictionBar u same p ⟨true,true,true⟩ = false ∧ mustRevokeByNotice ⟨true,true,true⟩ = true := by
  simp [convictionBar, treatedFailure, mustRevokeByNotice]

theorem summaryOnlyExcluded (u : Offer) (same : Bool) (p : Performance) (i : Information) :
    convictionBar {u with offence := .regulations272 true} same p i = false ∧
    convictionBar {u with offence := .regulations276 true} same p i = false := by
  simp [convictionBar, protectedOffer, eligible]

/-- Schedule 20 paragraphs 1 to 3. Consultation with all chosen consultees
    precedes publication or revision. Both parties must agree in writing. -/
def procedureDutiesMet (consultedBefore : Bool) (published : Bool) := consultedBefore && published
def canVary (secretaryWritten personWritten : Bool) := secretaryWritten && personWritten

structure CertificateDuties where
  issue : Bool
  writtenDecisionBy : Option PlainDate
deriving Repr, DecidableEq

/-- Receipt day is excluded. No application is required for the issue duty. -/
def duties (satisfiedComplied : Bool) (validReceipt : Option PlainDate) : CertificateDuties :=
  ⟨satisfiedComplied, validReceipt.map (fun d => d.addDays (Day.Offset.ofNat 14))⟩

/-- Membership in the express period only. No ruling on the effect of an earlier response. -/
def noticeInWindow (receipt notice : PlainDate) (written : Bool) : Bool :=
  written && compare notice receipt == .gt && compare notice (receipt.addDays (Day.Offset.ofNat 14)) != .gt

theorem satisfactionWithoutRequest (compliance : Bool) :
    duties compliance none = ⟨compliance,none⟩ := rfl

inductive Decision where
  | refusedApplication | treatedAsFailure | other
deriving DecidableEq, Repr

inductive Ground where
  | factualError | legalError | unfairOrUnreasonable | otherwiseWrong | none
deriving DecidableEq, Repr

def firstTierAppeal (decision : Decision) (ground : Ground) : Bool :=
  (decision == .refusedApplication || decision == .treatedAsFailure) && ground != .none

theorem independentDeadline (b : Bool) (d : PlainDate) :
    (duties b (some d)).writtenDecisionBy = some (d.addDays (Day.Offset.ofNat 14)) := rfl

end Undertaking
end UKLaw.Legislation.Energy2023
