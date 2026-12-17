import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Belfast …", true, ["- spent"]⟩,
  ⟨"208", "Health S…", true, ["- spent"]⟩,
  ⟨"209", "National…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"210", "National…", true, ["- rev. 196…"]⟩,
  ⟨"211", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"212", "Malone T…", true, ["- expired"]⟩,
  ⟨"213", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"214", "Giant's …", true, ["- spent"]⟩,
  ⟨"215", "Mechanic…", true, ["- spent"]⟩,
  ⟨"216", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"217", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"218", "Local", true, []⟩,
  ⟨"219", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"22", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"220", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"221", "Building…", true, ["- spent"]⟩,
  ⟨"222", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"223", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"224", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"225", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"226", "Registra…", false, []⟩,
  ⟨"227", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"228", "Tobacco …", true, ["- spent"]⟩,
  ⟨"229", "Census o…", true, ["- expired"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"230", "Employme…", false, []⟩,
  ⟨"231", "Educatio…", true, ["- rev.1973…"]⟩,
  ⟨"232", "General …", true, ["- rev. 195…"]⟩,
  ⟨"233", "Baking W…", true, ["- rev.1953…"]⟩,
  ⟨"234", "Laundry …", true, ["- rev.1951…"]⟩,
  ⟨"24", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"25", "National…", true, ["- rev. 197…"]⟩,
  ⟨"26", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"27", "Governme…", true, ["- spent"]⟩,
  ⟨"28", "Northern…", true, ["- spent"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Petroleu…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .local, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

