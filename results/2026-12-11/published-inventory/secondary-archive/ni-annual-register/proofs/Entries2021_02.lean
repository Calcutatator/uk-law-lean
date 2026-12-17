import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Proceeds…", false, []⟩,
  ⟨"172", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"173", "Disclosu…", false, []⟩,
  ⟨"174", "Administ…", false, []⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Waiting …", false, []⟩,
  ⟨"177", "Parking …", false, []⟩,
  ⟨"178", "Parking …", false, []⟩,
  ⟨"179", "Parking …", false, []⟩,
  ⟨"18", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"180", "One-Way …", false, []⟩,
  ⟨"181", "Direct P…", false, []⟩,
  ⟨"182", "Waste (F…", false, []⟩,
  ⟨"183", "Criminal…", false, []⟩,
  ⟨"184", "Water an…", false, []⟩,
  ⟨"185", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"186", "Agricult…", false, []⟩,
  ⟨"187", "Agricult…", false, []⟩,
  ⟨"188", "Child Su…", false, []⟩,
  ⟨"189", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"19", "Parking …", false, []⟩,
  ⟨"190", "Housing …", false, []⟩,
  ⟨"191", "Road Rac…", true, []⟩,
  ⟨"192", "Parking …", false, []⟩,
  ⟨"193", "Waiting …", false, []⟩,
  ⟨"194", "Waiting …", false, []⟩,
  ⟨"195", "Roads (S…", false, ["Sch. 1 r…", "Sch. 3 r…"]⟩,
  ⟨"196", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"197", "Health P…", false, []⟩,
  ⟨"198", "Establis…", false, []⟩,
  ⟨"199", "Health P…", false, []⟩,
  ⟨"2", "Universa…", false, []⟩,
  ⟨"20", "Loading …", false, []⟩,
  ⟨"200", "Parking …", false, []⟩,
  ⟨"201", "Health P…", false, []⟩,
  ⟨"202", "Further …", false, []⟩,
  ⟨"203", "Justice …", false, []⟩,
  ⟨"204", "Trunk Ro…", false, []⟩,
  ⟨"205", "River Si…", false, []⟩,
  ⟨"206", "River Er…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

