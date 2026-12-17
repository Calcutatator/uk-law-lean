import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.FireSafety

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)

def assent : PlainDate := ⟨2021, 4, 29, by decide +kernel⟩
def walesPremisesStart : PlainDate := ⟨2021, 10, 1, by decide +kernel⟩
def englandPremisesStart : PlainDate := ⟨2022, 5, 16, by decide +kernel⟩
def guidanceReform : PlainDate := ⟨2023, 10, 1, by decide +kernel⟩

def onOrAfter (day start : PlainDate) : Finding :=
  if (compare day start).isGE then .established else .ruledOut

def inEnglandAndWales : Territory → Finding
  | .england | .wales => .established
  | .scotland | .northernIreland => .ruledOut

inductive Provision where
  | article6Amendment
  | amendmentPower
  | article50Amendment
  | extentCommencementAndTitle
deriving DecidableEq, Repr

/-- Fire Safety Act 2021 s. 4, W.S.I. 2021/1092 and S.I. 2022/544.
    Section 3 starts when section 1 is fully in force for English premises.
    The operation of the inserted article 50 text has its own conditions. -/
def commencement (territory : Territory) (provision : Provision) : Option PlainDate :=
  match territory with
  | .scotland | .northernIreland => none
  | .england | .wales => some (match provision with
    | .article6Amendment => if territory == .wales then walesPremisesStart else englandPremisesStart
    | .amendmentPower => assent.addMonthsClip 2
    | .article50Amendment => englandPremisesStart
    | .extentCommencementAndTitle => assent)

inductive PremisesPart where
  | structure
  | externalWall
  | doorOrWindowInExternalWall
  | attachmentToExternalWall
  | commonParts
  | doorBetweenDomesticPremisesAndCommonParts
  | other
deriving DecidableEq, Repr

/-- Fire Safety Order art. 6(1A) and (1B). This reads the added coverage
    for a building with two or more sets of domestic premises. -/
def includedByFireSafetyAct (territory : Territory) (day : PlainDate)
    (multipleDomesticPremises : Finding) (part : PremisesPart) : Finding :=
  match commencement territory .article6Amendment with
  | none => .ruledOut
  | some start =>
    let includedPart := if part == .other then Finding.ruledOut else .established
    (onOrAfter day start).and (multipleDomesticPremises.and includedPart)

inductive RegulationMaker where
  | secretaryOfState
  | welshMinisters
  | other
deriving DecidableEq, Repr

structure AmendmentProcedure where
  isStatutoryInstrument : Finding
  changesOrClarifiesPremisesOrMakesConsequentialProvision : Finding
  appropriatePersonsConsulted : Finding
  draftApprovedByCommons : Finding
  draftApprovedByLords : Finding
  draftApprovedBySenedd : Finding
deriving DecidableEq, Repr

/-- Fire Safety Act s. 2 includes amendments to the new article 6 text
    and permits transitional and saving provision. The relevant authority
    must obtain the applicable positive resolutions on its draft. -/
def permittedAmendment (territory : Territory) (day : PlainDate) (maker : RegulationMaker)
    (facts : AmendmentProcedure) : Finding :=
  match commencement territory .amendmentPower with
  | none => .ruledOut
  | some start =>
    let approval := match territory, maker with
      | .england, .secretaryOfState => facts.draftApprovedByCommons.and facts.draftApprovedByLords
      | .wales, .welshMinisters => facts.draftApprovedBySenedd
      | _, _ => .ruledOut
    [onOrAfter day start, facts.isStatutoryInstrument,
      facts.changesOrClarifiesPremisesOrMakesConsequentialProvision,
      facts.appropriatePersonsConsulted, approval].foldr Finding.and .established

structure Responsibility where
  workplaceToSomeExtentUnderEmployersControl : Finding
  candidateIsEmployer : Finding
  candidateControlsPremisesInConnectionWithOwnUndertaking : Finding
  controllerActsInConnectionWithOwnUndertaking : Finding
  candidateIsOwner : Finding
