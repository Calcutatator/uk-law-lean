import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Malone T…", true, ["- expired"]⟩,
  ⟨"208", "Bakehous…", true, ["- expired."]⟩,
  ⟨"209", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"21", "National…", true, ["- rev. 196…"]⟩,
  ⟨"210", "Training…", true, ["- spent"]⟩,
  ⟨"211", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"213", "Road Veh…", true, ["- spent"]⟩,
  ⟨"214", "Local Go…", true, ["- spent"]⟩,
  ⟨"215", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"216", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"217", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"218", "Trunk Ro…", false, ["- spent"]⟩,
  ⟨"219", "Ulster T…", false, ["- spent"]⟩,
  ⟨"22", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"220", "Bacon In…", false, ["- expired"]⟩,
  ⟨"221", "Road Veh…", false, []⟩,
  ⟨"222", "Census o…", false, ["- expired"]⟩,
  ⟨"223", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"224", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"225", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"226", "South Ar…", true, ["- spent"]⟩,
  ⟨"227", "Local Go…", true, ["- expired"]⟩,
  ⟨"228", "Housing …", true, ["- expired"]⟩,
  ⟨"23", "Grass Se…", true, ["- spent"]⟩,
  ⟨"24", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"25", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"28", "O. confi…", true, ["- spent"]⟩,
  ⟨"29", "O. confi…", true, ["- spent"]⟩,
  ⟨"3", "Artifici…", true, ["- spent"]⟩,
  ⟨"30", "Road Veh…", true, ["- expired"]⟩,
  ⟨"31", "National…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Health S…", false, []⟩,
  ⟨"33", "Petty Se…", true, ["- spent"]⟩,
  ⟨"34", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"35", "Governme…", true, ["- spent"]⟩,
  ⟨"36", "Governme…", true, ["- spent"]⟩,
  ⟨"37", "Grammar …", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

