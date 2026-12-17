import UKLaw.Legislation.ConsumerGoods

open UKLaw UKLaw.Legislation.ConsumerGoods Std.Time

private def ordinaryConsumer : ScopeFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩

private def auctionBuyer : ScopeFacts :=
  { ordinaryConsumer with
    secondHandGoodsAtPublicAuction := .established
    individualsCanAttendInPerson := .established }

private def defect (kind : BreachKind) : Breach := ⟨kind, .established, .ruledOut⟩

example : regime (commencement.addDays (-1)) .england .sale ordinaryConsumer = .formerLawSaved ∧
    regime commencement .northernIreland .sale ordinaryConsumer = .chapterTwo ∧
    regime commencement .wales .sale auctionBuyer = .publicAuctionLimited := by decide +kernel

example : (remedyBasis .chapterTwo [defect .digitalContent]).shortTermRejection = .established ∧
    (remedyBasis .chapterTwo [defect .installation]).shortTermRejection = .ruledOut ∧
    (remedyBasis .chapterTwo [defect .installation]).repairOrReplacement = .established ∧
    (remedyBasis .publicAuctionLimited [defect .quality]).shortTermRejection = .ruledOut ∧
    (remedyBasis .publicAuctionLimited [defect .mainCharacteristicsInfo]).shortTermRejection =
      .established ∧
    (remedyBasis .chapterTwo [⟨.quality, .established, .established⟩]).repairOrReplacement =
      .ruledOut := by decide +kernel

private def jan1 : PlainDate := ⟨2026, 1, 1, by decide +kernel⟩
private def jan5 : PlainDate := ⟨2026, 1, 5, by decide +kernel⟩
private def feb2 : PlainDate := ⟨2026, 2, 2, by decide +kernel⟩
private def feb4 : PlainDate := ⟨2026, 2, 4, by decide +kernel⟩
private def feb8 : PlainDate := ⟨2026, 2, 8, by decide +kernel⟩
private def feb15 : PlainDate := ⟨2026, 2, 15, by decide +kernel⟩
private def trigger : Trigger := lastInitialEvent (.occurred jan1) (.occurred (jan1.addDays 1))
  (some (.occurred jan5))
private def unsuccessfulRepair : WaitingPeriod := ⟨feb2, .occurred feb8, .established⟩

-- A required installation notice is the last trigger. The six-month
-- presumption and the short-term clock start from different facts.
example : trigger = .occurred jan5 ∧
    shortTermClock feb4 trigger none [] = .through feb4 ∧
    shortTermClock feb4 trigger (some 4) [] = .through (jan5.addDays 4) ∧
    shortTermClock feb4 trigger none [unsuccessfulRepair] = .paused ∧
    shortTermClock feb15 trigger none [unsuccessfulRepair] = .through feb15 := by decide +kernel

example : shortTermClock feb15 trigger none
      [⟨jan5.addDays 5, .occurred (jan5.addDays 7), .established⟩] =
      .through (feb4.addDays 3) ∧
    shortTermClock feb15 trigger none [⟨feb4.addDays 1, .occurred feb8, .established⟩] =
      .through feb4 ∧
    withinShortTermTime (feb4.addDays 1) (.through feb4) (some feb15) = .established ∧
    withinShortTermTime feb4 (.through feb4) (some (feb4.addDays (-1))) = .established := by
  decide +kernel

private def june30 : PlainDate := ⟨2026, 6, 30, by decide +kernel⟩
private def july1 : PlainDate := ⟨2026, 7, 1, by decide +kernel⟩

example : presumedNonconformityOnDelivery jan1 june30 .established .ruledOut .ruledOut = .established ∧
    presumedNonconformityOnDelivery jan1 july1 .established .ruledOut .ruledOut = .ruledOut ∧
    deductionForUseAllowed july1 (.occurred jan1) .ruledOut .ruledOut .established .ruledOut =
      .ruledOut ∧
    deductionForUseAllowed (july1.addDays 1) (.occurred jan1) .ruledOut .ruledOut
      .established .ruledOut = .established := by decide +kernel

example : motorVehicleException .established .established .established = .ruledOut ∧
    deductionForUseAllowed feb15 trigger .established .ruledOut .established .established =
      .ruledOut ∧
    deductionForUseAllowed feb15 trigger .established .ruledOut .established .ruledOut =
      .established := by decide +kernel

private def failedRepairFacts : FinalRemedyFacts :=
  ⟨.established, .established, .established, .ruledOut, .established, .ruledOut⟩

example : afterGivingRepairOpportunity .established .ruledOut .ruledOut = .ruledOut ∧
    afterGivingRepairOpportunity .established .ruledOut .established = .established ∧
    finalRemedyAvailable .established failedRepairFacts = .established ∧
    priceReductionAvailable .established .established .established .established = .ruledOut := by
  decide +kernel

example : refundLastDay jan1 = jan1.addDays 13 ∧
    priceReductionRefund 1000 1000 350 = 350 ∧
    traderBearsReturnCost .established .established = .ruledOut ∧
    partialRejectionAllowed .established .ruledOut .established .established = .ruledOut ∧
    severableQualification .scotland false .sale .established .ruledOut = .ruledOut ∧
    severableQualification .northernIreland true .hire .established .ruledOut = .established := by
  decide +kernel

example : terminationForLateDelivery .established .ruledOut .ruledOut .ruledOut .established =
      .established ∧
    riskPassed .ruledOut .established .established .established = .ruledOut ∧
    riskPassed .ruledOut .established .established .ruledOut = .established ∧
    prohibitedRestriction .sale 19 .established .ruledOut = .ruledOut ∧
    prohibitedRestriction .sale 9 .established .ruledOut = .established ∧
    prohibitedRestriction .hire 17 .established .ruledOut = .ruledOut := by decide +kernel

-- Durkin [2014] UKSC 21, paragraphs 1, 26–27 and 31.
private def durkinContractDay : PlainDate := ⟨1998, 12, 28, by decide +kernel⟩

example : regime durkinContractDay .scotland .sale ordinaryConsumer = .formerLawSaved ∧
    durkinCreditRescission .established .established .established = .established ∧
    durkinCreditRescission .established .established .unverified = .unverified := by decide +kernel

-- J & H Ritchie [2007] UKHL 9. On the findings about the particular
-- repair arrangement, the failure to disclose the defect mattered.
example : formerLawRejectionRetained .established .ruledOut .established .established =
      .established ∧
    formerLawRejectionRetained .established .ruledOut .established .ruledOut =
      .ruledOut := by decide +kernel
