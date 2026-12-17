import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"44", "Control …", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 s…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 8 r…", "Schs. re…"]⟩,
  ⟨"440", "Addition…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5A …"]⟩,
  ⟨"441", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Sch. am.…", "Sch. 2 a…"]⟩,
  ⟨"442", "Medicine…", false, []⟩,
  ⟨"443", "Medicine…", false, []⟩,
  ⟨"444", "Prescrip…", false, []⟩,
  ⟨"445", "Medicine…", false, []⟩,
  ⟨"446", "Medicine…", false, []⟩,
  ⟨"45", "Coffee E…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 11 …"]⟩,
  ⟨"46", "Misc. Fo…", true, ["- rev. 200…"]⟩,
  ⟨"47", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"48", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Addition…", false, []⟩,
  ⟨"5", "Organic …", true, ["- rev. 200…"]⟩,
  ⟨"50", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"51", "One-Way …", false, []⟩,
  ⟨"52", "Social F…", false, []⟩,
  ⟨"53", "Route B7…", false, []⟩,
  ⟨"54", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"55", "Rates (R…", true, ["- rev. 200…"]⟩,
  ⟨"56", "Jobseeke…", false, []⟩,
  ⟨"57", "Register…", false, []⟩,
  ⟨"58", "John Str…", false, []⟩,
  ⟨"59", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"6", "Equality…", false, []⟩,
  ⟨"60", "Route A2…", false, []⟩,
  ⟨"61", "Local Go…", false, []⟩,
  ⟨"62", "Local Go…", false, []⟩,
  ⟨"63", "Local Go…", false, []⟩,
  ⟨"64", "Local Go…", false, []⟩,
  ⟨"65", "Magistra…", true, ["- rev. 200…"]⟩,
  ⟨"66", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"67", "County C…", false, ["Art. 3 r…"]⟩,
  ⟨"68", "One-Way …", false, []⟩,
  ⟨"69", "Superann…", false, []⟩,
  ⟨"7", "Highfiel…", false, []⟩,
  ⟨"70", "Control …", false, ["Art. 4 r…"]⟩,
  ⟨"71", "Less Fav…", false, ["Reg. 2 a…", "Reg. 12 …", "Reg. 28 …", "Reg. 30 …", "Sch. am.…"]⟩,
  ⟨"72", "Private …", false, []⟩,
  ⟨"73", "Private …", false, []⟩,
  ⟨"74", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"75", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"76", "Nurses, …", false, []⟩,
  ⟨"77", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"78", "Social S…", false, []⟩,
  ⟨"79", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"8", "Control …", false, []⟩,
  ⟨"80", "Royal Ul…", false, []⟩,
  ⟨"81", "Manse Ro…", false, []⟩,
  ⟨"82", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"83", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Rates (R…", false, []⟩,
  ⟨"85", "Food Saf…", false, []⟩,
  ⟨"86", "Social S…", false, ["Sch. 2 a…"]⟩,
  ⟨"87", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "General …", false, []⟩,
  ⟨"9", "Legal Ad…", false, []⟩,
  ⟨"90", "Pig Indu…", false, []⟩
]
private def catalogueNumbers : List String := ["440", "441", "45", "46", "47", "48", "49", "5", "52", "54", "55", "56", "57", "6", "61", "62", "63", "64", "65", "66", "67", "69", "71", "72", "73", "76", "77", "78", "79", "80", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
