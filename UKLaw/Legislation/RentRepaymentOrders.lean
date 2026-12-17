import UKLaw.Interpretation.Periods
import UKLaw.Evidence

namespace UKLaw.Legislation.RentRepaymentOrders

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def originalStart : PlainDate := ⟨2017, 4, 6, by decide +kernel⟩
def banningOrderStart : PlainDate := ⟨2018, 4, 6, by decide +kernel⟩
def reformStart : PlainDate := ⟨2026, 5, 1, by decide +kernel⟩
def snapshotDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
def databaseOffenceStart : PlainDate := ⟨2026, 12, 15, by decide +kernel⟩

/-- Housing and Planning Act 2016 section 40(3), with row 2 separated by the
    subsection that section 51A selects for attribution by neglect. -/
inductive Offence where
  | violentEntry | unlawfulEviction | harassmentByLandlord | harassment
  | misuseOfPossessionGround | restrictedLettingOrMarketing | continuingTenancyBreach
  | improvementNotice | prohibitionOrder | unlicensedHMO | unlicensedHouse | banningOrder
  | redressScheme | databaseFalseStatement | databaseContinuingBreach
deriving DecidableEq, Repr

inductive Edition where
  | former | reformed
deriving DecidableEq, Repr

structure Days where
  first : PlainDate
  last : PlainDate
deriving DecidableEq, Repr

def Days.valid (period : Days) : Bool :=
  compare period.first period.last != .gt

def Days.includes (period : Days) (day : PlainDate) : Bool :=
  compare period.first day != .gt && compare day period.last != .gt

def Days.overlaps (left right : Days) : Bool :=
  left.valid && right.valid && compare left.first right.last != .gt &&
    compare right.first left.last != .gt

structure Segment where
  edition : Edition
  offenceDays : Days
deriving DecidableEq, Repr

inductive Routing where
  | chapter (segment : Segment)
  | split (former reformed : Segment)
  | savedHousingAct2004
  | outsideReviewedChapter
  | unresolved
deriving DecidableEq, Repr

private def licensingOffence : Offence → Bool
  | .unlicensedHMO | .unlicensedHouse => true
  | _ => false

private def splitBy2026Saving : Offence → Bool
  | .improvementNotice | .prohibitionOrder | .unlicensedHMO | .unlicensedHouse | .banningOrder => true
  | _ => false

/-- S.I. 2017/281 regulations 4 and 5, S.I. 2018/393 regulation 2 and
    S.I. 2026/421 regulation 11. The input describes one occurrence or a
    single continuous offence. Route selection neither establishes the
    offence nor brings its row in the section 40(3) table into force. -/
def route (offence : Offence) (days : Days) : Routing :=
  if !days.valid then .unresolved
  else if compare days.first originalStart == .lt then
    if licensingOffence offence && compare days.last banningOrderStart == .lt then .savedHousingAct2004
    else if compare days.last originalStart == .lt then .outsideReviewedChapter
    else .unresolved
  else if offence == .banningOrder && compare days.first banningOrderStart == .lt then
    if compare days.last banningOrderStart == .lt then .outsideReviewedChapter else .unresolved
  else if compare days.first reformStart != .lt then .chapter ⟨.reformed, days⟩
  else if compare days.last reformStart == .lt then .chapter ⟨.former, days⟩
  else if splitBy2026Saving offence then
    .split ⟨.former, ⟨days.first, reformStart.addDays (-1)⟩⟩
      ⟨.reformed, ⟨reformStart, days.last⟩⟩
  else .unresolved

/-- Commencement of the row in section 40(3). S.I. 2026/1231 regulation
    3(n) and (q) appoints the database rows. The underlying application
    duty for row 10 still needs evidence for the property and landlord. -/
def offenceAvailable (offence : Offence) (day : PlainDate) : Finding :=
  let startedOn := fun first : PlainDate => if compare day first == .lt then
    Finding.ruledOut else .established
  match offence with
  | .banningOrder => startedOn banningOrderStart
  | .misuseOfPossessionGround | .restrictedLettingOrMarketing | .continuingTenancyBreach =>
    startedOn reformStart
  | .databaseFalseStatement | .databaseContinuingBreach => startedOn databaseOffenceStart
  | .redressScheme => if compare day snapshotDay == .gt then .unverified else .ruledOut
  | _ => startedOn originalStart

inductive Respondent where
  | directLandlord | superiorLandlord | attributedOfficer | other | unresolved
deriving DecidableEq, Repr

private def respondentWithinChapter (edition : Edition) (role : Respondent) : Finding :=
  match role with
  | .directLandlord => .established
  | .superiorLandlord | .attributedOfficer =>
    if edition == .reformed then .established else .ruledOut
  | .other => .ruledOut
  | .unresolved => .unverified

