import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"427", "Student …", false, ["- rev. wit…"]⟩,
  ⟨"428", "General …", true, ["- rev. 199…"]⟩,
  ⟨"429", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"43", "Road Rac…", true, []⟩,
  ⟨"430", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Nursing …", false, []⟩,
  ⟨"432", "Former W…", false, []⟩,
  ⟨"433", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"434", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"435", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"436", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"438", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"439", "General …", true, ["- rev. 199…"]⟩,
  ⟨"44", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"440", "Food Lab…", true, ["- rev. 199…"]⟩,
  ⟨"441", "Emergenc…", true, ["- rev. 199…"]⟩,
  ⟨"442", "Housing …", false, []⟩,
  ⟨"443", "Trunk Ro…", false, []⟩,
  ⟨"444", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"445", "Workmens…", false, ["Reg. 2 r…", "Sch. rev…"]⟩,
  ⟨"446", "Planning…", false, []⟩,
  ⟨"447", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"448", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"449", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"45", "Road Rac…", true, []⟩,
  ⟨"450", "Electric…", false, []⟩,
  ⟨"451", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"452", "Social S…", false, []⟩,
  ⟨"453", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"454", "Lagan We…", false, []⟩,
  ⟨"455", "Quick-Fr…", true, ["- rev. 200…"]⟩,
  ⟨"456", "Disabled…", false, []⟩,
  ⟨"457", "Foyle Ar…", false, []⟩,
  ⟨"458", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"459", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"46", "Road Rac…", true, []⟩,
  ⟨"47", "Register…", false, []⟩,
  ⟨"48", "Local Tr…", false, []⟩,
  ⟨"49", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"5", "Shipbuil…", true, ["- rev. 201…"]⟩,
  ⟨"50", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"51", "Social S…", false, ["Reg. 1 r…", "Reg. 2 s…"]⟩,
  ⟨"52", "Guarante…", false, []⟩,
  ⟨"53", "Road Rac…", true, []⟩,
  ⟨"54", "Road Rac…", true, []⟩,
  ⟨"55", "Home Pur…", false, []⟩,
  ⟨"56", "Former R…", false, []⟩,
  ⟨"57", "Route A4…", false, []⟩,
  ⟨"58", "Greenway…", false, []⟩,
  ⟨"59", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"6", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"60", "Road Rac…", true, []⟩,
  ⟨"61", "Emergenc…", true, ["- rev. 199…"]⟩,
  ⟨"62", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"63", "Educatio…", false, []⟩
]
private def catalogueNumbers : List String := ["427", "428", "431", "433", "434", "435", "436", "437", "438", "439", "440", "441", "442", "444", "445", "446", "447", "448", "450", "452", "453", "454", "455", "456", "457", "458", "459", "47", "48", "49", "5", "50", "51", "52", "55", "59", "6", "61", "62", "63"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
