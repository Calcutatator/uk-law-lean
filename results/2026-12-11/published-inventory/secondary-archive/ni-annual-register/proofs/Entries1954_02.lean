import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Malone T…", true, ["- expired"]⟩,
  ⟨"172", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"173", "Housing …", true, ["- spent"]⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"177", "Capital …", true, ["- rev. 195…"]⟩,
  ⟨"178", "Agricult…", true, ["- expired"]⟩,
  ⟨"179", "Civil Au…", true, ["- spent"]⟩,
  ⟨"18", "Housing …", true, ["- spent"]⟩,
  ⟨"180", "Flax Act…", true, ["- spent"]⟩,
  ⟨"181", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"182", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"183", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"184", "Bacon In…", true, ["- expired"]⟩,
  ⟨"185", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"186", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Agricult…", true, ["- expired"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"193", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"21", "National…", true, ["- rev. 196…"]⟩,
  ⟨"22", "National…", true, ["- rev. 196…"]⟩,
  ⟨"23", "Adoption…", true, ["- rev. 196…"]⟩,
  ⟨"24", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"25", "Road Veh…", false, []⟩,
  ⟨"26", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"27", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"28", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"29", "Mental H…", true, ["- spent"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Ulster S…", false, []⟩,
  ⟨"31", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Training…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .expired, .local, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .expired] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

