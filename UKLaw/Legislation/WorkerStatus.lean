import UKLaw.Evidence
import UKLaw.Judgments.Authority
import UKLaw.Legislation.EmploymentDismissal

/-! Worker status for an individual and a specified counterparty.
Each result asks a question under one enactment. Work abroad, excluded
occupations and special definitions outside the cited provisions require
separate review. Findings concern the true arrangement, including actual
practice and bargaining power, assessed for the statutory purpose. -/
namespace UKLaw.Legislation.WorkerStatus
open Std.Time Judgments

/-- Authorities for specific propositions in the source review. The date
of a judgment is distinct from the dates of the conduct it interprets. -/
inductive Case where
  | autoclenz | bates | pimlico | gilham | jhuti | uber | iwgb | rice
deriving Repr, DecidableEq

def Case.day : Case → PlainDate
  | .autoclenz => ⟨2011,7,27,by decide⟩
  | .bates => ⟨2014,5,21,by decide⟩
  | .pimlico => ⟨2018,6,13,by decide⟩
  | .gilham => ⟨2019,10,16,by decide⟩
  | .jhuti => ⟨2019,11,27,by decide⟩
  | .uber => ⟨2021,2,19,by decide⟩
  | .iwgb => ⟨2023,11,21,by decide⟩
  | .rice => ⟨2026,12,2,by decide⟩

def Case.weight (c : Case) (role : PropositionRole) (ctx : Context) : AuthorityEffect :=
  authorityAt ⟨.supremeCourt (.ordinaryAppeal .englandAndWales), c.day, role⟩ ctx

/-- A proposition that requires further assessment cannot automatically
determine a legal result. This includes the express observation on the
other Northern Irish enactment in Gilham [45]. -/
def reliance (c : Case) (role : PropositionRole) (ctx : Context)
    (acceptedAfterReview : Finding) : Finding :=
  match c.weight role ctx with
  | .binding | .bindingByDirection => .established
  | .persuasive _ | .normallyFollow _ => acceptedAfterReview
  | .notYetGiven | .irrelevant | .displaced | .excludedByBindingAuthority | .nonPrecedential => .ruledOut
  | _ => .unverified

/-- ERA s 230(1)–(3), Employment Rights (NI) Order art 3, NMWA s 54
and WTR reg 2. Include entered, present and past contracts. A service
contract includes an apprenticeship. Contractual labels alone never
supply these findings. Autoclenz [35], Uber [68]–[76], [85]–[87]. -/
structure Relationship where
  serviceOrApprenticeship : Finding
  otherWorkContract : Finding
  personalPerformance : Finding
  counterpartyClientOrCustomerOfOwnBusiness : Finding
deriving Repr

def limbB (r : Relationship) : Finding :=
  (r.otherWorkContract.and r.personalPerformance).and r.counterpartyClientOrCustomerOfOwnBusiness.not

def ordinary (r : Relationship) : Finding := r.serviceOrApprenticeship.or (limbB r)

theorem employeeIncluded (r : Relationship) (h : r.serviceOrApprenticeship = .established) :
    ordinary r = .established := by simp [ordinary, h, Finding.or]

/-- A genuine, virtually unfettered right operative even after acceptance
on the findings in IWGB [69]–[73] defeats the Convention argument about
these riders. The domestic statutory issue was distinct. A limited right
to swap with other operatives did not prevent the finding in Pimlico [34]. -/
inductive Substitution where
  | personalDuty | limitedToColleagues | unrestrictedInPractice | paperOnly | unresolved
deriving Repr

def personalEvidence (s : Substitution) (onWholeArrangement : Finding) : Finding :=
  match s with
  | .personalDuty => .established
  | .unrestrictedInPractice => .ruledOut
  | .limitedToColleagues | .paperOnly | .unresolved => onWholeArrangement

/-- TULRCA 1992 s 296(1), before the specific qualifications in (3).
Its scope includes those seeking work and has its own client test. -/
structure UnionWork where
  worksNormallyWorksOrSeeks : Finding
  underContractOfEmployment : Finding
  otherWorkContract : Finding
  personal : Finding
  professionalClient : Finding
  departmentalEmploymentOutsideArmedForces : Finding

def unionWorker (w : UnionWork) : Finding :=
  let other := (w.otherWorkContract.and w.personal).and w.professionalClient.not
  w.worksNormallyWorksOrSeeks.and
    ((w.underContractOfEmployment.or other).or w.departmentalEmploymentOutsideArmedForces)