deriving DecidableEq, Repr

/-- Fire Safety Order art. 3. The first factual finding determines whether
    the premises fall within the employer limb. -/
def responsiblePerson (facts : Responsibility) : Finding :=
  let workplace := facts.workplaceToSomeExtentUnderEmployersControl
  let employer := workplace.and facts.candidateIsEmployer
  let owner := facts.candidateIsOwner.and facts.controllerActsInConnectionWithOwnUndertaking.not
  let otherPremises := workplace.not.and (facts.candidateControlsPremisesInConnectionWithOwnUndertaking.or owner)
  employer.or otherPremises

structure ControlOfRequirement where
  workplace : Finding
  responsible : Finding
  premisesControlledToSomeExtent : Finding
  requirementWithinActualControl : Finding
  contractOrTenancyObligesMaintenanceRepairOrSafetyForMatter : Finding
deriving DecidableEq, Repr

/-- Article 5(1)–(4) divides responsibility for duties under the Order.
    Contractual control applies to the extent of the relevant obligation. -/
def bearsRequirement (facts : ControlOfRequirement) : Finding :=
  let responsible := facts.responsible.and (facts.workplace.or facts.requirementWithinActualControl)
  let otherControl := (facts.premisesControlledToSomeExtent.and facts.requirementWithinActualControl).or
    facts.contractOrTenancyObligesMaintenanceRepairOrSafetyForMatter
  responsible.or (facts.responsible.not.and otherControl)

inductive GuidanceKind where
  | riskBasedPrioritisation
  | otherArticle50Guidance
deriving DecidableEq, Repr

inductive Allegation where
  | articles8To22
  | article22AOr22B
  | article24Regulations
  | other
deriving DecidableEq, Repr

structure GuidanceEvidence where
  territory : Territory
  governingDay : PlainDate
  multipleDomesticPremises : Finding
  guidanceKind : GuidanceKind
  allegation : Allegation
  guidanceApplicableToCase : Finding
deriving DecidableEq, Repr

/-- Article 50(1A) as inserted in 2022 and as amended from October 2023.
    For the later article list, applicability includes the territorial and
    substantive operation of the underlying provision alleged to be breached. -/
def guidanceMayBeReliedOn (evidence : GuidanceEvidence) : Finding :=
  let coveredBeforeReform :=
    if evidence.territory == .england && evidence.guidanceKind == .riskBasedPrioritisation &&
       (evidence.allegation == .articles8To22 || evidence.allegation == .article24Regulations)
    then evidence.multipleDomesticPremises else .ruledOut
  let covered := if (compare evidence.governingDay guidanceReform).isGE
    then if evidence.allegation != .other then inEnglandAndWales evidence.territory else .ruledOut
    else if (compare evidence.governingDay englandPremisesStart).isGE then coveredBeforeReform else .ruledOut
  covered.and evidence.guidanceApplicableToCase

inductive GuidanceInference where
  | tendsToEstablishContravention
  | tendsToEstablishNoContravention
deriving DecidableEq, Repr

def guidanceInference (evidence : GuidanceEvidence) (complied : Finding) : Option GuidanceInference :=
  match guidanceMayBeReliedOn evidence, complied with
  | .established, .ruledOut => some .tendsToEstablishContravention
  | .established, .established => some .tendsToEstablishNoContravention
  | _, _ => none

/-- Article 50(2A) continues to require consultation on revising or
    withdrawing risk-based guidance in relation to relevant buildings. -/
def riskGuidanceConsultationRequired (territory : Territory) (day : PlainDate)
    (multipleDomesticPremises : Finding) (kind : GuidanceKind) (revisesOrWithdraws : Finding) : Finding :=
  if territory == .england && kind == .riskBasedPrioritisation then
    (onOrAfter day englandPremisesStart).and (multipleDomesticPremises.and revisesOrWithdraws)
  else .ruledOut

end UKLaw.FireSafety
