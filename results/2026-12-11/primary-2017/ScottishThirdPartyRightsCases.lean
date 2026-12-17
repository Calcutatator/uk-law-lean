import UKLaw.Legislation.ScottishThirdPartyRights

open Std.Time UKLaw UKLaw.ScottishThirdPartyRights

example : assentDay = ⟨2017, 10, 30, by decide +kernel⟩ ∧ principalStart = ⟨2018, 2, 26, by decide +kernel⟩ ∧
    (List.range' 1 11).all (fun n => sectionStart n == some principalStart) = true ∧
    (List.range' 12 3).all (fun n => sectionStart n == some ⟨2017, 10, 31, by decide +kernel⟩) = true ∧
    sectionStart 0 = none ∧ sectionStart 15 = none := by decide +kernel

private def engineYardContract : PlainDate := ⟨2017, 5, 22, by decide +kernel⟩
private def newHouseContract : PlainDate := ⟨2017, 11, 7, by decide +kernel⟩
private def courtOfSessionDecision : PlainDate := ⟨2024, 2, 13, by decide +kernel⟩
private def sheriffDecision : PlainDate := ⟨2024, 11, 28, by decide +kernel⟩

private def freshUndertaking : ApplicationFacts :=
  ⟨.established, principalStart, .ruledOut⟩

private def namedNonParty : AcquisitionFacts :=
  ⟨.ruledOut, .established, .established, .ruledOut, .established, .ruledOut, .established⟩

-- Acquisition tests sections 1, 2 and 12 on both sides of the changeover.
example : acquiresRight (principalStart.addDays (-1)) freshUndertaking namedNonParty = .ruledOut ∧
    acquiresRight principalStart freshUndertaking namedNonParty = .established ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with
        personallyNamed := .ruledOut
        matchesDescriptionInContract := .established
        expressIntentionAtRelevantTime := .ruledOut
        impliedIntentionAtRelevantTime := .established } = .established ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with personIsContractingParty := .established } = .ruledOut ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with otherRequirementsForEnforceableObligationMet := .unverified } = .unverified ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with expressIntentionAtRelevantTime := .ruledOut } = .ruledOut ∧
    conditionAllowsInvocation .established (.conditional .ruledOut) = .ruledOut ∧
    conditionAllowsInvocation .established (.conditional .unverified) = .unverified ∧
    conditionAllowsInvocation .established (.conditional .established) = .established := by decide +kernel

example : relevantDay ⟨engineYardContract, none⟩ = engineYardContract ∧
    relevantDay ⟨engineYardContract, some principalStart⟩ = principalStart ∧
    sectionsOneToNineApply courtOfSessionDecision ⟨.established, engineYardContract, .ruledOut⟩ = .ruledOut ∧
    sectionsOneToNineApply sheriffDecision ⟨.established, newHouseContract, .ruledOut⟩ = .ruledOut ∧
    sectionsOneToNineApply courtOfSessionDecision ⟨.established, engineYardContract, .established⟩ = .established ∧
    sectionsOneToNineApply courtOfSessionDecision ⟨.established, engineYardContract, .unverified⟩ = .unverified ∧
    sectionsOneToNineApply courtOfSessionDecision { freshUndertaking with scotsLawGoverns := .ruledOut } = .ruledOut :=
  by decide +kernel

private def ordinaryChange : ChangeFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩⟩

private def changeAfterNotice : ChangeFacts :=
  { ordinaryChange with notice := ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩ }

private def changeAfterReliance : ChangeFacts :=
  { ordinaryChange with reliance := ⟨.established, .established, .ruledOut, .established,
                                     .established, .ruledOut, .ruledOut, .ruledOut⟩ }

