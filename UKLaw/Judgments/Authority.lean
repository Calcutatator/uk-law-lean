import UKLaw.Core

namespace UKLaw.Judgments

open Std.Time

inductive Jurisdiction where
  | englandAndWales
  | scotland
  | northernIreland
deriving DecidableEq, Repr

inductive SupremeCourtRoute where
  | ordinaryAppeal (origin : Jurisdiction)
  | devolutionMatter
  | scottishCompatibilityIssue
deriving DecidableEq, Repr

inductive AppealDivision where
  | civil
  | criminal
deriving DecidableEq, Repr

inductive Court where
  | supremeCourt (route : SupremeCourtRoute)
  | houseOfLords (origin : Jurisdiction)
  | overseasPrivyCouncil
  | ewAppeal (division : AppealDivision)
  | ewDivisionalCourt
  | ewHighCourtSingleJudge
  | ewCircuitJudge
  | niAppeal
  | niHighCourt
  | niSubordinateCourt
  | innerHouse
  | outerHouse
  | scottishCivilLowerCourt
  | justiciaryAppeal
  | justiciaryTrial
  | scottishCriminalLowerCourt
  | other
deriving DecidableEq, Repr

def Court.jurisdiction : Court → Option Jurisdiction
  | .supremeCourt (.ordinaryAppeal j) | .houseOfLords j => some j
  | .supremeCourt .scottishCompatibilityIssue => some .scotland
  | .ewAppeal _ | .ewDivisionalCourt | .ewHighCourtSingleJudge | .ewCircuitJudge => some .englandAndWales
  | .niAppeal | .niHighCourt | .niSubordinateCourt => some .northernIreland
  | .innerHouse | .outerHouse | .scottishCivilLowerCourt
    | .justiciaryAppeal | .justiciaryTrial | .scottishCriminalLowerCourt => some .scotland
  | .supremeCourt .devolutionMatter | .overseasPrivyCouncil | .other => none

inductive PropositionRole where
  | ratio
  | obiter
  | dissent
  | dispositionOnly
  | willersDirection
  | supremeCourtDirection (unanimousOnEffect : Finding)
  | unverified
deriving DecidableEq, Repr

inductive CrossBorderIssue where
  | general
  | matchingNonTaxLegislation
  | uniformRevenueLegislation
  | unverified
deriving DecidableEq, Repr

inductive Weight where
  | ordinary
  | considerWithRespect
  | privyCouncilCommonLaw
deriving DecidableEq, Repr

inductive PeerRule where
  | practiceStatement
  | youngCivilExceptions
  | criminalAppealExceptions
  | northernIrelandAppealExceptions
  | scottishEnlargedCourt
  | highCourtCoordinatePractice
  | uniformRevenuePractice
deriving DecidableEq, Repr

inductive Gap where
  | earlierOnSameDay
  | relevantPoint
  | treatmentOnPoint
  | roleOfProposition
  | courtOrJurisdiction
  | directionScope
  | crossBorderContext
deriving DecidableEq, Repr

inductive AuthorityEffect where
  | binding
  | bindingByDirection
  | normallyFollow (rule : PeerRule)
  | persuasive (weight : Weight)
  | excludedByBindingAuthority
  | canReconsiderDevolutionMatter
  | nonPrecedential
  | notYetGiven
  | irrelevant
  | displaced
  | needsEvidence (fact : Gap)
deriving DecidableEq, Repr

structure Decision where
  court : Court
  handedDown : PlainDate
  proposition : PropositionRole
deriving DecidableEq, Repr

/-- Evidence concerns the particular proposition and the matter being decided.
    Displacement includes a legally applicable later enactment, an overruling
    on this point or reversal that deprives the proposition of authority. -/
structure Context where
  decidingCourt : Court
  onDay : PlainDate
  relevance : Finding
  displacedOnPoint : Finding
  handedDownEarlierSameDay : Finding := .unverified
  crossBorder : CrossBorderIssue := .general
  conflictingDomesticBindingAuthority : Finding := .unverified
  privyCouncilComparableCommonLaw : Finding := .unverified
