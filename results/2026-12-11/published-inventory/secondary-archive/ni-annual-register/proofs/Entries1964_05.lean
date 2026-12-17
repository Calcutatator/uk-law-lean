import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"83", "Election…", true, ["- spent"]⟩,
  ⟨"84", "Roads (S…", false, ["Am.- 196…", "Art. 3 r…", "Art. 4 r…", "Sch. 2. …", "Sch. 3 r…"]⟩,
  ⟨"85", "National…", false, ["Rev. in …"]⟩,
  ⟨"86", "Herbage …", true, ["- rev. 196…"]⟩,
  ⟨"87", "Order in…", false, []⟩,
  ⟨"88", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"9", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"90", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Soft Dri…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Poor Per…", true, ["- expired …"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Poultry …", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded] := by decide +kernel

example : compare "82" "83" = .lt := by decide +kernel

