import UKLaw.Legislation.WindsorFramework

namespace UKLaw.WindsorApplication

open Std.Time

inductive DateReading where
  | beforeDate
  | dateReached
  | dateUnresolved
deriving DecidableEq, Repr

def readDate (asOf : PlainDate) (event : Option PlainDate) : DateReading :=
  match event with
  | none => .dateUnresolved
  | some day => if compare asOf day == .lt then .beforeDate else .dateReached

/-- In the reviewed EU closing clauses the day of publication is day zero.
    See Regulation 1182/71, Articles 3(1) and 4(2). -/
def fromPublication (publication : PlainDate) (afterDays : Nat) : PlainDate :=
  publication.addDays (Day.Offset.ofNat afterDays)

/-- A commencement and a later application day are joint conditions.
    The application date is specific to the reviewed provision. Constitutional
    scope, continuing validity and any further conditions are checked apart. -/
def operativeDate (entry application : PlainDate) : PlainDate :=
  if compare entry application == .gt then entry else application

private def containsCharacters (pattern : List Char) : List Char → Bool
  | [] => pattern.isEmpty
  | char :: rest => pattern.isPrefixOf (char :: rest) || containsCharacters pattern rest

def adjacentCitations (clause first second : String) : Bool :=
  containsCharacters (first.toList ++ [' '] ++ second.toList) clause.toList

/-- Article 2(2), (3) and (3a) of Regulation 2024/2865 as amended by
    Regulation 2025/2439. The input is an existing point or subpoint of
    Article 1. Earlier optional use and later savings have their own tests. -/
def clpArticle1Stage (point : Nat) (subpoint : Option Char) : Option PlainDate :=
  if [4, 5, 6, 7, 13, 17, 18, 22, 23].contains point ||
      [(3, 'b'), (12, 'a'), (15, 'a'), (15, 'b')].any (fun (n, c) => n == point && subpoint == some c) then
    some ⟨2026, 7, 1, by decide +kernel⟩
  else if [1, 9].contains point || (point == 24 && [some 'b', some 'd'].contains subpoint) then
    some ⟨2027, 1, 1, by decide +kernel⟩
  else if [14, 26, 27].contains point || (point == 15 && subpoint == some 'c') then
    some ⟨2028, 1, 1, by decide +kernel⟩
  else none

/-- Regulation 2024/1938, Articles 81(1)–(2) and 87. The grandfathering
    date in the authentic corrigendum includes the intervening three years. -/
def sohoDeemedAuthorisation (asOf authorisationDay : PlainDate)
    (coveredAuthorisation : Finding) (corrected : Bool) : Finding :=
  let generalStart : PlainDate := ⟨2027, 8, 7, by decide +kernel⟩
  let beforeDay := if corrected then generalStart else ⟨2024, 8, 7, by decide +kernel⟩
  if compare asOf generalStart == .lt || compare authorisationDay beforeDay != .lt then .ruledOut
  else coveredAuthorisation

inductive DeforestationRegime where
  | legacyTimberRegulation
  | forestRiskRules
  | deforestationArticle3Only
  | outsideReviewedRules
  | needsEvidence
deriving DecidableEq, Repr

def ordinaryDeforestationStart : PlainDate := ⟨2026, 12, 30, by decide +kernel⟩
def smallOperatorStart : PlainDate := ⟨2027, 6, 30, by decide +kernel⟩
def annexAdditionsStart : PlainDate := ⟨2027, 12, 30, by decide +kernel⟩
def legacyTimberBoundary : PlainDate := ⟨2029, 12, 31, by decide +kernel⟩
def legacyTimberStart : PlainDate := ⟨2013, 3, 3, by decide +kernel⟩

structure DeforestationFacts where
  listedRelevantProduct : Finding
  oldTimberRegulationCoversProduct : Finding
  producedBefore29June2023 : Finding
  eligibleSmallOperatorEstablishedByCutoff : Finding
  newAnnexListingWithDecember2027Start : Finding

/-- Regulation 2023/1115 Articles 37–38, as amended by Regulation 2025/2650,
    and the specifically deferred Annex I additions in Regulation 2026/2102.
    Receipt of goods on the relevant market and any other material
    exclusions must be assessed before providing these scope inputs. -/
def deforestationRegime (placed : PlainDate) (facts : DeforestationFacts) : DeforestationRegime :=
  let timber := facts.oldTimberRegulationCoversProduct
  let beforeOrdinaryStart := compare placed ordinaryDeforestationStart == .lt
  if compare placed legacyTimberStart == .lt then .outsideReviewedRules
  else if beforeOrdinaryStart then
    match timber with
    | .established => .legacyTimberRegulation
    | .ruledOut => .outsideReviewedRules
    | .unverified => .needsEvidence
  else if timber == .established then
    match facts.producedBefore29June2023 with
    | .established =>
      if compare placed legacyTimberBoundary == .lt then .legacyTimberRegulation else .deforestationArticle3Only
    | .ruledOut => if facts.listedRelevantProduct == .established then .forestRiskRules else .needsEvidence
    | .unverified => .needsEvidence
  else if facts.listedRelevantProduct == .ruledOut || facts.producedBefore29June2023 == .established then
    .outsideReviewedRules
  else if timber == .unverified || facts.listedRelevantProduct == .unverified ||
      facts.producedBefore29June2023 == .unverified then .needsEvidence
  else
    let ordinaryStart := match facts.eligibleSmallOperatorEstablishedByCutoff with
      | .established => some smallOperatorStart
      | .ruledOut => some ordinaryDeforestationStart
      | .unverified => if compare placed smallOperatorStart != .lt then some smallOperatorStart else none
    let start := match facts.newAnnexListingWithDecember2027Start with
      | .established => some annexAdditionsStart
      | .ruledOut => ordinaryStart
      | .unverified => if compare placed annexAdditionsStart != .lt then some annexAdditionsStart else none
    match readDate placed start with
    | .beforeDate => .outsideReviewedRules
    | .dateReached => .forestRiskRules
    | .dateUnresolved => .needsEvidence

end UKLaw.WindsorApplication
