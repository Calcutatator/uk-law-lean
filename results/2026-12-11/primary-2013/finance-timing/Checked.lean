import UKLaw.Legislation.FinanceTiming2013

open Std.Time UKLaw UKLaw.Legislation.FinanceTiming2013

example : royalAssent = ⟨2013, 7, 17, by decide +kernel⟩ ∧
    policeStart = ⟨2012, 1, 16, by decide +kernel⟩ ∧
    paragraphAStart = ⟨2012, 11, 22, by decide +kernel⟩ ∧
    deemedDay = ⟨2012, 12, 11, by decide +kernel⟩ ∧
    substitutedLastDay = ⟨2013, 3, 31, by decide +kernel⟩ ∧
    tobaccoStart = ⟨⟨2013, 3, 20, by decide +kernel⟩, 64800⟩ ∧
    months = 9 := by decide +kernel

example : tobaccoTableAmendment tobaccoStart.day (some 64799) = .ruledOut ∧
    tobaccoTableAmendment tobaccoStart.day (some 64800) = .established ∧
    tobaccoTableAmendment tobaccoStart.day none = .unverified ∧
    tobaccoTableAmendment (tobaccoStart.day.addDays 1) none = .established := by decide +kernel

example : policeVersion (policeStart.addDays (-1)) = .beforeAmendment ∧
    coveredBy987A policeStart (some .commissionerOfPoliceOfTheMetropolis) = .established ∧
    coveredBy987A (paragraphAStart.addDays (-1)) (some .chiefConstableUnderPoliceAct1996Section2) = .ruledOut ∧
    coveredBy987A paragraphAStart (some .chiefConstableUnderPoliceAct1996Section2) = .established ∧
    coveredBy987A paragraphAStart none = .unverified := by decide +kernel

private def earlier := royalAssent.addDays (-1)

example : gaar .established .established (some earlier) .none = .outsideRule ∧
    gaar .established .established (some royalAssent) (.partOf (some earlier) .ruledOut) =
      .established .ignore ∧
    gaar .established .established (some royalAssent) (.partOf (some earlier) .established) =
      .established .consider ∧
    gaar .established .established (some royalAssent) (.partOf (some earlier) .unverified) =
      .established .unresolved ∧
    gaar .established .established (some royalAssent) (.partOf (some royalAssent) .ruledOut) =
      .established .consider := by decide +kernel

example : gaar .unverified .established (some royalAssent) .none = .needsEvidence .subjectMatter ∧
    gaar .established .established none .none = .needsEvidence .subjectMatter ∧
    gaar .established .ruledOut (some royalAssent) .none = .outsideRule ∧
    contextRule (.partOf none .unverified) = .unresolved ∧
    contextRule (.partOf none .established) = .consider ∧
    gaar .established .established (some royalAssent) .unverified = .established .unresolved := by decide +kernel

private def firstEnd : PlainDate := ⟨2012, 3, 10, by decide +kernel⟩
private def juneEnd : PlainDate := ⟨2012, 6, 30, by decide +kernel⟩
private def april : PlainDate := ⟨2013, 4, 1, by decide +kernel⟩

example : treatment (deemedDay.addDays (-1)) = .beforeScope ∧ treatment deemedDay = .substituted ∧
    treatment substitutedLastDay = .substituted ∧ treatment april = .ordinary ∧
    planDates none = .needsEvidence .endingDate := by decide +kernel

example : planDates (some (firstEnd.addDays (-1))) = .outsideRule ∧
    planDates (some firstEnd) = .established ⟨deemedDay, deemedDay, substitutedLastDay⟩ ∧
    planDates (some juneEnd) = .established ⟨deemedDay, april, substitutedLastDay⟩ ∧
    planDates (some (juneEnd.addDays 1)) =
      .established ⟨deemedDay, april.addDays 1, april⟩ ∧
    relevantDay ⟨2012, 5, 30, by decide +kernel⟩ = ⟨2013, 3, 1, by decide +kernel⟩ := by decide +kernel

example : applicationRequirement (some firstEnd) (some substitutedLastDay) .established = .established .established ∧
    applicationRequirement (some firstEnd) (some april) .established = .established .ruledOut ∧
    applicationRequirement (some firstEnd) (some substitutedLastDay) .unverified = .established .unverified ∧
    applicationRequirement (some firstEnd) none .established = .established .unverified := by decide +kernel
