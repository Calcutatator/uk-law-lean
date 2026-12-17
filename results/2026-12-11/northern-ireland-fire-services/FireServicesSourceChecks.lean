import UKLaw.Legislation.NorthernIrelandFireServices

open Std.Time UKLaw UKLaw.Legislation.NorthernIrelandFireServices

set_option maxRecDepth 8192

theorem checkedHistoricalAppointedScope :
    appointment1948 = ⟨1948, 1, 1, by decide +kernel⟩ ∧
    appointment1948Coverage.coverage "section/29/3" = .entire ∧
    appointment1948Coverage.coverage "section/29" = .part ∧
    appointment1948Coverage.coverage "section/30" = .entire ∧
    appointment1948Coverage.coverage "section/31" = .outside := by decide +kernel

theorem checkedRevocations :
    revokedBy1951 = [⟨1947, 207⟩, ⟨1947, 208⟩, ⟨1947, 209⟩, ⟨1949, 25⟩, ⟨1950, 4⟩, ⟨1950, 5⟩, ⟨1950, 6⟩] ∧
    revokedBy1951.all (fun rule => checkedRevocationDay rule == some ⟨1951, 4, 19, by decide +kernel⟩) = true ∧
    checkedRevocationDay ⟨1951, 63⟩ = some ⟨1957, 6, 1, by decide +kernel⟩ := by decide +kernel

theorem appointingOrdersAgree :
    (List.range 22).all (fun n => appointedArticleStart (n + 3) == some ⟨2006, 7, 1, by decide +kernel⟩) = true ∧
    (List.range 11).all (fun n => appointedArticleStart (n + 53) == some ⟨2006, 7, 1, by decide +kernel⟩) = true ∧
    (List.range 28).all (fun n => appointedArticleStart (n + 25) == some ⟨2010, 11, 15, by decide +kernel⟩) = true := by decide +kernel

theorem savingAppliesAtLaterPensionAmendment :
    savedFrom1984Repeal ⟨2014, 4, 28, by decide +kernel⟩ .article10 = .established ∧
    savedFrom1984Repeal ⟨2014, 4, 28, by decide +kernel⟩ .orderUnderArticle10 = .established ∧
    savedFrom1984Repeal ⟨2014, 4, 28, by decide +kernel⟩ .otherProvision = .ruledOut := by decide +kernel

theorem preservedSchemesStillHaveServiceRestrictions :
    let closing : PlainDate := ⟨2015, 3, 31, by decide +kernel⟩
    existingFirefighterSchemeClosingDay = closing ∧
    section18BarsBenefit closing .established ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut ∧
    section18BarsBenefit (closing.addDays 1) .established
      ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    section18BarsBenefit (closing.addDays 1) .established
      ⟨.ruledOut, .ruledOut, .established, .ruledOut⟩ = .ruledOut ∧
    withinSection19ClosurePower .established .injury = .established ∧
    withinSection19ClosurePower .established .pension = .ruledOut := by decide +kernel

theorem defunctEnablingPowerDoesNotTransfer :
    functionTransfersToBoard ⟨2006, 7, 1, by decide +kernel⟩ .established .ruledOut = .ruledOut := by decide +kernel

private def sharedPrivateDwelling : PremisesFacts :=
  ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut⟩

theorem differentScopeForFirefighterEquipmentInSharedDwelling :
    relevantPremises sharedPrivateDwelling = .ruledOut ∧
    sharedDwellingDutyHolder (fireSafetyRegimeOn ⟨2010, 11, 15, by decide +kernel⟩ .northernIreland)
      .established .ruledOut .established = .established := by decide +kernel

theorem specificMaintenanceDutyCanFollowRepeal :
    relevantPersonEquipmentMaintenance .established .established .established .established
      .provisionEndedBy2006Order = .established ∧
    relevantPersonEquipmentMaintenance .established .established .established .ruledOut
      .provisionEndedBy2006Order = .ruledOut := by decide +kernel

theorem significantChangeRequiresReview :
    (assessmentReview .established .established .ruledOut .established).reviewOnChangedCircumstances =
      .established := by decide +kernel
