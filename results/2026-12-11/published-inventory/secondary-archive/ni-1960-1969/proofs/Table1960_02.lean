import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"193", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"194", "National…", false, ["Am. - 19…"]⟩,
  ⟨"195", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Census o…", true, ["- expired"]⟩,
  ⟨"197", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"198", "County C…", true, ["- spent"]⟩,
  ⟨"199", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"2", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Betting …", true, ["- spent"]⟩,
  ⟨"200", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Sunday B…", true, ["- expired"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Food Sta…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "General …", true, ["- rev. 196…"]⟩,
  ⟨"207", "National…", true, ["- rev. 196…"]⟩,
  ⟨"208", "National…", true, ["- spent"]⟩,
  ⟨"209", "National…", true, ["- rev. 197…"]⟩,
  ⟨"21", "National…", true, ["- spent"]⟩,
  ⟨"210", "Registra…", true, ["- spent"]⟩,
  ⟨"211", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"214", "National…", false, ["- rev. wit…"]⟩,
  ⟨"215", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"216", "Local", true, []⟩,
  ⟨"22", "National…", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"23", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"24", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"25", "National…", true, ["- spent"]⟩,
  ⟨"26", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"27", "Potato R…", true, ["- rev. 196…"]⟩,
  ⟨"28", "National…", true, ["- rev. 196…"]⟩,
  ⟨"29", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"3", "Ulster S…", false, []⟩,
  ⟨"30", "Superann…", false, []⟩,
  ⟨"31", "Marketin…", true, ["- spent"]⟩,
  ⟨"32", "Disabled…", false, []⟩,
  ⟨"33", "Housing …", true, ["- expired"]⟩,
  ⟨"34", "General …", true, ["- rev. 196…"]⟩,
  ⟨"35", "County C…", false, []⟩,
  ⟨"36", "Joint Nu…", true, ["- spent"]⟩,
  ⟨"37", "Boot and…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "203", "204", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "22", "23", "24", "25", "26", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded] := by decide +kernel
