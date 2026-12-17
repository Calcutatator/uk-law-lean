import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "National…", true, ["- spent"]⟩,
  ⟨"280", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"281", "Public H…", true, ["- spent"]⟩,
  ⟨"282", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"284", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"285", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"286", "Lloyds (…", true, ["- spent"]⟩,
  ⟨"287", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"288", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"289", "Milk and…", true, ["- rev. 195…"]⟩,
  ⟨"29", "Port San…", true, ["- rev. 195…"]⟩,
  ⟨"290", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Rope, Tw…", true, ["- rev. 194…"]⟩,
  ⟨"292", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"293", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"294", "Health S…", true, ["- spent"]⟩,
  ⟨"295", "Shipbuil…", true, ["- rev. 197…"]⟩,
  ⟨"296", "Health S…", true, ["- spent"]⟩,
  ⟨"297", "Mental H…", true, ["- spent"]⟩,
  ⟨"298", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"299", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Superann…", false, []⟩,
  ⟨"300", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"301", "Tillage …", true, ["- spent"]⟩,
  ⟨"302", "Employer…", true, ["- rev. 196…"]⟩,
  ⟨"303", "Mental H…", true, ["- spent"]⟩,
  ⟨"304", "Civil En…", true, ["- spent"]⟩,
  ⟨"305", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"306", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"307", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"308", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"309", "Health S…", true, ["- spent"]⟩,
  ⟨"31", "Port San…", true, ["- spent"]⟩,
  ⟨"310", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"311", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"312", "Local", true, []⟩,
  ⟨"313", "National…", true, ["- rev. 195…"]⟩,
  ⟨"314", "Malone T…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

