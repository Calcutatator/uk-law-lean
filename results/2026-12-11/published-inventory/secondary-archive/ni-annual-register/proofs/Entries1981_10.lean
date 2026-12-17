import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"8", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"80", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Ulster S…", false, []⟩,
  ⟨"82", "Ulster S…", false, []⟩,
  ⟨"83", "Processi…", false, []⟩,
  ⟨"84", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Pollutio…", false, []⟩,
  ⟨"86", "Clean Ai…", false, []⟩,
  ⟨"87", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Ulster S…", false, []⟩,
  ⟨"90", "Dressmak…", false, ["- rev. 198…"]⟩,
  ⟨"91", "Forestry…", false, []⟩,
  ⟨"92", "Forestry…", false, []⟩,
  ⟨"93", "Agricult…", false, []⟩,
  ⟨"94", "Agricult…", false, []⟩,
  ⟨"95", "Clean Ai…", false, []⟩,
  ⟨"96", "Local Go…", false, ["- rev. wit…", "Reg. 13 …"]⟩,
  ⟨"97", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"98", "Blackfac…", true, ["- spent"]⟩,
  ⟨"99", "Not prin…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "79" "8" = .lt := by decide +kernel

