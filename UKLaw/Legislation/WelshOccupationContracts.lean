import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.WelshOccupationContracts

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

/-- Sections 239, 242 and 257 of the 2016 Act and article 2 of S.I. 2022/906. -/
def appointedDay : PlainDate := ⟨2022, 12, 1, by decide +kernel⟩

def lastInitialNoticeDay : PlainDate := lastDayBeginningWith appointedDay 2
def lastInformationDay : PlainDate := lastDayBeginningWith appointedDay 6
def statementTransitionDay : PlainDate := lastInformationDay.addDays 1

inductive Tenure where
  | tenancy
  | licence
  | unverified
deriving DecidableEq, Repr

inductive PreviousTenure where
  | secure
  | assured
  | assuredAgricultural
  | introductory
  | demoted
  | other
  | unverified
deriving DecidableEq, Repr

inductive Notice where
  | given (time : CivilInstant)
  | absent
  | unverified
deriving Repr

/-- A given notice has the required content and was given to the required recipient. -/
def Notice.givenBy (notice : Notice) (limit : CivilInstant) : Finding :=
  match notice with
  | .given time => if compare time limit == .gt then .ruledOut else .established
  | .absent => .ruledOut
  | .unverified => .unverified

private def endOfDay (day : PlainDate) : CivilInstant := ⟨day, 86399⟩

inductive Party where
  | individual (age : Nat)
  | organisation
  | unverified
deriving Repr

/-- Section 7(6), with the specific protection in Schedule 12 paragraph 2A. -/
def eligibleContractHolder (party : Party) (protectedConvertedLicence : Finding) : Finding :=
  match party with
  | .organisation => .established
  | .individual age =>
    if age ≥ 18 then .established
    else if age ≥ 16 then protectedConvertedLicence
    else .ruledOut
  | .unverified => .unverified

structure Agreement where
  welshDwellingWithinSection246 : Finding
  individualPartyEntitledToOccupyAsHome : Finding
  otherIndividualEntitledToOccupyAsHome : Finding
  rentOrOtherConsiderationPayable : Finding
  parties : List Party
  holidayAccommodation : Finding
  careInstitution : Finding
  temporaryExpedient : Finding
  sharedAccommodationException : Finding
  excludedByParagraph7ApartFromAgeAndAsylumSupport : Finding
  asylumSupportAccommodation : Finding
deriving Repr

inductive ScheduleTwoTiming where
  | ordinary
  | localAuthorityHomelessness (satisfiedItOwesSection75Duty : Finding)
  | arrangedHomelessness (notificationPeriodStart : Option PlainDate) (earlyNotice : Notice)
  | supportedAccommodation (landlordIntendsNoOccupationContract : Finding)
      (lastDayOfRelevantPeriod : Option PlainDate)
  | unverified
deriving Repr

private def pastEnd (day : PlainDate) (lastDay : Option PlainDate) : Finding :=
  match lastDay with
  | some ending => if compare day ending == .gt then .established else .ruledOut
  | none => .unverified

/-- Schedule 2 paragraphs 11–14. The agreement must subsist on the assessed
    day. The supported period end incorporates any preceding tenancies and
    effective extensions. An exclusion under paragraph 7 is checked separately. -/
def timingAllowsOccupationContract (day : PlainDate) : ScheduleTwoTiming → Finding
  | .ordinary => .established
  | .localAuthorityHomelessness duty => duty
  | .arrangedHomelessness start notice =>
    let ending := start.map (fun notified => lastDayBeginningWith notified 12)
    let givenBy := ending.map (fun lastDay => if compare day lastDay == .lt then day else lastDay)
    (pastEnd day ending).or (givenBy.map (notice.givenBy ∘ endOfDay) |>.getD .unverified)
  | .supportedAccommodation intendsNoContract ending =>
    intendsNoContract.not.or (pastEnd day ending)
  | .unverified => .unverified

private def occupationBasis (agreement : Agreement) (considerationRequired : Finding)
    (notice : Finding) (requiresNotice : Finding) : Finding :=
  let consideration := agreement.rentOrOtherConsiderationPayable.or considerationRequired.not
  let withinSectionSeven := agreement.individualPartyEntitledToOccupyAsHome.and consideration
  let throughNotice := (agreement.otherIndividualEntitledToOccupyAsHome.or
    (agreement.individualPartyEntitledToOccupyAsHome.and consideration.not)).and notice
  withinSectionSeven.and (requiresNotice.not.or notice) |>.or (withinSectionSeven.not.and throughNotice)

/-- Sections 7 and 246 with Schedule 2. A qualifying tenancy or licence must
    subsist on the assessed day. A paragraph 1 or 3 notice is due by the time
    of making. -/
def newOccupationContract (day : PlainDate) (made : CivilInstant) (agreement : Agreement)
    (notice : Notice) (timing : ScheduleTwoTiming) : Finding :=
  if compare day made.day == .lt || compare day appointedDay == .lt then .ruledOut
  else
    let holder := agreement.parties.foldl
      (fun result party => result.or (eligibleContractHolder party .ruledOut)) .ruledOut
    let requiresNotice := [agreement.holidayAccommodation, agreement.careInstitution,
      agreement.temporaryExpedient, agreement.sharedAccommodationException].foldl Finding.or .ruledOut
    let absoluteExclusion := agreement.excludedByParagraph7ApartFromAgeAndAsylumSupport.or
      agreement.asylumSupportAccommodation
    [agreement.welshDwellingWithinSection246, holder, absoluteExclusion.not,
     occupationBasis agreement .established (notice.givenBy made) requiresNotice,
     timingAllowsOccupationContract day timing].foldl Finding.and .established

structure Conversion where
  existedImmediatelyBeforeAppointedDay : Finding
  form : Tenure
  previousTenure : PreviousTenure
  paragraphTwoFiveDisappliesSupportedAccommodationRules : Finding
deriving Repr

private def formerTenureIs (conversion : Conversion) (descriptions : List PreviousTenure) : Finding :=
  if conversion.previousTenure == .unverified then .unverified
  else if descriptions.contains conversion.previousTenure then .established else .ruledOut

private def tenureIs (conversion : Conversion) (form : Tenure) : Finding :=
  if conversion.form == .unverified then .unverified
  else if conversion.form == form then .established else .ruledOut

/-- Section 240 and Schedule 12 paragraphs 2 and 2A. A qualifying notice given
    in the initial period can establish conversion as of the appointed day. The
    paragraph 2(5) finding records whether a converted licence is within the
    exception to the rules about supported accommodation. -/
def convertedOccupationContract (agreement : Agreement) (conversion : Conversion)
    (notice : Notice) (timing : ScheduleTwoTiming) : Finding :=
  let formerSecureOrAssured := formerTenureIs conversion [.secure, .assured, .assuredAgricultural]
  let mainstreamTenancy := formerTenureIs conversion [.secure, .assured, .assuredAgricultural, .introductory, .demoted]
  let tenancy := tenureIs conversion .tenancy
  let careException := agreement.careInstitution.and (tenancy.or mainstreamTenancy).not
  let temporaryException := agreement.temporaryExpedient.and (tenancy.and mainstreamTenancy).not
  let needsNotice := [agreement.holidayAccommodation, careException, temporaryException,
    agreement.sharedAccommodationException].foldl Finding.or .ruledOut
  let absoluteExclusion := agreement.excludedByParagraph7ApartFromAgeAndAsylumSupport.or
    (agreement.asylumSupportAccommodation.and formerSecureOrAssured.not)
  let protectedConvertedLicence := (tenureIs conversion .licence).and
    (formerTenureIs conversion [.secure, .assuredAgricultural])
  let holder := agreement.parties.foldl
    (fun result party => result.or (eligibleContractHolder party protectedConvertedLicence)) .ruledOut
  let specialTiming := match timing with
    | .supportedAccommodation .. =>
      (tenancy.or conversion.paragraphTwoFiveDisappliesSupportedAccommodationRules).or
        (timingAllowsOccupationContract appointedDay timing)
    | _ => timingAllowsOccupationContract appointedDay timing
  [conversion.existedImmediatelyBeforeAppointedDay, agreement.welshDwellingWithinSection246, holder,
   absoluteExclusion.not, specialTiming,
   occupationBasis agreement (formerTenureIs conversion [.assuredAgricultural]).not
     (notice.givenBy (endOfDay lastInitialNoticeDay)) needsNotice].foldl Finding.and .established

/-- Sections 9 and 10. The social landlord exclusion concerns the registered
    social landlord route. A qualifying housing co-operative is a listed
    authority only to the extent of dwellings under its agreement. -/
