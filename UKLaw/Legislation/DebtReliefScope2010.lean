import UKLaw.Legislation.DebtRelief2010

/-! Debt Relief (Developing Countries) Act 2010. Apply to one homogeneous
slice of debt at a time, so that partial replacement and partial guarantee
do not propagate to an entire facility. The treaty saving uses the UK local
instant of IP completion. -/
namespace UKLaw.Legislation.DebtRelief2010.Scope
open Std.Time

def neg : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- Only the part replacing earlier debt may use ss.1(4) and (5). -/
inductive Origin
  | earlier
  | later (replacesEarlier : Finding)
  | simultaneous
  | unknown
deriving Repr, DecidableEq

def treatedEarlier : Origin → Finding
  | .earlier => .established
  | .later replacement => replacement
  | .simultaneous => .ruledOut
  | .unknown => .unverified

/-- Relevant eligibility conditions are evaluated under s.1(11)–(12)
before classifying the country. No live IMF list is presumed. -/
structure CountryFacts where
  initiative : Finding
  identifiedByBoth : Finding
  decisionReached : Finding
  decisionBeforeStart : Finding
  incurredRelativeToDecision : Origin
deriving Repr, DecidableEq

def potential (c : CountryFacts) := c.identifiedByBoth.and (neg c.decisionReached)

def eligibleCountry (c : CountryFacts) :=
  (c.initiative.or (potential c)).and
    ((neg c.initiative).or (treatedEarlier c.incurredRelativeToDecision))

/-- The debt or guarantee must be owed by a qualifying public entity,
including an indirectly controlled corporate body. -/
structure Entity where
  statePartOrGovernment : Finding
  monetaryAuthority : Finding
  controlledCorporateBody : Finding
deriving Repr, DecidableEq

def publicEntity (e : Entity) :=
  (e.statePartOrGovernment.or e.monetaryAuthority).or e.controlledCorporateBody

structure Guarantee where
  coversThisPart : Finding
  guarantor : Entity
  givenBeforeStart : Finding
  givenBeforeDecision : Finding
deriving Repr, DecidableEq

def publicGuarantee (c : CountryFacts) (g : Guarantee) :=
  ((g.coversThisPart.and (publicEntity g.guarantor)).and g.givenBeforeStart).and
    ((neg c.decisionReached).or g.givenBeforeDecision)

/-- Section 2(2) is inclusive. Ordinary money debts use a separate
finding. Sections 2(3)(a) and (c) remain independent exclusions. -/
inductive Liability
  | otherwiseDebt (finding : Finding)
  | nonCash | repurchase
  | lease (financeLease operationOrMaintenance : Finding)
deriving Repr, DecidableEq

def included : Liability → Finding
  | .otherwiseDebt result => result
  | .nonCash | .repurchase => .established
  | .lease finance service => finance.and (neg service)

structure Terms where
  nature : Liability
  onDeliveryOrProvision : Finding
  underOneYear : Finding
  dueMoreThanYearBeforeStart : Finding
  dueMoreThanYearBeforeDecision : Finding
  replacesExcludedAfterStart : Finding
deriving Repr, DecidableEq

def includedDebt (c : CountryFacts) (t : Terms) :=
  let late := t.dueMoreThanYearBeforeStart.and
    ((neg c.decisionReached).or t.dueMoreThanYearBeforeDecision)
  (((included t.nature).and (neg t.onDeliveryOrProvision)).and
    ((neg t.underOneYear).or late)).and (neg t.replacesExcludedAfterStart)

/-- In a proceeding where qualification is in issue the statutory
presumption replaces the ordinary test. -/
inductive ExternalEvidence
  | contested (provedDomestic : Finding)
  | ordinary (residentAtDecision residentAtStart : Finding)
  | unknown
deriving Repr, DecidableEq

def external (c : CountryFacts) : ExternalEvidence → Finding
  | .contested proved => externalInDispute proved
  | .ordinary d s =>
    match c.decisionBeforeStart with
    | .established => neg d
    | .ruledOut => neg s
    | .unverified => if d = s then neg s else .unverified
  | .unknown => .unverified

structure Debt where
  country : CountryFacts
  incurred : Origin
  terms : Terms
  debtor : Entity
  guarantee : Guarantee
  location : ExternalEvidence
deriving Repr, DecidableEq

def qualifying (d : Debt) : Finding :=
  let c := d.country
  let publicSide := (publicEntity d.debtor).or (publicGuarantee c d.guarantee)
  (((treatedEarlier d.incurred).and (includedDebt c d.terms)).and publicSide).and
    ((external c d.location).and (eligibleCountry c))

theorem new_unrelated_excluded (d : Debt) :
    qualifying { d with incurred := .later .ruledOut } = .ruledOut := by rfl

theorem no_short_term_exception (c : CountryFacts) (t : Terms)
    (short : t.underOneYear = .established) (recent : t.dueMoreThanYearBeforeStart = .ruledOut) :
    includedDebt c t = .ruledOut := by
  unfold includedDebt
  rw [short, recent]
  cases (included t.nature).and (neg t.onDeliveryOrProvision) <;> rfl

theorem guarantee_too_late (c : CountryFacts) (g : Guarantee)
    (late : g.givenBeforeStart = .ruledOut) : publicGuarantee c g = .ruledOut := by
  unfold publicGuarantee
  rw [late]
  cases g.coversThisPart.and (publicEntity g.guarantor) <;> rfl

