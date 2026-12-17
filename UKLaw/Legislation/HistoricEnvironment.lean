import UKLaw.Interpretation.Wales
import UKLaw.SourceDates

namespace UKLaw.HistoricEnvironment

open Std.Time Interpretation

private def consolidation : CivilInstant :=
  .beginningOfDay SourceDates.historicEnvironmentConsolidation

/-- The two official consolidation tables agree on these six mappings. The 2023 Act
    Sch. 13 para. 96 omitted the former provisions. S.I. 2024/860 art. 3 commenced this
    part of the consolidation on 4 November 2024. -/
def interimProtectionMappings : List (Enactment × Enactment) :=
  [
    ("2B/1", "1"), ("2B/2", "2"), ("2B/3", "3"),
    ("2B/4", "5"), ("2B/5", "4"), ("2C", "6")
  ].map fun (former, successor) =>
    (⟨"ukpga/1990/9/section/" ++ former, "before 2024-11-04"⟩,
     ⟨"asc/2023/3/section/79/" ++ successor, "from 2024-11-04"⟩)

inductive DocumentEvent where
  | occurred (atTime : CivilInstant)
  | didNotOccur
  | unverified
deriving DecidableEq, Repr

structure DocumentHistory where
  made : DocumentEvent
  served : DocumentEvent
  issued : DocumentEvent
deriving DecidableEq, Repr

private def afterRepealBy (asOf : CivilInstant) : DocumentEvent → Finding
  | .didNotOccur => .ruledOut
  | .unverified => .unverified
  | .occurred atTime =>
    if compare atTime consolidation == .gt && compare atTime asOf != .gt then
      .established
    else .ruledOut

/-- Historic Environment (Wales) Act 2023 Sch. 14 para. 2 for the six reviewed interim
    protection provisions. Any one of making, serving or issuing after the repeal is
    sufficient. A context calling for a different reading displaces this particular rule.
    Paragraph 3 preserves the separate operation of the general Welsh savings. -/
def referenceInDocument (asOf : CivilInstant) (printedReference : String)
    (history : DocumentHistory) (contextOtherwise : Finding) (scope : Wales.RemainingScope) :
    Assessment Wales.ReferenceReading :=
  if compare asOf consolidation == .lt then .outsideRule
  else match interimProtectionMappings.find? (fun p => p.1.id == printedReference) with
    | none => .outsideRule
    | some (former, successor) =>
      let documentAfterRepeal := (afterRepealBy asOf history.made).or
        ((afterRepealBy asOf history.served).or (afterRepealBy asOf history.issued))
      match documentAfterRepeal with
      | .ruledOut => .outsideRule
      | .unverified => .needsEvidence .documentDate
      | .established => underDefaultRule .established contextOtherwise <|
        match scope with
        | .originalStillApplies => .established (.includesReplacement former successor)
        | .replacementCoversTheReference => .established (.replacedBy successor)
        | .unverified => .needsEvidence .referenceContext

structure HistoricalReading where
  reference : Enactment
  includesHistorically : Enactment
deriving DecidableEq, Repr

/-- Sch. 14 para. 1(2)(a) for the corresponding provisions. An assessment of a historical
    time needs evidence of the law as it then applied. The additional reference is for
    that time and does not restore the former law generally. -/
def historicalReference (queryAt : CivilInstant) (currentReference : String)
    (timeReferredTo : CivilInstant) (formerHadEffect : Finding) : Assessment HistoricalReading :=
  if compare queryAt consolidation == .lt then .outsideRule
  else if compare timeReferredTo consolidation != .lt then .outsideRule
  else match interimProtectionMappings.find? (fun p => p.2.id == currentReference) with
    | none => .outsideRule
    | some (former, successor) =>
      match formerHadEffect with
      | .established => .established ⟨successor, former⟩
      | .ruledOut => .outsideRule
      | .unverified => .needsEvidence .previouslyInForce

inductive ListingConclusion where
  | noQualifyingFinalNoticeYet
  | listedByNotice (dayInSection77Notice : Option PlainDate)
  | notListedByNoticeToRequiredRecipients (dayInNotice : Option PlainDate)
  | unverified
deriving DecidableEq, Repr

