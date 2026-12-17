import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"8", "Crankill…", false, []⟩,
  ⟨"80", "Rates (C…", false, []⟩,
  ⟨"81", "Rates (C…", false, []⟩,
  ⟨"82", "Public S…", false, []⟩,
  ⟨"83", "Occupati…", false, []⟩,
  ⟨"84", "Social S…", false, []⟩,
  ⟨"85", "Licensin…", false, []⟩,
  ⟨"86", "Social S…", false, []⟩,
  ⟨"87", "Occupati…", false, []⟩,
  ⟨"88", "Energy P…", false, []⟩,
  ⟨"89", "Licensin…", false, []⟩,
  ⟨"9", "Mines (A…", false, []⟩,
  ⟨"90", "Rate Rel…", false, []⟩,
  ⟨"91", "Energy P…", false, []⟩,
  ⟨"92", "Rate Rel…", false, []⟩,
  ⟨"93", "Private …", false, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Parking …", false, []⟩,
  ⟨"97", "Derrynas…", false, []⟩,
  ⟨"98", "Occupati…", false, []⟩,
  ⟨"99", "Registra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "79" "8" = .lt := by decide +kernel

