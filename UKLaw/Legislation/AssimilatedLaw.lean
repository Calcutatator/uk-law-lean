import UKLaw.Interpretation.ProvisionChanges
import UKLaw.Interpretation.EventCommencement

namespace UKLaw.AssimilatedLaw

open Std.Time Interpretation.ProvisionChanges

def ipCompletionDay : PlainDate := ⟨2020, 12, 31, by decide +kernel⟩
def ipCompletion : CivilInstant := ⟨ipCompletionDay, 23 * 60 * 60⟩
def reformActAssent : PlainDate := ⟨2023, 6, 29, by decide +kernel⟩
def lastDisapplicationDay : PlainDate := ⟨2023, 10, 31, by decide +kernel⟩
def firstDayOf2024 : PlainDate := ⟨2024, 1, 1, by decide +kernel⟩
def lastPriorityRegulationDay : PlainDate := ⟨2026, 6, 23, by decide +kernel⟩

/-- The closing boundary can be named by a statute. The first second of the
    new civil day belongs to the new year. A statutory appointment
    immediately before the end of 2023 has no inferred clock reading. -/
inductive YearEndPosition where
  | beforeEnd
  | atEnd
  | afterEnd
deriving DecidableEq, Repr

def yearPositionOn (day : PlainDate) : YearEndPosition :=
  if onOrAfter day firstDayOf2024 then .afterEnd else .beforeEnd

inductive Selection where
  | includes
  | excludes
  | partOfUnit
  | unresolved
deriving DecidableEq, Repr

abbrev Location := List String

inductive Scope where
  | whole
  | only (locations : List Location)
  | unresolved
deriving DecidableEq, Repr

/-- A provision can sit within a Part or Schedule even if its published
    address omits that ancestor. Ancestor evidence can be supplied separately. -/
structure UnitQuery where
  location : Location
  enclosing : List Location := []
  hierarchyKnown : Bool := true
deriving DecidableEq, Repr

private def locationPrefix : Location → Location → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a == b && locationPrefix as bs

def Scope.select (scope : Scope) (query : UnitQuery) : Selection :=
  match scope with
  | .whole => .includes
  | .unresolved => .unresolved
  | .only units =>
    if units.any (fun unit => locationPrefix unit query.location || query.enclosing.any (locationPrefix unit))
      then .includes
    else if units.any (locationPrefix query.location) then .partOfUnit
    else if !query.hierarchyKnown then .unresolved
    else .excludes

inductive ScheduledResult where
  | beforeSunset
  | outsideListedExtent
  | disapplied
  | revoked
  | revokedInPart
  | needsScopeEvidence
deriving DecidableEq, Repr

/-- REUL Act 2023 s. 1(1) and (4). The second selection concerns any
    verified disapplication by a competent authority, with its own scope
    and commencement. A mixed scope remains partial or unresolved.
    The outcome is relative to section 1 and does not settle later status. -/
def scheduledRevocation (asOf : YearEndPosition) (listed disapplied : Selection) : ScheduledResult :=
  if asOf == .beforeEnd then .beforeSunset
  else match listed, disapplied with
    | .excludes, _ => .outsideListedExtent
    | _, .includes => .disapplied
    | .includes, .excludes => .revoked
    | .includes, .partOfUnit | .partOfUnit, .excludes => .revokedInPart
    | _, _ => .needsScopeEvidence

theorem aDisappliedUnitCannotBeRevokedBySection1 (position : YearEndPosition) (listed : Selection) :
    scheduledRevocation position listed .includes ≠ .revoked := by
  cases position <;> cases listed <;> decide +kernel

theorem aListingCannotRevokeBeforeTheEnd (listed disapplied : Selection) :
    scheduledRevocation .beforeEnd listed disapplied = .beforeSunset := rfl

/-- Section 1(3) preserves a valid amendment to another enactment from the
    effect of this sunset. This supplies no conclusion about an independent
    repeal or amendment of the receiving enactment. -/
def amendmentSurvivesSection1 (sunset : ScheduledResult) (amendedAnotherEnactment : Finding) : Finding :=
  match sunset with
  | .revoked | .revokedInPart => amendedAnotherEnactment
  | _ => .unverified

def withinPowerWindow (made lastDay : PlainDate) : Bool :=
  onOrAfter made reformActAssent && onOrAfter lastDay made

def disapplicationMadeInTime (made : PlainDate) : Bool :=
  withinPowerWindow made lastDisapplicationDay

