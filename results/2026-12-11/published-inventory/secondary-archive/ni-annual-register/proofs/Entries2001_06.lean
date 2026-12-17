import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"316", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"317", "Life Sen…", false, ["- rev. wit…"]⟩,
  ⟨"318", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Part-tim…", false, []⟩,
  ⟨"32", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Bus Lane…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …"]⟩,
  ⟨"321", "Bus Lane…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …"]⟩,
  ⟨"322", "Adoption…", false, []⟩,
  ⟨"323", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Health a…", false, []⟩,
  ⟨"325", "Control …", false, []⟩,
  ⟨"326", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"327", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"328", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"329", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Loading …", false, []⟩,
  ⟨"330", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"331", "Beet See…", true, ["- rev. 200…"]⟩,
  ⟨"332", "Rural De…", false, []⟩,
  ⟨"333", "Trunk Ro…", false, []⟩,
  ⟨"334", "Trunk Ro…", false, []⟩,
  ⟨"335", "Trunk Ro…", false, []⟩,
  ⟨"336", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"337", "Life Sen…", false, []⟩,
  ⟨"338", "Street W…", false, []⟩,
  ⟨"339", "General …", true, ["- rev. 200…"]⟩,
  ⟨"34", "Child Su…", false, []⟩,
  ⟨"340", "Communit…", false, []⟩,
  ⟨"341", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"342", "Food Pro…", false, []⟩,
  ⟨"343", "Back Str…", false, []⟩,
  ⟨"344", "Route A3…", false, []⟩,
  ⟨"345", "Route A5…", false, []⟩,
  ⟨"346", "Back Str…", false, []⟩,
  ⟨"347", "Westland…", false, []⟩,
  ⟨"348", "Fire Pre…", false, ["Reg. 3 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 9A …", "Reg. 14 …", "Reg. 16 …"]⟩,
  ⟨"349", "Fishing …", false, []⟩,
  ⟨"35", "Northern…", false, []⟩,
  ⟨"350", "Route U2…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

