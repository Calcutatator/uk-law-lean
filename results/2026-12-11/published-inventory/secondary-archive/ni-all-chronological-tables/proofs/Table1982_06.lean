import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"375", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"376", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"377", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"378", "Social S…", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"379", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"38", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"380", "Building…", false, []⟩,
  ⟨"381", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"382", "Road Tra…", false, []⟩,
  ⟨"383", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Ulster S…", false, []⟩,
  ⟨"385", "Local", true, []⟩,
  ⟨"386", "Poultry …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"388", "Enterpri…", false, []⟩,
  ⟨"389", "Traffic …", false, []⟩,
  ⟨"39", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"390", "Local", true, []⟩,
  ⟨"391", "One-Way …", false, []⟩,
  ⟨"392", "Building…", false, ["Reg. 2 a…", "Reg. 6A …", "Paras. 1…", "Sch. am.…"]⟩,
  ⟨"393", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Police C…", false, []⟩,
  ⟨"395", "Transpla…", false, []⟩,
  ⟨"396", "Probatio…", false, []⟩,
  ⟨"397", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"398", "Food Lab…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Educatio…", false, []⟩,
  ⟨"4", "Paper Bo…", true, ["- rev. w.e…"]⟩,
  ⟨"40", "Medicine…", false, []⟩,
  ⟨"400", "Family I…", false, []⟩,
  ⟨"401", "Communit…", true, ["- rev. SI …"]⟩,
  ⟨"402", "Local", true, []⟩,
  ⟨"403", "Northern…", false, []⟩,
  ⟨"404", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"405", "Forfeitu…", false, []⟩,
  ⟨"406", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"407", "Limitati…", true, ["- spent"]⟩,
  ⟨"408", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"409", "Local", true, []⟩,
  ⟨"41", "Medicine…", false, []⟩,
  ⟨"410", "Roads (S…", true, ["- rev. 198…"]⟩,
  ⟨"411", "Local", true, []⟩,
  ⟨"412", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"413", "Social S…", false, []⟩,
  ⟨"414", "Industri…", false, []⟩,
  ⟨"415", "Local", true, []⟩,
  ⟨"416", "Roads (S…", false, []⟩,
  ⟨"417", "Local", true, []⟩,
  ⟨"418", "Firemen'…", false, []⟩,
  ⟨"419", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"420", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Companie…", false, []⟩
]
private def catalogueNumbers : List String := ["375", "376", "377", "378", "379", "380", "381", "382", "383", "384", "386", "387", "388", "389", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "400", "401", "403", "405", "406", "407", "408", "410", "412", "413", "414", "416", "418", "419", "42", "421"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
