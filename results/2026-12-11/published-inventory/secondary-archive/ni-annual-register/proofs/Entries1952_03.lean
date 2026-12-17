import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"208", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"209", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"210", "Local", true, []⟩,
  ⟨"211", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"212", "Hydrogen…", false, []⟩,
  ⟨"213", "Hydrogen…", false, []⟩,
  ⟨"214", "Employme…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"217", "Coal Dis…", true, ["- spent"]⟩,
  ⟨"218", "Malone T…", true, ["- spent"]⟩,
  ⟨"219", "Bacon In…", true, ["- expired"]⟩,
  ⟨"22", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"220", "Foot-and…", true, ["- spent"]⟩,
  ⟨"221", "Utility …", true, ["- spent"]⟩,
  ⟨"222", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"223", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"224", "Increase…", false, []⟩,
  ⟨"225", "Pensions…", false, []⟩,
  ⟨"226", "Increase…", false, []⟩,
  ⟨"227", "Control …", true, ["- spent"]⟩,
  ⟨"228", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"229", "Census o…", true, ["- expired"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"230", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"231", "Health S…", true, ["- spent"]⟩,
  ⟨"232", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"233", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"234", "Fishery …", true, ["- rev. 195…"]⟩,
  ⟨"24", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"25", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Ryegrass…", true, ["- rev. 195…"]⟩,
  ⟨"27", "Training…", true, ["- expired."]⟩,
  ⟨"28", "General …", true, ["- rev. 195…"]⟩,
  ⟨"29", "General …", true, ["- rev. 195…"]⟩,
  ⟨"3", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"30", "Milk Fun…", true, ["- spent"]⟩,
  ⟨"31", "Rope, Tw…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

