import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"89", "Control …", false, []⟩,
  ⟨"9", "Jobseeke…", false, []⟩,
  ⟨"90", "Road Rac…", true, []⟩,
  ⟨"91", "Social F…", false, ["Appl. wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 s…", "Reg. 2 a…", "Reg. 2 m…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Sch. add…"]⟩,
  ⟨"92", "Route U1…", false, []⟩,
  ⟨"93", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"94", "Food Pro…", false, []⟩,
  ⟨"95", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Road Rac…", true, []⟩,
  ⟨"98", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"99", "Asbestos…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "88" "89" = .lt := by decide +kernel

