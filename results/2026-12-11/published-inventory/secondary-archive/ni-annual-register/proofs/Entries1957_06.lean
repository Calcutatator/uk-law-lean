import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"71", "Civil Au…", true, ["- spent"]⟩,
  ⟨"72", "National…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Headage …", true, ["- expired"]⟩,
  ⟨"74", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"75", "Electric…", true, ["- spent"]⟩,
  ⟨"76", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Intoxica…", true, ["- expired"]⟩,
  ⟨"8", "National…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Postgrad…", true, ["- rev. 196…"]⟩,
  ⟨"81", "State Ex…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Swine Fe…", true, ["- rev. 195…"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Compress…", false, []⟩,
  ⟨"87", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Institut…", true, ["- rev.1958…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"93", "National…", true, ["- supersed…"]⟩,
  ⟨"94", "Game Pre…", true, ["- expired"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "National…", true, ["- rev. 196…"]⟩,
  ⟨"97", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"98", "National…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Health S…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "70" "71" = .lt := by decide +kernel

