import UKLaw.Core

/-! Bribery Act 2010. Findings are supplied or derived propositions about
one alleged course of conduct. A missing fact remains open. A court's
evaluation of the facts and the standard of proof are external inputs. -/
namespace UKLaw.Legislation.Bribery2010
open Std.Time

def reverseFinding : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

def anyOf (xs : List Finding) : Finding := xs.foldr Finding.or .ruledOut
def allOf (xs : List Finding) : Finding := xs.foldr Finding.and .established

/-- Sections 3–5. Business includes trade or profession. Expectations
are assessed by the reasonable person in the UK. The trust breach must
concern manner or reasons and arise from the particular position. -/
structure FunctionFacts where
  publicFunction : Finding
  business : Finding
  employment : Finding
  forBody : Finding
  goodFaith : Finding
  impartiality : Finding
  positionOfTrust : Finding
deriving Repr, DecidableEq

def kind (f : FunctionFacts) :=
  anyOf [f.publicFunction, f.business, f.employment, f.forBody]

def relevant (f : FunctionFacts) :=
  (kind f).and (anyOf [f.goodFaith, f.impartiality, f.positionOfTrust])

/-- s.5(2)–(3). A reason to disregard local custom under this rule.
Written permission or requirement may come from an applicable published
judicial decision. Absence of the bar cannot establish an expectation. -/
def disregardCustom (subjectToUKLaw constitutionOrLegislation publishedJudgment : Finding) :=
  (reverseFinding subjectToUKLaw).and
    (reverseFinding (constitutionOrLegislation.or publishedJudgment))

structure Performance where
  currentPerformanceOrFailure : Finding
  connectedToPastPerformance : Finding
  breachGoodFaith : Finding
  breachImpartiality : Finding
  breachTrustExpectation : Finding
deriving Repr, DecidableEq

/-- Failure to perform can itself be the breach. Section 4(3) reaches
connected acts and omissions arising out of a past performance. -/
def improper (f : FunctionFacts) (p : Performance) :=
  allOf [relevant f, p.currentPerformanceOrFailure.or p.connectedToPastPerformance,
         anyOf [f.goodFaith.and p.breachGoodFaith, f.impartiality.and p.breachImpartiality,
                f.positionOfTrust.and p.breachTrustExpectation]]

theorem irrelevant_never_improper (f : FunctionFacts) (p : Performance)
    (h : relevant f = .ruledOut) : improper f p = .ruledOut := by
  simp [improper, allOf, h, Finding.and]

theorem local_custom_exception (uk law : Finding) :
    disregardCustom uk law .established = .ruledOut := by
  cases uk <;> cases law <;> rfl

/-- s.1. The intent and belief concern improper performance as defined
in ss.3–5. Neither case requires actual acceptance or actual performance.
The last two facts are retained to test the express irrelevancies. -/
structure Offer where
  offers : Finding
  promises : Finding
  gives : Finding
  advantageToAnother : Finding
  intendsInducement : Finding
  intendsReward : Finding
  knowsOrBelievesAcceptanceImproper : Finding
  intermediary : Finding
  recipientPerforms : Finding
deriving Repr, DecidableEq

def transfer (o : Offer) :=
  (anyOf [o.offers, o.promises, o.gives]).and o.advantageToAnother

def caseOne (o : Offer) :=
  (transfer o).and (o.intendsInducement.or o.intendsReward)

def caseTwo (o : Offer) :=
  (transfer o).and o.knowsOrBelievesAcceptanceImproper

def sectionOne (o : Offer) := (caseOne o).or (caseTwo o)

theorem routing_irrelevant (o : Offer) (indirect same : Finding) :
    sectionOne {o with intermediary := indirect, recipientPerforms := same} = sectionOne o := rfl

/-- s.2. The Case 6 connection is to an anticipated or actual request,
agreement or acceptance of an advantage. The performer is R or someone
else acting at R's request or with R's assent or acquiescence. -/
structure Receiving where
  requestsAgreesOrAcceptsAdvantage : Finding
  intendsConsequentImproperPerformance : Finding
  receiptStepItselfImproper : Finding
  asRewardForImproperPerformance : Finding
  inAnticipationOrConsequence : Finding
  improperPerformance : Finding
  performedByR : Finding
  performedByAnotherWithRequestAssentOrAcquiescence : Finding
  intermediary : Finding
  benefitsR : Finding
  recipientAwareOfImpropriety : Finding
  performerAwareOfImpropriety : Finding
deriving Repr, DecidableEq

def caseThree (r : Receiving) :=
  r.requestsAgreesOrAcceptsAdvantage.and r.intendsConsequentImproperPerformance

