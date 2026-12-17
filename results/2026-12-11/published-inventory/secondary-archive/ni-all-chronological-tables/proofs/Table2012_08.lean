import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"388", "Commissi…", false, []⟩,
  ⟨"389", "Health (…", false, []⟩,
  ⟨"39", "Dog Cont…", false, []⟩,
  ⟨"390", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"391", "Legal Ai…", false, []⟩,
  ⟨"392", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"393", "Superann…", false, []⟩,
  ⟨"394", "Social S…", false, []⟩,
  ⟨"395", "Firearms…", false, []⟩,
  ⟨"396", "Renewabl…", false, ["Reg. 3 a…", "Reg. 5 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 16 …", "Reg. 22 …", "Reg. 23 …", "Reg. 23A…", "Reg. 23B…", "Reg. 24A…", "Reg. 25 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38A…", "Reg. 42 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3A …", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 i…"]⟩,
  ⟨"397", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"398", "Educatio…", false, []⟩,
  ⟨"399", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"4", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"40", "Social S…", false, []⟩,
  ⟨"400", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"401", "Mental H…", false, []⟩,
  ⟨"402", "County C…", false, []⟩,
  ⟨"403", "Mental H…", true, ["- rev. 201…"]⟩,
  ⟨"404", "Parking …", false, ["Art. 4 a…", "Art. 10 …", "Art. 12 …"]⟩,
  ⟨"405", "Licensin…", false, []⟩,
  ⟨"406", "Civil Re…", false, []⟩,
  ⟨"407", "Juries (…", false, []⟩,
  ⟨"408", "Civil Re…", false, ["Regs. mo…", "Reg. 11 …", "Reg. 12 …", "Reg. 16 …", "Reg. 20 …", "Reg. 24 …", "Reg. 25 …", "Reg. 31 …", "Reg. 35 …", "Reg. 37 …", "Sch. 1 a…"]⟩,
  ⟨"409", "Off-Stre…", false, []⟩,
  ⟨"41", "Sunbeds …", false, []⟩,
  ⟨"410", "Roads (S…", false, []⟩,
  ⟨"411", "Control …", false, []⟩,
  ⟨"412", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"413", "Internat…", false, ["Regs. ap…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 8 a…", "Schs. 1,…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"414", "Magistra…", false, []⟩,
  ⟨"415", "Magistra…", false, []⟩,
  ⟨"416", "Cattle I…", false, []⟩,
  ⟨"417", "Local Go…", false, []⟩,
  ⟨"418", "Cycle Ro…", false, []⟩,
  ⟨"419", "Legal Ad…", false, []⟩,
  ⟨"42", "Health a…", false, []⟩,
  ⟨"420", "Licensin…", false, []⟩,
  ⟨"421", "Local Go…", false, []⟩,
  ⟨"422", "Local Go…", false, ["Art. 1 a…", "Art. 7 s…"]⟩
]
private def catalogueNumbers : List String := ["388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "42", "420", "421", "422"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
