import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"91", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Road Rac…", true, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Mount Ve…", false, []⟩,
  ⟨"98", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Electric…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

