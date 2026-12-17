import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"206", "Civil De…", true, ["- spent"]⟩,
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
  ⟨"226", "Registra…", false, []⟩
]
private def catalogueNumbers : List String := ["187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "219", "22", "220", "222", "223", "224", "225", "226"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
