import UKLaw.Legislation.AppointmentTransitionSources
import UKLaw.Legislation.RecoveredAppointments

namespace UKLaw.AppointmentTransitions

open Std.Time AppointmentTransitionSources Interpretation.AppointedCommencement

private def before (left right : PlainDate) : Bool := compare left right == .lt
private def onOrAfter (day cutoff : PlainDate) : Bool := (compare cutoff day).isLE
private def fact (yes : Bool) : Finding := if yes then .established else .ruledOut

/-- Dates in a complete proceedings record. The indictment route requires
    evidence that no accused in the proceedings appeared on petition. -/
inductive ProceedingsStart where
  | petition (firstAppearancesOfAccused : List PlainDate)
  | indictmentWithoutPetition (servicesOnAccused : List PlainDate)
  | unverified
deriving DecidableEq, Repr

private def earlierOf (left right : PlainDate) : PlainDate :=
  if before left right then left else right

def ProceedingsStart.firstDay (proceedings : ProceedingsStart) : Option PlainDate :=
  match proceedings with
  | .petition (day :: days) | .indictmentWithoutPetition (day :: days) => some (days.foldl earlierOf day)
  | _ => none

def ProceedingsStart.qualifyingDate (proceedings : ProceedingsStart) : Finding :=
  match proceedings with
  | .petition (day :: days) => fact ((day :: days).any (onOrAfter · petitionCutoff))
  | .indictmentWithoutPetition (day :: days) => fact ((day :: days).any (onOrAfter · indictmentCutoff))
  | _ => .unverified

/-- S.S.I. 2026/136 regs. 2 and 3. Age is assessed at the first event in
    the proceedings. The evidence about the applicable cutoff is separate.
    The hearing and complete record are supplied facts. -/
def witnessAppointment (sheriffCourtHearing : Finding) (proceedings : ProceedingsStart)
    (verifiedSixteenthBirthday : Option PlainDate) : List Reading :=
  let age := match proceedings.firstDay, verifiedSixteenthBirthday with
    | some day, some birthday => fact (before day birthday)
    | _, _ => .unverified
  RecoveredAppointments.forProvision "ssi/2026/136" "section/1" ⟨none,
    [("hearing in proceedings in the sheriff court", sheriffCourtHearing),
     ("witness under 16 at the commencement of proceedings", age),
     ("qualifying petition appearance or indictment", proceedings.qualifyingDate)]⟩

inductive TemporaryReading where
  | beforeStart
  | selectedUse
  | outsideSelectedUse
  | ended
  | needsEvidence
deriving DecidableEq, Repr

def temporaryReading (start queried : PlainDate) (endingOccurred selected : Finding) : TemporaryReading :=
  if before queried start then .beforeStart else
  match endingOccurred, selected with
  | .established, _ => .ended
  | _, .ruledOut => .outsideSelectedUse
  | .ruledOut, .established => .selectedUse
  | _, _ => .needsEvidence

/-- W.S.I. 2026/78 art. 5. This determines the temporary reading of the s. 24
    reference. The full commencement of s. 1 needs its own evidence. -/
def draftWelshStrategy (day : PlainDate) (sectionOneFullyCommenced containsRequiredMatters
    preparedByMinistersForConsultation : Finding) : TemporaryReading :=
  temporaryReading welshFrameworkStart day sectionOneFullyCommenced
    (containsRequiredMatters.and preparedByMinistersForConsultation)

/-- S.S.I. 2026/368 reg. 3. The temporary treatment of s. 67H applies within
    s. 12(2A) and only for land caught by s. 67H(2). The rule alone neither
    activates s. 67H generally nor establishes disqualification. -/
def landForCommissionerEligibility (day : PlainDate) (section67HFullyCommenced
    appliesSection12TwoA landUnderSection67HTwo : Finding) : TemporaryReading :=
  temporaryReading landRegulationsStart day section67HFullyCommenced
    (appliesSection12TwoA.and landUnderSection67HTwo)

/-- S.I. 2026/14 reg. 5. Scope facts include the listed statutory route for
    applications and the link to the Ombudsman's functions for other acts. -/
def forcesApplicationTreatedAsMadeToCommissioner (queried filed : PlainDate) (listedRoute : Finding) : Finding :=
  (fact (onOrAfter queried forcesChangeover && before filed forcesChangeover)).and listedRoute

