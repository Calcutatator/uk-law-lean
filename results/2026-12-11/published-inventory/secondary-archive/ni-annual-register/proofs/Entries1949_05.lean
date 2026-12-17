import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"80", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Control …", true, ["- spent"]⟩,
  ⟨"82", "National…", true, ["- rev. 195…"]⟩,
  ⟨"83", "National…", true, ["- rev. 201…"]⟩,
  ⟨"84", "National…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Raw Opiu…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Mental H…", true, ["- spent"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Intoxica…", true, ["- expired"]⟩,
  ⟨"97", "Industri…", false, []⟩,
  ⟨"98", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Motor Ve…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .local, .revocationRecorded, .local, .expired, .noClassifiedEnding, .revocationRecorded, .spent] := by decide +kernel

example : compare "8" "80" = .lt := by decide +kernel