inductive Territory where
  | greatBritain
  | northernIreland
deriving DecidableEq, Repr

inductive SunsetException where
  | unmatched
  | sameExtent
  | northernIrelandOnly
  | needsIdentity
deriving DecidableEq, Repr

def sunsetExceptionFor (entries : List (String × SunsetException)) (item : Option String) : SunsetException :=
  match item with
  | none => .needsIdentity
  | some id => match entries.filter (fun row => row.1 == id) with
    | [] => .unmatched
    | [(_, exception)] => exception
    | _ => .needsIdentity

/-- S.I. 2023/1143 regs. 2(2), 3(2)–(3) and 4. The query is made for a
    unit within the original geographical extent of the instrument. -/
def SunsetException.selection (exception : SunsetException) (territory : Territory) : Selection :=
  match exception with
  | .unmatched => .excludes
  | .sameExtent => .includes
  | .northernIrelandOnly => if territory == .northernIreland then .includes else .excludes
  | .needsIdentity => .unresolved

/-- Applies the reviewed Schedule 1 exception to the geographical and
    structural unit queried. Other rules for the unit remain separate. -/
def sunsetUnderActAnd1143 (position : YearEndPosition) (scope : Scope) (unit : UnitQuery)
    (exception : SunsetException) (territory : Territory) : ScheduledResult :=
  scheduledRevocation position (scope.select unit) (exception.selection territory)

def priorityRegulationMadeInTime (made : PlainDate) : Bool :=
  withinPowerWindow made lastPriorityRegulationDay

/-- REUL Act 2023 s. 22(5) concerns when the thing occurred. Subsection
    (6) separately keeps the Schedule 2 amendments from applying as
    regards any time at or before the end of 2023. -/
def sections234ExcludedForEarlierThing : YearEndPosition → Bool
  | .beforeEnd => true
  | .atEnd | .afterEnd => false

def schedule2TerminologyApplies : YearEndPosition → Bool
  | .afterEnd => true
  | .beforeEnd | .atEnd => false

inductive RetentionRoute where
  | domesticTransposition
  | directEULegislation
  | section4Right
  | otherRoute
  | unverified
deriving DecidableEq, Repr

inductive RightAtSunset where
  | earlierThingExcluded
  | outsideSection2
  | lostBySection2
  | specificallySaved
  | needsRouteEvidence
  | needsSavingEvidence
deriving DecidableEq, Repr

/-- REUL Act 2023 ss. 2 and 22(5). A saving can preserve a particular
    right, power or procedure. Other routes to domestic law remain separate,
    including legislation implementing a treaty or the Withdrawal Agreement. -/
def section4Sunset (asOf occurred : YearEndPosition) (route : RetentionRoute)
    (saving : Finding) : RightAtSunset :=
  if sections234ExcludedForEarlierThing occurred || asOf == .beforeEnd then .earlierThingExcluded
  else match route, saving with
    | .unverified, _ => .needsRouteEvidence
    | .section4Right, .established => .specificallySaved
    | .section4Right, .ruledOut => .lostBySection2
    | .section4Right, .unverified => .needsSavingEvidence
    | _, _ => .outsideSection2

/-- S.I. 2023/1395 reg. 3. The second finding concerns legal recognition
    under the specified section 4 and regulation 92 route. The third
    concerns the continuing effects under regulation 92(3), subject to 93. -/
def luganoSaving (derivedFromLugano recognizedBySpecifiedRoute
    continuesUnderSpecifiedEffects : Finding) : Finding :=
  (derivedFromLugano.and recognizedBySpecifiedRoute).and continuesUnderSpecifiedEffects

inductive Priority where
  | earlierRules
  | compatibleReading
  | domesticEnactmentPrevails
  | assimilatedDirectProvisionPrevails
  | separateAgreementRule
  | separateDataProtectionRule
  | needsEvidence
  | outsideRule
deriving DecidableEq, Repr

/-- The queried pair is a domestic enactment and an assimilated direct
    provision. A finding under s. 7 must identify both provisions in a
    valid regulation. Earlier events retain the earlier rules. -/
structure PriorityFacts where
  asOf : YearEndPosition
  occurred : YearEndPosition
  pairInScope : Finding
  separationAgreementRule : Finding
  dataProtectionException : Finding
  specifiedUnderSection7 : Finding
  incompatible : Finding
deriving DecidableEq, Repr

