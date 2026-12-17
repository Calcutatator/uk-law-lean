import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Cross Bo…", false, ["Reg. 2 a…", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …"]⟩,
  ⟨"316", "Prohibit…", false, []⟩,
  ⟨"317", "Cycle Ro…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"318", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"319", "Fisherie…", false, []⟩,
  ⟨"32", "Coroners…", false, []⟩,
  ⟨"320", "Traffic …", false, []⟩,
  ⟨"321", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"322", "Waiting …", false, []⟩,
  ⟨"323", "Milk and…", true, ["- rev. SI …"]⟩,
  ⟨"324", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"325", "Police (…", false, ["Reg. 5 r…"]⟩,
  ⟨"326", "Fixed-Te…", true, ["- rev. 200…"]⟩,
  ⟨"327", "Roads (S…", false, []⟩,
  ⟨"328", "Westlink…", false, ["Art. 3 a…", "Sch. sub…"]⟩,
  ⟨"329", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"33", "Foyle Ar…", false, []⟩,
  ⟨"330", "Cycle Tr…", false, []⟩,
  ⟨"331", "Child Ma…", false, []⟩,
  ⟨"332", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"333", "Public H…", false, ["Regs. 8,…"]⟩,
  ⟨"334", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"335", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"336", "Specifie…", false, ["Sch. 1 a…"]⟩,
  ⟨"337", "Waiting …", false, []⟩,
  ⟨"338", "Parking …", false, []⟩,
  ⟨"339", "Welfare …", false, []⟩,
  ⟨"34", "Less Fav…", false, ["Regs. 5,…", "Regs. 9 …", "Sch. 2 s…"]⟩,
  ⟨"340", "Zoonoses…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 5 a…"]⟩,
  ⟨"341", "Road Tra…", false, []⟩,
  ⟨"342", "Welfare …", false, []⟩,
  ⟨"343", "Social S…", false, []⟩,
  ⟨"344", "Motor Ve…", false, []⟩,
  ⟨"345", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"346", "Establis…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"347", "Ballywoo…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Benvardi…", true, ["- rev. 201…"]⟩,
  ⟨"349", "T7 (Broa…", false, []⟩,
  ⟨"35", "Magistra…", false, []⟩,
  ⟨"350", "Health a…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

