import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"281", "Social S…", false, []⟩,
  ⟨"282", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"283", "Health P…", false, []⟩,
  ⟨"284", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"285", "Employme…", false, []⟩,
  ⟨"286", "Provisio…", false, []⟩,
  ⟨"287", "Social S…", false, []⟩,
  ⟨"288", "Jobseeke…", false, []⟩,
  ⟨"289", "Social S…", false, []⟩,
  ⟨"29", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"290", "Road Rac…", true, []⟩,
  ⟨"291", "Health P…", false, []⟩,
  ⟨"292", "Health P…", false, []⟩,
  ⟨"293", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"294", "Parking …", false, []⟩,
  ⟨"295", "Prohibit…", false, []⟩,
  ⟨"296", "Traffic …", false, []⟩,
  ⟨"297", "Female G…", false, []⟩,
  ⟨"298", "Occupati…", false, []⟩,
  ⟨"299", "General …", false, []⟩,
  ⟨"3", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"30", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"300", "Pension …", false, []⟩,
  ⟨"301", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"302", "Universa…", false, []⟩,
  ⟨"303", "Universa…", false, []⟩,
  ⟨"304", "Insolven…", true, ["- rev. 202…"]⟩,
  ⟨"305", "Taxis (T…", false, []⟩,
  ⟨"306", "Parking …", false, []⟩,
  ⟨"307", "Roads (S…", false, []⟩,
  ⟨"308", "Roads (S…", false, []⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Local Go…", false, []⟩,
  ⟨"310", "Rock fie…", false, []⟩,
  ⟨"311", "Magistra…", false, []⟩,
  ⟨"312", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"313", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"314", "Occupati…", false, []⟩,
  ⟨"315", "Health P…", false, []⟩,
  ⟨"316", "Health P…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
