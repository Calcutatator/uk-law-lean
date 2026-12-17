import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"207", "A25 Newt…", false, []⟩,
  ⟨"208", "Rules of…", false, []⟩,
  ⟨"209", "Tourist …", false, ["Sch. For…"]⟩,
  ⟨"21", "Motor Ve…", false, []⟩,
  ⟨"210", "Environm…", false, []⟩,
  ⟨"211", "Groundwa…", false, []⟩,
  ⟨"212", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"213", "Welfare …", false, []⟩,
  ⟨"214", "Register…", false, []⟩,
  ⟨"215", "Wildlife…", false, []⟩,
  ⟨"216", "Conserva…", false, []⟩,
  ⟨"217", "Food Add…", true, ["- rev. 201…"]⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Road Rac…", true, []⟩,
  ⟨"22", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"220", "Road Rac…", true, []⟩,
  ⟨"221", "Road Rac…", true, []⟩,
  ⟨"222", "Employme…", false, []⟩,
  ⟨"223", "Marketin…", false, []⟩,
  ⟨"224", "Justice …", false, []⟩,
  ⟨"225", "Magistra…", false, []⟩,
  ⟨"226", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"227", "Local Go…", false, []⟩,
  ⟨"228", "Local Go…", false, []⟩,
  ⟨"229", "Rules of…", false, []⟩,
  ⟨"23", "Motor Ve…", false, []⟩,
  ⟨"230", "Crown Co…", false, []⟩,
  ⟨"231", "Social S…", false, []⟩,
  ⟨"232", "Waste (F…", false, []⟩,
  ⟨"233", "Plant He…", false, []⟩,
  ⟨"234", "Strategi…", false, []⟩,
  ⟨"235", "Passenge…", false, []⟩,
  ⟨"236", "Plastic …", false, ["Reg. 3 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …"]⟩,
  ⟨"237", "Industri…", false, ["Reg. 3 a…"]⟩,
  ⟨"238", "Chemical…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…"]⟩,
  ⟨"239", "Controls…", false, ["Reg. 2 a…", "Reg. 4 r…", "Reg. 4 i…", "Reg. 8 a…"]⟩,
  ⟨"24", "Motor Ve…", false, []⟩,
  ⟨"240", "Ozone - …", false, ["Reg. 2 a…"]⟩,
  ⟨"241", "Housing …", false, []⟩,
  ⟨"242", "Road Tra…", false, []⟩
]
private def catalogueNumbers : List String := ["207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
