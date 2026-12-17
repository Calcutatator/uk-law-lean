import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"377", "Food (Pe…", true, ["- rev. 200…"]⟩,
  ⟨"378", "Educatio…", false, []⟩,
  ⟨"379", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"38", "Public S…", false, []⟩,
  ⟨"380", "Welfare …", false, []⟩,
  ⟨"381", "Time Off…", false, []⟩,
  ⟨"382", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"383", "Honey Re…", true, ["- rev. 201…"]⟩,
  ⟨"384", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"385", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"387", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"388", "Social S…", false, []⟩,
  ⟨"389", "Social F…", false, []⟩,
  ⟨"39", "Motor Ve…", false, []⟩,
  ⟨"390", "Waste In…", true, ["- rev. 201…"]⟩,
  ⟨"391", "Edenderr…", false, []⟩,
  ⟨"392", "Milewate…", false, []⟩,
  ⟨"393", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"394", "Pre-Sent…", false, []⟩,
  ⟨"395", "Air Rout…", false, []⟩,
  ⟨"396", "Social S…", false, []⟩,
  ⟨"397", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"399", "Police S…", false, []⟩,
  ⟨"4", "Companie…", false, []⟩,
  ⟨"40", "Public S…", false, []⟩,
  ⟨"400", "Commissi…", false, []⟩,
  ⟨"401", "Diseases…", false, []⟩,
  ⟨"402", "Allocati…", false, ["- rev. wit…"]⟩,
  ⟨"403", "Homeless…", false, ["- rev. wit…"]⟩,
  ⟨"404", "Controll…", false, []⟩,
  ⟨"405", "Social S…", false, ["Appl. Wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"406", "Food (St…", false, []⟩,
  ⟨"407", "Roads (S…", false, ["Art. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"408", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Injuncti…", false, []⟩,
  ⟨"41", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Introduc…", false, []⟩,
  ⟨"411", "Secure T…", true, ["- rev. 201…"]⟩,
  ⟨"412", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"413", "Income S…", false, []⟩,
  ⟨"414", "Laganvie…", false, []⟩,
  ⟨"415", "Notifica…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "39", "390", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "408", "409", "41", "410", "411", "412", "413", "415"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
