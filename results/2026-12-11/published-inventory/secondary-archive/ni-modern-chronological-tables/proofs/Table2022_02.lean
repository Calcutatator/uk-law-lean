import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"206", "Roads (S…", false, []⟩,
  ⟨"207", "Parking …", false, []⟩,
  ⟨"208", "Occupati…", false, []⟩
]
private def catalogueNumbers : List String := ["172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "204", "205", "206", "207", "208"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
