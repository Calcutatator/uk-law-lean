import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"282", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"283", "Packagin…", true, ["- rev. 198…"]⟩,
  ⟨"284", "Employme…", false, []⟩,
  ⟨"285", "Material…", true, ["- rev. 198…"]⟩,
  ⟨"286", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Local", true, []⟩,
  ⟨"288", "Sea-Fish…", true, ["- spent"]⟩,
  ⟨"289", "Industri…", false, []⟩,
  ⟨"29", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"290", "Industri…", false, []⟩,
  ⟨"291", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"292", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"293", "Pig Prod…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Industri…", false, []⟩,
  ⟨"297", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"298", "Sugar Co…", true, ["- rev. by …"]⟩,
  ⟨"299", "Homes In…", false, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"300", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"301", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Ulster S…", false, []⟩,
  ⟨"303", "Not prin…", true, []⟩,
  ⟨"304", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Food Lab…", true, ["- rev. 198…"]⟩,
  ⟨"306", "Not prin…", true, []⟩,
  ⟨"307", "Pensions…", false, []⟩,
  ⟨"308", "Welfare …", false, ["Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"309", "Belfast …", false, []⟩,
  ⟨"31", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"310", "Ulster S…", false, []⟩,
  ⟨"311", "Sheep Sc…", false, []⟩,
  ⟨"312", "Electric…", false, []⟩,
  ⟨"313", "Local", true, []⟩,
  ⟨"314", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"315", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"317", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"319", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"320", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Royal Ul…", false, []⟩,
  ⟨"322", "Ulster S…", false, []⟩
]
private def catalogueNumbers : List String := ["282", "283", "284", "285", "286", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "30", "300", "302", "304", "305", "307", "308", "309", "31", "310", "311", "312", "314", "315", "316", "317", "318", "319", "32", "320", "321", "322"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
