import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Road Tra…", true, ["- spent"]⟩,
  ⟨"270", "National…", true, ["- spent"]⟩,
  ⟨"271", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"272", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"273", "National…", true, ["- rev. 197…"]⟩,
  ⟨"274", "General …", true, ["- rev. SI …"]⟩,
  ⟨"275", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"276", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"277", "Diseases…", true, ["- rev. 197…"]⟩,
  ⟨"278", "Soft Dri…", true, ["- rev. 197…"]⟩,
  ⟨"279", "National…", true, ["- spent"]⟩,
  ⟨"28", "Reductio…", true, ["- spent"]⟩,
  ⟨"280", "Medicine…", false, []⟩,
  ⟨"281", "National…", true, ["- spent"]⟩,
  ⟨"282", "Hat, Cap…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Turkey S…", true, ["- spent"]⟩,
  ⟨"284", "Turkey B…", true, ["- spent"]⟩,
  ⟨"285", "Local", true, []⟩,
  ⟨"286", "Legal Ai…", false, []⟩,
  ⟨"287", "Solicito…", true, ["- spent"]⟩,
  ⟨"288", "Agricult…", false, []⟩,
  ⟨"289", "Diseases…", false, []⟩,
  ⟨"29", "Family P…", false, []⟩,
  ⟨"290", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Census o…", true, ["- rev. 197…"]⟩,
  ⟨"292", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"293", "Local", true, []⟩,
  ⟨"294", "Erection…", true, ["- spent"]⟩,
  ⟨"295", "National…", true, ["- spent"]⟩,
  ⟨"296", "Road Fre…", false, ["Am.- 198…"]⟩,
  ⟨"297", "Northern…", true, ["- expired"]⟩,
  ⟨"298", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"299", "Nurses a…", true, ["- spent"]⟩,
  ⟨"3", "Transpor…", true, ["- spent"]⟩,
  ⟨"30", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"300", "Poultry …", false, []⟩,
  ⟨"301", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"302", "Legislat…", true, ["- spent"]⟩,
  ⟨"303", "Local", true, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Local", true, []⟩,
  ⟨"306", "Poultry …", false, []⟩,
  ⟨"307", "Poultry …", false, []⟩,
  ⟨"308", "Accredit…", true, ["- spent"]⟩,
  ⟨"309", "Roads (T…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "306", "307", "308", "309"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .local, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .expired] := by decide +kernel
