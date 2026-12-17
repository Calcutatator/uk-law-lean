import UKLaw.Judgments.Authority
import UKLaw.Interpretation.ConventionSources

namespace UKLaw.Interpretation.ConventionRights

open Std.Time UKLaw.Judgments ConventionSources

inductive LegislativeClass where
  | primary
  | subordinate
deriving DecidableEq, Repr

inductive InstrumentForm where
  | actOfParliament
  | churchMeasure
  | devolvedActOrMeasure
  | orderInCouncil (fallsWithinPrimaryDefinition : Finding)
  | underPrimary (madeByDevolvedAuthority commencesOrAmendsPrimary : Finding)
  | underScottishOrNorthernIrishLegislationOrNorthernIrelandOrder
  | underWelshLegislation (alsoFallsWithinAnExpressInstrumentCategory : Finding)
  | devolvedPrerogativeOrExecutiveInstrument
deriving DecidableEq, Repr

/-- The Human Rights Act has its own definitions. The classification of a
    devolved Act in section 21 does not change its ordinary legislative status. -/
def section21Class : InstrumentForm → Assessment LegislativeClass
  | .actOfParliament | .churchMeasure => .established .primary
  | .devolvedActOrMeasure | .underScottishOrNorthernIrishLegislationOrNorthernIrelandOrder |
    .underWelshLegislation .established |
    .devolvedPrerogativeOrExecutiveInstrument => .established .subordinate
  | .orderInCouncil .established => .established .primary
  | .orderInCouncil .ruledOut => .established .subordinate
  | .underPrimary .ruledOut .established => .established .primary
  | .underPrimary _ .ruledOut => .established .subordinate
  | _ => .needsEvidence .instrumentAuthority

structure ReadingEvidence where
  section3AppliesToThisProvisionAndCase : Finding
  compatibleWithRelevantRight : Finding
  respectsFundamentalFeatures : Finding
  withinJudicialRole : Finding
deriving DecidableEq, Repr

/-- HRA section 3 and the construction limits applied in *Mercer* [2024]
    UKSC 12 [92]–[108]. The duty calls for a compatible reading where
    possible. This test concerns the proposed candidate's eligibility. -/
def section3PermitsCandidate (evidence : ReadingEvidence) : Finding :=
  ((evidence.section3AppliesToThisProvisionAndCase.and evidence.compatibleWithRelevantRight).and
    evidence.respectsFundamentalFeatures).and evidence.withinJudicialRole

inductive ProtectionOffice where
  | presidentOfFamilyDivision
  | viceChancellor
  | chancellorOfHighCourt
  | presidentOfBusinessAndPropertyDivision
  | puisneJudgeOfHighCourt
deriving DecidableEq, BEq, Repr

inductive Forum where
  | court (court : Court)
  | courtMartialAppeal
  | courtOfProtection (officesHeldByJudge : List ProtectionOffice)
deriving DecidableEq, Repr

private def before (day cutoff : PlainDate) : Bool := (compare day cutoff).isLT

/-- HRA s. 4(5), including the addition of the Court of Protection, the apex
    court change in 2009, and the later changes to the office in s. 4(5)(f). -/
def listedForum (day : PlainDate) (forum : Forum) : Bool :=
  if before day hraSections3And4From then false else
  match forum with
  | .court (.supremeCourt _) => !before day supremeCourtInSection4From
  | .court (.houseOfLords _) => before day supremeCourtInSection4From
  | .court .overseasPrivyCouncil | .courtMartialAppeal => true
  | .court .justiciaryAppeal | .court .outerHouse | .court .innerHouse => true
  | .court .ewHighCourtSingleJudge | .court .ewDivisionalCourt | .court (.ewAppeal _) |
    .court .niHighCourt | .court .niAppeal => true
  | .courtOfProtection offices =>
    if before day courtOfProtectionInSection4From then false else
    let office := if before day chancellorInSection4From then ProtectionOffice.viceChancellor
      else if before day businessPresidentInSection4From then .chancellorOfHighCourt
      else .presidentOfBusinessAndPropertyDivision
    offices.contains .presidentOfFamilyDivision || offices.contains .puisneJudgeOfHighCourt || offices.contains office
  | _ => false

