import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"90", "Pig Indu…", false, []⟩,
  ⟨"91", "Pig Indu…", false, []⟩,
  ⟨"92", "Upper Ne…", false, []⟩,
  ⟨"93", "Foot-and…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "57" "58" = .lt := by decide +kernel

