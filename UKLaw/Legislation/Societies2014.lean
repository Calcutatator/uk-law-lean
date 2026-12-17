import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Legislation.Societies2014

open Std.Time Interpretation.AppointedCommencement

def consolidationDay : PlainDate := ⟨2014, 8, 1, by decide +kernel⟩

/-- Relative legal order on 1 August, without assigning an invented clock time. -/
inductive Stage where
  | beforeAppointment
  | sectionOneOf2010Act
  | consolidation
  | consequentialRegulations
  | arrangementsOrder
deriving DecidableEq, Repr

def expressPredecessor : Stage → Option Stage
  | .beforeAppointment | .sectionOneOf2010Act => none
  | .consolidation => some .sectionOneOf2010Act
  | .consequentialRegulations => some .consolidation
  | .arrangementsOrder => some .consequentialRegulations

/-- Every date and every immediate predecessor must agree. In particular,
    a common printed date alone cannot establish this order. -/
structure Start where
  stage : Stage
  onDay : PlainDate
  follows : Option Stage
deriving DecidableEq, Repr

def validSequence (rows : List Start) : Bool :=
  rows.map (·.stage) == [.sectionOneOf2010Act, .consolidation, .consequentialRegulations, .arrangementsOrder] &&
    rows.all (fun r => r.onDay == consolidationDay && r.follows == expressPredecessor r.stage)

/-- S.I. 2014/183 art. 3, 2010 Act s. 8 and 2014 Act ss. 151(4), 154, Sch. 7.
    This describes the provision itself. Its consequences depend on the savings. -/
def sectionOne2010InForce (t : Territory) (stage : Stage) : Bool :=
  t != .northernIreland && stage == .sectionOneOf2010Act

/-- At the end of a civil day the immediately superseded provision has
    never remained in force under this sequence. -/
def lastStageOn (day : PlainDate) : Stage :=
  if compare day consolidationDay == .lt then .beforeAppointment else .arrangementsOrder

theorem noDayEndsWithSectionOneInForce (t : Territory) (day : PlainDate) :
    sectionOne2010InForce t (lastStageOn day) = false := by
  unfold lastStageOn
  split <;> cases t <;> decide +kernel

inductive OriginalRoot where
  | sectionNumber (n : Nat)
  | scheduleNumber (n : Nat)
deriving DecidableEq, Repr

/-- Section 153. The source ledger supplies the sections belonging to the two
    chapters. Section 152 has a separate rule. The amendment, transitory and
    repeal schedules need an examination of the provisions they affect. -/
def originalExtent (p : OriginalRoot) (t : Territory) : Finding :=
  let gb := t != .northernIreland
  let known (b : Bool) : Finding := if b then .established else .ruledOut
  match p with
  | .sectionNumber n =>
    if n == 0 || 155 < n || n == 152 then .unverified
    else if [59, 60, 61].contains n then known (t == .england || t == .wales)
    else if [62, 63, 64].contains n then known (t == .scotland)
    else known (gb || [136, 147, 153, 154, 155].contains n)
  | .scheduleNumber n =>
    if [1, 2, 3].contains n then known gb
    else if n == 5 then .established
    else .unverified

/-- Commencement of the original text at the given root. The inquiry concerns
    original enactment, independently of later edits, exclusions and savings. -/
def originalStart (p : OriginalRoot) (t : Territory) : Assessment PlainDate :=
  match originalExtent p t with
  | .established => .established consolidationDay
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .territorialExtent

/-- Sections 1 and 150. The inputs refer to the position immediately before
    1 August, including societies treated as registered under the 1965 Act. -/
def preCommencementSociety (registeredUnder1965 treatedAsRegistered : Finding) : Finding :=
  registeredUnder1965.or treatedAsRegistered

/-- Section 150(2) covers acknowledgements and registered rules or amendments,
    including an item treated as such immediately before 1 August. -/
