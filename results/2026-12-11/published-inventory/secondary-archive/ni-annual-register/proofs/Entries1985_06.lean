import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Level Cr…", true, ["- rev. 202…"]⟩,
  ⟨"318", "General …", true, ["- rev. 199…"]⟩,
  ⟨"319", "Weighing…", false, ["- rev. wit…"]⟩,
  ⟨"32", "Misuse o…", false, []⟩,
  ⟨"320", "Weights …", false, []⟩,
  ⟨"321", "Statutor…", false, ["Reg. 1 r…", "Reg. 1 a…", "Reg. 2 a…", "Sch. am.…", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 r…"]⟩,
  ⟨"322", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"323", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"325", "Old Rout…", false, []⟩,
  ⟨"326", "Route DR…", false, []⟩,
  ⟨"327", "Tavanagh…", false, []⟩,
  ⟨"328", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"329", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"33", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"330", "Magnolia…", false, []⟩,
  ⟨"331", "Grampian…", false, []⟩,
  ⟨"332", "Route C6…", false, []⟩,
  ⟨"333", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"335", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"336", "Suppleme…", false, []⟩,
  ⟨"337", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"339", "Level Cr…", true, ["- rev. 202…"]⟩,
  ⟨"34", "Redundan…", false, []⟩,
  ⟨"340", "Medicine…", false, []⟩,
  ⟨"341", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"342", "Foyle Ar…", false, []⟩,
  ⟨"343", "Curr, Co…", false, []⟩,
  ⟨"344", "Consumer…", false, ["- rev. wit…"]⟩,
  ⟨"345", "Poisons …", false, []⟩,
  ⟨"346", "Transfer…", false, []⟩,
  ⟨"347", "Election…", false, []⟩,
  ⟨"348", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Disabled…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Alkali, …", true, ["- rev. 199…"]⟩,
  ⟨"350", "Fees (In…", false, ["Art. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

