import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"206", "Parking …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

