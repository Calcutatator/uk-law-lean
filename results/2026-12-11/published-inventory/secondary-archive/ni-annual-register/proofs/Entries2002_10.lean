import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"87", "Social S…", false, []⟩,
  ⟨"88", "Dairy Pr…", true, ["- rev. 200…"]⟩,
  ⟨"89", "Social S…", false, []⟩,
  ⟨"9", "Off-Stre…", false, []⟩,
  ⟨"90", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"91", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"92", "Pharmace…", false, ["Reg. 7 r…"]⟩,
  ⟨"93", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"94", "Air Qual…", true, ["- rev. 200…"]⟩,
  ⟨"95", "Police S…", true, ["- rev. 200…"]⟩,
  ⟨"96", "Police S…", false, ["Regs. 1,…"]⟩,
  ⟨"97", "Social S…", false, []⟩,
  ⟨"98", "Guarante…", false, []⟩,
  ⟨"99", "Social S…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "86" "87" = .lt := by decide +kernel

