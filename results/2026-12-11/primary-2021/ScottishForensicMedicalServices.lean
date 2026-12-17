import UKLaw.Legislation.ScottishForensicMedicalServices

open Std.Time UKLaw UKLaw.ScottishForensicMedicalServices

private def openingDay : PlainDate := ⟨2022, 4, 1, by decide +kernel⟩
private def startDay : PlainDate := ⟨2024, 1, 10, by decide +kernel⟩
private def onDay (days : Day.Offset) : CivilInstant := .beginningOfDay (startDay.addDays days)

example : (List.range 16).all (fun n => sectionStart (n + 1) == some openingDay) = true ∧
    (List.range 5).all (fun n => sectionStart (n + 17) == some ⟨2021, 1, 21, by decide +kernel⟩) = true ∧
    (List.range 5).all (fun n => scheduleParagraphStart (n + 1) == some openingDay) = true := by
  decide +kernel

private def offence : Incident := ⟨.established, .ruledOut⟩
private def harmfulBehaviour : Incident := ⟨.ruledOut, .established⟩

example : examinationServiceAvailable openingDay (.self 16) offence = .established ∧
    examinationServiceAvailable openingDay (.self 15) offence = .ruledOut ∧
    examinationServiceAvailable (openingDay.addDays (-1)) (.self 16) offence = .ruledOut ∧
    examinationServiceAvailable openingDay (.constable .servicePolice) harmfulBehaviour = .established ∧
    examinationServiceAvailable openingDay (.constable .britishTransportPolice) offence = .established ∧
    examinationServiceAvailable openingDay (.constable .other) offence = .ruledOut := by decide +kernel

example : ageMayBeSubstituted 13 .established = .established ∧
    ageMayBeSubstituted 18 .established = .established ∧
    ageMayBeSubstituted 12 .established = .ruledOut ∧
    ageMayBeSubstituted 19 .established = .ruledOut ∧
    ageMayBeSubstituted 14 .unverified = .unverified := by decide +kernel

example : examinationRequired .established .established = .ruledOut ∧
    actionRequired .established .unverified = .unverified ∧
    identifyHealthCareNeeds .established .established = .established ∧
    addressHealthCareNeeds .established .ruledOut .established = .ruledOut := by decide +kernel

example : informationBeforeCollection (.constable .ministryOfDefencePolice) =
      [.conditionsOfTransfer, .usesAfterTransfer] ∧
    informationBeforeCollection (.self 16) =
      [.conditionsOfTransfer, .usesAfterTransfer, .returnOfItems, .destructionOnRequest, .scheduledDestruction] := by
  decide +kernel

example : retentionRequired ⟨.established, .established, .established, .ruledOut⟩ = .established ∧
    retentionRequired ⟨.established, .ruledOut, .established, .ruledOut⟩ = .ruledOut ∧
    retentionRequired ⟨.established, .established, .established, .established⟩ = .ruledOut := by decide +kernel

example : transferRequired startDay (.selfReferral .ruledOut .ruledOut) .servicePolice
      .established .established = .ruledOut ∧
    transferRequired startDay (.selfReferral .ruledOut .established) .servicePolice
      .established .established = .established ∧
    transferRequired startDay (.selfReferral .established .ruledOut) .ministryOfDefencePolice
      .established .established = .established ∧
    transferRequired startDay .constableReferral .constableUnder2012Act
      .established .unverified = .unverified := by decide +kernel

example : examinationServiceAvailable ⟨2023, 6, 18, by decide +kernel⟩
      (.constable .designatedForRelevantComplaintsInvestigation) offence = .ruledOut ∧
    examinationServiceAvailable ⟨2023, 6, 19, by decide +kernel⟩
      (.constable .designatedForRelevantComplaintsInvestigation) offence = .established ∧
    transferRequired ⟨2023, 6, 19, by decide +kernel⟩ .constableReferral
      .designatedForRelevantComplaintsInvestigation .established .established = .established := by decide +kernel

private def item : ItemReturn := ⟨.established, onDay 2, .established, .established, none, none⟩

