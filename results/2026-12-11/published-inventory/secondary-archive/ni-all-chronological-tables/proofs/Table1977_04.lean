import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"281", "Rate Reb…", true, ["- rev. 197…"]⟩,
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "Administ…", false, []⟩,
  ⟨"284", "Medicine…", false, []⟩,
  ⟨"285", "County C…", false, []⟩,
  ⟨"286", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Superann…", false, ["Arts. 2,…"]⟩,
  ⟨"29", "Teachers…", false, []⟩,
  ⟨"290", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"291", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"292", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"293", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"294", "Redundan…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Seeds Ac…", false, []⟩,
  ⟨"296", "Compensa…", false, []⟩,
  ⟨"297", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"298", "Local", true, []⟩,
  ⟨"299", "Local", true, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Housing …", false, []⟩,
  ⟨"300", "Local", true, []⟩,
  ⟨"301", "Electric…", true, ["- rev. SI …"]⟩,
  ⟨"302", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"303", "Industri…", false, []⟩,
  ⟨"304", "Industri…", false, []⟩,
  ⟨"305", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"306", "Social S…", false, []⟩,
  ⟨"307", "Social S…", false, []⟩,
  ⟨"308", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"309", "Legal Ai…", false, []⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"310", "Passenge…", true, ["- rev. 197…"]⟩,
  ⟨"311", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"312", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"313", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Occupati…", false, []⟩,
  ⟨"315", "Agricult…", false, []⟩,
  ⟨"316", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"317", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"319", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"320", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"321", "Ulster S…", false, []⟩,
  ⟨"322", "Northern…", true, ["- expired"]⟩,
  ⟨"323", "Rabies (…", true, ["- rev. SI …"]⟩,
  ⟨"324", "County C…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["281", "283", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "30", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "320", "321", "323", "324"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