def isCommunityLandlord (listedAuthorityForDwelling registeredSocialLandlord
    fullyMutualOrCooperativeAssociation privateRegisteredProvider : Finding) : Finding :=
  listedAuthorityForDwelling.or
    ((registeredSocialLandlord.and fullyMutualOrCooperativeAssociation.not).or privateRegisteredProvider)

structure LandlordContractFacts where
  communityLandlord : Finding
  withinScheduleThree : Finding
  noticeUnderSectionThirteen : Notice
  otherCommunityStandardException : Finding
  noticeOfSecureContract : Notice
deriving Repr

/-- Sections 11, 13 and 17. Separate findings identify Schedule 3 and the
    contracts arising under sections 116, 184 and 238. -/
def secureAtFormation (lastNoticeTime : CivilInstant) (facts : LandlordContractFacts) : Finding :=
  let scheduleThreeException := facts.withinScheduleThree.and (facts.noticeUnderSectionThirteen.givenBy lastNoticeTime)
  let communitySecure := (facts.otherCommunityStandardException.or scheduleThreeException).not
  let privateSecure := facts.noticeOfSecureContract.givenBy lastNoticeTime
  match facts.communityLandlord with
  | .established => communitySecure
  | .ruledOut => privateSecure
  | .unverified => if communitySecure == privateSecure then communitySecure else .unverified

/-- Schedule 12 paragraphs 3–9. Additional standard-contract exceptions are
    reviewed separately, including starter, prohibited conduct and fixed
    term contracts for which a premium was paid. -/
def secureOnConversion (facts : LandlordContractFacts) (conversion : Conversion)
    (formerLandlordPrivate additionalStandardException : Finding) : Finding :=
  secureAtFormation (endOfDay lastInitialNoticeDay)
    { facts with
      communityLandlord := facts.communityLandlord.or
        ((formerTenureIs conversion [.secure]).and formerLandlordPrivate)
      otherCommunityStandardException := facts.otherCommunityStandardException.or additionalStandardException }

inductive CommunityAdoption where
  | continuesAsSecure
  | continuesAsStandard
  | replacedWithSecure
  | unverified
deriving DecidableEq, Repr

/-- Section 12. The timing for a premium-holder's election can be modified by
    Schedule 12 paragraph 8. The exception finding uses the applicable deadline. -/
def communityAdoption (existingSecure transferUnderSectionSixtyTwoOrSixtySix
    standardContractException : Finding) : CommunityAdoption :=
  match existingSecure, transferUnderSectionSixtyTwoOrSixtySix.or standardContractException with
  | .established, _ => .continuesAsSecure
  | .ruledOut, .established => .continuesAsStandard
  | .ruledOut, .ruledOut => .replacedWithSecure
  | _, _ => .unverified

/-- Section 240(5) and (6). Compare supplementary provisions with the
    existing terms that survive conversion. -/
def existingTermSurvives (compatibleWithApplicableFundamentalTerms derivesFromRevokedLaw : Finding) : Finding :=
  compatibleWithApplicableFundamentalTerms.and derivesFromRevokedLaw.not

def supplementaryTermIncorporated (applicable compatibleWithSurvivingExistingTerms : Finding) : Finding :=
  applicable.and compatibleWithSurvivingExistingTerms

/-- Schedule 12 paragraph 32(3), (5), (6) and (7). -/
def substituteContract (earlierConvertedOrSubstitute matchingHolder matchingLandlord
    sameOrSubstantiallySameDwelling adoptionUnderSectionTwelve
    suitableAlternativeAfterAbandonment suitableAlternativeAfterEstateManagement : Finding) : Finding :=
  let ordinarySuccessor := matchingHolder.and (matchingLandlord.and sameOrSubstantiallySameDwelling)
  earlierConvertedOrSubstitute.and ([ordinarySuccessor, adoptionUnderSectionTwelve,
    suitableAlternativeAfterAbandonment, suitableAlternativeAfterEstateManagement].foldl Finding.or .ruledOut)

inductive StatementRoute where
  | ordinary (occupationDate : PlainDate)
  | converted
  | substitute (formed entitlementToOccupy : PlainDate)
deriving Repr

private def lastOfFourteenDays (day : PlainDate) : PlainDate := day.addDays 13

/-- Section 31(1) and Schedule 12 paragraphs 11 and 11A, in the edition
    following the 1 June 2023 amendment. The result is the last included day. -/
