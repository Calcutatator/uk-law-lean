import UKLaw.Interpretation.Periods
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Legislation.ConsumerInsurance2012

open Std.Time Interpretation.AppointedCommencement

/- Consumer Insurance (Disclosure and Representations) Act 2012.
   These are statutory conditions and options. A finding about reasonable
   care, underwriting, attribution or fairness must come from evidence. -/
def assent : PlainDate := ⟨2012, 3, 8, by decide +kernel⟩
def orderMade : PlainDate := ⟨2013, 2, 27, by decide +kernel⟩
def commencement : PlainDate := ⟨2013, 4, 6, by decide +kernel⟩

def earliestAppointment : PlainDate :=
  (Interpretation.Periods.lastDayBeginningWith assent 12).addDays 1

inductive Provision where
  | definitions | finalSection | section11_3 | section11_4 | remainingSections | schedules
deriving DecidableEq, Repr

def starts : Provision → PlainDate
  | .definitions | .finalSection => assent
  | _ => commencement

def extendsTo : Provision → Territory → Bool
  | .section11_3, t => t != .northernIreland
  | .section11_4, t => t == .northernIreland
  | _, _ => true

theorem appointmentWithinPowerInTime :
    compare orderMade commencement = .lt ∧ compare earliestAppointment commencement ≠ .gt := by
  decide +kernel

/-- Section 12(4) uses "after". Take commencement at the beginning of the
    appointed day under Interpretation Act 1978 s.4(a). Exact coincidence
    is excluded under this reading. A date alone can leave it unresolved. -/
structure EventTime where
  day : PlainDate
  second : Option (Fin 86400)
deriving DecidableEq, Repr

def afterStart : Option EventTime → Finding
  | none => .unverified
  | some t => match compare t.day commencement with
    | .lt => .ruledOut
    | .gt => .established
    | .eq => match t.second with
      | none => .unverified
      | some second => if second.val = 0 then .ruledOut else .established

/-- Section 1. The insurance business test is independent of permission. -/
structure ContractFacts where
  insuranceContract : Finding
  individual : Finding
  whollyOrMainlyNonBusiness : Finding
  insurerInBusinessCapacity : Finding
deriving DecidableEq, Repr

def consumerContract (c : ContractFacts) : Finding :=
  ((c.insuranceContract.and c.individual).and c.whollyOrMainlyNonBusiness).and c.insurerInBusinessCapacity

inductive GroupRoute where
  | entry | variation | extension
deriving DecidableEq, Repr

/-- For group cover the date is when A entered, varied or extended the
    contract to cover C. The hypothetical contract test is applied to C. -/
inductive Transaction where
  | entry (entered : Option EventTime)
  | variation (agreed : Option EventTime) (reasonablySeparable : Finding)
  | group (route : GroupRoute) (coverEvent : Option EventTime)
      (aProvidesCoverForC cNotParty cGaveInformationBefore : Finding)
deriving DecidableEq, Repr

def applies (c : ContractFacts) (t : Transaction) : Finding :=
  (consumerContract c).and (match t with
    | .entry time | .variation time _ => afterStart time
    | .group _ time cover nonParty info => (((afterStart time).and cover).and nonParty).and info)

/-- Section 7 and Schedule 1 Parts 2 and 3. Use premiums, claims and
    counterfactual underwriting only for this unit of cover. For group
    cover the hypothetical is whether this insurer would have covered C.
    A's separate duties and the cover of other members are unaffected. -/
inductive UnitOfCover where
  | contract | variationAlone | contractIncludingVariation | cOnly
deriving DecidableEq, Repr

def unitOfCover : Transaction → Option UnitOfCover
  | .entry _ => some .contract
  | .variation _ .established => some .variationAlone
  | .variation _ .ruledOut => some .contractIncludingVariation
  | .variation _ .unverified => none
  | .group .. => some .cOnly

inductive Person where
  | consumer | policyholderA | premiumPayerForC | lifeAssured
deriving DecidableEq, Repr

def fairnessSubject : UnitOfCover → Person
  | .cOnly => .premiumPayerForC
  | _ => .consumer

def noticeParty : UnitOfCover → Person
  | .cOnly => .policyholderA
  | _ => .consumer

/-- Section 8. When L is a non-party life assured and supplied the
    information, attribute it to the contracting party, but assess L's mind. -/
def informationAndMind (s8Applies : Finding) : Option (Person × Person) :=
  match s8Applies with
  | .established => some (.consumer, .lifeAssured)
  | .ruledOut => some (.consumer, .consumer)
  | .unverified => none

/-- Sections 9 and 12(5), Schedule 2 paras 2 and 3. The last input is
    the conclusion from all relevant circumstances in the residual case.
    No inference here about being legally bound by an agent's acts. -/
def insurerAgent (appointedRepresentative authorisedCollection authorisedEntry
    appearsForInsurer : Finding) : Finding :=
  ((appointedRepresentative.or authorisedCollection).or authorisedEntry).or appearsForInsurer

