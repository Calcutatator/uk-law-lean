import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"90", "Loading …", false, []⟩,
  ⟨"91", "Travelli…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 13 …", "Sch. 1 a…", "Sch. 4 a…"]⟩,
  ⟨"92", "Optical …", false, ["Reg. 6 r…"]⟩,
  ⟨"93", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"94", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Road Rac…", true, []⟩,
  ⟨"98", "Road Rac…", true, []⟩,
  ⟨"99", "Food Saf…", false, ["Reg. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

