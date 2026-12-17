import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Police S…", false, []⟩,
  ⟨"316", "Medicine…", false, []⟩,
  ⟨"317", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"318", "M2 (Cros…", false, []⟩,
  ⟨"319", "Service …", false, []⟩,
  ⟨"32", "Roads (S…", false, ["Art. 4 r…", "Sch. 2 r…"]⟩,
  ⟨"320", "Trunk Ro…", false, []⟩,
  ⟨"321", "Motor Ve…", false, []⟩,
  ⟨"322", "Equal Pa…", false, []⟩,
  ⟨"323", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Magistra…", false, ["Rule 2 a…", "Rule 3 a…", "Rule 4 a…", "Rule 5 i…", "Sch. am.…"]⟩,
  ⟨"325", "Animals …", false, []⟩,
  ⟨"326", "Court Fu…", false, []⟩,
  ⟨"327", "Prohibit…", false, []⟩,
  ⟨"328", "Traffic …", false, []⟩,
  ⟨"329", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"33", "Novel Fo…", true, ["- rev. 201…"]⟩,
  ⟨"330", "Footpath…", false, []⟩,
  ⟨"331", "Main Str…", false, []⟩,
  ⟨"332", "Larkfiel…", false, []⟩,
  ⟨"333", "Open-End…", false, []⟩,
  ⟨"334", "Company …", false, []⟩,
  ⟨"335", "Open-End…", false, ["Regs. am…", "Reg. 2 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 25 …", "Reg. 27 …", "Reg. 42 …", "Reg. 79 …", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 r…"]⟩,
  ⟨"336", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"337", "Supreme …", false, []⟩,
  ⟨"338", "County C…", false, []⟩,
  ⟨"339", "Magistra…", false, []⟩,
  ⟨"34", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"340", "Family P…", false, []⟩,
  ⟨"341", "Judgemen…", false, []⟩,
  ⟨"342", "Supreme …", false, []⟩,
  ⟨"343", "Housing …", false, []⟩,
  ⟨"344", "Domestic…", false, []⟩,
  ⟨"345", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"346", "Food Saf…", false, []⟩,
  ⟨"347", "Warden S…", false, []⟩,
  ⟨"348", "Westland…", false, []⟩,
  ⟨"349", "Dalewood…", false, []⟩,
  ⟨"35", "Waste In…", true, ["- rev. 201…"]⟩,
  ⟨"350", "Trunk Ro…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