def recognisedEarlierRecord (preCommencement recordUnder1965 deemedRecord : Finding) : Finding :=
  preCommencement.and (recordUnder1965.or deemedRecord)

theorem priorRegistrationSuffices (other : Finding) :
    preCommencementSociety .established other = .established ∧
    preCommencementSociety other .established = .established := by
  cases other <;> decide +kernel

inductive Reference where
  | toNewProvisionForEarlierMatter (oldProvisionHadEffect : Finding)
  | toRepealedProvisionForNewMatter (newProvisionHasEffect : Finding)
  | toRepealedEnactmentInLaterDocument (madeServedOrIssuedAfterRepeal : Finding)
deriving DecidableEq, Repr

/-- Schedule 5 paras. 2, 3, 6 and 9. A corresponding provision must be
    established and the context must permit the reading. Paragraph 6(2)
    expressly subordinates paras. 1–5 to specific transitional provisions. -/
def readCorrespondingReference (ref : Reference)
    (correspondence contextPermits specificSavingOverrides : Finding) : Finding :=
  let common := correspondence.and contextPermits
  match ref with
  | .toNewProvisionForEarlierMatter covered
  | .toRepealedProvisionForNewMatter covered =>
    common.and (covered.and specificSavingOverrides.not)
  | .toRepealedEnactmentInLaterDocument issued => common.and issued

/-- Schedule 5 paras. 5–6. This is the general continuation route, including
    things treated as done under a predecessor. A specific saving is separate. -/
def generalContinuation (underRepealedProvision effectiveImmediatelyBefore
    correspondence specificSavingOverrides : Finding) : Finding :=
  underRepealedProvision.and (effectiveImmediatelyBefore.and
    (correspondence.and specificSavingOverrides.not))

theorem expiredThingCannotContinueByParagraphFive (a b c : Finding) :
    generalContinuation a .ruledOut b c = .ruledOut := by
  cases a <;> rfl

theorem noAutomaticResolutionOfAnOldReference (f g : Finding) :
    readCorrespondingReference (.toRepealedProvisionForNewMatter f)
      .established .unverified g ≠ .established := by
  cases f <;> cases g <;> decide +kernel

/-- Schedule 5 paras. 7 and 8(2) both preserve operation to the extent
    a qualifying saving remains capable of effect and is not specifically
    reproduced. Paragraph 8(1) separately protects earlier saved repeals. -/
def unreproducedSaving (qualifyingSaving specificallyReproduced remainsCapable : Finding) : Finding :=
  qualifyingSaving.and (specificallyReproduced.not.and remainsCapable)

inductive OrdinarySociety where
  | coOperative (fcaSatisfiedGenuine investmentReturnMainObject : Finding)
  | communityBenefit (fcaSatisfiedCommunityPurpose : Finding)
deriving DecidableEq, Repr

def qualifyingPurpose : OrdinarySociety → Finding
  | .coOperative satisfied excluded => satisfied.and excluded.not
  | .communityBenefit satisfied => satisfied

/-- Section 2(2)(b). For precisely two members, each must be a registered society. -/
def membershipCondition (members : Nat) (bothRegistered : Finding) : Finding :=
  if 3 ≤ members then .established else if members == 2 then bothRegistered else .ruledOut

/-- The evidence for each mandatory matter includes any cross-referenced
    legal test. A common seal is optional under the thirteenth matter. -/
structure RulesEvidence where
  compliantName : Finding
  objects : Finding
  registeredOffice : Finding
  membership : Finding
  meetingsVotingAndAmendment : Finding
  committeeAndOfficers : Finding
  maximumShareholding : Finding
  borrowingAndDeposits : Finding
  shares : Finding
  audit : Finding
  withdrawalAndClaims : Finding
  profits : Finding
  willHaveSeal : Finding
  sealCustodyAndUse : Finding
  investment : Finding
deriving DecidableEq, Repr

