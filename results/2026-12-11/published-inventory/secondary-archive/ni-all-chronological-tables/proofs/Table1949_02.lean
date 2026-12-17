import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"184", "Ryegrass…", true, ["- rev. 195…"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Training…", true, ["- spent"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"192", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Waste of…", true, ["- spent"]⟩,
  ⟨"194", "National…", true, ["- rev. 195…"]⟩,
  ⟨"195", "National…", true, ["- rev. 197…"]⟩,
  ⟨"196", "National…", true, ["- rev. 197…"]⟩,
  ⟨"197", "National…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"199", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Health S…", false, ["- rev. 196…"]⟩,
  ⟨"20", "Electora…", true, ["- expired"]⟩,
  ⟨"200", "Malone T…", true, ["- expired"]⟩,
  ⟨"201", "Flax (Ge…", true, ["- spent"]⟩,
  ⟨"202", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"203", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"204", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"206", "Local", true, []⟩,
  ⟨"207", "Local", true, []⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Local", true, []⟩,
  ⟨"21", "Public H…", true, ["- spent"]⟩,
  ⟨"210", "Ulster T…", true, ["- spent"]⟩,
  ⟨"211", "Royal Ul…", false, []⟩,
  ⟨"212", "Bacon In…", true, ["- expired"]⟩,
  ⟨"213", "Nurses (…", true, ["- spent"]⟩,
  ⟨"214", "Linen an…", false, []⟩,
  ⟨"215", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"216", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"217", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"218", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"219", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"220", "General …", true, ["- rev. 195…"]⟩,
  ⟨"221", "County C…", true, ["- spent"]⟩,
  ⟨"23", "Industri…", true, ["- spent"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Grass Se…", true, ["- rev. 195…"]⟩,
  ⟨"27", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"28", "Trunk Ro…", false, ["Am. - 19…"]⟩
]
private def catalogueNumbers : List String := ["184", "186", "187", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "20", "200", "201", "202", "203", "204", "205", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "23", "25", "26", "27", "28"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