def caseFour (r : Receiving) :=
  r.requestsAgreesOrAcceptsAdvantage.and r.receiptStepItselfImproper

def caseFive (r : Receiving) :=
  r.requestsAgreesOrAcceptsAdvantage.and r.asRewardForImproperPerformance

def caseSix (r : Receiving) :=
  allOf [r.inAnticipationOrConsequence, r.improperPerformance,
         r.performedByR.or r.performedByAnotherWithRequestAssentOrAcquiescence]

def sectionTwo (r : Receiving) := anyOf [caseThree r, caseFour r, caseFive r, caseSix r]

theorem recipient_routing (r : Receiving) (indirect benefit : Finding) :
    sectionTwo {r with intermediary := indirect, benefitsR := benefit} = sectionTwo r := rfl

theorem awareness_cases_four_to_six (r : Receiving) (rk pk : Finding) :
    let changed := {r with recipientAwareOfImpropriety := rk, performerAwareOfImpropriety := pk}
    (caseFour changed, caseFive changed, caseSix changed) = (caseFour r, caseFive r, caseSix r) := rfl

/-- s.6(7). Choose the governing source for written permission.
The UK rule takes priority even for officials of international bodies. -/
inductive LawSource | uk | organisation | foreign | unresolved
deriving Repr, DecidableEq

def applicable (uk international : Finding) : LawSource :=
  match uk, international with
  | .established, _ => .uk
  | .ruledOut, .established => .organisation
  | .ruledOut, .ruledOut => .foreign
  | _, _ => .unresolved

structure Official where
  foreignOffice : Finding
  foreignPublicFunction : Finding
  internationalOfficialOrAgent : Finding
  subjectToUKLaw : Finding
  ukPermitsOrRequiresInfluence : Finding
  rulesPermitOrRequireInfluence : Finding
  foreignWrittenLawPermitsOrRequiresInfluence : Finding
  toOfficial : Finding
  toOtherAtRequestOrWithAssentOrAcquiescence : Finding
  intendsOfficialInfluence : Finding
  intendsBusinessOrAdvantage : Finding
deriving Repr, DecidableEq

def permission (f : Official) : Finding :=
  match applicable f.subjectToUKLaw f.internationalOfficialOrAgent with
  | .uk => f.ukPermitsOrRequiresInfluence
  | .organisation => f.rulesPermitOrRequireInfluence
  | .foreign => f.foreignWrittenLawPermitsOrRequiresInfluence
  | .unresolved => .unverified

/-- The permission is to be influenced in an official capacity. Influence
includes omission and use of position even outside actual authority. -/
def sectionSix (o : Offer) (f : Official) :=
  allOf [reverseFinding (permission f),
         anyOf [f.foreignOffice, f.foreignPublicFunction, f.internationalOfficialOrAgent],
         transfer o, f.toOfficial.or f.toOtherAtRequestOrWithAssentOrAcquiescence,
         f.intendsOfficialInfluence, f.intendsBusinessOrAdvantage]

theorem written_permission (o : Offer) (f : Official) (h : permission f = .established) :
    sectionSix o f = .ruledOut := by simp [sectionSix, h, allOf, reverseFinding, Finding.and]

/-- s.12(1)–(4) for a UK-wide question about ss.1, 2 and 6.
A close connection must be one listed at the time of conduct. -/
structure Place where
  partInUK : Finding
  abroadWouldFormPart : Finding
  closeConnection : Finding
deriving Repr, DecidableEq

def reaches (p : Place) :=
  p.partInUK.or (allOf [reverseFinding p.partInUK, p.abroadWouldFormPart, p.closeConnection])

/-- s.7(3)(b) omits s.12(2)(c) and (4) only. -/
def reachesForPrevention (p : Place) :=
  p.partInUK.or ((reverseFinding p.partInUK).and p.abroadWouldFormPart)

theorem connection_omitted (p : Place) (link : Finding) :
    reachesForPrevention {p with closeConnection := link} = reachesForPrevention p := rfl

theorem overseas_distinction :
    let p : Place := ⟨.ruledOut, .established, .ruledOut⟩
    reaches p = .ruledOut ∧ reachesForPrevention p = .established := by decide +kernel

/-- s.7(5). Treat a partnership as such only within the statutory
definition. A foreign body or partnership needs at least part of its
business in the UK. -/
inductive Form | domesticBody | domesticPartnership | foreignBody | foreignPartnership | other | unresolved
deriving Repr, DecidableEq

def organisation (form : Form) (businessAnywhere businessInUK : Finding) :=
  match form with
  | .domesticBody | .domesticPartnership => businessAnywhere.or businessInUK
  | .foreignBody | .foreignPartnership => businessInUK
  | .other => .ruledOut
  | .unresolved => .unverified