def initialStatementLastDay : StatementRoute → PlainDate
  | .ordinary occupied => lastOfFourteenDays occupied
  | .converted => lastInformationDay
  | .substitute formed occupied =>
    lastOfFourteenDays (if compare formed statementTransitionDay == .lt then statementTransitionDay else occupied)

/-- Section 31(2) keeps the later awareness rule when Schedule 12 substitutes
    a date in limb (a). The caller supplies the first awareness under limb (b). -/
def newHolderStatementLastDay (route : StatementRoute) (identityChanged firstAwareness : PlainDate) : PlainDate :=
  let statutoryAnchor := match route with
    | .ordinary _ => identityChanged
    | .converted => if compare identityChanged statementTransitionDay == .lt then statementTransitionDay else identityChanged
    | .substitute formed _ => if compare formed statementTransitionDay == .lt then statementTransitionDay else identityChanged
  lastOfFourteenDays (if compare firstAwareness statutoryAnchor == .gt then firstAwareness else statutoryAnchor)

/-- Eligibility under Schedule 12 paragraph 25B(1) and (1A). Schedule 9B
    and the classification of the former tenancy require their own evidence. -/
def convertedFixedTermEndRoute (standardFixedTerm previousTenancyOrLicenceFixedTerm
    previouslyAssuredButNotShorthold withinScheduleNineB : Finding) : Finding :=
  [standardFixedTerm, previousTenancyOrLicenceFixedTerm, previouslyAssuredButNotShorthold.not,
   withinScheduleNineB.not].foldl Finding.and .established

/-- Schedule 12 paragraph 25B(2)–(5). Use the entitlement date under the
    original tenancy or licence for a qualifying pre-conversion substitute.
    This checks the timing of the notice and the date it specifies. -/
def datesAllowConvertedFixedTermNotice (noticeDay specifiedDay lastDayOfTerm occupationDate : PlainDate)
    (originalEntitlementDate : Option PlainDate) : Bool :=
  let applicableOccupation := originalEntitlementDate.getD occupationDate
  compare noticeDay appointedDay != .lt &&
    compare noticeDay lastDayOfTerm != .gt &&
    compare specifiedDay lastDayOfTerm != .lt &&
    compare specifiedDay (applicableOccupation.addMonthsClip 6) != .lt &&
    compare specifiedDay (noticeDay.addMonthsClip 2) != .lt

/-- Fitness Regulations 2022, regulations 6(3) and 7(4), as amended before
    commencement. For a converted contract the first report uses the first
    anniversary of the conversion date. -/
def firstElectricalReportLastDay (occupationDay : PlainDate) (conversionDay : Option PlainDate) : PlainDate :=
  let relevantDay := conversionDay.map (fun day => day.addMonthsClip 12)
  lastOfFourteenDays (relevantDay.getD occupationDay)

/-- The extended meaning of an electrical installation in the dwelling under
    regulation 6(8) where the dwelling is part of a building. -/
def communalInstallationCovered (servesDwelling inPartWithLandlordInterest ownedOrControlledByLandlord : Finding) :
    Finding :=
  servesDwelling.and (inPartWithLandlordInterest.or ownedOrControlledByLandlord)

/-- Regulation 6(6)–(7) and the first holding in [2024] EWHC 2831 (Ch).
    Late compliance cures the failure from delivery. Each query uses evidence
    about compliance at the time queried, including during the delivery day. -/
def deemedUnfitForLateInitialReport (day lastDay : PlainDate) (requiredReportGivenByTime : Finding) : Finding :=
  if compare day lastDay == .gt then requiredReportGivenByTime.not else .ruledOut

/-- The effect of the applicable non-payment term on rent otherwise due for
    the period queried. Recovery of a payment already made is a different claim. -/
def rentObligationDuringUnfitness (rentOtherwiseDue nonPaymentTermApplies unfitness : Finding) : Finding :=
  rentOtherwiseDue.and (nonPaymentTermApplies.and unfitness).not

/-- The mistake ground considered in [2025] EWHC 2477 (Ch) requires a mistake
    that caused payment. The remaining elements and any bars to recovery
    require separate findings. -/
def restitutionOnMistakeGround (mistake wouldHavePaidAnyway otherRequirementsSatisfied : Finding) : Finding :=
  mistake.and (wouldHavePaidAnyway.not.and otherRequirementsSatisfied)

end UKLaw.WelshOccupationContracts
