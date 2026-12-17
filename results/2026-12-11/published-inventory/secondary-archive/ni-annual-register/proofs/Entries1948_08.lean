import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"71", "Health S…", false, ["Am.- 194…"]⟩,
  ⟨"72", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Public H…", true, ["- rev. 195…"]⟩,
  ⟨"75", "Public H…", true, ["- spent"]⟩,
  ⟨"76", "Health S…", true, ["- spent"]⟩,
  ⟨"77", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Governme…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Health S…", true, ["- spent"]⟩,
  ⟨"82", "Health S…", true, ["- spent"]⟩,
  ⟨"83", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"84", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Educatio…", true, ["- rev. 195…"]⟩,
  ⟨"9", "Ministry…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Public H…", true, ["- spent"]⟩,
  ⟨"91", "National…", false, ["Am.- 194…", "Appl. wi…"]⟩,
  ⟨"92", "National…", true, ["- spent"]⟩,
  ⟨"93", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Health S…", true, ["- spent"]⟩,
  ⟨"96", "Meetings…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"98", "Educatio…", false, []⟩,
  ⟨"99", "Health S…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel

example : compare "70" "71" = .lt := by decide +kernel

