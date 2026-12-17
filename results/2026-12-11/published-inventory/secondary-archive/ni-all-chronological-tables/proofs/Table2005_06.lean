import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"379", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"38", "Renewabl…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"381", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 5 m…", "Reg. 7 a…", "Reg. 8A …", "Reg. 8 a…", "Reg. 11 …"]⟩,
  ⟨"382", "Criminal…", false, []⟩,
  ⟨"383", "Age-Rela…", false, ["Appl. wi…"]⟩,
  ⟨"384", "Educatio…", false, ["Regs. 5 …"]⟩,
  ⟨"385", "Honey (A…", true, ["- rev. 201…"]⟩,
  ⟨"386", "Travelli…", false, []⟩,
  ⟨"387", "Occupati…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 3 r…", "Reg. 6 r…"]⟩,
  ⟨"388", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"389", "Carlisle…", false, []⟩,
  ⟨"39", "Road Rac…", true, []⟩,
  ⟨"390", "Back Str…", false, []⟩,
  ⟨"391", "Justice …", false, []⟩,
  ⟨"392", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"393", "Social S…", false, []⟩,
  ⟨"394", "Employme…", false, []⟩,
  ⟨"395", "Conduct …", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 32 …", "Sch. 3 a…"]⟩,
  ⟨"396", "Food Lab…", true, ["- rev. 200…"]⟩,
  ⟨"397", "Control …", false, []⟩,
  ⟨"398", "Bankrupt…", false, ["Rule 2 a…"]⟩,
  ⟨"399", "Insurers…", false, ["Rule 2 a…", "Rule 5 a…", "Rule 16 …", "Sch. 2 a…"]⟩,
  ⟨"4", "Firearms…", false, []⟩,
  ⟨"40", "Seeds (F…", false, []⟩,
  ⟨"400", "Foyle Ar…", false, []⟩,
  ⟨"401", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"402", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"403", "Motor Ve…", false, []⟩,
  ⟨"404", "Motor Ve…", false, []⟩,
  ⟨"405", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Goods Ve…", false, []⟩,
  ⟨"407", "Farm Nut…", false, []⟩,
  ⟨"408", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"409", "Motor Ve…", false, []⟩,
  ⟨"41", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Loading …", false, []⟩,
  ⟨"411", "Pensions…", false, []⟩,
  ⟨"412", "Occupati…", false, ["Reg. 1 a…", "Reg. 1A …"]⟩,
  ⟨"413", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"414", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"415", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"417", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"418", "Prohibit…", false, []⟩,
  ⟨"419", "Registra…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 s…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"42", "Loading …", false, []⟩,
  ⟨"420", "Lay Visi…", false, []⟩,
  ⟨"421", "Occupati…", false, ["Reg. 2 r…", "Reg. 4 a…"]⟩,
  ⟨"422", "Control …", false, []⟩,
  ⟨"423", "Cloneen …", false, []⟩,
  ⟨"424", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩
]
private def catalogueNumbers : List String := ["379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "411", "412", "413", "414", "415", "419", "420", "421", "424"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
