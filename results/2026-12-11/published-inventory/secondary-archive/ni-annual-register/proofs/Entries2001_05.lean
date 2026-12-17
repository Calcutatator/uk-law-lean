import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Motor Ve…", false, []⟩,
  ⟨"280", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"281", "Industri…", false, []⟩,
  ⟨"282", "Sex Disc…", false, []⟩,
  ⟨"283", "Water (1…", false, []⟩,
  ⟨"284", "Control …", false, ["Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"285", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"286", "Catering…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Welfare …", false, []⟩,
  ⟨"288", "General …", false, ["Reg. 4 a…", "Reg. 4 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8A …"]⟩,
  ⟨"289", "Income S…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Child Su…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 9 a…"]⟩,
  ⟨"290", "Legal Ad…", false, []⟩,
  ⟨"291", "Fisherie…", false, ["Byelaw 2…", "Byelaw 7…", "Sch. 1 s…"]⟩,
  ⟨"292", "Bovine S…", false, ["- rev. wit…"]⟩,
  ⟨"293", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Communit…", false, []⟩,
  ⟨"295", "Genetica…", true, ["- rev. 201…"]⟩,
  ⟨"296", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"297", "Medicine…", false, []⟩,
  ⟨"298", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Road Tra…", false, []⟩,
  ⟨"3", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"30", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"300", "Medicine…", false, []⟩,
  ⟨"301", "Medicine…", false, []⟩,
  ⟨"302", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"304", "Medicine…", false, []⟩,
  ⟨"305", "Medicine…", false, []⟩,
  ⟨"306", "Medicine…", false, []⟩,
  ⟨"307", "Prescrip…", false, []⟩,
  ⟨"308", "Social S…", false, []⟩,
  ⟨"309", "General …", false, []⟩,
  ⟨"31", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"311", "Communit…", false, []⟩,
  ⟨"312", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"313", "Northern…", false, ["Regs. am…", "Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 s…", "Reg. 10 …", "Reg. 47 …"]⟩,
  ⟨"314", "Social S…", false, ["Reg. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