/-- Section 40. For an attributed officer, the England and letting
    findings concern the relevant corporate landlord and its housing. -/
def withinChapter (segment : Segment) (offence : Offence) (offenceDay : PlainDate)
    (role : Respondent) (housingInEngland letByLandlord hazardOnLetPremises : Finding) : Finding :=
  if !segment.offenceDays.includes offenceDay then .ruledOut
  else
    let letting := match segment.edition, role with
      | .reformed, .superiorLandlord => .established
      | _, _ => letByLandlord
    let hazard := match offence with
      | .improvementNotice | .prohibitionOrder => hazardOnLetPremises
      | _ => .established
    [offenceAvailable offence offenceDay, respondentWithinChapter segment.edition role,
      housingInEngland, letting, hazard].foldr Finding.and .established

def months (edition : Edition) : Nat :=
  match edition with
  | .former => 12
  | .reformed => 24

/-- *Moh v Rimal Properties* [2024] UKUT 324 (LC), paragraphs 36–40,
    includes the whole ending date. A disputed boundary produced by the
    two ways of clipping a leap day remains open for separate review. -/
private def inPeriodEndingWith (day last : PlainDate) (length : Nat) : Finding :=
  let offset := -(Month.Offset.ofNat length)
  let firstFromLast := (last.addMonthsClip offset).addDays 1
  let firstFromNext := (last.addDays 1).addMonthsClip offset
  if compare day last == .gt then .ruledOut
  else
    match compare day firstFromLast == .lt, compare day firstFromNext == .lt with
    | true, true => .ruledOut
    | false, false => .established
    | _, _ => .unverified

/-- Section 41(2) and (2A). The offence day is a day when the relevant
    proved offence was committed, within the applicable regime segment. -/
def tenantApplication (segment : Segment) (offence : Offence)
    (offenceDay applicationDay : PlainDate) (letToTenantThen : Finding) : Finding :=
  if !segment.offenceDays.includes offenceDay then .ruledOut
  else
    let tenancy : Finding := match segment.edition, offence with
      | .reformed, .misuseOfPossessionGround | .reformed, .restrictedLettingOrMarketing => .established
      | _, _ => letToTenantThen
    tenancy.and (inPeriodEndingWith offenceDay applicationDay (months segment.edition))

structure AuthorityNotice where
  given : PlainDate
  lastRepresentationDay : PlainDate
  statesIntentionAndReasons : Finding
  statesRecoveryAmount : Finding
  invitesRepresentations : Finding
  consideredRepresentationsMadeInTime : Finding
deriving DecidableEq, Repr

/-- Sections 41(3) and 42. The authority's separate duty to have regard
    to guidance under section 41(4) remains a separate finding. -/
def authorityApplication (segment : Segment) (offenceDay applicationDay : PlainDate)
    (inAuthorityArea : Finding) (notice : AuthorityNotice) : Finding :=
  if !segment.offenceDays.includes offenceDay ||
      compare notice.given offenceDay == .lt ||
      compare notice.given (lastDayBeginningWith offenceDay (months segment.edition)) == .gt ||
      compare notice.lastRepresentationDay (notice.given.addDays 27) == .lt ||
      compare applicationDay notice.lastRepresentationDay != .gt then .ruledOut
  else
    [inAuthorityArea, notice.statesIntentionAndReasons, notice.statesRecoveryAmount,
      notice.invitesRepresentations, notice.consideredRepresentationsMadeInTime]
      |>.foldr Finding.and .established

/-- Section 43 gives discretionary power on an eligible application if
    the relevant offence is proved beyond reasonable doubt. -/
def tribunalPower (chapter application offenceProvedBeyondReasonableDoubt : Finding) : Finding :=
  chapter.and (application.and offenceProvedBeyondReasonableDoubt)

/-- Housing Act 2004 section 72(4)(b), as applied in *Moh*, paragraphs 66–69.
    A duly made and effective licence application supplies the defence
    for the whole application day. The facts about continuing effectiveness
    must be established separately on a later day. -/
def hmoLicenceApplicationDefence (offenceDay licenceApplicationDay : PlainDate)
    (dulyMadeAndEffective : Finding) : Finding :=
  if compare offenceDay licenceApplicationDay == .lt then .ruledOut
  else dulyMadeAndEffective

inductive RecoveryPeriod where
  | endingOn (day : PlainDate) (months : Nat)
  | duringOffence (days : Days) (maxMonths : Nat)
  | unresolved
deriving DecidableEq, Repr

inductive TenancyEnd where
  | on (day : PlainDate)
  | noEarlierEnd
  | unverified
deriving DecidableEq, Repr

/-- Sections 44(2) and 45(2). This selects the recovery period after the
    relevant offence and its table row have been established. -/
