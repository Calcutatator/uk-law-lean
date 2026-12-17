import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"206", "River Er…", false, []⟩,
  ⟨"207", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
