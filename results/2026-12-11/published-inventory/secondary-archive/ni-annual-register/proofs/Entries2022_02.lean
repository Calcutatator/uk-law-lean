import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Social S…", false, []⟩,
  ⟨"172", "Income-R…", false, []⟩,
  ⟨"173", "Pension …", false, []⟩,
  ⟨"174", "Provisio…", false, []⟩,
  ⟨"175", "Financia…", false, []⟩,
  ⟨"176", "Misuse o…", false, []⟩,
  ⟨"177", "Child Su…", false, []⟩,
  ⟨"178", "Child Su…", false, []⟩,
  ⟨"179", "Social F…", false, []⟩,
  ⟨"18", "Health P…", false, []⟩,
  ⟨"180", "Licensin…", false, []⟩,
  ⟨"181", "Public H…", false, []⟩,
  ⟨"182", "Social S…", false, []⟩,
  ⟨"183", "Further …", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Road Rac…", true, []⟩,
  ⟨"189", "Road Rac…", true, []⟩,
  ⟨"19", "Parking …", false, []⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"192", "Occupati…", false, []⟩,
  ⟨"193", "Direct P…", false, []⟩,
  ⟨"194", "Universa…", false, []⟩,
  ⟨"195", "Provisio…", false, []⟩,
  ⟨"196", "Health a…", false, []⟩,
  ⟨"197", "Pension …", false, []⟩,
  ⟨"198", "Road Rac…", true, []⟩,
  ⟨"199", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"2", "Insolven…", false, []⟩,
  ⟨"20", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"200", "Equine I…", false, []⟩,
  ⟨"201", "Educatio…", false, []⟩,
  ⟨"202", "Social S…", false, []⟩,
  ⟨"203", "Withdraw…", true, []⟩,
  ⟨"204", "Public S…", false, []⟩,
  ⟨"205", "Coronavi…", false, []⟩,
  ⟨"206", "Roads (S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

