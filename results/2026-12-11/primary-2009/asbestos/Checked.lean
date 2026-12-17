import UKLaw.Legislation.ScottishAsbestos2009

open UKLaw.Legislation.ScottishAsbestos2009
open UKLaw
open Std.Time

private def yes := Finding.established
private def no := Finding.ruledOut
private def unknown := Finding.unverified
private def plaque : Injury := ⟨.asbestosPlaques, no, no⟩
private def other : Injury := ⟨.other, unknown, unknown⟩
private def onset : PlainDate := ⟨2004, 12, 1, by decide +kernel⟩
private def filed : PlainDate := ⟨2008, 1, 15, by decide +kernel⟩
private def exampleClaim : Claim := ⟨plaque, onset, review, .absent, .absent, false⟩
private def mixed : Action := ⟨yes, [other, plaque], filed, .absent⟩
private def aware (d : PlainDate) : Awareness := ⟨.occurred d, .absent, no⟩
private def clockAt (d : PlainDate) : Clock := ⟨d, aware d, no, aware d, .none⟩
private def stale : Clock := clockAt ⟨2004, 10, 1, by decide +kernel⟩
private def old : Action := { mixed with commenced := appointed.addDays 1 }
private def adult : Clock := clockAt onset

example : assent = ⟨2009, 4, 17, by decide +kernel⟩ := by decide +kernel
example : appointed = ⟨2009, 6, 17, by decide +kernel⟩ := by decide +kernel
example : review = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
example : rothwell = ⟨2007, 10, 17, by decide +kernel⟩ := by decide +kernel
example : pause.days = 610 := by decide +kernel
example : starts .plaques = appointed := by decide +kernel
example : starts .thickeningOrAsbestosis = appointed := by decide +kernel
example : starts .limitation = appointed := by decide +kernel
example : starts .appointment = assent := by decide +kernel
example : starts .deeming = appointed := by decide +kernel
example : starts .exceptions = appointed := by decide +kernel
example : starts .titleAndCrown = assent := by decide +kernel
example : covered ⟨.asbestosThickening, yes, no⟩ = no := by decide +kernel
example : covered ⟨.asbestosThickening, no, yes⟩ = no := by decide +kernel
example : covered ⟨.asbestosThickening, unknown, yes⟩ = no := by decide +kernel
example : covered ⟨.asbestosThickening, no, no⟩ = yes := by decide +kernel
example : covered ⟨.asbestosThickening, unknown, no⟩ = unknown := by decide +kernel
example : covered ⟨.asbestosis, yes, no⟩ = no := by decide +kernel
example : covered ⟨.asbestosis, no, yes⟩ = no := by decide +kernel
example : covered ⟨.asbestosis, unknown, yes⟩ = no := by decide +kernel
example : covered ⟨.asbestosis, no, no⟩ = yes := by decide +kernel
example : covered ⟨.asbestosis, unknown, no⟩ = unknown := by decide +kernel
example : harm exampleClaim = .actionableUnderAct := by decide +kernel
example : harm { exampleClaim with injury := other } = .ordinaryLaw := by decide +kernel
example : harm { exampleClaim with settlement := .occurred assent } = .excludedByFinality := by decide +kernel
example : harm { exampleClaim with determination := .occurred assent } = .excludedByFinality := by decide +kernel
example : harm { exampleClaim with settlement := .unknown } = .unresolved := by decide +kernel
example : harm { exampleClaim with assessment := assent } = .outsideReview := by decide +kernel
example : harm { exampleClaim with assessment := review.addDays 1 } = .outsideReview := by decide +kernel
example : harm { exampleClaim with settlement := .occurred appointed } = .actionableUnderAct := by decide +kernel
example : harm { exampleClaim with crown := true } = .actionableUnderAct := by decide +kernel
example : delictRoute exampleClaim yes no yes yes = no := by decide +kernel
example : delictRoute exampleClaim yes yes yes unknown = unknown := by decide +kernel
example : pauseApplies mixed = yes := by decide +kernel
example : pauseApplies { mixed with claimed := [other] } = no := by decide +kernel
example : pauseApplies { mixed with personalInjuryDamages := no } = no := by decide +kernel
example : pauseApplies { mixed with determination := .occurred assent } = no := by decide +kernel
example : pauseApplies { mixed with determination := .occurred appointed } = unknown := by decide +kernel
example : pauseApplies { mixed with determination := .occurred review } = yes := by decide +kernel
example : pauseApplies { mixed with commenced := appointed, determination := .unknown } = yes := by decide +kernel
example : countedDays onset filed false empty = 1140 := by decide +kernel
example : countedDays onset filed true empty = 1049 := by decide +kernel
example : countedDays (rothwell.addDays (-1)) rothwell true empty = 0 := by decide +kernel
example : countedDays (appointed.addDays (-1)) appointed true empty = 0 := by decide +kernel
example : countedDays appointed (appointed.addDays 1) true empty = 1 := by decide +kernel
example : countedDays (rothwell.addDays (-2)) (appointed.addDays 2) true pause = 3 := by decide +kernel
example : countedDays (rothwell.addDays (-2)) (appointed.addDays 2) true (span filed (appointed.addDays 1)) = 2 := by decide +kernel
example : countedDays stale.base old.commenced true empty = 1111 := by decide +kernel
example : withinThree ⟨2020, 2, 29, by decide +kernel⟩ ⟨2023, 2, 28, by decide +kernel⟩ false empty = unknown := by decide +kernel
example : withinThree ⟨2020, 2, 29, by decide +kernel⟩ ⟨2023, 3, 1, by decide +kernel⟩ false empty = unknown := by decide +kernel
example : withinThree ⟨2020, 1, 1, by decide +kernel⟩ ⟨2023, 1, 1, by decide +kernel⟩ false empty = yes := by decide +kernel
example : withinThree ⟨2021, 1, 1, by decide +kernel⟩ ⟨2024, 1, 2, by decide +kernel⟩ false empty = no := by decide +kernel
example : within { adult with disability := .period filed onset } filed yes = unknown := by decide +kernel
example : within adult filed unknown = unknown := by decide +kernel
example : within adult filed no = no := by decide +kernel
example : ordinary mixed (.injury adult) = yes := by decide +kernel
example : ordinary old (.injury stale) = no := by decide +kernel
example : injuryBase onset (.occurred rothwell) = some rothwell := by decide +kernel
example : trigger onset ⟨.occurred filed, .occurred rothwell, no⟩ = some rothwell := by decide +kernel
example : trigger onset ⟨.occurred filed, .unknown, yes⟩ = none := by decide +kernel
example : Clock.start { adult with assignation := yes, assignorKnowledge := aware filed } = some filed := by decide +kernel
example : Clock.start { adult with assignation := unknown, assignorKnowledge := aware filed } = none := by decide +kernel
example : deathKnowledge ⟨no, yes, yes⟩ = yes ∧ injuryKnowledge ⟨no, yes, yes⟩ = no := by decide +kernel
example : ordinary old (deathRoute appointed yes adult stale yes no) = no := by decide +kernel
example : ordinary old (deathRoute appointed yes adult stale yes yes) = yes := by decide +kernel
example : ordinary old (deathRoute appointed yes adult stale yes unknown) = unknown := by decide +kernel
example : ordinary old (deathRoute appointed yes adult adult yes no) = yes := by decide +kernel
example : (onDeath appointed no { adult with disability := .unresolved }).disability = .none := by decide +kernel
example : (onDeath appointed yes { adult with disability := .unresolved }).disability = .unresolved := by decide +kernel
example : relativeDefinition ⟨2011, 7, 6, by decide +kernel⟩ ⟨2006, 5, 4, by decide +kernel⟩ = .priorProceedings := by decide +kernel
example : relativeDefinition ⟨2011, 7, 7, by decide +kernel⟩ ⟨2006, 5, 3, by decide +kernel⟩ = .preMay2006 := by decide +kernel
example : relativeDefinition ⟨2011, 7, 7, by decide +kernel⟩ ⟨2006, 5, 4, by decide +kernel⟩ = .transitional := by decide +kernel
example : relativeDefinition ⟨2011, 7, 7, by decide +kernel⟩ ⟨2011, 7, 6, by decide +kernel⟩ = .transitional := by decide +kernel
example : relativeDefinition ⟨2011, 7, 7, by decide +kernel⟩ ⟨2011, 7, 7, by decide +kernel⟩ = .damages2011 := by decide +kernel
example : grandparentLimb .damages2011 no yes = yes ∧ grandparentLimb .transitional no yes = no := by decide +kernel
example : screening review old (.injury stale) yes yes unknown = .needsCourtDecision := by decide +kernel
example : screening review old (.injury stale) yes yes yes = .overrideAllowed := by decide +kernel
example : screening review old (.injury stale) yes yes no = .barredOnThisRoute := by decide +kernel
example : screening review old (.injury stale) yes unknown yes = .reserved := by decide +kernel
example : screening review old (.injury stale) unknown yes yes = .reserved := by decide +kernel
example : screening review mixed (.injury adult) yes yes no = .withinOrdinaryTime := by decide +kernel
example : screening review mixed .specialOrUnresolved yes yes yes = .reserved := by decide +kernel
example : juryExcluded .overrideAllowed no = yes ∧ juryExcluded .withinOrdinaryTime yes = yes := by decide +kernel
example : axa = ⟨yes, yes, yes, yes, yes⟩ := by decide +kernel
example : hearing axa .ordinaryIrrationality yes = ⟨yes, yes⟩ := by decide +kernel
example : commonLaw .fundamentalLegality = .reserved := by decide +kernel
example : hearing axa .fundamentalLegality unknown = ⟨unknown, unknown⟩ := by decide +kernel
example : propertyResult { axa with fairBalance := no } = .succeeds := by decide +kernel
example : propertyResult { axa with victim := no } = .standingNotShown := by decide +kernel
