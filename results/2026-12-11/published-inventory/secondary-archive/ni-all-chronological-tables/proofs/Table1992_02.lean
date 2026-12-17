import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"184", "Certifie…", false, []⟩,
  ⟨"185", "Extingui…", false, []⟩,
  ⟨"186", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Fertilis…", false, ["Am. - 19…", "Mod. - 2…", "Reg. 1 r…", "Reg. 1A …", "Reg. 2 r…", "Reg. 2A …", "Reg. 2B …", "Reg. 3A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"188", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"189", "One-Way …", false, []⟩,
  ⟨"19", "Judgment…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Oilseeds…", true, ["- rev. SI …"]⟩,
  ⟨"191", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Pharmace…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Pensions…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Control …", false, ["Sch. 2 r…"]⟩,
  ⟨"196", "Health a…", false, []⟩,
  ⟨"197", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Criminal…", true, ["- rev. 199…"]⟩,
  ⟨"199", "Diseases…", false, []⟩,
  ⟨"2", "Freight …", false, ["Regs. 2,…", "Reg. 7 r…", "Regs. 7,…"]⟩,
  ⟨"20", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Regs. 2A…", "Reg. 2A …", "Reg. 2B …", "Reg. 2C …", "Reg. 2 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 s…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 s…", "Reg. 8 r…", "Regs. 8A…", "Reg. 8A …", "Reg. 8BA…", "Regs. 8C…", "Reg. 9 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"200", "General …", true, ["- rev. 199…"]⟩,
  ⟨"201", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 a…"]⟩,
  ⟨"202", "Crown Co…", false, []⟩,
  ⟨"203", "Social S…", false, []⟩,
  ⟨"204", "Rules of…", false, []⟩,
  ⟨"205", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Road Rac…", true, []⟩,
  ⟨"207", "Poisons …", false, []⟩,
  ⟨"208", "Distilla…", false, []⟩,
  ⟨"209", "Route A2…", false, []⟩,
  ⟨"21", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"210", "Abbeytow…", false, []⟩,
  ⟨"211", "Route A3…", false, []⟩,
  ⟨"212", "Industri…", false, []⟩,
  ⟨"213", "Pneumoco…", false, []⟩,
  ⟨"214", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"216", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Births, …", true, ["- rev. 199…"]⟩,
  ⟨"218", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"219", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"22", "Route U1…", false, []⟩,
  ⟨"220", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"221", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"222", "One-Way …", false, []⟩,
  ⟨"223", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"224", "One-Way …", false, []⟩,
  ⟨"225", "Blood Te…", false, []⟩
]
private def catalogueNumbers : List String := ["184", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "207", "21", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