-- Each protection can independently prevent the change from affecting the invocation.
example : changeAffectsInvocation .established ordinaryChange = .established ∧
    changeAffectsInvocation .established { ordinaryChange with contractProhibitsThisChange := .established } =
      .ruledOut ∧
    changeAffectsInvocation .established
      { ordinaryChange with claimArisesFromPreChangeEventOrNonEvent := .established } = .ruledOut ∧
    changeAffectsInvocation .established
      { ordinaryChange with claimArisesFromPreChangeEventOrNonEvent := .established,
                            contractAllowsRetroactiveEffect := .established } = .established ∧
    changeAffectsInvocation .established changeAfterNotice = .ruledOut ∧
    changeAffectsInvocation .established
      { changeAfterNotice with notice := ⟨.established, .established, .established, .ruledOut⟩ } = .established ∧
    changeAffectsInvocation .established
      { changeAfterNotice with notice := ⟨.established, .ruledOut, .ruledOut, .established⟩ } = .established ∧
    changeAffectsInvocation .established
      { changeAfterNotice with rightHolderAssentedToThisChange := .established } = .established ∧
    changeAffectsInvocation .established changeAfterReliance = .ruledOut := by decide +kernel

example : changeAffectsInvocation .established
      { changeAfterReliance with reliance :=
        { changeAfterReliance.reliance with applyingChangeWouldMateriallyDisadvantageHolder := .ruledOut } } =
      .established ∧
    changeAffectsInvocation .established
      { changeAfterReliance with reliance :=
        { changeAfterReliance.reliance with applyingChangeWouldMateriallyDisadvantageHolder := .unverified } } =
      .unverified ∧
    changeAffectsInvocation .established
      { changeAfterReliance with reliance :=
        { changeAfterReliance.reliance with
          contractPermitsChange := .established
          contractProvidesThatRelianceDoesNotAffectPower := .established
          holderKnewOrOughtToKnowProvisionBeforeReliance := .established } } = .established ∧
    changeAffectsInvocation .established
      { changeAfterReliance with rightHolderAssentedToThisChange := .established } = .established ∧
    pleaBarred .established .personalBarOnChangingUndertaking = .established ∧
    pleaBarred .established .waiverOfPowerToChangeUndertaking = .established ∧
    pleaBarred .established .other = .ruledOut := by decide +kernel

example : remedyAvailable .established .established .established .ruledOut = .established ∧
    remedyAvailable .established .established .established .established = .ruledOut ∧
    defenceAvailable .established .established .ruledOut .ruledOut = .ruledOut ∧
    defenceAvailable .established .established .established .ruledOut = .established :=
  by decide +kernel

example : deemedArbitrationParty ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    deemedArbitrationParty ⟨.established, .ruledOut, .established, .established, .ruledOut⟩ = .established ∧
    deemedArbitrationParty ⟨.established, .ruledOut, .established, .ruledOut, .established⟩ = .established ∧
    deemedArbitrationParty ⟨.established, .ruledOut, .established, .ruledOut, .ruledOut⟩ = .ruledOut ∧
    deemedArbitrationParty ⟨.unverified, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .unverified ∧
    arbitrationRightAfterFiling .established .ruledOut = .established := by decide +kernel

-- Both judgments concerned earlier contracts. Incidental or absent benefit cannot establish the former right.
example : commonLawRightMayBeInvoked courtOfSessionDecision engineYardContract
      (formerRightOnFormation .established .ruledOut .unverified) none = .ruledOut ∧
    commonLawRightMayBeInvoked sheriffDecision newHouseContract
      (formerRightOnFormation .established .ruledOut .unverified) none = .ruledOut ∧
    commonLawRightMayBeInvoked courtOfSessionDecision principalStart .established none = .ruledOut ∧
    commonLawRightMayBeInvoked courtOfSessionDecision engineYardContract .established none = .established ∧
    commonLawRightMayBeInvoked courtOfSessionDecision engineYardContract .established
      (some ⟨principalStart.addDays 1, .established⟩) = .ruledOut ∧
    commonLawRightMayBeInvoked principalStart engineYardContract .established
      (some ⟨principalStart.addDays 1, .established⟩) = .established ∧
    obligationForPrescription principalStart .established .ruledOut = .established ∧
    obligationForPrescription principalStart .ruledOut .established = .established := by decide +kernel