def RulesEvidence.meetsSection14 (r : RulesEvidence) : Finding :=
  [r.compliantName, r.objects, r.registeredOffice, r.membership,
   r.meetingsVotingAndAmendment, r.committeeAndOfficers, r.maximumShareholding,
   r.borrowingAndDeposits, r.shares, r.audit, r.withdrawalAndClaims, r.profits,
   r.willHaveSeal.not.or r.sealCustodyAndUse, r.investment].foldl Finding.and .established

/-- Ordinary applications under section 2. Credit unions have their own route.
    The input for rules concerns all applicable matters under section 14. -/
structure Application where
  form : OrdinarySociety
  industryBusinessOrTrade : Finding
  members : Nat
  bothRegistered : Finding
  rules : RulesEvidence
  officeInGreatBritainOrChannelIslands : Finding
deriving DecidableEq, Repr

def Application.sectionTwoConditions (a : Application) : Finding :=
  a.industryBusinessOrTrade.and ((qualifyingPurpose a.form).and
    ((membershipCondition a.members a.bothRegistered).and
      (a.rules.meetsSection14.and a.officeInGreatBritainOrChannelIslands)))

/-- Section 3(1) signature routes and minimum number of copies for an
    ordinary application. Sending the application to the FCA is also required. -/
def ordinaryApplicationDelivered (sentToFca secretaryAndThreeMembers
    allMembersAreRegisteredSocieties secretariesOfTwo : Finding)
    (electronic : Bool) (ruleCopies : Nat) : Finding :=
  if ruleCopies < (if electronic then 1 else 2) then .ruledOut
  else sentToFca.and (secretaryAndThreeMembers.or
    (allMembersAreRegisteredSocieties.and secretariesOfTwo))

/-- Section 3(2). Only an established finding of the FCA's satisfaction
    with all applicable requirements establishes the two duties. -/
inductive RegistrationDuty where
  | register
  | giveSealedAcknowledgement
deriving DecidableEq, Repr

def ordinaryDuties : Finding → Assessment (List RegistrationDuty)
  | .established => .established [.register, .giveSealedAcknowledgement]
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

/-- Section 3(5). Registration vests property previously held for the society
    in trust. This test is specific to the property in question. -/
def propertyVests (registration propertyHeldInTrustAtRegistration : Finding) : Finding :=
  registration.and propertyHeldInTrustAtRegistration

/-- Section 3(6). The proceedings must be pending by or against the trustees. -/
def proceedingsByOrAgainstSociety (registration pendingByOrAgainstTrustees : Finding) : Finding :=
  registration.and pendingByOrAgainstTrustees

/-- Sections 4(1)–(2) and 67(2). Amounts are in pence, using the highest
    payment and single-depositor amounts and the shortest period of notice.
    Failure of this exception alone does not establish a banking business. -/
def depositException (largestPayment largestForOneDepositor minimumClearDays : Nat) : Bool :=
  largestPayment ≤ 40000 && largestForOneDepositor ≤ 40000 && 2 ≤ minimumClearDays

def bankingBar (withdrawableShareCapital bankingObjectAfterException : Finding) : Finding :=
  withdrawableShareCapital.and bankingObjectAfterException

theorem twoRegisteredMembersSufficeForMembership :
    membershipCondition 2 .established = .established ∧
    membershipCondition 2 .ruledOut = .ruledOut ∧
    membershipCondition 2 .unverified = .unverified := by decide +kernel

theorem threeMembersSufficeForMembership (n : Nat) (f : Finding) (h : 3 ≤ n) :
    membershipCondition n f = .established := by
  simp [membershipCondition, h]

theorem paperApplicationNeedsTwoCopies (a b c d : Finding) :
    ordinaryApplicationDelivered a b c d false 1 = .ruledOut := by rfl

theorem investmentReturnExclusion (f : Finding) :
    qualifyingPurpose (.coOperative f .established) = .ruledOut := by
  cases f <;> decide +kernel

end UKLaw.Legislation.Societies2014
