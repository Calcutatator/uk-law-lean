import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"316", "Roads (A…", true, ["- rev. 199…"]⟩,
  ⟨"317", "Monagh R…", false, []⟩,
  ⟨"318", "Trunk Ro…", false, []⟩,
  ⟨"319", "Weights …", false, []⟩,
  ⟨"32", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"320", "Weights …", false, []⟩,
  ⟨"321", "Weights …", true, ["- rev. 201…"]⟩,
  ⟨"322", "Measurin…", false, ["- rev. wit…"]⟩,
  ⟨"323", "Educatio…", false, ["Sch. am.…"]⟩,
  ⟨"324", "Educatio…", false, []⟩,
  ⟨"325", "Educatio…", false, ["Art. 2 a…", "Art. 3 r…", "Arts. 4,…"]⟩,
  ⟨"326", "Welfare …", false, []⟩,
  ⟨"327", "Income-R…", false, ["Reg. 2 r…"]⟩,
  ⟨"328", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"329", "Remand (…", false, []⟩,
  ⟨"33", "Medicine…", false, []⟩,
  ⟨"330", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"331", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"332", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Route B2…", false, []⟩,
  ⟨"334", "Medicine…", false, []⟩,
  ⟨"335", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"336", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"337", "Litter (…", false, []⟩,
  ⟨"338", "Litter (…", false, []⟩,
  ⟨"339", "Air Qual…", false, []⟩,
  ⟨"34", "Medicine…", false, []⟩,
  ⟨"340", "Milk Mar…", false, []⟩,
  ⟨"341", "Milk Mar…", false, []⟩,
  ⟨"342", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"344", "Criminal…", false, []⟩,
  ⟨"345", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"346", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"347", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"348", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"349", "Mental H…", false, []⟩,
  ⟨"35", "Bovine E…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Criminal…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

