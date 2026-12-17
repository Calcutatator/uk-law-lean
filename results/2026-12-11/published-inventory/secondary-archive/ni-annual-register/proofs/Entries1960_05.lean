import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"85", "National…", false, ["Regs. 1,…", "Reg. 5 r…"]⟩,
  ⟨"86", "First Ai…", true, ["- rev. 198…"]⟩,
  ⟨"87", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Docks (F…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Bee Pest…", true, ["- rev. 196…"]⟩,
  ⟨"90", "Intoxica…", true, ["- expired"]⟩,
  ⟨"91", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"93", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"94", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Transpor…", true, ["- spent"]⟩,
  ⟨"96", "Transpor…", true, ["- spent"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Game Pre…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .expired] := by decide +kernel

example : compare "84" "85" = .lt := by decide +kernel