/-- s.8. Services must be evaluated on all circumstances independently
of the bribe. A negative finding means the contrary has been shown.
For an employee the presumption operates if rebuttal failed. A pending
inquiry into rebuttal is distinct from failure to rebut. -/
inductive ServiceEvidence | performs | contraryShown | noContraryShown | unresolved
deriving Repr, DecidableEq

def associated (employee : Finding) (services : ServiceEvidence) : Finding :=
  match services with
  | .performs => .established
  | .contraryShown => .ruledOut
  | .noContraryShown => if employee = .established then .established else .unverified
  | .unresolved => .unverified

theorem rebuttal (employee : Finding) : associated employee .contraryShown = .ruledOut := rfl
theorem no_presumption_for_other : associated .ruledOut .noContraryShown = .unverified := rfl

/-- A s.7 predicate requires the underlying s.1 or s.6 conditions
including any applicable individual defences, ignoring only the connection
requirement. Section 2 alone is insufficient. No prosecution is required. -/
structure Predicate where
  oneAfterDefences : Finding
  sixAfterDefences : Finding
  twoOnly : Finding
  prosecuted : Finding
  place : Place
deriving Repr, DecidableEq

/-- Construct the two predicates for a single offer. This assumes other
personal defences and capacity have been addressed. Section 13(6) excludes
a section 1 offence which would also be an offence under section 6.
Necessity here is the proved statutory condition under s.13(1). -/
def fromOffer (o : Offer) (f : Official) (p : Place) (necessary prosecuted : Finding) : Predicate :=
  let six := sectionSix o f
  let defence := necessary.and (reverseFinding six)
  ⟨(sectionOne o).and (reverseFinding defence), six, .ruledOut, prosecuted, p⟩

def bribes (p : Predicate) :=
  (p.oneAfterDefences.or p.sixAfterDefences).and (reachesForPrevention p.place)

theorem official_route_survives (o : Offer) (f : Official) (p : Place) (necessary prosecuted : Finding)
    (inScope : reachesForPrevention p = .established) (six : sectionSix o f = .established) :
    bribes (fromOffer o f p necessary prosecuted) = .established := by
  simp [bribes, fromOffer, inScope, six, Finding.or, Finding.and, reverseFinding]
  <;> cases sectionOne o <;> cases necessary <;> rfl

theorem no_prosecution_requirement (p : Predicate) (prosecution : Finding) :
    bribes {p with prosecuted := prosecution} = bribes p := rfl

theorem receipt_alone_insufficient (place : Place) (charged : Finding) :
    bribes ⟨.ruledOut, .ruledOut, .established, charged, place⟩ = .ruledOut := by
  simp [bribes, Finding.or, Finding.and]

structure CompanyCase where
  form : Form
  businessAnywhere : Finding
  businessInUK : Finding
  employee : Finding
  services : ServiceEvidence
  predicate : Predicate
  intendsBusinessForC : Finding
  intendsBusinessAdvantageForC : Finding
  adequateProceduresProved : Finding
deriving Repr, DecidableEq

def elements (c : CompanyCase) :=
  allOf [organisation c.form c.businessAnywhere c.businessInUK,
         associated c.employee c.services, bribes c.predicate,
         c.intendsBusinessForC.or c.intendsBusinessAdvantageForC]

/-- s.7(2) is a defence for the organisation to prove. A pending
evaluation of adequacy does not establish failure of the defence. -/
def prevention (c : CompanyCase) :=
  (reverseFinding c.adequateProceduresProved).and (elements c)

theorem adequate_defence (c : CompanyCase) :
    prevention {c with adequateProceduresProved := .established} = .ruledOut := by
  simp [prevention, reverseFinding, Finding.and]

theorem open_defence (c : CompanyCase) (h : elements c = .established)
    (u : c.adequateProceduresProved = .unverified) : prevention c = .unverified := by
  rw [prevention, u, h]
  rfl

/-- s.19(5)–(6). Assumes a qualifying former offence and the relevant
abolition or repeal under s.17 and Schedule 2. A later constituent act
cannot defeat an earlier one for this particular saving. -/
def savedEarlier (constituents : List PlainDate) : Bool :=
  constituents.any fun d => compare d ⟨2011, 7, 1, by decide⟩ == .lt

theorem cross_boundary (more : List PlainDate) :
    savedEarlier (⟨2011, 6, 30, by decide⟩ :: more) = true := by
  have h : (compare (⟨2011, 6, 30, by decide⟩ : PlainDate) ⟨2011, 7, 1, by decide⟩ == .lt) = true :=
    by decide +kernel
  simp [savedEarlier, h]

end UKLaw.Legislation.Bribery2010
