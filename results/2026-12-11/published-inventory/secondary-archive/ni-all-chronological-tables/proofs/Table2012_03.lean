import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"207", "Route U5…", false, []⟩,
  ⟨"208", "Route B3…", false, []⟩,
  ⟨"209", "Marine H…", false, []⟩,
  ⟨"21", "Wildlife…", false, []⟩,
  ⟨"210", "Longland…", false, []⟩,
  ⟨"211", "Browning…", false, []⟩,
  ⟨"212", "Misuse o…", false, []⟩,
  ⟨"213", "Misuse o…", false, []⟩,
  ⟨"214", "Justice …", false, []⟩,
  ⟨"215", "Statisti…", false, []⟩,
  ⟨"216", "Off-Stre…", false, []⟩,
  ⟨"217", "Valuatio…", false, ["Reg. 23A…"]⟩,
  ⟨"218", "Quality …", false, []⟩,
  ⟨"219", "Safety o…", false, []⟩,
  ⟨"22", "Licensin…", false, []⟩,
  ⟨"220", "Waiting …", false, ["Art. 3 a…", "Sch. am.…"]⟩,
  ⟨"221", "Roads (S…", false, []⟩,
  ⟨"222", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"223", "Parking …", false, ["Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"224", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"225", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"226", "Police a…", false, []⟩,
  ⟨"227", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Foster P…", false, []⟩,
  ⟨"23", "Licensin…", false, []⟩,
  ⟨"230", "Fluorina…", true, ["- rev. 201…"]⟩,
  ⟨"231", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"232", "Automati…", false, ["Reg. 2 r…"]⟩,
  ⟨"233", "Pensions…", false, []⟩,
  ⟨"234", "Pensions…", false, []⟩,
  ⟨"235", "M2 Motor…", false, []⟩,
  ⟨"236", "Pensions…", false, []⟩,
  ⟨"237", "Occupati…", false, []⟩,
  ⟨"238", "Occupati…", false, []⟩,
  ⟨"239", "Pre-Scho…", false, []⟩,
  ⟨"24", "Licensin…", false, []⟩,
  ⟨"240", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"241", "Plant He…", false, []⟩,
  ⟨"242", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
