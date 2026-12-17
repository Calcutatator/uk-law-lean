import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"276", "Road Rac…", true, []⟩,
  ⟨"277", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Child Su…", false, []⟩,
  ⟨"279", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"28", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"280", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"281", "Food (Lo…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"283", "Road Rac…", true, []⟩,
  ⟨"284", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"285", "Social S…", false, []⟩,
  ⟨"286", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"287", "Curricul…", false, []⟩,
  ⟨"288", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"29", "Medicine…", false, []⟩,
  ⟨"290", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"291", "Dromara …", false, []⟩,
  ⟨"292", "Kirkland…", false, []⟩,
  ⟨"293", "HIV Test…", true, ["- rev. 201…"]⟩,
  ⟨"294", "Pensions…", false, []⟩,
  ⟨"295", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"296", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Superann…", false, []⟩,
  ⟨"298", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"299", "General …", true, ["- rev. 199…"]⟩,
  ⟨"3", "Angling …", false, []⟩,
  ⟨"30", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"301", "Game Bir…", false, []⟩,
  ⟨"302", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"303", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"304", "Occupati…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 4 …", "Reg. 18 …", "Regs. 18…", "Reg. 20 …", "Reg. 22 …", "Regs. 25…", "Regs. 27…", "Regs. 32…"]⟩,
  ⟨"305", "Temporar…", true, []⟩,
  ⟨"306", "Medicine…", false, []⟩,
  ⟨"307", "Insuranc…", true, ["- rev. 200…"]⟩,
  ⟨"308", "Temporar…", true, []⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Magistra…", false, []⟩,
  ⟨"310", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"311", "Medicine…", false, []⟩,
  ⟨"312", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Rules of…", false, []⟩,
  ⟨"314", "Legal Ai…", false, ["Rule 2 a…", "Rule 3 r…", "Rule 4 a…", "Rule 6 a…", "Rule 9 a…", "Rule 12 …", "Rule 15 …", "Rule 16 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"315", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Remunera…", false, []⟩,
  ⟨"317", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Roads (S…", false, ["Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"32", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A,…", "Reg. 2C …", "Reg. 2ZA…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 r…", "Regs. 5A…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 s…", "Reg. 9 r…", "Reg. 9A …", "Reg. 10 …", "Regs. 10…", "Reg. 10A…", "Reg. 10B…", "Reg. 10C…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Regs. 12…", "Reg. 12B…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2A …"]⟩,
  ⟨"320", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"321", "Anatomy …", false, []⟩
]
private def catalogueNumbers : List String := ["277", "278", "279", "280", "281", "282", "284", "285", "286", "287", "288", "289", "290", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "307", "31", "312", "313", "314", "315", "316", "317", "318", "319", "32", "320", "321"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