def unlessShown (basis contraryShown : Finding) : Finding :=
  match contraryShown with
  | .established => .ruledOut
  | .ruledOut => basis
  | .unverified => basis.and .unverified

/-- Section 6 covers attempted warranty conversion by any contract term,
    including a declaration that the representation is the basis of cover. -/
def conversionBar (representationForProposalOrVariation attemptedByTerm : Finding) : Finding :=
  representationForProposalOrVariation.and attemptedByTerm

/-- Section 10. Only the disadvantage in relation to a listed matter is
    ineffective. The settlement exception says nothing about validity. -/
def termIneffectiveToExtent (listedDisadvantage claimSettlement : Finding) : Finding :=
  unlessShown listedDisadvantage claimSettlement

/-- Sections 2–3. A failure to confirm or correct particulars can amount
    to a misrepresentation. That conclusion requires a separate finding.
    The care input uses all relevant circumstances and characteristics
    known or which ought to be known, evaluated under the reasonable
    consumer standard. Dishonesty suffices to show lack of care. -/
structure Conduct where
  attributedPreTransactionMisrepresentation : Finding
  dishonest : Finding
  failedReasonableCare : Finding
deriving DecidableEq, Repr

def breach (c : Conduct) : Finding :=
  c.attributedPreTransactionMisrepresentation.and (c.dishonest.or c.failedReasonableCare)

/-- Section 5(5). Assess each proposition separately. A rebutted
    presumption removes only that route to proving knowledge. -/
def knowledge (provedOtherwise reasonableConsumerWouldKnow contraryShown : Finding) : Finding :=
  provedOtherwise.or (unlessShown reasonableConsumerWouldKnow contraryShown)

def relevanceKnowledge (independentKnowledge clearSpecificQuestion contraryShown : Finding) : Finding :=
  independentKnowledge.or (unlessShown clearSpecificQuestion contraryShown)

/-- "ruledOut" here means insufficient proof after the burden has been
    applied. "unverified" means no complete assessment of the evidence. -/
structure Mind where
  knewFalseOrMisleading : Finding
  indifferentToTruth : Finding
  knewRelevant : Finding
  indifferentToRelevance : Finding
deriving DecidableEq, Repr

def deliberateOrReckless (m : Mind) : Finding :=
  (m.knewFalseOrMisleading.or m.indifferentToTruth).and
    (m.knewRelevant.or m.indifferentToRelevance)

theorem knowledgeOfRelevanceAlone (relevant indifferent : Finding) :
    deliberateOrReckless ⟨.ruledOut, .ruledOut, relevant, indifferent⟩ = .ruledOut := by
  cases relevant <;> cases indifferent <;> decide

/-- Section 4(1)(b). These alternatives represent what this insurer showed
    it would have done absent the misrepresentation. A lower premium alone
    does not create a right to reduce a payment under paragraph 7. -/
inductive Underwriting where
  | unassessed | differenceNotShown | wouldDecline
  | otherTermsOnly | higherOnly | both | lowerPremiumOnly
deriving DecidableEq, Repr

def materialDifference : Underwriting → Finding
  | .unassessed => .unverified
  | .differenceNotShown => .ruledOut
  | _ => .established

def qualifying (conduct : Conduct) (offer : Underwriting) : Finding :=
  (breach conduct).and (materialDifference offer)

theorem mustShowDifference (conduct : Conduct) :
    qualifying conduct .differenceNotShown = .ruledOut := by
  unfold qualifying
  cases breach conduct <;> decide

inductive Refund where
  | allPremiums | unfairToRetainExtent
deriving DecidableEq, Repr

/-- Schedule 1 paragraphs 2–8. Avoidance and refusal, substituted terms
    and proportional reduction are powers. No election is presumed. -/
inductive Remedy where
  | mayAvoidAndRefuse (refund : Refund)
  | adjustments (mayRequireOtherTerms mayReduce : Bool)
deriving DecidableEq, Repr

def careless : Underwriting → Option Remedy
  | .wouldDecline => some (.mayAvoidAndRefuse .allPremiums)
  | .otherTermsOnly => some (.adjustments true false)
  | .higherOnly => some (.adjustments false true)
  | .both => some (.adjustments true true)
  | .lowerPremiumOnly => some (.adjustments false false)
  | _ => none

/-- The state of mind is assessed after applying the insurer's burden
    and any unrebutted presumptions. Missing evidence is kept open. -/
def rights (conduct : Conduct) (offer : Underwriting) (deliberate : Finding) : Assessment Remedy :=
  match qualifying conduct offer with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established => match deliberate with
    | .established => .established (.mayAvoidAndRefuse .unfairToRetainExtent)
    | .unverified => .needsEvidence .subjectMatter
    | .ruledOut => match careless offer with
      | some r => .established r
      | none => .needsEvidence .subjectMatter

