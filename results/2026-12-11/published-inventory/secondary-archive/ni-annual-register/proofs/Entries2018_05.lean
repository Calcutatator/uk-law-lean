import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"85", "Motor Ve…", false, []⟩,
  ⟨"86", "Goods Ve…", false, []⟩,
  ⟨"87", "Motor Ve…", false, []⟩,
  ⟨"88", "Road Veh…", false, []⟩,
  ⟨"89", "Public S…", false, []⟩,
  ⟨"9", "Educatio…", false, []⟩,
  ⟨"90", "Taxi Lic…", false, []⟩,
  ⟨"91", "Waste (F…", false, []⟩,
  ⟨"92", "Universa…", false, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Whole of…", false, []⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Welfare …", false, []⟩,
  ⟨"98", "Social S…", false, []⟩,
  ⟨"99", "Justice …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "84" "85" = .lt := by decide +kernel

