import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"420", "Occupati…", false, []⟩,
  ⟨"421", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"422", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"423", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"424", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Street W…", false, ["Regs. 1,…"]⟩,
  ⟨"426", "Appointm…", false, []⟩,
  ⟨"427", "Mental H…", false, []⟩,
  ⟨"428", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"43", "Route B1…", false, []⟩,
  ⟨"430", "Control …", false, []⟩,
  ⟨"431", "Route C5…", false, []⟩,
  ⟨"432", "Route C5…", false, []⟩,
  ⟨"433", "Quay Gat…", false, []⟩,
  ⟨"434", "Route U1…", false, []⟩,
  ⟨"435", "Edenavey…", false, []⟩,
  ⟨"436", "The Prom…", false, []⟩,
  ⟨"437", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"438", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"439", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"44", "Ballykee…", false, []⟩,
  ⟨"440", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"441", "Electric…", false, []⟩,
  ⟨"442", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"443", "Meters (…", false, ["Reg. 2 a…", "Reg. 5 a…"]⟩,
  ⟨"444", "Meters (…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 8 a…"]⟩,
  ⟨"445", "Racecour…", false, []⟩,
  ⟨"446", "Drainage…", true, ["- rev. 200…"]⟩,
  ⟨"447", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"448", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"449", "Pre-Scho…", false, ["- rev. wit…"]⟩,
  ⟨"45", "Products…", true, ["- rev. 201…"]⟩,
  ⟨"450", "Roads (S…", false, ["Art. 3 r…", "Sch. 2 r…"]⟩,
  ⟨"451", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"452", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"453", "Building…", true, ["- rev. 200…"]⟩,
  ⟨"454", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"455", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"456", "Educatio…", false, []⟩,
  ⟨"457", "Educatio…", false, []⟩,
  ⟨"458", "Route C9…", false, []⟩,
  ⟨"459", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Conserva…", false, []⟩,
  ⟨"460", "Educatio…", false, []⟩,
  ⟨"461", "Proceeds…", false, []⟩,
  ⟨"462", "Proceeds…", false, []⟩,
  ⟨"463", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Offshore…", false, ["Reg. 2 r…"]⟩,
  ⟨"48", "Measurin…", false, ["Reg. 3 r…", "Reg. 13 …", "Reg. 16 …", "Sch. 2 a…"]⟩,
  ⟨"49", "Route U7…", false, []⟩,
  ⟨"5", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"50", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Educatio…", false, []⟩,
  ⟨"52", "Guarante…", false, []⟩,
  ⟨"53", "Industri…", false, []⟩,
  ⟨"54", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"55", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Gaming (…", false, ["Art. 2 r…", "Art. 3 r…"]⟩
]
private def catalogueNumbers : List String := ["420", "421", "422", "424", "425", "426", "427", "428", "437", "438", "439", "440", "441", "442", "443", "444", "446", "447", "448", "449", "45", "451", "453", "455", "456", "457", "459", "46", "460", "461", "462", "47", "48", "50", "51", "52", "53", "54", "55", "56"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
