import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Police C…", false, []⟩,
  ⟨"316", "Belfast …", false, []⟩,
  ⟨"317", "Route IN…", false, []⟩,
  ⟨"318", "Back Str…", false, []⟩,
  ⟨"319", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"32", "Back Str…", false, []⟩,
  ⟨"320", "Occupati…", false, ["Reg. 1 d…", "Reg. 2 a…", "Reg. 3 i…", "Reg. 3 a…"]⟩,
  ⟨"321", "Cycle Ra…", false, ["Reg. 2 a…", "Reg. 5 a…"]⟩,
  ⟨"322", "Health a…", false, []⟩,
  ⟨"323", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"324", "Roads (T…", true, []⟩,
  ⟨"325", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"326", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"327", "Castlere…", false, []⟩,
  ⟨"328", "One-way …", false, []⟩,
  ⟨"329", "Marlboro…", false, []⟩,
  ⟨"33", "Public S…", false, []⟩,
  ⟨"330", "Mental H…", false, []⟩,
  ⟨"331", "Building…", false, []⟩,
  ⟨"332", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"333", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"335", "Old Rout…", false, []⟩,
  ⟨"336", "Fire Ser…", false, []⟩,
  ⟨"337", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"338", "Nursing …", true, ["- rev. 200…"]⟩,
  ⟨"339", "Social S…", false, []⟩,
  ⟨"34", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"340", "Social S…", false, ["Reg. 5 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 13 …"]⟩,
  ⟨"341", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"342", "Contract…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"343", "Sorella …", false, []⟩,
  ⟨"344", "Teeavan …", false, []⟩,
  ⟨"345", "Suppleme…", false, []⟩,
  ⟨"346", "Legal Ai…", false, []⟩,
  ⟨"347", "County C…", false, []⟩,
  ⟨"348", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Fire Ser…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

