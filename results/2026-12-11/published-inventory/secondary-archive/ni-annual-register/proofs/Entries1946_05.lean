import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Housing …", true, ["- spent"]⟩,
  ⟨"75", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local Au…", true, ["- rev. 196…"]⟩,
  ⟨"8", "Parliame…", true, ["- expired"]⟩,
  ⟨"80", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"81", "County B…", true, ["- spent"]⟩,
  ⟨"82", "Borough …", true, ["- spent"]⟩,
  ⟨"83", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"84", "Electora…", true, ["- expired"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Intoxica…", true, ["- expired"]⟩,
  ⟨"87", "Workmen'…", true, ["- spent"]⟩,
  ⟨"88", "Superann…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Emergenc…", true, ["- spent"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Electora…", true, ["- expired"]⟩,
  ⟨"92", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"93", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"96", "Restrict…", true, ["- spent"]⟩,
  ⟨"97", "Retail B…", true, ["- rev. 194…"]⟩,
  ⟨"98", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"99", "Utility …", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .expired, .local, .local, .local, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .expired, .local, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "72" "73" = .lt := by decide +kernel

