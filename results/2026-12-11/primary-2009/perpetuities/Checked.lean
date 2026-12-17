import UKLaw.Legislation.Perpetuities2009
open Std.Time UKLaw UKLaw.Legislation.Perpetuities2009

private def previous : PlainDate := ⟨2010,4,5,by decide⟩
private def later : PlainDate := ⟨2020,5,2,by decide⟩
private def oldWill := Instrument.will previous later
private def newWill := Instrument.will commencement later

example : ordinary oldWill .noSpecialPower = .ruledOut ∧
    eligibleForDeed oldWill .ruledOut .ruledOut = .established ∧
    effect oldWill = later := by decide +kernel
example : ordinary newWill .noSpecialPower = .established ∧
    eligibleForDeed newWill .ruledOut .ruledOut = .ruledOut := by decide +kernel
example : ordinary (.other later) (.special previous) = .ruledOut ∧
    eligibleForDeed (.other later) .ruledOut .ruledOut = .ruledOut := by decide +kernel
example : ordinary (.other later) (.special commencement) = .established ∧
    ordinary (.other later) .unknown = .unverified := by decide +kernel
example : ordinary (.noInstrument commencement) .noSpecialPower = .established := by decide +kernel
example : displaced1964 newWill .noSpecialPower true = .ruledOut ∧
    displaced1964 newWill .noSpecialPower false = .established := by decide +kernel
example : eligibleForDeed oldWill .established .ruledOut = .ruledOut ∧
    eligibleForDeed oldWill .unverified .ruledOut = .unverified := by decide +kernel
example : electionEffect (deed .established .established .established .established) =
    some ⟨100, true, true, false⟩ := by decide
example : electionEffect (deed .established .established .established .unverified) = none := by decide
example : special .both .established .established .ruledOut = .established ∧
    special .otherwise .established .established .ruledOut = .ruledOut := by decide
example : ordinaryPeriod newWill .noSpecialPower .successive .unrelated
    .ruledOut .ruledOut .established (some 80) = some (later,125) := by decide +kernel
example : ordinaryPeriod newWill (.special commencement) .successive (.nomination previous)
    .ruledOut .ruledOut .established none = some (previous,125) := by decide +kernel
example : anchor newWill (.special commencement) .precedent .unrelated = some commencement ∧
    anchor newWill (.special commencement) .appointmentPower .unrelated = some later := by decide +kernel
example : applies newWill .noSpecialPower .reentry .ordinaryInterest
    .ruledOut .ruledOut .established = .ruledOut := by decide +kernel
example : applies newWill .noSpecialPower .successive .unrelated
    .established .ruledOut .established = .ruledOut := by decide +kernel
example : applies (.other later) .noSpecialPower .executoryBequest .unrelated
    .ruledOut .ruledOut .established = .ruledOut := by decide +kernel
example : parliamentaryCondition .established .ruledOut .established = .ruledOut := by decide
example : waitAndSee .established .ruledOut = .established ∧
    waitAndSee .established .established = .ruledOut ∧
    preservesPriorActs .established .established = .established := by decide
example : exclude .established .established .ruledOut = .established ∧
    exclude .established .established .unverified = .unverified := by decide
example : accumulationPeriod (accumulationLimit .established .established .ruledOut .established
    .established .ruledOut) later = some (later, 21) := by decide
example : accumulationLimit .established .established .established .established
    .established .ruledOut = .ruledOut := by decide

example : commencement = ⟨2010,4,6,by decide⟩ := by rfl
example : 5 + 147 = 152 := by decide
example : 151 + 1 + 1 = 153 ∧ 153 - 1 = 152 := by decide
example : [["Short title and chapter", "Extent of repeal"], ["Law of Property Act 1925 (c. 20)", "In section 4(3), the words from \u201cbut\u201d to the end."], ["", "Section 121(6)."], ["", "Section 162."], ["", "Sections 164 to 166."], ["Perpetuities and Accumulations Act 1964 (c. 55)", "Section 13."], ["Pension Schemes Act 1993 (c. 48)", "Section 163."], ["These repeals have effect in accordance with section 15 of this Act."]] =
    ([["Short title and chapter", "Extent of repeal"], ["Law of Property Act 1925 (c. 20)", "In section 4(3), the words from \u201cbut\u201d to the end."], ["", "Section 121(6)."], ["", "Section 162."], ["", "Sections 164 to 166."], ["Perpetuities and Accumulations Act 1964 (c. 55)", "Section 13."], ["Pension Schemes Act 1993 (c. 48)", "Section 163."], ["These repeals have effect in accordance with section 15 of this Act."]] : List (List String)) := by decide +kernel
