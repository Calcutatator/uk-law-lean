import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"376", "Drainage…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Dogs (Mu…", true, ["- rev. 199…"]⟩,
  ⟨"378", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Occupati…", false, ["Regs. 1 …", "Reg. 3 a…", "Reg. 7 a…", "Reg. 8 r…", "Regs. 9 …", "Reg. 12A…"]⟩,
  ⟨"380", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"381", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"382", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Insolven…", false, ["Appl. wi…", "Art. 4 s…"]⟩,
  ⟨"385", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Insolven…", false, ["Art. 2A …", "Art. 3 a…", "Art. 4 i…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"387", "Preferen…", false, []⟩,
  ⟨"388", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"389", "Emergenc…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Contract…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8.a…", "Reg. 9 a…"]⟩,
  ⟨"390", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Educatio…", false, ["Art. 3 r…"]⟩,
  ⟨"392", "Primary …", true, ["- rev. 199…"]⟩,
  ⟨"393", "Back Str…", false, []⟩,
  ⟨"394", "Route B3…", false, []⟩,
  ⟨"395", "One-Way …", false, []⟩,
  ⟨"396", "Temporar…", true, []⟩,
  ⟨"397", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Companie…", false, []⟩,
  ⟨"399", "Companie…", false, ["Reg. 2 a…", "Reg. 5 a…", "Sch. 3 a…"]⟩,
  ⟨"4", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"40", "Departme…", true, ["- rev. 199…"]⟩,
  ⟨"400", "Temporar…", true, []⟩,
  ⟨"401", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"402", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"403", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"404", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"405", "Temporar…", false, []⟩,
  ⟨"406", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"407", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"408", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Northern…", false, []⟩,
  ⟨"410", "Companie…", false, []⟩,
  ⟨"411", "Insolven…", false, []⟩,
  ⟨"412", "Companie…", false, ["Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"413", "Companie…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "39", "390", "391", "392", "395", "397", "398", "399", "4", "40", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
