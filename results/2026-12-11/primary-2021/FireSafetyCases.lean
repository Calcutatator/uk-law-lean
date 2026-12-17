import UKLaw.Legislation.ResidentialFireSafety

open Std.Time UKLaw UKLaw.FireSafety UKLaw.ResidentialFireSafety

example :
    commencement .wales .article6Amendment = some walesPremisesStart ∧
    commencement .wales .article50Amendment = some englandPremisesStart ∧
    commencement .northernIreland .amendmentPower = none ∧
    includedByFireSafetyAct .wales walesPremisesStart .established .doorBetweenDomesticPremisesAndCommonParts =
      .established ∧
    includedByFireSafetyAct .england walesPremisesStart .established .externalWall = .ruledOut ∧
    includedByFireSafetyAct .england englandPremisesStart .established .attachmentToExternalWall = .established ∧
    includedByFireSafetyAct .england englandPremisesStart .established .other = .ruledOut := by decide +kernel

private def draft : AmendmentProcedure :=
  ⟨.established, .established, .established, .established, .ruledOut, .established⟩

example :
    permittedAmendment .england englandPremisesStart .secretaryOfState draft = .ruledOut ∧
    permittedAmendment .england englandPremisesStart .secretaryOfState
      { draft with draftApprovedByLords := .established } = .established ∧
    permittedAmendment .wales walesPremisesStart .welshMinisters draft = .established ∧
    permittedAmendment .wales walesPremisesStart .secretaryOfState draft = .ruledOut ∧
    permittedAmendment .wales assent .welshMinisters draft = .ruledOut := by decide +kernel

private def guidanceFacts : GuidanceEvidence :=
  ⟨.england, englandPremisesStart, .established, .riskBasedPrioritisation, .articles8To22, .established⟩

example :
    guidanceInference guidanceFacts .ruledOut = some .tendsToEstablishContravention ∧
    guidanceInference guidanceFacts .established = some .tendsToEstablishNoContravention ∧
    guidanceMayBeReliedOn { guidanceFacts with territory := .wales } = .ruledOut ∧
    guidanceMayBeReliedOn { guidanceFacts with
      territory := .wales
      governingDay := guidanceReform
      multipleDomesticPremises := .ruledOut
      guidanceKind := .otherArticle50Guidance } = .established ∧
    riskGuidanceConsultationRequired .england guidanceReform .established .riskBasedPrioritisation .established =
      .established := by decide +kernel

example :
    responsiblePerson ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .established⟩ = .established ∧
    responsiblePerson ⟨.ruledOut, .ruledOut, .ruledOut, .established, .established⟩ = .ruledOut ∧
    bearsRequirement ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .established⟩ = .established := by decide +kernel

private def building : Building :=
  ⟨.england, .established, .established, some 12, some 6, .established, .ruledOut, .ruledOut, .ruledOut⟩

example :
    qualifyingStoreyCount 100 [.partlyBelowAdjacentGroundAtCeiling, .ordinaryAboveGround,
      .mezzanineAboveGround 49, .mezzanineAboveGround 50] = 2 ∧
    highRise2022 building = .ruledOut ∧
    highRise2022 { building with topStoreyMetresUnderApprovedDocumentB := some 18 } = .established ∧
    highRise2022 { building with qualifyingStoreys := some 7 } = .established ∧
    specifiedResidentialBuilding building = .established ∧
    specifiedResidentialBuilding { building with topStoreyMetresUnderApprovedDocumentB := some 11 } = .ruledOut ∧
    specifiedResidentialBuilding { building with topStoreyMetresUnderApprovedDocumentB := none } = .unverified :=
  by decide +kernel

example :
    england2022Applies building england2022Start .doorInformation = .established ∧
    england2022Applies building england2022Start .communalDoorChecks = .established ∧
    england2022Applies building england2022Start .secureBox = .ruledOut ∧
    england2022Applies { building with territory := .wales } england2022Start .doorInformation = .ruledOut ∧
    doorCheckIntervalMonths .flatEntranceDoorChecks = some 12 ∧
    doorCheckIntervalMonths .communalDoorChecks = some 3 ∧
    residentsAnnualInformationLastDay 0 = ⟨2024, 1, 22, by decide +kernel⟩ ∧
    evacuationPlansApply building england2022Start = .ruledOut ∧
    evacuationPlansApply building evacuationPlansStart = .established :=
  by decide +kernel

example :
    relevantResident ⟨.established, .ruledOut, .established⟩ = .ruledOut ∧
    residentActEstablished (.represented .doneeOfLastingPower .ruledOut) .requestAssessment .established = .ruledOut ∧
    residentActEstablished (.represented .doneeOfLastingPower .established) .requestAssessment .established =
      .established ∧
    residentActEstablished (.represented .parentalResponsibility .unverified) .other .established = .ruledOut ∧
    offerAssessment .established .established .established = .established ∧
    undertakeRequestedAssessment .established .established .ruledOut = .ruledOut ∧
    mustImplementMitigation .established .established .established (.buildingResidents .ruledOut) = .ruledOut ∧
    mustImplementMitigation .established .established .established (.resident .ruledOut) = .ruledOut ∧
    mustImplementMitigation .established .established .established (.responsiblePerson) = .established :=
  by decide +kernel

example :
    statementDuties .established .established .ruledOut = ⟨.established, .ruledOut, .ruledOut⟩ ∧
    statementDuties .established .established .established = ⟨.established, .established, .established⟩ ∧
    ResidentReviewAnchor.day (.noApproachAgreed evacuationPlansStart) = some evacuationPlansStart ∧
    annualReviewDeadline evacuationPlansStart 0 = some ⟨2027, 4, 6, by decide +kernel⟩ ∧
    (reviewAnchorAfterExtraReview evacuationPlansStart ⟨2026, 8, 10, by decide +kernel⟩ .established).bind
      (annualReviewDeadline · 0) = some ⟨2027, 8, 10, by decide +kernel⟩ ∧
    additionalResidentReview .ruledOut .established = .established :=
  by decide +kernel

example :
    residentInformation .established .established .ruledOut .established (some .electronic) = .withholdingRequired ∧
    residentInformation .established .established .established .ruledOut (some .electronic) = .withholdingRequired ∧
    residentInformation .established .established .established .established (some .hardCopyInSecureInformationBox) =
      .provideBy .hardCopyInSecureInformationBox ∧
    mustInstallBoxForChosenRoute .established .ruledOut (some .hardCopyInSecureInformationBox) = .established ∧
    buildingPlanDuties .established .ruledOut .established = ⟨.established, .ruledOut, .established, .ruledOut⟩ :=
  by decide +kernel