structure DeclarationEvidence where
  determinesCompatibilityInProceedings : Finding
  incompatibleAfterApplicableInterpretation : Finding
  withinSubordinateRouteUnderSection4_3 : Finding
  primaryLegislationPreventsRemoval : Finding
deriving DecidableEq, Repr

/-- Section 4(1)–(5) supplies a discretion. The subordinate route requires
    that primary legislation prevents removal of the incompatibility, putting
    the possibility of revocation aside. -/
def declarationAvailable (day : PlainDate) (forum : Forum) (kind : LegislativeClass)
    (evidence : DeclarationEvidence) : Finding :=
  if !listedForum day forum then .ruledOut else
  let incompatibility := evidence.determinesCompatibilityInProceedings.and evidence.incompatibleAfterApplicableInterpretation
  match kind with
  | .primary => incompatibility
  | .subordinate => (incompatibility.and evidence.withinSubordinateRouteUnderSection4_3).and
    evidence.primaryLegislationPreventsRemoval

structure DeclarationEffect where
  changesValidity : Bool
  changesOperation : Bool
  changesEnforcement : Bool
  bindsParties : Bool
deriving DecidableEq, Repr

/-- What follows from the declaration itself under HRA s. 4(6). -/
def effectOfDeclaration : DeclarationEffect := ⟨false, false, false, false⟩

private def mercerFacts : DeclarationEvidence := ⟨.established, .established, .unverified, .unverified⟩
private def mercerDay : PlainDate := ⟨2024, 4, 17, by decide +kernel⟩

theorem mercerDeclarationDoesNotRewriteThe1992Act :
    section3PermitsCandidate ⟨.established, .unverified, .ruledOut, .ruledOut⟩ = .ruledOut ∧
    declarationAvailable mercerDay (.court (.supremeCourt (.ordinaryAppeal .englandAndWales))) .primary mercerFacts =
      .established ∧ effectOfDeclaration = ⟨false, false, false, false⟩ := by
  decide +kernel

theorem devolvedActIsSubordinateForTheHra :
    section21Class .devolvedActOrMeasure = .established .subordinate ∧
    section21Class (.underWelshLegislation .unverified) = .needsEvidence .instrumentAuthority ∧
    section21Class (.underPrimary .ruledOut .established) = .established .primary ∧
    section21Class (.underPrimary .established .established) = .needsEvidence .instrumentAuthority := by
  decide +kernel

theorem subordinateRouteNeedsPrimaryObstruction :
    let forum := Forum.court .outerHouse
    declarationAvailable mercerDay forum .subordinate ⟨.established, .established, .established, .ruledOut⟩ = .ruledOut ∧
    declarationAvailable mercerDay forum .subordinate ⟨.established, .established, .established, .established⟩ = .established ∧
    declarationAvailable mercerDay forum .subordinate ⟨.established, .established, .unverified, .established⟩ = .unverified := by
  decide +kernel

theorem courtOfProtectionOfficeChange :
    let old := Forum.courtOfProtection [.chancellorOfHighCourt]
    let current := Forum.courtOfProtection [.presidentOfBusinessAndPropertyDivision]
    listedForum (businessPresidentInSection4From.addDays (-1)) old = true ∧
    listedForum (businessPresidentInSection4From.addDays (-1)) current = false ∧
    listedForum businessPresidentInSection4From old = false ∧
    listedForum businessPresidentInSection4From current = true := by
  decide +kernel

theorem upperCourtAndTrialCourtBoundaries :
    listedForum (supremeCourtInSection4From.addDays (-1)) (.court (.houseOfLords .scotland)) = true ∧
    listedForum supremeCourtInSection4From (.court (.houseOfLords .scotland)) = false ∧
    listedForum supremeCourtInSection4From (.court (.supremeCourt (.ordinaryAppeal .scotland))) = true ∧
    listedForum mercerDay (.court .justiciaryTrial) = false ∧
    listedForum mercerDay (.court .justiciaryAppeal) = true := by
  decide +kernel

end UKLaw.Interpretation.ConventionRights