def assess (c : ContractFacts) (t : Transaction) (conduct : Conduct) (offer : Underwriting)
    (mind : Mind) : Assessment (UnitOfCover × Remedy) :=
  match applies c t with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime
  | .established => match unitOfCover t with
    | none => .needsEvidence .subjectMatter
    | some unit => (rights conduct offer (deliberateOrReckless mind)).map (unit, ·)

/-- Amounts use a single currency unit. No fairness percentage is assumed.
    This is the compulsory return for paragraph 2 or 5 avoidance. -/
def premiumReturn (refund : Refund) (paid : Nat) (unfairToKeep : Option Nat) : Option Nat :=
  match refund, unfairToKeep with
  | .allPremiums, _ => some paid
  | .unfairToRetainExtent, some x => if x ≤ paid then some x else none
  | .unfairToRetainExtent, none => none

structure Fraction where
  numerator : Nat
  denominator : Nat
deriving DecidableEq, Repr

/-- Paragraph 8. Exact payment before rounding, conditional on exercise.
    Actual premium is what was charged. The second premium must be higher. -/
def reduced (base actual higher : Nat) : Option Fraction :=
  if actual < higher then some ⟨base * actual, higher⟩ else none

theorem paymentBound (base actual higher : Nat) (q : Fraction)
    (h : reduced base actual higher = some q) :
    0 < q.denominator ∧ q.numerator ≤ base * q.denominator := by
  unfold reduced at h
  split at h
  next hlt =>
    cases h
    exact ⟨Nat.zero_lt_of_lt hlt, Nat.mul_le_mul_left base (Nat.le_of_lt hlt)⟩
  next => contradiction

structure Election where
  requireDifferentTerms : Bool
  applyReduction : Bool
deriving DecidableEq, Repr

/-- Absence means unresolved inputs, unsupported election or wrong branch.
    Paragraph 6 can change the base before paragraphs 7–8 apply. -/
def adjustedClaim (r : Remedy) (e : Election) (original revised : Option Nat)
    (premiums : Option (Nat × Nat)) : Option Fraction := do
  let .adjustments terms reduction := r | none
  if (e.requireDifferentTerms && !terms) || (e.applyReduction && !reduction) then none
  else
    let base ← if e.requireDifferentTerms then revised else original
    if e.applyReduction then
      let (actual, higher) ← premiums
      reduced base actual higher
    else return ⟨base, 1⟩

/-- Paragraph 9. These questions relate to the future, leaving outstanding
    claims and any independent contractual termination rights alone. -/
structure FutureOptions where
  mayNotify : Finding
  insurerMayTerminateOnReasonableNotice : Finding
  consumerMayTerminateOnReasonableNotice : Finding
deriving DecidableEq, Repr

def futureOptions (r : Remedy) (outstandingClaim whollyOrMainlyLife noticeUnder9_4a : Finding) :
    FutureOptions :=
  let hasRight := match r with
    | .adjustments t p => t || p
    | _ => false
  let eligible := if hasRight then unlessShown .established outstandingClaim else .ruledOut
  ⟨eligible, unlessShown eligible whollyOrMainlyLife, eligible.and noticeUnder9_4a⟩

theorem lifeBar (r : Remedy) (outstanding notice : Finding) :
    (futureOptions r outstanding .established notice).insurerMayTerminateOnReasonableNotice =
      .ruledOut := rfl

/-- Paragraph 9(7). Only premiums for the unused balance of the terminated
    cover. The allocation of premiums to that balance is a factual input. -/
def refundForBalance (terminationUnder9 : Finding) (paidForBalance : Option Nat) : Assessment Nat :=
  match terminationUnder9, paidForBalance with
  | .ruledOut, _ => .outsideRule
  | .established, some amount => .established amount
  | _, _ => .needsEvidence .subjectMatter

/-- Paragraph 9(8). The date the claim arises under the contract controls,
    even if it is submitted after termination. No inference about coverage
    of later claims. Both times are local civil instants. -/
def earlierClaimProtected (arose terminated : Option CivilInstant) : Finding :=
  match arose, terminated with
  | some a, some t => if (compare a t).isLT then .established else .ruledOut
  | _, _ => .unverified

/-- Insurance Act 2015 ss.14(4), 21(6), 22(1),(3), 23(2). The omissions of
    ss.2(5) and 11(1)–(2) have their own entry/variation date condition. -/
def insuranceActAssent : PlainDate := ⟨2015, 2, 12, by decide +kernel⟩
def omissionDay : PlainDate :=
  (Interpretation.Periods.lastDayBeginningWith insuranceActAssent 18).addDays 1

def omissionTiming : Option PlainDate → Finding
  | none => .unverified
  | some entryOrVariation =>
    if (compare entryOrVariation omissionDay).isLT then .ruledOut else .established

end UKLaw.Legislation.ConsumerInsurance2012
