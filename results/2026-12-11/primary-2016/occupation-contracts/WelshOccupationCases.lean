import UKLaw.Legislation.WelshOccupationContracts

open Std.Time UKLaw UKLaw.WelshOccupationContracts

example : appointedDay = ⟨2022, 12, 1, by decide +kernel⟩ ∧ statementTransitionDay = ⟨2023, 6, 1, by decide +kernel⟩ ∧
    lastInitialNoticeDay = ⟨2023, 1, 31, by decide +kernel⟩ ∧
    lastInformationDay = ⟨2023, 5, 31, by decide +kernel⟩ := by decide +kernel

-- Schedule 2 paragraph 4. Both made language editions prescribe one limb (c).
private def englishCareLabels : List String := ["a", "b", "c", "c", "d", "e"]
private def welshCareLabels : List String := ["a", "b", "c", "d", "e"]
private def substitutedLabels : List String := ["b", "c", "d", "e"]

example : (englishCareLabels.filter (· == "c")).length = 2 ∧
    (welshCareLabels.filter (· == "c")).length = 1 ∧
    (substitutedLabels.filter (· == "c")).length = 1 := by decide +kernel

private def ordinary : Agreement :=
  { welshDwellingWithinSection246 := .established
    individualPartyEntitledToOccupyAsHome := .established
    otherIndividualEntitledToOccupyAsHome := .ruledOut
    rentOrOtherConsiderationPayable := .established
    parties := [.individual 22]
    holidayAccommodation := .ruledOut
    careInstitution := .ruledOut
    temporaryExpedient := .ruledOut
    sharedAccommodationException := .ruledOut
    excludedByParagraph7ApartFromAgeAndAsylumSupport := .ruledOut
    asylumSupportAccommodation := .ruledOut }

private def made : CivilInstant := ⟨appointedDay, 3600⟩

example : newOccupationContract appointedDay made ordinary .absent .ordinary = .established ∧
    newOccupationContract (appointedDay.addDays (-1)) made ordinary .absent .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made
      { ordinary with welshDwellingWithinSection246 := .ruledOut } (.given made) .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made
      { ordinary with excludedByParagraph7ApartFromAgeAndAsylumSupport := .established }
      (.given made) .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made
      { ordinary with parties := [.individual 17, .individual 19] } .absent .ordinary = .established ∧
    newOccupationContract appointedDay made
      { ordinary with parties := [.individual 17] } .absent .ordinary = .ruledOut := by decide +kernel

private def holiday : Agreement := { ordinary with holidayAccommodation := .established }

example : newOccupationContract appointedDay made holiday (.given made) .ordinary = .established ∧
    newOccupationContract appointedDay made holiday (.given ⟨appointedDay, 3601⟩) .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made holiday .unverified .ordinary = .unverified ∧
    newOccupationContract appointedDay made
      { ordinary with rentOrOtherConsiderationPayable := .ruledOut } (.given made) .ordinary = .established ∧
    newOccupationContract appointedDay made
      { ordinary with
        individualPartyEntitledToOccupyAsHome := .ruledOut
        otherIndividualEntitledToOccupyAsHome := .established
        parties := [.organisation] } (.given made) .ordinary = .established := by decide +kernel

private def assured : Conversion := ⟨.established, .tenancy, .assured, .ruledOut⟩
private def agricultural : Conversion := ⟨.established, .licence, .assuredAgricultural, .ruledOut⟩
private def lastNotice : Notice := .given ⟨lastInitialNoticeDay, 86399⟩
private def lateNotice : Notice := .given ⟨lastInitialNoticeDay.addDays 1, 0⟩

example : convertedOccupationContract holiday assured lastNotice .ordinary = .established ∧
    convertedOccupationContract holiday assured lateNotice .ordinary = .ruledOut ∧
    convertedOccupationContract { ordinary with careInstitution := .established } assured .absent .ordinary =
      .established ∧
    newOccupationContract appointedDay made { ordinary with careInstitution := .established } .absent .ordinary =
      .ruledOut ∧
    convertedOccupationContract
      { ordinary with
        rentOrOtherConsiderationPayable := .ruledOut
        parties := [.individual 16] } agricultural .absent .ordinary = .established ∧
    convertedOccupationContract { ordinary with parties := [.individual 15] } agricultural .absent .ordinary =
      .ruledOut ∧
    convertedOccupationContract { ordinary with asylumSupportAccommodation := .established } assured .absent
      .ordinary = .established := by decide +kernel

private def supported : ScheduleTwoTiming :=
  .supportedAccommodation .established (some lastInformationDay)

example : timingAllowsOccupationContract appointedDay (.localAuthorityHomelessness .unverified) = .unverified ∧
    timingAllowsOccupationContract appointedDay (.localAuthorityHomelessness .established) = .established ∧
    timingAllowsOccupationContract appointedDay (.arrangedHomelessness (some appointedDay) .absent) = .ruledOut ∧
    timingAllowsOccupationContract appointedDay (.arrangedHomelessness (some appointedDay) (.given made)) =
      .established ∧
    timingAllowsOccupationContract (appointedDay.addMonthsClip 12)
      (.arrangedHomelessness (some appointedDay) .absent) = .established ∧
    timingAllowsOccupationContract lastInformationDay supported = .ruledOut ∧
    timingAllowsOccupationContract statementTransitionDay supported = .established ∧
    convertedOccupationContract ordinary assured .absent supported = .established ∧
    convertedOccupationContract ordinary agricultural .absent supported = .ruledOut := by decide +kernel

