import UKLaw.Evidence

namespace UKLaw.ImmigrationDataExemption

open Std.Time

private def laterDay (a b : PlainDate) : PlainDate := if compare a b == .lt then b else a

/-- Regulation 1(2) of each amending instrument uses a date or, if
    later, the day after the regulations are made. -/
def amendmentStart (specified made : PlainDate) : PlainDate :=
  laterDay specified (made.addDays 1)

def originalStart : PlainDate := ⟨2018, 5, 25, by decide +kernel⟩
def policyStart : PlainDate := ⟨2022, 1, 31, by decide +kernel⟩
def statutorySafeguardsStart : PlainDate := ⟨2024, 3, 8, by decide +kernel⟩

inductive SafeguardsRegime where
  | original
  | policyDocument
  | statutory
deriving DecidableEq, Repr

/-- The two safeguards transitions in Schedule 2. This classification
    tracks the printed regime. The declaration and its suspension have
    their own dates. -/
def printedRegime (day : PlainDate) : Option SafeguardsRegime :=
  if compare day originalStart == .lt then none
  else if compare day policyStart == .lt then some .original
  else if compare day statutorySafeguardsStart == .lt then some .policyDocument
  else some .statutory

/-- Court of Appeal judgments [2021] EWCA Civ 800 and [2023] EWCA Civ
    1474 addressed the first two regimes. -/
def reviewedArticle23Conclusion : SafeguardsRegime → Finding
  | .original | .policyDocument => .ruledOut
  | .statutory => .unverified

/-- Schedule 2 paragraph 4(2)(a)–(f). The related Article 5 restriction
    is assessed separately under paragraph 4(2)(g). -/
def listedProvision (article paragraph : Nat) : Bool :=
  match article with
  | 13 | 15 => 1 ≤ paragraph && paragraph ≤ 3
  | 14 => 1 ≤ paragraph && paragraph ≤ 4
  | 17 => 1 ≤ paragraph && paragraph ≤ 2
  | 18 | 21 => paragraph == 1
  | _ => false

inductive ProcessingPurpose where
  | effectiveImmigrationControl
  | investigatingOrDetectingActivityUnderminingControl
  | other
deriving DecidableEq, Repr

structure DecisionFacts where
  processedBySecretaryOfState : Finding
  purpose : ProcessingPurpose
  caseByCase : Finding
  separateForThisProvision : Finding
  freshOnThisOccasion : Finding
  consideredAllRelevantCircumstances : Finding
  consideredRelevantVulnerabilities : Finding
  consideredRightsAndFreedoms : Finding
  consideredRelevantDuties : Finding
  substantialRiskOfPrejudice : Finding
  riskOutweighsHarmToSubject : Finding
  necessaryAndProportionate : Finding
deriving Repr

/-- Conditions in paragraphs 4 and 4A from 8 March 2024, evaluated for
    one listed provision and the proposed extent of the restriction. -/
def restrictionConditions (article paragraph : Nat) (facts : DecisionFacts) : Finding :=
  if listedProvision article paragraph && facts.purpose != .other then
    [facts.processedBySecretaryOfState, facts.caseByCase, facts.separateForThisProvision,
     facts.freshOnThisOccasion, facts.consideredAllRelevantCircumstances,
     facts.consideredRelevantVulnerabilities, facts.consideredRightsAndFreedoms,
     facts.consideredRelevantDuties, facts.substantialRiskOfPrejudice,
     facts.riskOutweighsHarmToSubject, facts.necessaryAndProportionate].foldl Finding.and .established
  else .ruledOut

/-- Article 5 can be included to the extent it corresponds to the
    relevant right or obligation and the decision justifies that extent. -/
def relatedArticle5Restriction (linkedRestriction correspondingAndJustified : Finding) : Finding :=
  linkedRestriction.and correspondingAndJustified

/-- Paragraph 4B requires the decision and reasons to be recorded.
    The exception in sub-paragraph (2) concerns notice alone. -/
structure DecisionDuties where
  keepDecisionAndReasons : Finding
  notifyDataSubject : Finding
deriving DecidableEq, Repr

def dutiesAfterDecision (exemptionDecisionMade considersNoticeMayPrejudice : Finding) : DecisionDuties :=
  ⟨exemptionDecisionMade, exemptionDecisionMade.and considersNoticeMayPrejudice.not⟩

end UKLaw.ImmigrationDataExemption
