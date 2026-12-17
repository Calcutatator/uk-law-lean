import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Social S…", true, ["- rev. 201…"]⟩,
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
  ⟨"242", "Motor Ve…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

