import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"316", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"317", "Employme…", false, []⟩,
  ⟨"318", "Clohanra…", false, []⟩,
  ⟨"319", "Justice …", false, []⟩,
  ⟨"32", "One-Way …", false, []⟩,
  ⟨"320", "Salaries…", false, ["- rev. 200…"]⟩,
  ⟨"321", "Deregula…", false, []⟩,
  ⟨"322", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"323", "Social S…", false, ["Sch. rev…"]⟩,
  ⟨"324", "Carnegie…", false, []⟩,
  ⟨"325", "Route U1…", false, []⟩,
  ⟨"326", "Route U3…", false, []⟩,
  ⟨"327", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"328", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"329", "T1 Belfa…", false, []⟩,
  ⟨"33", "Food and…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Trunk Ro…", false, []⟩,
  ⟨"331", "Water Su…", false, ["Reg. 25 …", "Reg. 32 …", "Reg. 36 …", "Reg. 37 …", "Sch. 5 r…"]⟩,
  ⟨"332", "Income S…", false, ["Reg. 3 r…"]⟩,
  ⟨"333", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"334", "Insolven…", false, []⟩,
  ⟨"335", "Beef Spe…", false, ["- rev. wit…"]⟩,
  ⟨"336", "Route B7…", false, []⟩,
  ⟨"337", "Cycle Tr…", false, []⟩,
  ⟨"338", "Cycle La…", false, []⟩,
  ⟨"339", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"340", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Supreme …", false, []⟩,
  ⟨"342", "County C…", false, []⟩,
  ⟨"343", "Magistra…", false, []⟩,
  ⟨"344", "Family P…", false, []⟩,
  ⟨"345", "Code of …", false, []⟩,
  ⟨"346", "Code of …", false, []⟩,
  ⟨"347", "Code of …", false, []⟩,
  ⟨"348", "Route A3…", false, []⟩,
  ⟨"349", "Northern…", false, []⟩,
  ⟨"35", "Notifica…", false, ["- rev. wit…"]⟩,
  ⟨"350", "Children…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

