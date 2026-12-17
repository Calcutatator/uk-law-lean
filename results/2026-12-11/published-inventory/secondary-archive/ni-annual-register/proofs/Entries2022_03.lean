import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Parking …", false, []⟩,
  ⟨"208", "Occupati…", false, []⟩,
  ⟨"209", "Occupati…", false, []⟩,
  ⟨"21", "Ardmilla…", false, []⟩,
  ⟨"210", "Occupati…", false, []⟩,
  ⟨"211", "Housing …", false, []⟩,
  ⟨"212", "Police A…", false, []⟩,
  ⟨"213", "Rehabili…", false, []⟩,
  ⟨"214", "Coronavi…", false, []⟩,
  ⟨"215", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"216", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"217", "Police S…", false, []⟩,
  ⟨"218", "Magistra…", false, []⟩,
  ⟨"219", "Withdraw…", true, []⟩,
  ⟨"22", "Footway …", false, []⟩,
  ⟨"220", "Whole of…", false, []⟩,
  ⟨"221", "Criminal…", false, []⟩,
  ⟨"222", "Social F…", false, []⟩,
  ⟨"223", "Universa…", false, []⟩,
  ⟨"224", "Coronavi…", false, []⟩,
  ⟨"225", "Coronavi…", false, []⟩,
  ⟨"226", "Coronavi…", true, ["- rev. 202…"]⟩,
  ⟨"227", "Coronavi…", false, []⟩,
  ⟨"228", "Coronavi…", false, []⟩,
  ⟨"229", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"23", "Grants t…", false, []⟩,
  ⟨"230", "Social S…", false, []⟩,
  ⟨"231", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"232", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"233", "County C…", false, []⟩,
  ⟨"234", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"235", "Offensiv…", false, []⟩,
  ⟨"236", "Parental…", true, ["- rev. 202…"]⟩,
  ⟨"237", "Parental…", true, ["- rev. 202…"]⟩,
  ⟨"238", "Statutor…", true, ["- rev. 202…"]⟩,
  ⟨"239", "Motor Ve…", false, []⟩,
  ⟨"24", "Coronavi…", false, []⟩,
  ⟨"240", "Direct P…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"241", "Insolven…", false, []⟩,
  ⟨"242", "Insolven…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

