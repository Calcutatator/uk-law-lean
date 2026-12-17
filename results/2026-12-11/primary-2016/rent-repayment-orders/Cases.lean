import UKLaw.Legislation.RentRepaymentOrders

open UKLaw UKLaw.Legislation.RentRepaymentOrders Std.Time

private def point (day : PlainDate) : Days := ⟨day, day⟩

private def rakusenAllegedPeriod : Days :=
  ⟨⟨2018, 11, 1, by decide +kernel⟩, ⟨2019, 5, 1, by decide +kernel⟩⟩

private def rakusenRespondentRule (period : Days) : Finding :=
  withinChapter ⟨.former, period⟩ .unlicensedHMO period.first .superiorLandlord
    .established .unverified .unverified

-- Rakusen [2023] UKSC 9, paragraphs 6–11 and 30. The assumed position
-- in the chain of tenancies is sufficient for the statutory question.
-- The sample days only locate the alleged offence in the former regime.
example : route .unlicensedHMO rakusenAllegedPeriod = .chapter ⟨.former, rakusenAllegedPeriod⟩ ∧
    rakusenRespondentRule rakusenAllegedPeriod = .ruledOut := by decide +kernel

private def april30 : PlainDate := ⟨2026, 4, 30, by decide +kernel⟩
private def may2 : PlainDate := ⟨2026, 5, 2, by decide +kernel⟩
private def oldPart : Segment := ⟨.former, point april30⟩
private def newPart : Segment := ⟨.reformed, ⟨reformStart, may2⟩⟩

-- A continuous row 5 offence engages two editions under regulation 11.
example : route .unlicensedHMO ⟨april30, may2⟩ = .split oldPart newPart ∧
    withinChapter oldPart .unlicensedHMO april30 .superiorLandlord
      .established .unverified .unverified = .ruledOut ∧
    withinChapter newPart .unlicensedHMO reformStart .superiorLandlord
      .established .unverified .unverified = .established := by decide +kernel

example : route .unlicensedHouse
    ⟨⟨2017, 4, 5, by decide +kernel⟩, ⟨2018, 4, 5, by decide +kernel⟩⟩ = .savedHousingAct2004 ∧
    route .banningOrder (point ⟨2018, 4, 5, by decide +kernel⟩) = .outsideReviewedChapter ∧
    route .banningOrder (point banningOrderStart) = .chapter ⟨.former, point banningOrderStart⟩ := by
  decide +kernel

private def licenceFiled : PlainDate := ⟨2022, 5, 4, by decide +kernel⟩
private def mohApplication : PlainDate := ⟨2023, 5, 4, by decide +kernel⟩
private def mohTestPeriod : Segment := ⟨.former, ⟨licenceFiled, licenceFiled.addDays 1⟩⟩

-- Moh [2024] UKUT 324 (LC), paragraphs 38–40 and 66–69.
example : tenantApplication mohTestPeriod .unlicensedHMO licenceFiled mohApplication
      .established = .ruledOut ∧
    tenantApplication mohTestPeriod .unlicensedHMO (licenceFiled.addDays 1) mohApplication
      .established = .established ∧
    hmoLicenceApplicationDefence licenceFiled licenceFiled .established = .established ∧
    hmoLicenceApplicationDefence (licenceFiled.addDays (-1)) licenceFiled .established =
      .ruledOut := by decide +kernel

example : tenantApplication newPart .restrictedLettingOrMarketing may2 may2 .ruledOut = .established ∧
    tenantApplication newPart .continuingTenancyBreach may2 may2 .ruledOut = .ruledOut ∧
    recoveryPeriod newPart .restrictedLettingOrMarketing may2 (.on april30) = .endingOn april30 24 ∧
    recoveryPeriod newPart .unlicensedHMO reformStart .noEarlierEnd =
      .duringOffence newPart.offenceDays 24 := by decide +kernel

example : offenceAvailable .databaseFalseStatement snapshotDay = .ruledOut ∧
    offenceAvailable .databaseFalseStatement databaseOffenceStart = .established ∧
    offenceAvailable .databaseContinuingBreach databaseOffenceStart = .established ∧
    offenceAvailable .redressScheme databaseOffenceStart = .unverified := by decide +kernel

private def aNotice (given : PlainDate) : AuthorityNotice :=
  ⟨given, given.addDays 27, .established, .established, .established, .established⟩

example : authorityApplication newPart reformStart (reformStart.addDays 27) .established
      (aNotice reformStart) = .ruledOut ∧
    authorityApplication newPart reformStart (reformStart.addDays 28) .established
      (aNotice reformStart) = .established ∧
    tribunalPower .established .established .unverified = .unverified := by decide +kernel

private def repeatOffenceHistory : AwardHistory :=
  ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩

example : sameOffenceForHistory .unlicensedHMO .unlicensedHouse = true ∧
    maximumRequired .reformed .tenant .unlicensedHMO repeatOffenceHistory = .established ∧
    maximumRequired .former .tenant .unlicensedHMO repeatOffenceHistory = .ruledOut ∧
    tenantCap 4500 500 1000 = 4000 ∧ authorityCap .reformed 0 1000 = 1000 := by decide +kernel

example : jointAndSeveralRequired .reformed 2 = true ∧
    permittedAfterEarlierOrder .reformed .established (point may2) newPart.offenceDays = .ruledOut ∧
    permittedAfterEarlierOrder .reformed .established (point april30) newPart.offenceDays =
      .established := by decide +kernel

example : officerAttribution .reformed .unlicensedHMO .established .established
      .ruledOut .established .ruledOut = .established ∧
    officerAttribution .reformed .misuseOfPossessionGround .established .established
      .ruledOut .established .ruledOut = .ruledOut ∧
    officerAttribution .reformed .misuseOfPossessionGround .established .established
      .established .unverified .ruledOut = .established := by decide +kernel
