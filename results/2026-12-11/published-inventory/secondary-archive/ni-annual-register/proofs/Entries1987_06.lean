import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"316", "Road Rac…", true, []⟩,
  ⟨"317", "Calf Pre…", false, ["Regs. 2,…", "Sch. par…"]⟩,
  ⟨"318", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"319", "Sex Disc…", false, []⟩,
  ⟨"32", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Importat…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"322", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"323", "General …", true, ["- rev. 199…"]⟩,
  ⟨"324", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"326", "Road Rac…", true, []⟩,
  ⟨"327", "Industri…", false, []⟩,
  ⟨"328", "Construc…", true, ["- rev. SI …"]⟩,
  ⟨"329", "Ballysil…", false, []⟩,
  ⟨"33", "Dry Clea…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Laragh R…", false, []⟩,
  ⟨"331", "Back Str…", false, []⟩,
  ⟨"332", "Housing …", false, []⟩,
  ⟨"333", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Fire Ser…", false, []⟩,
  ⟨"335", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Electric…", false, []⟩,
  ⟨"338", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"34", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"340", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"341", "Control …", true, ["- rev. SI …"]⟩,
  ⟨"342", "Control …", true, ["- rev. SI …"]⟩,
  ⟨"343", "Road Rac…", true, []⟩,
  ⟨"344", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"345", "Level Cr…", false, []⟩,
  ⟨"346", "General …", true, ["- rev. 199…"]⟩,
  ⟨"347", "Prohibit…", false, []⟩,
  ⟨"348", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"349", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"35", "One-Way …", false, []⟩,
  ⟨"350", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"351", "Large Pr…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

