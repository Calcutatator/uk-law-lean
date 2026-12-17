import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Northern…", false, []⟩,
  ⟨"316", "Level Cr…", false, []⟩,
  ⟨"317", "Belfast …", false, []⟩,
  ⟨"318", "M2 - T1 …", false, []⟩,
  ⟨"319", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"32", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"320", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"321", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"322", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"323", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Fleetwoo…", false, []⟩,
  ⟨"325", "Rossmare…", false, []⟩,
  ⟨"326", "Sydney S…", false, []⟩,
  ⟨"327", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"328", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Tryptoph…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Family C…", false, []⟩,
  ⟨"330", "One-Way …", false, []⟩,
  ⟨"331", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"332", "Birch Dr…", false, []⟩,
  ⟨"333", "Darragh …", false, []⟩,
  ⟨"334", "Personal…", false, []⟩,
  ⟨"335", "Prohibit…", false, []⟩,
  ⟨"336", "Rampart …", false, []⟩,
  ⟨"337", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Accounti…", true, ["- rev. SI …"]⟩,
  ⟨"339", "Social S…", false, []⟩,
  ⟨"34", "Poisons …", false, []⟩,
  ⟨"340", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"341", "Temporar…", true, []⟩,
  ⟨"342", "General …", false, ["Whole Re…"]⟩,
  ⟨"343", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"344", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"345", "Housing …", false, ["Regs. 2,…", "Reg. 5 r…", "Reg. 10 …"]⟩,
  ⟨"346", "Income S…", false, ["Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"347", "Family C…", false, []⟩,
  ⟨"348", "Employme…", false, []⟩,
  ⟨"349", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"35", "Social S…", false, ["Schs. 1,…"]⟩,
  ⟨"350", "Social S…", true, ["- rev. SI …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

