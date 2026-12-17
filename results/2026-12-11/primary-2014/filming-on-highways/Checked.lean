import UKLaw.Legislation.FilmingOnHighways2014

open UKLaw Std.Time UKLaw.Legislation.FilmingOnHighways2014

example : LocalAct.hertfordshire.startInstant = .established (.beginningOfDay ⟨2014, 1, 30, by decide +kernel⟩) ∧
    LocalAct.buckinghamshire.startInstant = .established (.beginningOfDay ⟨2014, 12, 17, by decide +kernel⟩) ∧
    namedCouncil .buckinghamshire ⟨2014, 12, 16, by decide +kernel⟩ = .outsideRule := by decide +kernel

private def before : PlainDate := ⟨2020, 3, 31, by decide +kernel⟩
private def change : PlainDate := ⟨2020, 4, 1, by decide +kernel⟩
private def cutoff : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

example : namedCouncil .buckinghamshire before = .established [.council "Buckinghamshire County Council"] ∧
    namedCouncil .buckinghamshire change = .established [.council "Buckinghamshire Council"] ∧
    namedCouncil .buckinghamshire cutoff = .established [.council "Buckinghamshire Council"] ∧
    namedCouncil .hertfordshire cutoff = .established [.council "Hertfordshire County Council"] := by decide +kernel

example : buckinghamshireContinuedArea change .established = .established true ∧
    buckinghamshireContinuedArea change .ruledOut = .established false ∧
    buckinghamshireContinuedArea change .unverified = .needsEvidence .territorialApplication ∧
    localFilmScope .buckinghamshire cutoff "Buckinghamshire County Council" .established = .ruledOut ∧
    localFilmScope .buckinghamshire cutoff "Buckinghamshire Council" .ruledOut = .ruledOut := by decide +kernel

example : councilRoadPower .order (.nationalAuthorityRoad .established .established) = .established ∧
    councilRoadPower .notice (.nationalAuthorityRoad .established .established) = .ruledOut ∧
    councilRoadPower .notice (.anotherLocalAuthorityRoad .established .established) = .established ∧
    councilRoadPower .notice (.anotherLocalAuthorityRoad .ruledOut .established) = .ruledOut ∧
    councilRoadPower .order (.anotherLocalAuthorityRoad .established .unverified) = .unverified := by decide +kernel

private def ownRoad : RoadRestrictionEvidence :=
  ⟨.established, .councilRoad, .established, .established, .established, .established, .established⟩

private def facilitates : FilmOrderPurpose := ⟨.established, .ruledOut, .ruledOut⟩

private def ordinaryFilm : RaceAndTrialEvidence :=
  ⟨.ruledOut, .unverified, .unverified, .ruledOut, .unverified, .ruledOut, .unverified⟩

example : checkedFilmOrderConditions ownRoad facilitates ordinaryFilm 7 .ruledOut .established = .established ∧
    checkedFilmOrderConditions ownRoad facilitates ordinaryFilm 8 .ruledOut .established = .ruledOut ∧
    checkedFilmOrderConditions ownRoad facilitates ordinaryFilm 8 .established .established = .established ∧
    ({ ordinaryFilm with motorRaceOrTrialUnderSection12 := .established } : RaceAndTrialEvidence).permitsOrder = .unverified ∧
    ({ ordinaryFilm with cycleRaceOrTrialUnderSection31 := .established,
                          authorisedUnderSection31 := .ruledOut } : RaceAndTrialEvidence).permitsOrder = .ruledOut := by decide +kernel

private def pastFilmOrders : List EarlierFilmOrder :=
  [⟨⟨2026, 10, 1, by decide +kernel⟩, .ruledOut, .established⟩,
  ⟨⟨2026, 10, 2, by decide +kernel⟩, .ruledOut, .established⟩,
  ⟨⟨2026, 10, 3, by decide +kernel⟩, .ruledOut, .established⟩,
  ⟨⟨2026, 10, 4, by decide +kernel⟩, .ruledOut, .established⟩,
  ⟨⟨2026, 10, 5, by decide +kernel⟩, .ruledOut, .established⟩]