/-- The specific negative conclusion about Article 11 in IWGB is only
reproduced on the reviewed factual premise. It cannot confer or remove
the freedom to join a union, or decide a claim for voluntary recognition. -/
def iwgbEmployment (s : Substitution) (matchesRiders : Finding) : Finding :=
  match s, matchesRiders with
  | .unrestrictedInPractice, .established => .ruledOut
  | _, _ => .unverified

/-- NMWA s 35 and the parallel Part IVA / Part VA home work clauses.
The place need not be the worker's own home. -/
structure HomeWork where
  forCounterpartyBusiness : Finding
  placeUnderCounterpartyControlOrManagement : Finding

def extendedHome (r : Relationship) (h : HomeWork) : Finding :=
  ((h.forCounterpartyBusiness.and h.placeUnderCounterpartyControlOrManagement.not).and
    r.otherWorkContract).and r.counterpartyClientOrCustomerOfOwnBusiness.not

/-- NMWA s 34 and WTR reg 36. Separate the party whose responsibility
it is to pay from the one actually paying. The premise concerns absence
of a worker contract with either party, assessed for this work. -/
structure Agency where
  suppliedUnderAgentPrincipalArrangements : Finding
  notWorkerForLackOfContractWithEither : Finding
  ownClientContractForWork : Finding
  agentResponsible : Finding
  principalResponsible : Finding
  agentPays : Finding
  principalPays : Finding

inductive Party where
  | agent | principal
deriving DecidableEq, Repr

def deemed (a : Agency) (p : Party) : Finding :=
  let scope := (a.suppliedUnderAgentPrincipalArrangements.and
    a.notWorkerForLackOfContractWithEither).and a.ownClientContractForWork.not
  let (own, other, pays) := match p with
    | .agent => (a.agentResponsible, a.principalResponsible, a.agentPays)
    | .principal => (a.principalResponsible, a.agentResponsible, a.principalPays)
  let basis := match own, other with
    | .established, .established => Finding.unverified
    | .ruledOut, .ruledOut => pays
    | .established, .ruledOut => Finding.established
    | .ruledOut, .established => Finding.ruledOut
    | _, _ => Finding.unverified
  scope.and basis

theorem responsibilityExcludesPaymentAlone (a : Agency)
    (agent : a.agentResponsible = .established) (other : a.principalResponsible = .ruledOut) :
    deemed a .principal = .ruledOut := by
  simp only [deemed, agent, other]
  generalize (a.suppliedUnderAgentPrincipalArrangements.and
    a.notWorkerForLackOfContractWithEither).and a.ownClientContractForWork.not = x
  cases x <;> rfl

/-- Ordinary and agency routes for working time. The home work extension
belongs to the minimum wage and whistleblowing routes. Supply .ruledOut
for the agency finding only when that statutory route is excluded. -/
def timeWorker (r : Relationship) (agencyForParty : Finding) : Finding :=
  (ordinary r).or agencyForParty

def wageWorker (r : Relationship) (h : HomeWork) (agencyForParty : Finding) : Finding :=
  (timeWorker r agencyForParty).or (extendedHome r h)

/-- NMWA s 1(2), on the assumed application of these provisions. -/
def minimumWageConditions (worker worksOrOrdinarilyWorksInUK pastCompulsorySchoolAge : Finding) : Finding :=
  (worker.and worksOrOrdinarilyWorksInUK).and pastCompulsorySchoolAge

/-- WTR reg 2. This calculation does not measure hours for the minimum wage. -/
structure Period where
  working : Finding
  atDisposal : Finding
  carryingOutActivityOrDuties : Finding
  relevantTraining : Finding
  additionalUnderRelevantAgreement : Finding

def workingTime (worker : Finding) (p : Period) : Finding :=
  worker.and ((((p.working.and p.atDisposal).and p.carryingOutActivityOrDuties).or
    p.relevantTraining).or p.additionalUnderRelevantAgreement)

/-- Uber [119], [130]–[138]. These are the findings the tribunal was
entitled to make on the facts of these drivers. Competing platforms
raise a further factual question about practical availability. -/
structure Driver where
  matchesLondonArrangement : Finding
  loggedIn : Finding
  inLicensedTerritory : Finding
  readyAndWilling : Finding
  availableInPracticeToOperator : Finding

