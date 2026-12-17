import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"382", "Housing …", false, []⟩,
  ⟨"383", "Cereal S…", true, ["- rev. 201…"]⟩,
  ⟨"384", "Beet See…", true, ["- rev. 201…"]⟩,
  ⟨"385", "Fodder P…", true, ["- rev. 201…"]⟩,
  ⟨"386", "Oil and …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Vegetabl…", true, ["- rev. 201…"]⟩,
  ⟨"388", "Seeds (R…", true, ["- rev. 201…"]⟩,
  ⟨"389", "Misuse o…", false, []⟩,
  ⟨"39", "Safeguar…", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"390", "Misuse o…", false, ["Reg. 4 r…"]⟩,
  ⟨"391", "Police R…", false, []⟩,
  ⟨"392", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"393", "Police S…", false, []⟩,
  ⟨"394", "Health a…", false, ["Reg. 2 r…"]⟩,
  ⟨"395", "Local Co…", false, ["Regs. po…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Sch. 1 a…"]⟩,
  ⟨"396", "Dogs (Li…", false, []⟩,
  ⟨"397", "Misuse o…", false, []⟩,
  ⟨"398", "Food for…", false, ["Sch. am.…"]⟩,
  ⟨"399", "Planning…", false, ["Regs. re…"]⟩,
  ⟨"4", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"40", "Safeguar…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 10 …", "Sch. am.…"]⟩,
  ⟨"400", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"401", "Provisio…", false, []⟩,
  ⟨"402", "Insolven…", false, []⟩,
  ⟨"403", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"404", "Insolven…", false, []⟩,
  ⟨"405", "Fair Emp…", true, ["- rev. 201…"]⟩,
  ⟨"406", "T8 Moira…", false, []⟩,
  ⟨"407", "Food Sup…", false, []⟩,
  ⟨"408", "Occupati…", false, []⟩,
  ⟨"409", "Social S…", false, []⟩,
  ⟨"41", "Safeguar…", false, []⟩,
  ⟨"410", "Race Rel…", false, []⟩,
  ⟨"411", "Sheep an…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 7 a…", "Art. 27 …", "Art. 29 …", "Art. 36 …"]⟩,
  ⟨"412", "Gas (Sup…", false, []⟩,
  ⟨"413", "Private …", true, ["- rev. 201…"]⟩,
  ⟨"414", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"415", "Food Enz…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Food Add…", false, ["Regs. re…", "Reg. 2 a…", "Reg. 14 …", "Reg. 18 …", "Sch. 1 a…"]⟩,
  ⟨"417", "Food (Je…", true, ["- rev. 201…"]⟩,
  ⟨"418", "Income S…", false, []⟩
]
private def catalogueNumbers : List String := ["382", "383", "384", "385", "386", "387", "388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