def recoveryPeriod (segment : Segment) (offence : Offence) (offenceDay : PlainDate)
    (tenancyEnd : TenancyEnd) : RecoveryPeriod :=
  if !segment.offenceDays.includes offenceDay ||
      offenceAvailable offence offenceDay != .established then .unresolved
  else
    let length := months segment.edition
    match offence with
    | .violentEntry | .unlawfulEviction | .harassmentByLandlord | .harassment
    | .misuseOfPossessionGround | .databaseFalseStatement => .endingOn offenceDay length
    | .restrictedLettingOrMarketing =>
      match tenancyEnd with
      | .on endDay => .endingOn (if compare endDay offenceDay == .lt then endDay else offenceDay) length
      | .noEarlierEnd => .endingOn offenceDay length
      | .unverified => .unresolved
    | _ => .duringOffence segment.offenceDays length

/-- Sections 44(3) and 52(2). Inputs are amounts attributable to the
    eligible period, in a common currency unit. Amounts offset against
    rent are treated as paid. -/
def tenantCap (eligiblePaidRent rentOffsets relevantUniversalCredit : Nat) : Nat :=
  eligiblePaidRent + rentOffsets - relevantUniversalCredit

/-- Section 45(3). For the former wording the receipt was by the
    landlord directly or indirectly. The amended wording drops that
    recipient qualification. -/
def authorityCap (edition : Edition) (receivedByLandlord receivedEligibleCredit : Nat) : Nat :=
  match edition with
  | .former => receivedByLandlord
  | .reformed => receivedEligibleCredit

inductive Applicant where
  | tenant | authority
deriving DecidableEq, Repr

structure AwardHistory where
  convictedOfThisOffence : Finding
  financialPenaltyForThisOffence : Finding
  penaltyAppealPeriodExpired : Finding
  allPenaltyAppealsDeterminedOrWithdrawn : Finding
  priorQualifyingSameOffence : Finding
  exceptionalCircumstancesMakeMaximumUnreasonable : Finding
deriving DecidableEq, Repr

def sameOffenceForHistory (current prior : Offence) : Bool :=
  current == prior || (licensingOffence current && licensingOffence prior)

/-- Section 46. The separate prior-offence finding covers a conviction,
    penalty or order, with the equivalence in subsection (4A). -/
def maximumRequired (edition : Edition) (applicant : Applicant) (offence : Offence)
    (history : AwardHistory) : Finding :=
  let noProspectOfAppeal := history.penaltyAppealPeriodExpired.and
    history.allPenaltyAppealsDeterminedOrWithdrawn
  let thisOffence := history.convictedOfThisOffence.or
    (history.financialPenaltyForThisOffence.and noProspectOfAppeal)
  let conditions := match edition with
    | .former =>
      if applicant == Applicant.authority || !licensingOffence offence then thisOffence else .ruledOut
    | .reformed => thisOffence.or history.priorQualifyingSameOffence
  conditions.and history.exceptionalCircumstancesMakeMaximumUnreasonable.not

def jointAndSeveralRequired (edition : Edition) (liableLandlords : Nat) : Bool :=
  edition == .reformed && 1 < liableLandlords

/-- Section 46A(2). A later order for rent under the same tenancy may
    cover days outside the period for which the earlier order required payment. -/
def permittedAfterEarlierOrder (edition : Edition) (sameTenancy : Finding)
    (earlier proposed : Days) : Finding :=
  if !earlier.valid || !proposed.valid then .unverified
  else if edition == .reformed && earlier.overlaps proposed then sameTenancy.not
  else .established

/-- The paragraph (e) addition to section 51A(4) was excluded on
    1 May 2026. A later commencement needs its own authority. -/
private def neglectSpecified (offence : Offence) (paragraphEInForce : Finding) : Finding :=
  match offence with
  | .unlawfulEviction | .restrictedLettingOrMarketing | .continuingTenancyBreach
  | .improvementNotice | .prohibitionOrder | .unlicensedHMO | .unlicensedHouse
  | .banningOrder => .established
  | .redressScheme | .databaseContinuingBreach => paragraphEInForce
  | _ => .ruledOut

/-- Section 51A applies where the corporate landlord commits a relevant
    offence. The officer finding includes a person purporting to act in
    the specified capacity and a qualifying managing member. -/
def officerAttribution (edition : Edition) (offence : Offence)
    (corporateOffence officerStatus consentOrConnivance attributableNeglect paragraphEInForce : Finding) :
    Finding :=
  if edition == .former then .ruledOut
  else corporateOffence.and (officerStatus.and (consentOrConnivance.or
    ((neglectSpecified offence paragraphEInForce).and attributableNeglect)))

end UKLaw.Legislation.RentRepaymentOrders
