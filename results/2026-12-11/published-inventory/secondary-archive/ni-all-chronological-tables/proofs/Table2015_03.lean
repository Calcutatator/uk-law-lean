import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"208", "Statisti…", false, []⟩,
  ⟨"209", "Local Go…", false, []⟩,
  ⟨"21", "Waste (F…", false, []⟩,
  ⟨"210", "Local Go…", false, []⟩,
  ⟨"211", "Social S…", false, []⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Time Off…", false, []⟩,
  ⟨"214", "Road Rac…", true, []⟩,
  ⟨"215", "Legal Ai…", false, []⟩,
  ⟨"216", "Social F…", false, []⟩,
  ⟨"217", "One-Way …", false, []⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Prohibit…", false, []⟩,
  ⟨"22", "Donaghad…", false, []⟩,
  ⟨"220", "Parkside…", false, []⟩,
  ⟨"221", "Sliabh D…", false, []⟩,
  ⟨"222", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"223", "Health a…", false, []⟩,
  ⟨"224", "General …", false, []⟩,
  ⟨"225", "Police a…", false, []⟩,
  ⟨"226", "Road Rac…", true, []⟩,
  ⟨"227", "Misuse o…", false, []⟩,
  ⟨"228", "Misuse o…", false, []⟩,
  ⟨"229", "Ship Rec…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …"]⟩,
  ⟨"23", "Motor Ve…", false, []⟩,
  ⟨"230", "Public A…", false, []⟩,
  ⟨"231", "Environm…", false, []⟩,
  ⟨"232", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"233", "Cycle Ro…", false, []⟩,
  ⟨"234", "White Lo…", false, []⟩,
  ⟨"235", "Rules of…", false, []⟩,
  ⟨"236", "Explosiv…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Sch. 1 r…", "Sch. 1 a…"]⟩,
  ⟨"237", "Access t…", false, []⟩,
  ⟨"238", "Hazardou…", true, ["- rev. 201…"]⟩,
  ⟨"239", "Fisherie…", false, []⟩,
  ⟨"24", "Motor Ve…", false, []⟩,
  ⟨"240", "Off-Stre…", false, []⟩,
  ⟨"241", "Crown Co…", false, []⟩,
  ⟨"242", "Motor Ve…", false, []⟩,
  ⟨"243", "Student …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
