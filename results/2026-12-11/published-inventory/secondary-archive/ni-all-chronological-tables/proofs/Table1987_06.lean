import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"377", "Old Rout…", false, []⟩,
  ⟨"378", "Administ…", false, []⟩,
  ⟨"379", "Royal Ul…", false, []⟩,
  ⟨"38", "Food (Re…", false, ["Sch. 1 r…"]⟩,
  ⟨"380", "Ulster S…", false, []⟩,
  ⟨"381", "Pig Impr…", true, ["- rev. 199…"]⟩,
  ⟨"382", "Industri…", false, []⟩,
  ⟨"383", "European…", false, ["Reg. 3 a…", "Regs. 10…", "Reg. 14 …", "Sch. 1A …"]⟩,
  ⟨"384", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"385", "Teachers…", false, ["Regs. 3,…"]⟩,
  ⟨"386", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Social S…", false, []⟩,
  ⟨"388", "Traffic …", false, []⟩,
  ⟨"389", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"39", "Old Rout…", false, []⟩,
  ⟨"390", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"391", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"392", "Jonesbor…", false, []⟩,
  ⟨"393", "Rehabili…", false, []⟩,
  ⟨"394", "Industri…", false, []⟩,
  ⟨"395", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"396", "Bookmaki…", false, []⟩,
  ⟨"397", "Gaming (…", true, ["- rev. 198…"]⟩,
  ⟨"398", "Gaming (…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"4", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"400", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"401", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"402", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"403", "Canada G…", false, []⟩,
  ⟨"404", "Social S…", false, []⟩,
  ⟨"405", "Upper Me…", false, []⟩,
  ⟨"406", "Former B…", false, []⟩,
  ⟨"407", "Eggs (Ma…", true, ["- rev. 199…"]⟩,
  ⟨"408", "Cinemato…", true, ["- rev. 199…"]⟩,
  ⟨"409", "Export o…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"410", "On-Stree…", false, ["Art. 15 …", "Bye-laws…", "Bye-law …", "Sch. am.…", "Sch. 1 a…", "Sch. 4 a…"]⟩,
  ⟨"411", "Control …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"412", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"413", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"414", "Control …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 8 a…"]⟩,
  ⟨"415", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"416", "One-Way …", false, []⟩
]
private def catalogueNumbers : List String := ["378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "390", "391", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