deriving DecidableEq, Repr

private def isScottishCriminalCourt : Court → Bool
  | .justiciaryAppeal | .justiciaryTrial | .scottishCriminalLowerCourt => true
  | _ => false

private def isEwDomestic : Court → Bool
  | .ewAppeal _ | .ewDivisionalCourt | .ewHighCourtSingleJudge | .ewCircuitJudge => true
  | _ => false

private def isRevenuePeerPair (a b : Court) : Bool :=
  match a, b with
  | .ewAppeal .civil, .innerHouse | .innerHouse, .ewAppeal .civil => true
  | _, _ => false

private def isAppellateCourt : Court → Bool
  | .ewAppeal _ | .niAppeal | .innerHouse | .justiciaryAppeal | .supremeCourt _ | .houseOfLords _ => true
  | _ => false

/-- Jwanczuk [2025] UKSC 42 paras. 59–66 and 92–101. Its strict rule of
    practice for revenue statutes preserves an established practice between
    the two appellate courts. The rule is classified separately from binding
    precedent. -/
private def crossBorderEffect (source target : Court) (issue : CrossBorderIssue) : AuthorityEffect :=
  match issue with
  | .uniformRevenueLegislation =>
    if isRevenuePeerPair source target then .normallyFollow .uniformRevenuePractice
    else if isAppellateCourt source then .persuasive .considerWithRespect else .persuasive .ordinary
  | .matchingNonTaxLegislation =>
    if isAppellateCourt source then .persuasive .considerWithRespect else .persuasive .ordinary
  | .general => .persuasive .ordinary
  | .unverified => .needsEvidence .crossBorderContext

/-- Constitutional Reform Act 2005 s. 41 preserves the distinction between
    the jurisdictions of ordinary appeals. Subsection (3) supplies the express
    rule for devolution matters. For Scottish compatibility appeals the
    substantive issue must be within the statutory compatibility jurisdiction. -/
private def apexEffect (source : Court) (target : Court) (issue : CrossBorderIssue) : AuthorityEffect :=
  match source with
  | .supremeCourt .devolutionMatter =>
    match target with
    | .supremeCourt .devolutionMatter => .canReconsiderDevolutionMatter
    | .overseasPrivyCouncil | .other => .needsEvidence .courtOrJurisdiction
    | _ => .binding
  | .supremeCourt .scottishCompatibilityIssue =>
    if isScottishCriminalCourt target then .binding
    else .needsEvidence .courtOrJurisdiction
  | .supremeCourt (.ordinaryAppeal j) | .houseOfLords j =>
    match target with
    | .supremeCourt (.ordinaryAppeal targetJ) =>
      if j == targetJ then .normallyFollow .practiceStatement else crossBorderEffect source target issue
    | .houseOfLords _ | .supremeCourt .devolutionMatter | .supremeCourt .scottishCompatibilityIssue
      | .overseasPrivyCouncil | .other => .needsEvidence .courtOrJurisdiction
    | _ =>
      if target.jurisdiction == some j && !isScottishCriminalCourt target then .binding
      else crossBorderEffect source target issue
  | _ => .needsEvidence .courtOrJurisdiction

