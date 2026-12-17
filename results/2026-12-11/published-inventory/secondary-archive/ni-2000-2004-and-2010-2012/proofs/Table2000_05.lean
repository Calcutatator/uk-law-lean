import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"374", "Child Su…", false, ["Art. 2 r…"]⟩,
  ⟨"375", "Ionising…", false, ["Reg. 4 a…", "Reg. 6 a…", "Reg. 35 …", "Reg. 35A…", "Reg. 36 …", "Reg. 41 …", "Sch. 4 a…", "Sch. 10 …"]⟩,
  ⟨"376", "Fire Ser…", false, []⟩,
  ⟨"377", "Social S…", false, []⟩,
  ⟨"378", "Loading …", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"379", "Individu…", false, ["Reg. 4 a…"]⟩,
  ⟨"38", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Route B2…", false, []⟩,
  ⟨"382", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"383", "On-Stree…", false, ["Art. 1 a…", "Art. 2 a…", "Art. 4 a…", "Art. 6 s…", "Art. 10 …", "Art. 11 …", "Art. 12 …", "Art. 15 …", "Arts. 16…", "Art. 19 …", "Art. 20 …", "Sch. sub…", "Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"384", "Off-Stre…", false, ["Specifie…", "Art. 2 a…", "Art. 2 s…", "Art. 6A …", "Art. 8 s…", "Arts. 8A…", "Art. 9 s…", "Art. 10 …", "Art. 11 …", "Art, 11,…", "Art. 12 …", "Art. 13 …", "Art. 14 …", "Art. 19 …", "Art. 25 …", "Art. 28 …", "Pt. 4 re…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 s…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Schs. 3,…", "Sch. 4 a…", "Sch. 4 s…"]⟩,
  ⟨"385", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Northern…", true, ["- rev. 200…"]⟩,
  ⟨"387", "Criminal…", false, []⟩,
  ⟨"388", "Manageme…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 16A…", "Reg. 16 …", "Reg. 17A…", "Regs. 18…", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Reg. 27 …", "Sch. 1 a…", "Sch. 3 r…"]⟩,
  ⟨"389", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"39", "Inshore …", true, ["- rev. 200…"]⟩,
  ⟨"390", "Courses …", false, []⟩,
  ⟨"391", "Superann…", false, []⟩,
  ⟨"392", "Superann…", false, []⟩,
  ⟨"393", "Rules of…", false, []⟩,
  ⟨"394", "Control …", false, []⟩,
  ⟨"395", "Courses …", false, []⟩,
  ⟨"396", "Brantwoo…", false, []⟩,
  ⟨"397", "Route B0…", false, []⟩,
  ⟨"398", "Route U1…", false, []⟩,
  ⟨"399", "Police (…", false, []⟩,
  ⟨"4", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"40", "Food Pro…", false, []⟩,
  ⟨"400", "Trunk Ro…", false, []⟩,
  ⟨"401", "Bayhead …", false, []⟩,
  ⟨"402", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"403", "Trunk Ro…", false, []⟩,
  ⟨"404", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"405", "Petshops…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"406", "Child Su…", false, []⟩,
  ⟨"407", "Social S…", false, []⟩,
  ⟨"408", "New Valu…", false, []⟩,
  ⟨"409", "Prescrip…", false, []⟩,
  ⟨"41", "Rates (R…", false, []⟩,
  ⟨"410", "Prescrip…", false, []⟩,
  ⟨"411", "Medicine…", false, []⟩,
  ⟨"412", "Police (…", false, []⟩,
  ⟨"42", "Rules of…", false, []⟩,
  ⟨"43", "Local Go…", false, []⟩,
  ⟨"44", "Control …", false, ["Art. 8 r…"]⟩,
  ⟨"45", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Register…", false, []⟩,
  ⟨"47", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Employme…", false, []⟩,
  ⟨"50", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Optical …", false, ["Reg. 8 r…"]⟩
]
private def catalogueNumbers : List String := ["374", "375", "376", "377", "379", "38", "380", "382", "385", "386", "387", "388", "389", "39", "390", "391", "392", "393", "395", "399", "4", "40", "402", "403", "404", "405", "406", "407", "408", "41", "412", "42", "43", "46", "47", "48", "49", "5", "50", "51"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
