import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"209", "Waterway…", false, []⟩,
  ⟨"21", "Misuse o…", false, []⟩,
  ⟨"210", "Egg and …", false, []⟩,
  ⟨"211", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"212", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"213", "Social S…", false, []⟩,
  ⟨"214", "Rehabili…", false, []⟩,
  ⟨"215", "Occupati…", false, []⟩,
  ⟨"216", "Parking …", false, []⟩,
  ⟨"217", "Roads (S…", false, []⟩,
  ⟨"218", "Official…", false, []⟩,
  ⟨"219", "Meat (Of…", false, []⟩,
  ⟨"22", "Pension …", true, ["- rev. 202…"]⟩,
  ⟨"220", "Fishery …", false, []⟩,
  ⟨"221", "Child Su…", false, []⟩,
  ⟨"222", "Child Su…", false, []⟩,
  ⟨"223", "Genetica…", false, []⟩,
  ⟨"224", "Parking …", false, []⟩,
  ⟨"225", "Ballysil…", false, []⟩,
  ⟨"226", "Ferrard …", false, []⟩,
  ⟨"227", "Official…", false, ["Reg. 4 a…", "Reg. 6 a…"]⟩,
  ⟨"228", "U7200 Ba…", false, []⟩,
  ⟨"229", "Tarry La…", false, []⟩,
  ⟨"23", "Social S…", false, []⟩,
  ⟨"230", "Plant He…", false, ["Regs. re…", "Reg. 2 r…", "Reg. 20 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …"]⟩,
  ⟨"231", "One-Way …", false, []⟩,
  ⟨"232", "Mental C…", false, []⟩,
  ⟨"233", "Crown Co…", false, []⟩,
  ⟨"234", "County C…", false, []⟩,
  ⟨"235", "Family P…", false, []⟩,
  ⟨"236", "Withdraw…", true, []⟩,
  ⟨"237", "Court of…", false, []⟩,
  ⟨"238", "Magistra…", false, []⟩,
  ⟨"239", "Galway D…", false, []⟩,
  ⟨"24", "Planning…", false, []⟩,
  ⟨"240", "Waste Re…", false, []⟩,
  ⟨"25", "Guarante…", false, []⟩,
  ⟨"26", "Judicial…", false, []⟩,
  ⟨"27", "Public S…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 12 …", "Sch. 1 a…"]⟩,
  ⟨"28", "Police A…", false, []⟩,
  ⟨"29", "Recovery…", false, []⟩
]
private def catalogueNumbers : List String := ["209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "237", "238", "239", "24", "240", "25", "26", "27", "28", "29"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
