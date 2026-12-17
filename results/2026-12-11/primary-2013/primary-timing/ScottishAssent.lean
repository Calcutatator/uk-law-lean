import UKLaw.Legislation.ScottishAssent2013
open UKLaw.Legislation.ScottishAssent2013

set_option maxHeartbeats 0

theorem checkedScottishActs :
    reconcile ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 2, 19, by decide +kernel⟩ none = some (⟨2013, 2, 19, by decide +kernel⟩, .absent) ∧
    Std.Time.PlainDate.addDays ⟨2013, 2, 19, by decide +kernel⟩ 1 = ⟨2013, 2, 20, by decide +kernel⟩ ∧
    reconcile ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 8, 7, by decide +kernel⟩ (some ⟨2013, 7, 29, by decide +kernel⟩) = some (⟨2013, 8, 7, by decide +kernel⟩, .conflicts ⟨2013, 7, 29, by decide +kernel⟩) ∧
    Std.Time.PlainDate.addDays ⟨2013, 8, 7, by decide +kernel⟩ 1 = ⟨2013, 8, 8, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 1 = some ⟨2013, 5, 31, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 2 = some ⟨2013, 5, 31, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 3 = some ⟨2013, 5, 31, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 4 = some ⟨2013, 5, 31, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 5 = some ⟨2013, 5, 31, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 6 = some ⟨2013, 2, 20, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 7 = some ⟨2013, 2, 20, by decide +kernel⟩ ∧
    foiStart ⟨2013, 2, 19, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ 8 = some ⟨2013, 2, 20, by decide +kernel⟩ ∧
    savedEarlierOffence ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 30, by decide +kernel⟩ ⟨2013, 5, 30, by decide +kernel⟩ = .established ∧
    savedEarlierOffence ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 30, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ = .unverified ∧
    savedEarlierOffence ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ = .ruledOut ∧
    proceedingsWindow ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 6, 1, by decide +kernel⟩ ⟨2013, 11, 30, by decide +kernel⟩ = .established ∧
    proceedingsWindow ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 6, 1, by decide +kernel⟩ ⟨2013, 12, 1, by decide +kernel⟩ = .ruledOut ∧
    proceedingsWindow ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2016, 5, 1, by decide +kernel⟩ ⟨2016, 5, 31, by decide +kernel⟩ = .established ∧
    proceedingsWindow ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2013, 5, 31, by decide +kernel⟩ ⟨2016, 5, 1, by decide +kernel⟩ ⟨2016, 6, 1, by decide +kernel⟩ = .ruledOut ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2013, 8, 7, by decide +kernel⟩ = .beforeStart ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2013, 8, 8, by decide +kernel⟩ = .tooEarly ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2013, 9, 30, by decide +kernel⟩ = .tooEarly ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ = .withinDates ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2014, 12, 31, by decide +kernel⟩ = .withinDates ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ = .cessationDay ∧
    applicationStage ⟨2013, 8, 7, by decide +kernel⟩ ⟨2013, 10, 1, by decide +kernel⟩ ⟨2015, 1, 1, by decide +kernel⟩ ⟨2026, 12, 11, by decide +kernel⟩ = .expired ∧
    relevantDay .ordinary ⟨2013, 10, 1, by decide +kernel⟩ (some ⟨2013, 10, 3, by decide +kernel⟩) (some ⟨2013, 9, 30, by decide +kernel⟩) = some ⟨2013, 10, 1, by decide +kernel⟩ ∧
    relevantDay .treatedAsMade ⟨2013, 10, 1, by decide +kernel⟩ (some ⟨2013, 10, 3, by decide +kernel⟩) (some ⟨2013, 9, 30, by decide +kernel⟩) = some ⟨2013, 10, 3, by decide +kernel⟩ ∧
    relevantDay .localConnection ⟨2013, 10, 1, by decide +kernel⟩ (some ⟨2013, 10, 3, by decide +kernel⟩) (some ⟨2013, 9, 30, by decide +kernel⟩) = some ⟨2013, 9, 30, by decide +kernel⟩ ∧
    relevantDay .service ⟨2013, 10, 1, by decide +kernel⟩ (some ⟨2013, 10, 3, by decide +kernel⟩) (some ⟨2013, 9, 30, by decide +kernel⟩) = some ⟨2013, 9, 30, by decide +kernel⟩ ∧
    registrationConditions (some ⟨2013, 10, 1, by decide +kernel⟩) ⟨2013, 10, 1, by decide +kernel⟩ none .established .established = .established ∧
    registrationConditions (some ⟨2013, 10, 1, by decide +kernel⟩) ⟨2014, 9, 18, by decide +kernel⟩ none .established .established = .unverified ∧
    registrationConditions (some ⟨2013, 10, 1, by decide +kernel⟩) ⟨2014, 9, 18, by decide +kernel⟩ (some ⟨2014, 9, 18, by decide +kernel⟩) .established .established = .established ∧
    registrationConditions (some ⟨2013, 10, 1, by decide +kernel⟩) ⟨2014, 9, 19, by decide +kernel⟩ (some ⟨2014, 9, 18, by decide +kernel⟩) .established .established = .ruledOut := by
  decide +kernel