def driverContract (d : Driver) : Finding :=
  (d.matchesLondonArrangement.and d.loggedIn).and d.inLicensedTerritory

def waitingTime (d : Driver) : Finding :=
  (driverContract d).and (d.readyAndWilling.and d.availableInPracticeToOperator)

theorem readinessOnlyAffectsWaiting (d : Driver) (x : Finding) :
    driverContract {d with readyAndWilling := x} = driverContract d := rfl

theorem simultaneousAppsRequireFacts (d : Driver)
    (contract : driverContract d = .established) (ready : d.readyAndWilling = .established)
    (openQuestion : d.availableInPracticeToOperator = .unverified) :
    waitingTime d = .unverified := by rw [waitingTime, contract, ready, openQuestion]; rfl

/-- Section 43K and article 67K. Assess the relationship with this
respondent. A separate contract with another person does not settle it.
The health and training findings include the named authority or provider
for this jurisdiction. -/
structure Extended where
  introducedOrSuppliedByThirdPerson : Finding
  substantiallyDeterminedByRespondentNotWorker : Finding
  listedHealthContractOrArrangement : Finding
  approvedNursingOrMidwiferyExperience : Finding
  courseExperienceOrEmploymentTraining : Finding
  trainingUnderEmploymentContract : Finding
  ownCourseByEducationalEstablishment : Finding

def specialist (x : Extended) : Finding :=
  let supplied := x.introducedOrSuppliedByThirdPerson.and x.substantiallyDeterminedByRespondentNotWorker
  let training := (x.courseExperienceOrEmploymentTraining.and x.trainingUnderEmploymentContract.not).and
    x.ownCourseByEducationalEstablishment.not
  ((supplied.or x.listedHealthContractOrArrangement).or x.approvedNursingOrMidwiferyExperience).or training

/-- Gilham [43]–[46] deals with judicial office for whistleblowing.
Do not infer a contract of employment, or coverage for every office. -/
def officeRoute (judicialOffice : Finding) (jurisdiction : EmploymentDismissal.Jurisdiction)
    (ctx : Context) (accepted : Finding) : Finding :=
  let role := match jurisdiction with
    | .greatBritain => PropositionRole.ratio
    | .northernIreland => PropositionRole.obiter
  match reliance .gilham role ctx accepted with
  | .established => judicialOffice
  | _ => judicialOffice.and .unverified

def disclosureWorker (r : Relationship) (h : HomeWork) (x : Extended) (office : Finding) : Finding :=
  (((ordinary r).or (extendedHome r h)).or (specialist x)).or office

theorem officeSufficesForDisclosure (r : Relationship) (h : HomeWork) (x : Extended) :
    disclosureWorker r h x .established = .established := by
  unfold disclosureWorker
  generalize ((ordinary r).or (extendedHome r h)).or (specialist x) = w
  cases w <;> rfl

/-- Section 43KA and article 67KA. These deem employment for the
specified disclosure, detriment and unfair dismissal protections only.
The appropriate statutory officer must be the respondent. -/
inductive Office where
  | constable | policeCadet | other | unresolved

def deemedForDisclosure (j : EmploymentDismissal.Jurisdiction) (o : Office)
    (heldOutsideEmployment relevantOfficer : Finding) : Finding :=
  let covered := match j, o with
    | _, .constable | .greatBritain, .policeCadet => Finding.established
    | _, .unresolved => .unverified
    | _, _ => .ruledOut
  (covered.and heldOutsideEmployment).and relevantOfficer

structure Standing where
  worker : Finding
  employee : Finding
deriving Repr

def standing (r : Relationship) (h : HomeWork) (x : Extended)
    (judicialOfficeRoute deemedOfficerEmployment : Finding) : Standing :=
  ⟨(disclosureWorker r h x judicialOfficeRoute).or deemedOfficerEmployment,
    r.serviceOrApprenticeship.or deemedOfficerEmployment⟩

theorem officerDeemingIncludesBoth (r : Relationship) (h : HomeWork) (x : Extended)
    (office : Finding) :
    standing r h x office .established = ⟨.established, .established⟩ := by
  unfold standing
  cases disclosureWorker r h x office <;> cases r.serviceOrApprenticeship <;> rfl

end UKLaw.Legislation.WorkerStatus
