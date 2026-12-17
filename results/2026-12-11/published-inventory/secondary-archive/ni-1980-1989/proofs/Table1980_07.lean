import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"425", "Local", true, []⟩,
  ⟨"426", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Child Be…", false, []⟩,
  ⟨"428", "Motor Cy…", true, ["- rev. 198…"]⟩,
  ⟨"429", "Remand (…", false, []⟩,
  ⟨"43", "Firearms…", true, ["- rev. SI …"]⟩,
  ⟨"430", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"431", "One-Way …", false, ["Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"432", "Local", true, []⟩,
  ⟨"433", "Rules of…", false, []⟩,
  ⟨"434", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"435", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"436", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Commissi…", false, ["- rev. wit…"]⟩,
  ⟨"438", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"439", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"440", "Census (…", true, ["- rev. 199…"]⟩,
  ⟨"441", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"442", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"443", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"444", "Coroners…", false, []⟩,
  ⟨"445", "Motor Cy…", true, ["- rev. 198…"]⟩,
  ⟨"446", "Medicine…", false, []⟩,
  ⟨"447", "Chrysant…", true, ["- expired"]⟩,
  ⟨"448", "Remand (…", false, []⟩,
  ⟨"449", "Prohibit…", false, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"450", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"451", "Social S…", false, []⟩,
  ⟨"452", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"453", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"454", "Sea Fish…", false, ["Am. - 19…"]⟩,
  ⟨"455", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"456", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"457", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"458", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"459", "Nurses (…", false, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"460", "Nurses (…", false, []⟩,
  ⟨"461", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"462", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"463", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"464", "Medicine…", true, ["- spent"]⟩,
  ⟨"465", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"466", "Medicine…", false, []⟩,
  ⟨"467", "Medicine…", false, ["Art. 8 i…"]⟩,
  ⟨"468", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"469", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Birds of…", false, []⟩,
  ⟨"49", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"5", "Warble F…", false, []⟩
]
private def catalogueNumbers : List String := ["426", "427", "428", "429", "43", "430", "431", "433", "434", "435", "436", "437", "438", "439", "440", "442", "443", "444", "445", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "465", "48", "49", "5"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
