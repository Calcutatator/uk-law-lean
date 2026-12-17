import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Agricult…", false, ["Am.- 195…"]⟩,
  ⟨"172", "Royal Ul…", false, []⟩,
  ⟨"173", "Factorie…", true, ["- spent"]⟩,
  ⟨"174", "Superann…", false, []⟩,
  ⟨"175", "Federate…", false, []⟩,
  ⟨"176", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Small Dw…", true, ["- rev. 195…"]⟩,
  ⟨"178", "Mental H…", true, ["- spent"]⟩,
  ⟨"179", "Ulster S…", true, ["- spent"]⟩,
  ⟨"18", "Nurses A…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Governme…", true, ["- spent"]⟩,
  ⟨"181", "Northern…", true, ["- spent"]⟩,
  ⟨"182", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"183", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"184", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"185", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"186", "Northern…", true, ["- spent"]⟩,
  ⟨"187", "Northern…", true, ["- spent"]⟩,
  ⟨"188", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"189", "Excheque…", true, ["- spent"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Local Go…", true, ["- spent"]⟩,
  ⟨"192", "Housing …", true, ["- expired"]⟩,
  ⟨"193", "County C…", true, ["- spent"]⟩,
  ⟨"194", "Governme…", true, ["- spent"]⟩,
  ⟨"195", "Northern…", true, ["- spent"]⟩,
  ⟨"196", "Governme…", true, ["- spent"]⟩,
  ⟨"197", "Northern…", true, ["- spent"]⟩,
  ⟨"198", "Public S…", false, ["- rev. wit…"]⟩,
  ⟨"199", "Bacon In…", true, ["- expired"]⟩,
  ⟨"2", "Health S…", true, ["- spent"]⟩,
  ⟨"20", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"200", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"201", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Grinding…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Blasting…", false, ["- rev. wit…"]⟩,
  ⟨"206", "Civil De…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .expired, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