def forcesInvestigationContinues (transitionApplies couldBeginOrBeganBeforeChangeover : Finding) : Finding :=
  transitionApplies.and couldBeginOrBeganBeforeChangeover

/-- The saved exception to the restriction on reinvestigation needs the
    separate regulations under Armed Forces Act 2006 s. 340H(11). -/
def forcesReinvestigationBar (transitionApplies priorInvestigationSameComplaint
    exceptionApplies : Finding) : Finding :=
  let noException := match exceptionApplies with
    | .established => Finding.ruledOut
    | .ruledOut => .established
    | .unverified => .unverified
  (transitionApplies.and priorInvestigationSameComplaint).and noException

def priorOmbudsmanFunctionsIncludedInReport (reportYear : Nat) (section340OAnnualReport priorFunctions : Finding) : Finding :=
  ((fact (reportYear == 2026)).and section340OAnnualReport).and priorFunctions

def priorOmbudsmanActTreatedAsCommissionerAct (transitionApplies doneOrInProgressAtChangeover
    linkedToFunctions : Finding) : Finding :=
  (transitionApplies.and doneOrInProgressAtChangeover).and linkedToFunctions

def priorReferenceIncludesCommissioner (documentDate : PlainDate) (transitionApplies necessaryForOrConsequentOnOrder : Finding) : Finding :=
  ((fact (before documentDate forcesChangeover)).and transitionApplies).and necessaryForOrConsequentOnOrder

def forcesTransfer (queried : PlainDate) (heldImmediatelyBefore : Finding) : Finding :=
  (fact (onOrAfter queried forcesChangeover)).and heldImmediatelyBefore

inductive EarlierReading where
  | appointed (day : PlainDate)
  | partlyAppointed
  | outsideEarlierOrder
  | needsPurpose
deriving DecidableEq, Repr

/-- S.I. 2026/689 reg. 2(1)(z1), (z3) and (z5). The first two appointments
    cover one subsection each. The order limits the appointments for
    s. 226(4) and s. 229 to England and Wales and Scotland. The application
    of the powers within a provision is a separate question. -/
def youthDiversionEarlier (path : String) (area : Territory) : EarlierReading :=
  let ew := area == .england || area == .wales
  let ews := ew || area == .scotland
  let covered : Provisions := ⟨
    ["section/219/3"] ++
    (if ews then ["section/226/4", "section/229"] else []), []⟩
  match covered.coverage path with
  | .entire => .appointed youthDiversionEarlierStart
  | .part => .partlyAppointed
  | .outside => .outsideEarlierOrder

inductive TradeUnionUse where
  | makingSection136ARegulations
  | makingSection286OrderForSection136A
  | other
  | unknown
deriving DecidableEq, Repr

/-- The three limited starts in S.I. 2026/3 reg. 2(18). A section-level
    result must preserve the subdivision even on the first permitted use. -/
def tradeUnionRightsEarlier (path : String) (use : TradeUnionUse) : EarlierReading :=
  if path == "section/58" then .partlyAppointed else
  let reg := path == "section/58/1" || path == "section/58/2"
  let order := path == "section/58/1" || path == "section/58/5"
  match use with
  | .makingSection136ARegulations => if reg then .appointed tradeUnionRightsEarlierStart else .outsideEarlierOrder
  | .makingSection286OrderForSection136A => if order then .appointed tradeUnionRightsEarlierStart else .outsideEarlierOrder
  | .other => .outsideEarlierOrder
  | .unknown => if reg || order then .needsPurpose else .outsideEarlierOrder

/-- Only perform the prescribed deletion. The application date of the
    correcting provision is a separate question. -/
private def omitFirst (needle : List Char) : List Char → List Char
  | [] => []
  | head :: tail =>
    if (head :: tail).take needle.length == needle then (head :: tail).drop needle.length
    else head :: omitFirst needle tail

def railwayTimingAfterSpecifiedDeletion : String :=
  String.ofList (omitFirst (' ' :: railwayOmission.toList) railwayOriginal.toList)

def tribunalScheduleTwelveTiming (relevantDate : PlainDate) : Bool := onOrAfter relevantDate tribunalTransitionCutoff

end UKLaw.AppointmentTransitions
