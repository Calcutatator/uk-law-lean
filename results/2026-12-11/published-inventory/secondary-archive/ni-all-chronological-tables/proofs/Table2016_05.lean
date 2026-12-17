import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"285", "Parking …", false, ["Art. 2 r…"]⟩,
  ⟨"286", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"287", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"288", "Parking …", false, []⟩,
  ⟨"289", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"29", "Misuse o…", false, []⟩,
  ⟨"290", "Road Rac…", true, []⟩,
  ⟨"291", "Donaghad…", false, []⟩,
  ⟨"292", "Parking …", false, []⟩,
  ⟨"293", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"294", "Licensin…", false, []⟩,
  ⟨"295", "Licensin…", false, []⟩,
  ⟨"296", "Licensin…", false, []⟩,
  ⟨"297", "Crown Co…", false, []⟩,
  ⟨"298", "Crown Co…", false, []⟩,
  ⟨"299", "Rules of…", false, []⟩,
  ⟨"3", "Parking …", false, []⟩,
  ⟨"30", "Disabled…", false, []⟩,
  ⟨"300", "County C…", false, []⟩,
  ⟨"301", "Family P…", false, []⟩,
  ⟨"302", "County C…", false, []⟩,
  ⟨"303", "Magistra…", false, []⟩,
  ⟨"304", "Magistra…", false, []⟩,
  ⟨"305", "Cycle Ro…", false, []⟩,
  ⟨"306", "Parking …", false, ["Art. 5 a…", "Art. 11 …", "Sch. 2 a…"]⟩,
  ⟨"307", "Taxi Bus…", false, ["Sch. am.…"]⟩,
  ⟨"308", "Control …", false, []⟩,
  ⟨"309", "Pollutio…", false, []⟩,
  ⟨"31", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"310", "Housing …", false, []⟩,
  ⟨"311", "Road Rac…", true, []⟩,
  ⟨"312", "Financia…", false, []⟩,
  ⟨"313", "Food Hyg…", false, []⟩,
  ⟨"314", "Food Hyg…", false, []⟩,
  ⟨"315", "Hybrid S…", false, []⟩,
  ⟨"316", "Employer…", false, []⟩,
  ⟨"317", "Justice …", false, []⟩,
  ⟨"318", "Gilpinst…", false, []⟩,
  ⟨"319", "Road Rac…", true, []⟩,
  ⟨"32", "Pension …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel
