import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"171", "", false, ["Parking …"]⟩,
  ⟨"172", "", false, ["Parking …"]⟩,
  ⟨"173", "", false, ["Footways…"]⟩,
  ⟨"174", "(C.10)", false, ["Protecti…"]⟩,
  ⟨"175", "", false, ["Magistra…"]⟩,
  ⟨"176", "", false, ["Parking …"]⟩,
  ⟨"177", "", false, ["B28 Ardr…"]⟩,
  ⟨"178", "", false, ["Firefigh…"]⟩,
  ⟨"179", "", false, ["Specifie…"]⟩,
  ⟨"18", "", false, ["Tenancy …"]⟩,
  ⟨"180", "", false, ["Misuse o…"]⟩,
  ⟨"181", "", false, ["Social S…"]⟩,
  ⟨"182", "", false, ["Allocati…"]⟩,
  ⟨"183", "", false, ["Producer…"]⟩,
  ⟨"184", "", false, ["Social S…"]⟩,
  ⟨"185", "", false, ["Taxis (T…"]⟩,
  ⟨"186", "", false, ["Roads (S…"]⟩,
  ⟨"187", "", false, ["Parking …"]⟩,
  ⟨"188", "(C. 11)", false, ["Justice …"]⟩,
  ⟨"189", "", false, ["Child Su…"]⟩,
  ⟨"19", "", false, ["Tenancy …"]⟩,
  ⟨"190", "", false, ["Social F…"]⟩,
  ⟨"191", "", false, ["Motor Ve…"]⟩,
  ⟨"192", "", false, ["Social S…"]⟩,
  ⟨"193", "", false, ["Occupati…"]⟩,
  ⟨"194", "", false, ["State Pe…"]⟩,
  ⟨"195", "", false, ["State Pe…"]⟩,
  ⟨"196", "Parking …", false, []⟩,
  ⟨"197", "Fair Emp…", false, []⟩,
  ⟨"198", "Rates (L…", false, []⟩,
  ⟨"199", "Rates (L…", false, []⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "(C. 3)", false, ["Private …"]⟩,
  ⟨"200", "Areema D…", false, []⟩,
  ⟨"201", "Parking …", false, []⟩,
  ⟨"202", "Prohibit…", false, []⟩,
  ⟨"203", "Withdraw…", true, []⟩,
  ⟨"204", "Parking …", false, []⟩,
  ⟨"205", "Parking …", false, []⟩,
  ⟨"206", "Parking …", false, []⟩,
  ⟨"207", "Parking …", false, []⟩
]
private def catalogueNumbers : List String := ["171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "204", "205", "206", "207"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