private def community : LandlordContractFacts := ⟨.established, .established, .absent, .ruledOut, .absent⟩
private def privateLandlord : LandlordContractFacts := { community with communityLandlord := .ruledOut }

example : isCommunityLandlord .ruledOut .established .established .ruledOut = .ruledOut ∧
    isCommunityLandlord .ruledOut .ruledOut .ruledOut .established = .established ∧
    secureAtFormation made community = .established ∧
    secureAtFormation made { community with noticeUnderSectionThirteen := .given made } = .ruledOut ∧
    secureAtFormation made privateLandlord = .ruledOut ∧
    secureAtFormation made { privateLandlord with noticeOfSecureContract := .given made } = .established ∧
    secureOnConversion privateLandlord { assured with previousTenure := .secure } .established .ruledOut =
      .established ∧
    secureOnConversion { community with noticeUnderSectionThirteen := lastNotice } assured .ruledOut .ruledOut =
      .ruledOut ∧
    secureOnConversion { community with noticeUnderSectionThirteen := lateNotice } assured .ruledOut .ruledOut =
      .established ∧
    communityAdoption .ruledOut .ruledOut .ruledOut = .replacedWithSecure ∧
    communityAdoption .ruledOut .established .ruledOut = .continuesAsStandard ∧
    communityAdoption .established .ruledOut .ruledOut = .continuesAsSecure := by decide +kernel

example : existingTermSurvives .established .ruledOut = .established ∧
    existingTermSurvives .established .established = .ruledOut ∧
    supplementaryTermIncorporated .established .ruledOut = .ruledOut ∧
    substituteContract .established .established .established .established .ruledOut .ruledOut .ruledOut =
      .established ∧
    substituteContract .established .established .ruledOut .established .ruledOut .ruledOut .ruledOut = .ruledOut ∧
    substituteContract .established .ruledOut .ruledOut .ruledOut .established .ruledOut .ruledOut =
      .established := by decide +kernel

example : initialStatementLastDay (.ordinary appointedDay) = ⟨2022, 12, 14, by decide +kernel⟩ ∧
    initialStatementLastDay .converted = lastInformationDay ∧
    initialStatementLastDay (.substitute lastInformationDay lastInformationDay) =
      ⟨2023, 6, 14, by decide +kernel⟩ ∧
    initialStatementLastDay (.substitute statementTransitionDay (statementTransitionDay.addDays 1)) =
      ⟨2023, 6, 15, by decide +kernel⟩ ∧
    newHolderStatementLastDay .converted lastInformationDay lastInformationDay =
      ⟨2023, 6, 14, by decide +kernel⟩ ∧
    newHolderStatementLastDay .converted lastInformationDay (statementTransitionDay.addDays 6) =
      ⟨2023, 6, 20, by decide +kernel⟩ := by decide +kernel

private def reportDeadline := firstElectricalReportLastDay appointedDay (some appointedDay)

private def termEnd : PlainDate := ⟨2027, 1, 31, by decide +kernel⟩

example : convertedFixedTermEndRoute .established .established .ruledOut .ruledOut = .established ∧
    convertedFixedTermEndRoute .established .established .established .ruledOut = .ruledOut ∧
    datesAllowConvertedFixedTermNotice ⟨2026, 11, 30, by decide +kernel⟩ termEnd termEnd appointedDay none = true ∧
    datesAllowConvertedFixedTermNotice ⟨2026, 12, 1, by decide +kernel⟩ termEnd termEnd appointedDay none = false ∧
    datesAllowConvertedFixedTermNotice (termEnd.addDays 1) (termEnd.addMonthsClip 3) termEnd appointedDay none =
      false := by decide +kernel

-- [2024] EWHC 2831 (Ch). Receipt of the report cures the failure from delivery.
-- Regulation 6(8) applies to an installation only if the service and estate
-- or control facts are satisfied. The case treats service of Flat 1 conditionally.
example : reportDeadline = ⟨2023, 12, 14, by decide +kernel⟩ ∧
    deemedUnfitForLateInitialReport reportDeadline reportDeadline .ruledOut = .ruledOut ∧
    deemedUnfitForLateInitialReport (reportDeadline.addDays 1) reportDeadline .ruledOut = .established ∧
    rentObligationDuringUnfitness .established .established
      (deemedUnfitForLateInitialReport (reportDeadline.addDays 1) reportDeadline .ruledOut) = .ruledOut ∧
    rentObligationDuringUnfitness .established .established
      (deemedUnfitForLateInitialReport ⟨2024, 4, 4, by decide +kernel⟩ reportDeadline .established) =
      .established ∧
    communalInstallationCovered .established .established .ruledOut = .established ∧
    communalInstallationCovered .unverified .established .ruledOut = .unverified ∧
    restitutionOnMistakeGround .established .established .unverified = .ruledOut := by decide +kernel
