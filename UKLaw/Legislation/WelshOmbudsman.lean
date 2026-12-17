import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.WelshOmbudsman

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def assentDay : PlainDate := ⟨2019, 5, 22, by decide +kernel⟩
def investigationPowersStart : PlainDate := ⟨2019, 7, 23, by decide +kernel⟩

/-- Sections 77 to 82 start on assent. Sections 1 to 76 and the schedules
    start on the appointed day under W.S.I. 2019/1096 reg. 2. -/
def sectionStart (number : Nat) : Option PlainDate :=
  if number > 0 && number ≤ 76 then some investigationPowersStart
  else if 77 ≤ number && number ≤ 82 then some assentDay else none

/-- Section 74 preserves the old Act for an investigation already begun
    which was undetermined or concerned a matter still unresolved at the cutover. -/
def previousActSurvivesForInvestigation (opened : PlainDate) (determined matterResolved : Finding) : Finding :=
  if compare opened investigationPowersStart == .lt then determined.not.or matterResolved.not else .ruledOut

inductive PreviousActSubject where
  | pensionAmendmentsAndGivingEffectProvision
  | localGovernmentAmendmentsAndGivingEffectProvision
  | consequentialAmendmentsAndGivingEffectProvision
  | subordinateLegislationMadeUnderPreviousAct
  | other
deriving DecidableEq, Repr

/-- The specific exceptions to the repeal by section 75(1). The saving
    for existing investigations in section 74 operates separately. -/
def exceptedFromRepeal : PreviousActSubject → Bool
  | .pensionAmendmentsAndGivingEffectProvision | .localGovernmentAmendmentsAndGivingEffectProvision
  | .consequentialAmendmentsAndGivingEffectProvision | .subordinateLegislationMadeUnderPreviousAct => true
  | .other => false

private def withinOneYear (startDay actionDay : PlainDate) : Bool :=
  compare actionDay startDay != .lt && compare actionDay (lastDayBeginningWith startDay 12) != .gt

/-- Section 8(1)(c) uses the day the person aggrieved first had notice. -/
def directComplaintOnTime (firstNotice submitted : PlainDate) : Bool := withinOneYear firstNotice submitted

/-- Section 9(1)(b) and (d) supply separate periods for the complaint to
    the listed authority and that authority's referral to the Ombudsman. -/
def referredComplaintOnTime (firstNotice complaintToAuthority referral : PlainDate) : Bool :=
  withinOneYear firstNotice complaintToAuthority && withinOneYear complaintToAuthority referral

/-- Section 3(4) allows the Ombudsman to investigate despite listed
    procedural defects if doing so is reasonable and the matter is within remit. -/
def proceduralRequirementsAllow (complied reasonableToInvestigateDespiteDefects : Finding) : Finding :=
  complied.or reasonableToInvestigateDespiteDefects

/-- Section 13(1) and (2) address other remedies. Subsections (3) and
    (4) separately address the authority's prior opportunity to respond. -/
def section13Allows (hasOrHadOtherRemedy unreasonableToExpectResort raised reasonableOpportunityToRespond
    reasonableToInvestigateDespiteNoOpportunity : Finding) : Finding :=
  (hasOrHadOtherRemedy.not.or unreasonableToExpectResort).and
    ((raised.and reasonableOpportunityToRespond).or reasonableToInvestigateDespiteNoOpportunity)

structure OwnInitiativeFacts where
  matterWithinRemit : Finding
  consideredPublicInterest : Finding
  reasonablySuspectsSystemicMaladministration : Finding
  professionalMeritsWithinSection15 : Finding
  reasonablySuspectsSystemicProfessionalInjustice : Finding
  appropriateConsultationCompleted : Finding
  consideredPublishedCriteria : Finding
deriving Repr

/-- The reasonable-suspicion route for systemic professional injustice
    depends on the matter being within section 15(2). -/
def ownInitiativeConditions (facts : OwnInitiativeFacts) : Finding :=
  let suspicion := facts.reasonablySuspectsSystemicMaladministration.or
    (facts.professionalMeritsWithinSection15.and facts.reasonablySuspectsSystemicProfessionalInjustice)
  facts.matterWithinRemit.and (facts.consideredPublicInterest.and
    (suspicion.and (facts.appropriateConsultationCompleted.and facts.consideredPublishedCriteria)))

/-- Section 5(3) to (5) for a duly laid draft. The count excludes days
    during a dissolution or a recess lasting more than four days. -/
def mustPublishDraftCriteria (eligibleDaysElapsed : Nat) (rejectedInStatutoryPeriod : Finding) : Finding :=
  if eligibleDaysElapsed < 40 then .ruledOut else rejectedInStatutoryPeriod.not

end UKLaw.WelshOmbudsman
