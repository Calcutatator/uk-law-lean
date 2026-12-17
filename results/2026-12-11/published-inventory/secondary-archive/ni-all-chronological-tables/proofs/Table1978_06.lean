import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"364", "Local", true, []⟩,
  ⟨"365", "Chronica…", false, []⟩,
  ⟨"366", "Milk Mar…", false, []⟩,
  ⟨"367", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Transpla…", true, ["- rev. 198…"]⟩,
  ⟨"369", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Medicine…", false, []⟩,
  ⟨"370", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"372", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"373", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"374", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"376", "Magistra…", false, ["Sch. am …", "Rule 2 a…", "Rule 9 r…", "Rules 11…"]⟩,
  ⟨"377", "Family L…", false, []⟩,
  ⟨"378", "County C…", false, ["Am. - 19…", "Am. with…", "Form Nos…"]⟩,
  ⟨"379", "Blood Te…", false, ["Am.- 198…", "Reg. 2 a…", "Reg. 2 c…", "Reg. 3 -…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 13 …", "Sch. 1 a…", "Sch. 1 F…", "Sch. 2 r…"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"380", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"381", "Local", true, []⟩,
  ⟨"382", "Local", true, []⟩,
  ⟨"383", "Local", true, []⟩,
  ⟨"384", "Health a…", false, []⟩,
  ⟨"385", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"386", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"387", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"388", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"389", "Medicine…", false, []⟩,
  ⟨"39", "County C…", false, []⟩,
  ⟨"390", "Medicine…", false, []⟩,
  ⟨"391", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"392", "Local", true, []⟩,
  ⟨"393", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"395", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"396", "Matrimon…", false, []⟩,
  ⟨"397", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"398", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"4", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"40", "Registra…", true, ["- rev. 198…"]⟩,
  ⟨"400", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"401", "Social S…", false, ["Am. - 19…", "Reg. 1 a…", "Reg. 2 r…", "Reg. 5A …", "Sch. 1 r…", "Sch. 1 a…", "Sch. 3 r…", "Sch. 3 a…"]⟩,
  ⟨"402", "Medicine…", false, []⟩,
  ⟨"403", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"404", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"405", "Lough Er…", true, ["- rev. 198…"]⟩,
  ⟨"406", "Industri…", false, []⟩,
  ⟨"407", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"408", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Suppleme…", true, ["- spent"]⟩,
  ⟨"43", "Lough Er…", false, ["Am. - 19…", "Bye-law …", "Bye-laws…", "Bye-Law …", "Sch. A F…", "Sch. B s…"]⟩
]
private def catalogueNumbers : List String := ["365", "366", "367", "368", "369", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "380", "384", "385", "386", "387", "39", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "403", "404", "405", "406", "407", "41", "42", "43"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel
