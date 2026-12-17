import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"415", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"416", "Motor Ve…", false, []⟩,
  ⟨"417", "Temporar…", true, []⟩,
  ⟨"418", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"419", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Erskine …", false, []⟩,
  ⟨"420", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"421", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Friendly…", true, ["- rev. 199…"]⟩,
  ⟨"423", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"424", "Temporar…", true, []⟩,
  ⟨"425", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"426", "One-Way …", false, []⟩,
  ⟨"427", "Temporar…", true, []⟩,
  ⟨"428", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"429", "Disabili…", false, []⟩,
  ⟨"43", "Shuttle …", false, []⟩,
  ⟨"430", "Disabili…", false, []⟩,
  ⟨"431", "Route C …", false, []⟩,
  ⟨"432", "Back Str…", false, []⟩,
  ⟨"433", "Malvern …", false, []⟩,
  ⟨"434", "Medicine…", false, []⟩,
  ⟨"435", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"436", "Distille…", false, []⟩,
  ⟨"437", "Control …", false, []⟩,
  ⟨"438", "Companie…", false, []⟩,
  ⟨"439", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Educatio…", false, []⟩,
  ⟨"440", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"441", "Everslei…", false, []⟩,
  ⟨"442", "Santiago…", false, []⟩,
  ⟨"443", "Financia…", false, ["Appl. wi…", "Regs. 14…"]⟩,
  ⟨"444", "One-Way …", false, []⟩,
  ⟨"445", "Public S…", false, []⟩,
  ⟨"446", "Fire Cer…", false, ["Reg. 2 a…", "Reg. 3A …", "Regs. 4 …", "Regs. 12…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"447", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"448", "Ardcarn …", false, []⟩,
  ⟨"449", "Large Co…", false, []⟩,
  ⟨"45", "Register…", false, []⟩,
  ⟨"450", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"451", "Regulati…", false, ["Art. 5 r…"]⟩,
  ⟨"452", "Private …", false, []⟩,
  ⟨"453", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"454", "Motor Ve…", false, ["Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 14 …", "Sch. Pt.…"]⟩,
  ⟨"455", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"456", "Diseases…", false, []⟩,
  ⟨"457", "Departme…", false, []⟩,
  ⟨"458", "Risk of …", false, ["Excl. - …"]⟩,
  ⟨"459", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"46", "Income S…", false, ["Regs. 2,…", "Reg. 12 …"]⟩,
  ⟨"460", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"461", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"462", "Occupati…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["415", "416", "418", "419", "420", "421", "422", "423", "425", "426", "428", "429", "430", "435", "437", "438", "439", "44", "440", "443", "444", "445", "446", "447", "449", "45", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "46", "460", "461", "462"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