private def domesticEffect (source target : Court) (issue : CrossBorderIssue) : AuthorityEffect :=
  match source with
  | .supremeCourt _ | .houseOfLords _ => apexEffect source target issue
  | .other => .needsEvidence .courtOrJurisdiction
  | _ =>
    if source.jurisdiction.isNone || target.jurisdiction.isNone then .needsEvidence .courtOrJurisdiction
    else if source.jurisdiction != target.jurisdiction then crossBorderEffect source target issue
    else match source, target with
    | .ewAppeal .civil, .ewAppeal .civil => .normallyFollow .youngCivilExceptions
    | .ewAppeal .criminal, .ewAppeal .criminal => .normallyFollow .criminalAppealExceptions
    | .ewAppeal _, .ewAppeal _ => .needsEvidence .courtOrJurisdiction
    | .ewAppeal _, .ewDivisionalCourt | .ewAppeal _, .ewHighCourtSingleJudge
      | .ewAppeal _, .ewCircuitJudge | .ewDivisionalCourt, .ewHighCourtSingleJudge
      | .ewDivisionalCourt, .ewCircuitJudge | .ewHighCourtSingleJudge, .ewCircuitJudge => .binding
    | .ewHighCourtSingleJudge, .ewHighCourtSingleJudge => .normallyFollow .highCourtCoordinatePractice
    | .ewDivisionalCourt, .ewDivisionalCourt => .needsEvidence .courtOrJurisdiction
    | .niAppeal, .niAppeal => .normallyFollow .northernIrelandAppealExceptions
    | .niAppeal, .niHighCourt | .niAppeal, .niSubordinateCourt => .binding
    | .innerHouse, .innerHouse | .justiciaryAppeal, .justiciaryAppeal => .normallyFollow .scottishEnlargedCourt
    | .innerHouse, .outerHouse | .innerHouse, .scottishCivilLowerCourt
      | .justiciaryAppeal, .justiciaryTrial | .justiciaryAppeal, .scottishCriminalLowerCourt => .binding
    | .niHighCourt, .niSubordinateCourt | .outerHouse, .scottishCivilLowerCourt =>
      .needsEvidence .courtOrJurisdiction
    | _, _ => .persuasive .ordinary

/-- Willers v Joyce (No 2) [2016] UKSC 44 paras. 12 and 16–21. This is
    the status of an overseas JCPC decision in the courts the case addressed.
    Devolution decisions under the earlier legislation have a separate basis. -/
private def privyCouncilEffect (ctx : Context) : AuthorityEffect :=
  if !(isEwDomestic ctx.decidingCourt) then .needsEvidence .courtOrJurisdiction
  else match ctx.conflictingDomesticBindingAuthority, ctx.privyCouncilComparableCommonLaw with
  | .established, _ => .excludedByBindingAuthority
  | .unverified, _ => .needsEvidence .treatmentOnPoint
  | .ruledOut, .established => .persuasive .privyCouncilCommonLaw
  | .ruledOut, .ruledOut => .persuasive .ordinary
  | .ruledOut, .unverified => .needsEvidence .relevantPoint

private def effectOfRole (decision : Decision) (ctx : Context) : AuthorityEffect :=
  match decision.proposition with
  | .unverified => .needsEvidence .roleOfProposition
  | .dissent | .dispositionOnly => .nonPrecedential
  | .obiter => .persuasive .ordinary
  | .willersDirection =>
    if decision.court == .overseasPrivyCouncil && isEwDomestic ctx.decidingCourt
    then .bindingByDirection else .needsEvidence .directionScope
  | .supremeCourtDirection unanimous =>
    match decision.court, ctx.decidingCourt, unanimous with
    | .supremeCourt (.ordinaryAppeal .englandAndWales), .ewAppeal .criminal, .established => .bindingByDirection
    | _, _, .ruledOut => .persuasive .ordinary
    | _, _, _ => .needsEvidence .directionScope
  | .ratio =>
    if decision.court == .overseasPrivyCouncil then privyCouncilEffect ctx
    else domesticEffect decision.court ctx.decidingCourt ctx.crossBorder

/-- Determines authority for the supplied proposition at the supplied
    adjudication date. The date of the events to which the law is applied
    and the finality of earlier litigation are separate questions. -/
def authorityAt (decision : Decision) (ctx : Context) : AuthorityEffect :=
  match compare decision.handedDown ctx.onDay with
  | .gt => .notYetGiven
  | order =>
    if order == .eq && ctx.handedDownEarlierSameDay != .established then
      if ctx.handedDownEarlierSameDay == .ruledOut then .notYetGiven else .needsEvidence .earlierOnSameDay
    else match ctx.relevance, ctx.displacedOnPoint with
    | .ruledOut, _ => .irrelevant
    | .unverified, _ => .needsEvidence .relevantPoint
    | .established, .established => .displaced
    | .established, .unverified => .needsEvidence .treatmentOnPoint
    | .established, .ruledOut => effectOfRole decision ctx

end UKLaw.Judgments