example : returnDuty (onDay 4) item = .returnAsSoonAsReasonablyPracticable ∧
    returnDuty (onDay 4) { item with belongsToPerson := .ruledOut } = .refuseAndExplain ∧
    returnDuty (onDay 4) { item with transferRequestForItem := some (onDay 1) } = .refuseBecauseOfPoliceRequest ∧
    returnDuty (onDay 4) { item with transferRequestForItem := some (onDay 3) } = .refuseBecauseOfPoliceRequest ∧
    returnDuty (onDay 4) { item with transferRequestForItem := some (onDay 5) } =
      .returnAsSoonAsReasonablyPracticable ∧
    returnDuty (onDay 4) { item with trueAgeEstablishedBelowThreshold := some (onDay 3) } =
      .refuseAfterAgeDiscovery := by decide +kernel

private def request : DestructionRequest := ⟨onDay 1, none⟩
private def held : DestructionCase := ⟨.established, some startDay, [request], [], none, .unverified⟩

example : UKLaw.Interpretation.Periods.lastDayBeginningWith ⟨2002, 4, 8, by decide +kernel⟩ 12 =
      ⟨2003, 4, 7, by decide +kernel⟩ := by decide +kernel

example : retentionExpiry startDay = .beginningOfDay ⟨2026, 3, 10, by decide +kernel⟩ ∧
    retentionExpiry ⟨2023, 12, 31, by decide +kernel⟩ = .beginningOfDay ⟨2026, 3, 1, by decide +kernel⟩ ∧
    request.expiry = onDay 31 := by decide +kernel

example : destructionExpiry startDay (onDay 31) [request] = onDay 31 ∧
    destructionExpiry startDay (onDay 31) [{ request with withdrawnByRequester := some (onDay 30) }] =
      retentionExpiry startDay ∧
    destructionExpiry startDay (onDay 31) [{ request with withdrawnByRequester := some (onDay 31) }] = onDay 31 ∧
    destructionExpiry startDay (onDay 50) [⟨onDay 3, none⟩, request] = onDay 31 ∧
    destructionExpiry startDay (retentionExpiry startDay) [⟨retentionExpiry startDay, none⟩] =
      retentionExpiry startDay := by decide +kernel

example : destructionDuty (onDay 30) held = .retainUntil (onDay 31) ∧
    destructionDuty (onDay 31) held = .destroyAsSoonAsReasonablyPracticable ∧
    destructionDuty (onDay 32) { held with pendingTransfers := [⟨onDay 30, .ruledOut⟩] } = .preserveForTransfer ∧
    destructionDuty (onDay 32) { held with pendingTransfers := [⟨onDay 31, .established⟩] } = .factsUnresolved ∧
    destructionDuty (onDay 32) { held with pendingTransfers := [⟨onDay 32, .established⟩] } = .preserveForTransfer ∧
    destructionDuty (onDay 32) { held with pendingTransfers := [⟨onDay 32, .ruledOut⟩] } =
      .destroyAsSoonAsReasonablyPracticable := by decide +kernel

private def ageDiscovered : DestructionCase :=
  { held with trueAgeEstablishedBelowThreshold := some (onDay 10) }

example : destructionDuty (onDay 32) { held with examStartDay := none } = .examStartUnresolved ∧
    destructionDuty (onDay 32) { ageDiscovered with reasonablyPracticableToStopRequestedDestruction := .established } =
      .preserveAfterAgeDiscovery ∧
    destructionDuty (onDay 32) { ageDiscovered with reasonablyPracticableToStopRequestedDestruction := .ruledOut } =
      .stoppingRequestedDestructionImpracticable ∧
    earlierActsUnaffectedByAge .established .established = .established := by decide +kernel

example : rightsNoticeRequired .established .established = .established ∧
    rightsNoticeRequired .established .ruledOut = .ruledOut ∧
    (victimSupportDuties ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩
      ).ministersTranslateAndSupplyToBoard = .ruledOut ∧
    (victimSupportDuties ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut, .established, .established⟩
      ).ministersTranslateAndSupplyToBoard = .established := by decide +kernel

example : ageReviewPeriod 0 = ⟨⟨2021, 1, 20, by decide +kernel⟩, ⟨2022, 1, 19, by decide +kernel⟩⟩ ∧
    operationReportPeriod 0 = some ⟨openingDay, ⟨2023, 3, 31, by decide +kernel⟩⟩ ∧
    operationReportPeriod 9 = some ⟨⟨2031, 4, 1, by decide +kernel⟩, ⟨2032, 3, 31, by decide +kernel⟩⟩ ∧
    operationReportPeriod 10 = none ∧
    (operationReportPeriod 0).map reportLastDayToLayAndPublish = some ⟨2023, 5, 31, by decide +kernel⟩ := by
  decide +kernel