/-- EUWA 2018 s. 5(A1)–(A3), REUL Act 2023 ss. 3, 7 and 22(5), and
    the separate Withdrawal Agreement route in EUWA 2018 s. 7A.
    The result does not decide the substantive content of either provision. -/
def priority (facts : PriorityFacts) : Priority :=
  if facts.asOf != .afterEnd || sections234ExcludedForEarlierThing facts.occurred then .earlierRules
  else match facts.pairInScope, facts.separationAgreementRule with
  | .ruledOut, _ => .outsideRule
  | .unverified, _ | _, .unverified => .needsEvidence
  | .established, .established => .separateAgreementRule
  | .established, .ruledOut =>
    match facts.dataProtectionException, facts.specifiedUnderSection7, facts.incompatible with
    | .established, .ruledOut, _ => .separateDataProtectionRule
    | .ruledOut, .established, .established => .assimilatedDirectProvisionPrevails
    | .ruledOut, .ruledOut, .established => .domesticEnactmentPrevails
    | .ruledOut, .established, .ruledOut | .ruledOut, .ruledOut, .ruledOut => .compatibleReading
    | _, _, _ => .needsEvidence

inductive Court where
  | supremeCourt
  | justiciaryDepartureCase
  | justiciaryCompatibilityOrDevolutionCase
  | courtMartialAppeal
  | englandAndWalesAppeal
  | innerHouse
  | electoralRegistrationAppeal
  | landsValuationAppeal
  | northernIrelandAppeal
  | otherCourtOrTribunal
deriving DecidableEq, Repr

inductive PrecedentRule where
  | beforeIPCompletion
  | notBindingMayHaveRegardIfRelevant
  | boundByAssimilatedEUCaseLaw
  | practiceStatementDepartureTest
  | boundThroughPostTransitionDomesticCase
  | needsCaseEvidence
  | modifiedLawNeedsSeparateReading
  | separateAgreementRule
deriving DecidableEq, Repr

def courtReformAppointment : PlainDate := ⟨2024, 10, 1, by decide +kernel⟩
def courtReformRevocationMade : PlainDate := ⟨2024, 9, 17, by decide +kernel⟩
def courtReformRevocation : PlainDate := courtReformRevocationMade.addDays (Day.Offset.ofNat 1)

/-- The appointment in S.I. 2024/714 reg. 2 was revoked by S.I. 2024/976
    regs. 1(2) and 2. This theorem concerns commencement by that order. -/
theorem courtReformAppointmentWasRevokedBeforeStart :
    Interpretation.EventCommencement.activation courtReformAppointment
      (some courtReformRevocation) courtReformAppointment = .revokedBeforeStart := by
  decide +kernel

private def isRelevantCourt : Court → Bool
  | .justiciaryCompatibilityOrDevolutionCase | .courtMartialAppeal | .englandAndWalesAppeal | .innerHouse
  | .electoralRegistrationAppeal | .landsValuationAppeal | .northernIrelandAppeal => true
  | _ => false

/-- EUWA 2018 s. 6 and S.I. 2020/1525 regs. 3–5 in force as reviewed.
    The pre-completion case-law branch presupposes a relevant precedent
    and an identified question about the force, meaning or validity of the
    assimilated provision. The Justiciary departure branch represents the
    appeals and references specified in s. 6(4)(b). The model concerns EU
    precedents. Domestic precedents and the intention of modifications
    under s. 6(6) have their own tests. -/
def precedentRule (asOf euDecision : CivilInstant) (court : Court)
    (separationAgreement unmodified bindingDomesticCase : Finding) : PrecedentRule :=
  if compare asOf ipCompletion == .lt then .beforeIPCompletion
  else match separationAgreement with
  | .established => .separateAgreementRule
  | .unverified => .needsCaseEvidence
  | .ruledOut =>
    if compare euDecision ipCompletion != .lt then .notBindingMayHaveRegardIfRelevant
    else match unmodified with
    | .unverified => .needsCaseEvidence
    | .ruledOut => .modifiedLawNeedsSeparateReading
    | .established =>
      if court == .supremeCourt || court == .justiciaryDepartureCase then .practiceStatementDepartureTest
      else if isRelevantCourt court then
        match bindingDomesticCase with
        | .established => .boundThroughPostTransitionDomesticCase
        | .ruledOut => .practiceStatementDepartureTest
        | .unverified => .needsCaseEvidence
      else .boundByAssimilatedEUCaseLaw

end UKLaw.AssimilatedLaw
