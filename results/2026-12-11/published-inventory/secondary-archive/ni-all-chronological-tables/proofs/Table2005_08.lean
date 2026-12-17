import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"47", "Informat…", false, ["Reg. 2 a…", "Reg. 3A …", "Reg. 8A …", "Reg. 16 …", "Reg. 17A…", "Reg. 20 …", "Reg. 29 …", "Reg. 29A…", "Reg. 38 …", "Reg. 40 …"]⟩,
  ⟨"470", "Bell's H…", false, []⟩,
  ⟨"471", "Civil Pa…", false, []⟩,
  ⟨"472", "Measurin…", false, []⟩,
  ⟨"473", "Legal Ai…", false, []⟩,
  ⟨"474", "Legal Ai…", false, []⟩,
  ⟨"475", "Food Lab…", true, ["- rev. 200…"]⟩,
  ⟨"476", "Traffic …", false, []⟩,
  ⟨"477", "Loading …", false, []⟩,
  ⟨"478", "Births, …", true, ["- rev. 200…"]⟩,
  ⟨"479", "Civil Pa…", false, []⟩,
  ⟨"48", "Pensions…", false, []⟩,
  ⟨"480", "Bus Lane…", false, []⟩,
  ⟨"481", "Courses …", false, []⟩,
  ⟨"482", "Civil Pa…", false, ["Reg. 3 a…", "Reg. 6 a…", "Reg. 19 …", "Reg. 32 …", "Reg. 33 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 s…", "Schs. 2A…", "Sch. 5 a…", "Sch. 8 a…", "Sch. 8 s…", "Sch. 8A,…", "Sch. 9 a…", "Sch. 9 s…", "Schs. 9A…", "Sch. 10 …", "Schs. 10…"]⟩,
  ⟨"483", "Loading …", false, []⟩,
  ⟨"484", "Dissolut…", false, ["Reg. 3 a…", "Regs. 7,…"]⟩,
  ⟨"485", "Avian In…", true, ["- rev. 200…"]⟩,
  ⟨"486", "Avian In…", true, ["- rev. 200…"]⟩,
  ⟨"487", "Traffic …", false, []⟩,
  ⟨"488", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"489", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"490", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"491", "New Row …", false, []⟩,
  ⟨"492", "Ashcroft…", false, []⟩,
  ⟨"493", "Housing …", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"494", "Law Refo…", false, []⟩,
  ⟨"495", "Teachers…", false, ["Regs. 5 …", "Reg. 48 …"]⟩,
  ⟨"496", "Social S…", false, []⟩,
  ⟨"497", "Family P…", false, []⟩,
  ⟨"498", "Family P…", false, []⟩,
  ⟨"499", "Civil Pa…", true, ["- rev. 201…"]⟩,
  ⟨"5", "Farm Nut…", false, ["Reg. 3 a…"]⟩,
  ⟨"50", "Old Larn…", false, []⟩,
  ⟨"500", "Legal Ai…", false, []⟩,
  ⟨"501", "Legal Ai…", false, []⟩,
  ⟨"502", "Legal Ad…", false, []⟩,
  ⟨"503", "Access t…", false, []⟩,
  ⟨"504", "Prisoner…", false, []⟩,
  ⟨"505", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"506", "Social F…", false, ["Pt. 2 am…", "Appl. wi…", "Reg. 2 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5 s…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …"]⟩,
  ⟨"507", "Occupati…", false, []⟩,
  ⟨"508", "Cascum R…", false, []⟩,
  ⟨"509", "Occupati…", false, []⟩,
  ⟨"51", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"510", "Prohibit…", false, []⟩,
  ⟨"511", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"512", "Steelsto…", false, []⟩,
  ⟨"513", "State Pe…", false, []⟩,
  ⟨"514", "Company …", false, []⟩,
  ⟨"515", "Bovine P…", true, ["- rev. 200…"]⟩,
  ⟨"516", "Weights …", false, []⟩,
  ⟨"517", "Insolven…", false, []⟩
]
private def catalogueNumbers : List String := ["47", "471", "472", "473", "474", "475", "478", "479", "48", "481", "482", "484", "485", "486", "487", "489", "49", "493", "494", "495", "496", "497", "498", "499", "5", "500", "501", "502", "503", "504", "505", "506", "507", "509", "51", "513", "514", "515", "516", "517"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