private def pastYearOrder : EarlierFilmOrder := ⟨⟨2025, 12, 31, by decide +kernel⟩, .established, .ruledOut⟩
private def futureOrder : EarlierFilmOrder := ⟨⟨2026, 12, 20, by decide +kernel⟩, .established, .ruledOut⟩
private def uncertainOrder : EarlierFilmOrder := ⟨⟨2026, 11, 30, by decide +kernel⟩, .ruledOut, .unverified⟩
private def confirmedOrder : EarlierFilmOrder := ⟨⟨2026, 11, 30, by decide +kernel⟩, .established, .unverified⟩

example : checkWrittenFilmOrderCap cutoff (pastYearOrder :: futureOrder :: pastFilmOrders) .established = .established ∧
    checkWrittenFilmOrderCap cutoff (confirmedOrder :: pastFilmOrders) .unverified = .ruledOut ∧
    checkWrittenFilmOrderCap cutoff (uncertainOrder :: pastFilmOrders) .established = .unverified ∧
    checkWrittenFilmOrderCap cutoff pastFilmOrders .unverified = .unverified := by decide +kernel

private def requestAndConsent : FilmOrderExtensionEvidence :=
  ⟨.established, .established, .established, .established, .established, .established, .established⟩

example : checkedFilmOrderExtension requestAndConsent 3 = .established ∧
    checkedFilmOrderExtension requestAndConsent 4 = .ruledOut ∧
    checkedFilmOrderExtension { requestAndConsent with requestedByRelevantTrafficAuthority := .ruledOut } 3 = .ruledOut ∧
    checkedFilmOrderExtension { requestAndConsent with affectedTrafficAuthorityConsents := .unverified } 3 = .unverified := by decide +kernel

private def posted : FilmNoticeEvidence := ⟨.established, .established, some 86400, some 86400, 86400⟩

example : checkedFilmNoticeConditions ownRoad posted = .established ∧
    checkedFilmNoticeConditions ownRoad { posted with elapsedSecondsFromPostingAtOtherEnd := some 86399 } = .ruledOut ∧
    checkedFilmNoticeConditions ownRoad { posted with elapsedSecondsFromPostingAtOtherEnd := none } = .unverified ∧
    checkedFilmNoticeConditions ownRoad { posted with effectiveDurationSeconds := 86401 } = .ruledOut ∧
    checkedFilmNoticeConditions { ownRoad with protectedPedestrianAccess := .ruledOut } posted = .ruledOut := by decide +kernel

private def qualifyingTraining : SpecialForcesDrivingEvidence :=
  ⟨.established, .established, .established, .ruledOut, .unverified, .established⟩

private def responseWithUnverifiedTraining : SpecialForcesDrivingEvidence :=
  { qualifyingTraining with
     trainingSomeoneToDriveAtHighSpeed := .ruledOut
     respondingOrPractisingResponseToNationalSecurityEmergency := .established }

example : requiresSpecialForcesExemption .order .established = .established ∧
    requiresSpecialForcesExemption .order .ruledOut = .ruledOut ∧
    requiresSpecialForcesExemption .notice .established = .ruledOut ∧
    qualifyingTraining.qualifies = .established ∧
    ({ qualifyingTraining with driverIsMemberOfSpecialForces := .ruledOut } : SpecialForcesDrivingEvidence).qualifies = .ruledOut ∧
    responseWithUnverifiedTraining.qualifies = .unverified := by decide +kernel

private def equipment : EquipmentPermissionEvidence :=
  ⟨.established, .established, .established, .established, .ruledOut⟩

example : checkedEquipmentPermission equipment = .established ∧
    checkedEquipmentPermission { equipment with obstructsOrMakesProtectedAccessExitOrUseLessConvenient := .established } = .ruledOut ∧
    chargeWithinReasonableGrantingExpenses 2000 2000 = true ∧ chargeWithinReasonableGrantingExpenses 2001 2000 = false ∧
    permittedEquipmentUse .established .established .unverified = .unverified ∧
    permittedEquipmentUse .established .established .ruledOut = .ruledOut ∧
    filmRestrictionOffence .established .ruledOut .ruledOut .established = .established ∧
    filmRestrictionOffence .ruledOut .established .ruledOut .ruledOut = .ruledOut := by decide +kernel
