import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"85", "Undersiz…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Public S…", false, []⟩,
  ⟨"87", "Route U8…", false, []⟩,
  ⟨"88", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"89", "Rathkyle…", false, []⟩,
  ⟨"9", "Olive Oi…", false, []⟩,
  ⟨"90", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"91", "Resident…", true, ["- rev. 200…"]⟩,
  ⟨"92", "Nursing …", true, ["- rev. 200…"]⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Larne Ro…", false, []⟩,
  ⟨"97", "Child Ma…", false, ["Regs. re…"]⟩,
  ⟨"98", "Child Su…", false, []⟩,
  ⟨"99", "Social F…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "84" "85" = .lt := by decide +kernel

