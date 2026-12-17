import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"420", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"421", "Traffic …", false, []⟩,
  ⟨"422", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"423", "Employme…", false, []⟩,
  ⟨"424", "Energy (…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Manufact…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 24A…", "Reg. 26 …", "Sch. 2 h…", "Sch. 2 a…", "Sch. 4 s…", "Sch. 5 a…", "Sch. 7 a…"]⟩,
  ⟨"426", "Gilford …", false, []⟩,
  ⟨"427", "Feedings…", true, ["- rev. 201…"]⟩,
  ⟨"428", "Private …", false, []⟩,
  ⟨"429", "Agricult…", false, []⟩,
  ⟨"43", "Foot-and…", false, ["Reg. 2 a…", "Reg. 9 a…", "Reg. 27 …", "Reg. 36 …", "Sch. am.…"]⟩,
  ⟨"430", "Medicine…", false, []⟩,
  ⟨"431", "Medicine…", false, []⟩,
  ⟨"432", "Penalty …", false, []⟩,
  ⟨"433", "Contract…", false, []⟩,
  ⟨"434", "One-Way …", false, []⟩,
  ⟨"435", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"436", "Social S…", false, []⟩,
  ⟨"437", "Food Ben…", false, []⟩,
  ⟨"438", "Companie…", false, []⟩,
  ⟨"439", "Equality…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 16 …", "Reg. 29 …", "Reg. 52 …"]⟩,
  ⟨"44", "Misuse o…", false, []⟩,
  ⟨"440", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"441", "Teachers…", false, []⟩,
  ⟨"442", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"443", "Rice Pro…", true, ["- rev. 200…"]⟩,
  ⟨"444", "Pensions…", false, []⟩,
  ⟨"445", "Trunk Ro…", false, []⟩,
  ⟨"446", "Trunk Ro…", false, []⟩,
  ⟨"447", "Trunk Ro…", false, []⟩,
  ⟨"448", "Trunk Ro…", false, []⟩,
  ⟨"449", "Housing …", false, []⟩,
  ⟨"45", "Pensions…", false, []⟩,
  ⟨"450", "Motor Ha…", true, ["- rev. 200…"]⟩,
  ⟨"451", "Criminal…", false, []⟩,
  ⟨"452", "Housing …", false, []⟩,
  ⟨"453", "Employme…", false, []⟩,
  ⟨"454", "Meat (Of…", true, ["- rev. 200…"]⟩,
  ⟨"455", "Student …", true, ["- rev. 200…"]⟩,
  ⟨"456", "Route A8…", false, []⟩,
  ⟨"457", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"458", "Public I…", false, []⟩,
  ⟨"459", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"46", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"460", "Pensions…", false, []⟩,
  ⟨"461", "Insolven…", false, []⟩,
  ⟨"462", "Housing …", false, ["Reg. 2 r…"]⟩,
  ⟨"463", "Housing …", false, []⟩,
  ⟨"464", "Rates (A…", false, []⟩,
  ⟨"465", "Killylis…", false, []⟩,
  ⟨"466", "Equality…", false, []⟩
]
private def catalogueNumbers : List String := ["420", "421", "422", "423", "424", "425", "427", "428", "429", "43", "432", "433", "435", "436", "437", "438", "439", "44", "440", "441", "442", "443", "444", "449", "45", "450", "451", "452", "453", "454", "455", "458", "459", "46", "460", "461", "462", "463", "464", "466"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