/-- Facts for this section. A notice carried over from former legislation requires
    evidence that it is to be treated as a qualifying notice. -/
structure InterimProtectionFacts where
  section78NoticeServed : Finding
  buildingIsScheduledMonument : Finding
  startDaySpecifiedInNotice : Option PlainDate
  conclusion : ListingConclusion
deriving DecidableEq, Repr

inductive InterimProtectionStatus where
  | beforeNoticeStartDay
  | inEffect
  | noPeriodOfInterimProtection
  | endedOnListing
  | endedWithoutListing
deriving DecidableEq, Repr

/-- Section 79(1), (2), (5) and (7). The end date for a negative decision needs notice to
    every owner and occupier and every relevant planning authority. This structure records
    that legal qualification before testing the date in the notice. -/
def interimProtectionAt (asOf : CivilInstant) (facts : InterimProtectionFacts) :
    Assessment InterimProtectionStatus :=
  if compare asOf consolidation == .lt then .outsideRule
  else match facts.section78NoticeServed, facts.buildingIsScheduledMonument,
      facts.startDaySpecifiedInNotice with
    | .ruledOut, _, _ | _, .established, _ => .outsideRule
    | .unverified, _, _ => .needsEvidence .noticeUnderSection78
    | .established, .unverified, _ => .needsEvidence .scheduledMonument
    | .established, .ruledOut, none => .needsEvidence .noticeStartDay
    | .established, .ruledOut, some startDay =>
      if compare asOf (.beginningOfDay startDay) == .lt then .established .beforeNoticeStartDay
      else match facts.conclusion with
        | .unverified => .needsEvidence .listingConclusion
        | .noQualifyingFinalNoticeYet => .established .inEffect
        | .listedByNotice day => decideEnd startDay day .endedOnListing
        | .notListedByNoticeToRequiredRecipients day =>
          decideEnd startDay day .endedWithoutListing
where
  decideEnd (start : PlainDate) (ends : Option PlainDate) (ended : InterimProtectionStatus) :=
    match ends with
    | none => .needsEvidence .listingConclusion
    | some day =>
      if compare day start != .gt then .established .noPeriodOfInterimProtection
      else .established (if compare asOf (.beginningOfDay day) == .lt then .inEffect else ended)

inductive ListingRule where
  | historicEnvironmentActSection (provisionNumber : Nat)
  | townAndCountryPlanningAct1990
deriving DecidableEq, Repr

/-- Section 79(2) applies the two Acts as if the building were listed, with the specified
    exclusions. The question concerns a provision established to exist. The result is
    only the deemed-listing contribution from interim protection. -/
def deemedListedAt (asOf : CivilInstant) (facts : InterimProtectionFacts) (rule : ListingRule) :
    Assessment Bool :=
  match rule with
  | .historicEnvironmentActSection provisionNumber =>
    if provisionNumber == 118 || (137 <= provisionNumber && provisionNumber <= 142) then .outsideRule
    else (interimProtectionAt asOf facts).map (· == .inEffect)
  | .townAndCountryPlanningAct1990 => (interimProtectionAt asOf facts).map (· == .inEffect)

/-- Section 79(4). The list and the duty to supply a notice under this provision concern
    buildings that are subject to interim protection. -/
def listMustInclude (asOf : CivilInstant) (facts : InterimProtectionFacts) : Assessment Bool :=
  (interimProtectionAt asOf facts).map (· == .inEffect)

def noticeCopyMustBeProvided (asOf : CivilInstant) (facts : InterimProtectionFacts)
    (requested : Finding) : Assessment Bool :=
  match listMustInclude asOf facts with
  | .established true =>
    match requested with
    | .established => .established true
    | .ruledOut => .established false
    | .unverified => .needsEvidence .requestForNotice
  | other => other

/-- Section 79(6) points to Schedule 7 when interim protection ends without listing.
    The consequences within Schedule 7 need their own model. -/
def interimProtectionReachesSchedule7 (asOf : CivilInstant) (facts : InterimProtectionFacts) :
    Assessment Bool :=
  (interimProtectionAt asOf facts).map (· == .endedWithoutListing)

end UKLaw.HistoricEnvironment
