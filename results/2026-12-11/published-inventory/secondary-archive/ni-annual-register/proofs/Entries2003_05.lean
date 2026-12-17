import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "State Pe…", false, ["Regs. mo…", "Appl. wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 1A …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 4 r…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 m…", "Reg. 7 a…", "Reg. 7 m…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Reg. 13A…", "Reg. 13B…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 17A…", "Reg. 17B…", "Reg. 17Z…", "Reg. 18 …", "Reg. 19 …", "Reg. 22 …", "Reg. 24A…", "Reg. 24 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 2A …", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3A …", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 a…"]⟩,
  ⟨"280", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"281", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"282", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"283", "Planning…", false, []⟩,
  ⟨"284", "Road Rac…", true, []⟩,
  ⟨"285", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"286", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Feeding …", false, ["Regs. 2 …", "Regs. 8,…"]⟩,
  ⟨"288", "Control …", false, []⟩,
  ⟨"289", "Medicine…", false, []⟩,
  ⟨"29", "State Pe…", false, []⟩,
  ⟨"290", "Prescrip…", false, []⟩,
  ⟨"291", "Medicine…", false, []⟩,
  ⟨"292", "Medicine…", false, []⟩,
  ⟨"293", "Prisoner…", false, ["Regs. 2,…", "Reg. 5 r…"]⟩,
  ⟨"294", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"295", "County C…", false, []⟩,
  ⟨"296", "Magistra…", false, []⟩,
  ⟨"297", "Bus Lane…", false, []⟩,
  ⟨"298", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"3", "Companie…", true, ["- rev. SI …"]⟩,
  ⟨"30", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"300", "Condense…", true, ["- rev. 201…"]⟩,
  ⟨"301", "Specifie…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"302", "Off-Stre…", false, []⟩,
  ⟨"303", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 9 a…", "Reg. 11 …", "Reg. 14 …", "Reg. 14A…", "Reg. 19A…", "Reg. 20 …", "Reg. 23 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3A …"]⟩,
  ⟨"304", "Goods Ve…", false, ["Reg. 3 s…", "Reg. 6 a…", "Reg. 11 …", "Reg. 13 …", "Reg. 16 …", "Reg. 21 …", "Reg. 22A…", "Reg. 23 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 s…", "Sch. 4 a…"]⟩,
  ⟨"305", "Fruit Ju…", true, ["- rev. 201…"]⟩,
  ⟨"306", "Feeding …", false, ["Rev. in …", "Reg. 5 r…", "Reg. 8 r…"]⟩,
  ⟨"307", "Criminal…", false, []⟩,
  ⟨"308", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Valuatio…", false, []⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Road Rac…", true, []⟩,
  ⟨"312", "State Pe…", false, ["Reg. 2 r…"]⟩,
  ⟨"313", "Cocoa an…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"314", "Misuse o…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