theorem simultaneous_does_not_replace : treatedEarlier .simultaneous = .ruledOut := by rfl

/-- Section 5(1). A UK judgment is subject to the pre-commencement test.
The foreign judgment and arbitration branches do not share that limit. -/
inductive Subject
  | debtClaim
  | ukJudgment (givenBeforeStart : Finding)
  | foreignJudgment
  | award
deriving Repr, DecidableEq

def covered : Subject → Finding
  | .ukJudgment before => before
  | _ => .established

/-- Section 6(3) and (4). The relevant time for a registration proceeding
is registration. The date the proceedings began is immaterial here. -/
inductive Process
  | noRelevantUKProceedings
  | enforcementOnly
  | claim (firstJudgmentBefore : Finding)
  | registration (registeredBefore : Finding)
  | permission (permissionBefore : Finding)
  | unknown
deriving Repr, DecidableEq

def requiresOffer : Process → Finding
  | .noRelevantUKProceedings | .enforcementOnly => .ruledOut
  | .claim b | .registration b | .permission b => neg b
  | .unknown => .unverified

/-- Withdrawal Agreement Art.67(2)(d),(3)(d),(e) and revised SI 2018/1311
reg.16. Use for matters within the treaty's UK/Member State scope. For
settlements and authentic instruments, use the approval/conclusion or
drawing-up time in place of when the proceedings were instituted. -/
def cutoff : CivilInstant := ⟨⟨2020, 12, 31, by decide⟩, 82800⟩

def beforeCutoff : Option CivilInstant → Finding
  | none => .unverified
  | some t => if compare t cutoff = .lt then .established else .ruledOut

inductive TreatyCase
  | enforcementOrder (underlying certificationApplied : Option CivilInstant)
  | paymentOrder (applied : Option CivilInstant)
  | smallClaim (lodged : Option CivilInstant)
  | outside
  | unknown
deriving Repr, DecidableEq

def saved : TreatyCase → Finding
  | .enforcementOrder t u => (beforeCutoff t).and (beforeCutoff u)
  | .paymentOrder t | .smallClaim t => beforeCutoff t
  | .outside => .ruledOut
  | .unknown => .unverified

/-- This selects the former EU-specific exclusions only for saved purposes.
Being a saved small claim alone does not establish a full-enforcement duty. -/
structure Protection where
  internationalFull : Finding
  investmentAward1966 : Finding
  euFullOrSpecifiedOrder : Finding
  saving : TreatyCase
deriving Repr, DecidableEq

def requiresFull (p : Protection) :=
  (p.internationalFull.or p.investmentAward1966).or
    ((saved p.saving).and p.euFullOrSpecifiedOrder)

theorem no_saved_eu_exclusion (p : Protection) (h : saved p.saving = .ruledOut) :
    requiresFull p = p.internationalFull.or p.investmentAward1966 := by
  unfold requiresFull
  rw [h]
  cases p.internationalFull <;> cases p.investmentAward1966 <;> rfl

/-- Bridge to the amount calculation. Require the classification used to
select the rate to agree with the debt facts. Do not equate an unknown
country or contested territorial issue with a zero recovery. -/
def rateMatches (c : CountryFacts) : Country → Finding
  | .potential => (potential c).and (neg c.initiative)
  | .initiative .. => c.initiative.and c.decisionReached
  | .unresolved => .unverified

structure Request where
  debt : Debt
  rate : Country
  subject : Subject
  relevantClaim : Finding
  claim : Claim
  baseline : Rat
  process : Process
  offer : Offer
  reducedNPV : Rat
  protectedBy : Protection
  seekingRepayment : Bool

def rightRoute : Subject → Claim → Bool
  | .debtClaim, .judgmentOrAward _ => false
  | .debtClaim, _ => true
  | _, .judgmentOrAward _ => true
  | _, _ => false

def assess (r : Request) : Option Rat :=
  if rightRoute r.subject r.claim then
    calculation {
      qualifies := ((qualifying r.debt).and (rateMatches r.debt.country r.rate)).and
        (r.relevantClaim.and (covered r.subject))
      country := r.rate
      claim := r.claim
      baseline := r.baseline
      section6Applies := requiresOffer r.process
      offer := r.offer
      reducedNetPresentValue := r.reducedNPV
      fullEnforcementRequired := requiresFull r.protectedBy
      seekingRepayment := r.seekingRepayment }
  else none

theorem protected_no_calculation (r : Request) (h : requiresFull r.protectedBy = .established) :
    assess r = none := by
  unfold assess
  split
  · exact full_enforcement _ h
  · rfl

private def last : CivilInstant := ⟨⟨2020, 12, 31, by decide⟩, 82799⟩

example : saved (.enforcementOrder (some last) (some cutoff)) = .ruledOut ∧
    saved (.enforcementOrder (some last) none) = .unverified ∧
    saved (.enforcementOrder (some last) (some last)) = .established ∧
    saved (.smallClaim (some cutoff)) = .ruledOut ∧
    saved (.paymentOrder (some last)) = .established ∧
    requiresOffer .enforcementOnly = .ruledOut ∧
    requiresOffer (.registration .ruledOut) = .established ∧
    covered (.ukJudgment .ruledOut) = .ruledOut ∧
    covered .foreignJudgment = .established := by decide +kernel

end UKLaw.Legislation.DebtRelief2010.Scope
