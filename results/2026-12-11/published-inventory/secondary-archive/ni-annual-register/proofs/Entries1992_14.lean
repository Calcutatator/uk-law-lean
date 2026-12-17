import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"87", "Electric…", false, []⟩,
  ⟨"88", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"89", "Electric…", false, []⟩,
  ⟨"9", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"90", "Electric…", false, []⟩,
  ⟨"91", "Electric…", false, []⟩,
  ⟨"92", "Electric…", false, []⟩,
  ⟨"93", "Electric…", false, []⟩,
  ⟨"94", "Disabili…", false, []⟩,
  ⟨"95", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"96", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"98", "Royal Gr…", true, ["- rev. 200…"]⟩,
  ⟨"99", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "86" "87" = .lt := by decide +kernel

