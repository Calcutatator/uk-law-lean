import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"422", "Road Tra…", false, []⟩,
  ⟨"423", "Educatio…", false, []⟩,
  ⟨"424", "Preventi…", false, []⟩,
  ⟨"425", "Grasslan…", true, ["- spent"]⟩,
  ⟨"426", "Restrict…", true, ["- spent"]⟩,
  ⟨"427", "Local", true, []⟩,
  ⟨"428", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"429", "Health a…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 s…"]⟩,
  ⟨"43", "Skimmed …", true, ["- rev. 199…"]⟩,
  ⟨"430", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"431", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"432", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"433", "Sea-Fish…", false, []⟩,
  ⟨"434", "Motor Ca…", true, ["- rev. 198…"]⟩,
  ⟨"435", "Queen's …", false, []⟩,
  ⟨"436", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"437", "Jurors' …", false, []⟩,
  ⟨"438", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"439", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Roads (R…", false, ["Art. 1 a…", "Art. 4 a…", "Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"440", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"441", "Emergenc…", false, ["- rev. wit…"]⟩,
  ⟨"45", "Grinding…", false, ["- rev. wit…"]⟩,
  ⟨"46", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Sex Disc…", false, []⟩,
  ⟨"49", "Rates (R…", true, ["- expired"]⟩,
  ⟨"5", "Ulster S…", false, []⟩,
  ⟨"50", "Ram Subs…", true, ["- spent"]⟩,
  ⟨"51", "Criminal…", false, []⟩,
  ⟨"52", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"58", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Sea-Fish…", true, ["- rev. 198…"]⟩,
  ⟨"60", "General …", true, ["- rev. 198…"]⟩,
  ⟨"61", "General …", true, ["- rev. 198…"]⟩,
  ⟨"62", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"63", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"64", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"66", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Social S…", true, ["- rev. SI …"]⟩
]
private def catalogueNumbers : List String := ["422", "423", "424", "425", "426", "428", "429", "43", "430", "431", "432", "433", "434", "435", "437", "44", "45", "46", "48", "49", "5", "50", "51", "52", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "69"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
