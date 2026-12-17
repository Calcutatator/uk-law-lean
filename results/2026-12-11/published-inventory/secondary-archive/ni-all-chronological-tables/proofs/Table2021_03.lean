import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"208", "River Er…", false, []⟩,
  ⟨"209", "Universa…", false, []⟩,
  ⟨"21", "Rates (C…", true, ["- rev. 202…"]⟩,
  ⟨"210", "Industri…", false, []⟩,
  ⟨"211", "NI Polic…", false, []⟩,
  ⟨"212", "Police R…", false, []⟩,
  ⟨"213", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"214", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"215", "Social S…", false, []⟩,
  ⟨"216", "Health P…", false, []⟩,
  ⟨"217", "Health P…", false, []⟩,
  ⟨"218", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"219", "Health P…", false, []⟩,
  ⟨"22", "Parking …", false, []⟩,
  ⟨"220", "Health P…", false, []⟩,
  ⟨"221", "Misuse o…", false, []⟩,
  ⟨"222", "Misuse o…", true, ["- rev. 202…"]⟩,
  ⟨"223", "Withdraw…", true, []⟩,
  ⟨"224", "Health P…", false, []⟩,
  ⟨"225", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"226", "Urban Cl…", false, []⟩,
  ⟨"227", "Urban Cl…", false, []⟩,
  ⟨"228", "Parking …", false, []⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Parking …", false, []⟩,
  ⟨"230", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"231", "Misuse o…", false, []⟩,
  ⟨"232", "Lotterie…", false, []⟩,
  ⟨"233", "Health P…", false, []⟩,
  ⟨"234", "Pension …", false, []⟩,
  ⟨"235", "Prohibit…", false, []⟩,
  ⟨"236", "Road Rac…", true, []⟩,
  ⟨"237", "Road Rac…", true, []⟩,
  ⟨"238", "Road Rac…", true, []⟩,
  ⟨"239", "Welfare …", false, []⟩,
  ⟨"24", "Rates (C…", false, []⟩,
  ⟨"240", "Pensions…", false, []⟩,
  ⟨"241", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"242", "Private …", false, []⟩,
  ⟨"243", "Pensions…", false, []⟩,
  ⟨"244", "Occupati…", false, ["Sch. am.…"]⟩
]
private def catalogueNumbers : List String := ["208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
