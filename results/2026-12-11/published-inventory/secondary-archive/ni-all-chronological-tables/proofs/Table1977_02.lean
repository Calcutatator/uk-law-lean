import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"189", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Motor Ve…", false, []⟩,
  ⟨"191", "Indictme…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Petty Se…", false, []⟩,
  ⟨"193", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Forest R…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"196", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Local", true, []⟩,
  ⟨"198", "Seven Sp…", true, ["- expired"]⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Social S…", false, []⟩,
  ⟨"20", "Industri…", false, []⟩,
  ⟨"200", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"201", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"203", "Glarryfo…", true, ["- expired"]⟩,
  ⟨"204", "Road Tra…", true, ["- spent"]⟩,
  ⟨"205", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"206", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"207", "Coroners…", false, []⟩,
  ⟨"208", "Game Pre…", true, ["- expired"]⟩,
  ⟨"209", "Prohibit…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Rates (R…", true, ["- expired"]⟩,
  ⟨"210", "Licence …", false, []⟩,
  ⟨"211", "Local", true, []⟩,
  ⟨"212", "River Br…", true, ["- expired"]⟩,
  ⟨"213", "Firemen'…", true, ["- invalid …"]⟩,
  ⟨"214", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"215", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"216", "Jurors (…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Medicine…", false, []⟩,
  ⟨"218", "Medicine…", false, []⟩,
  ⟨"219", "Medicine…", false, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Medicine…", false, []⟩,
  ⟨"221", "Medicine…", false, []⟩,
  ⟨"222", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Medicine…", false, []⟩,
  ⟨"224", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"225", "Medicine…", true, ["- spent"]⟩,
  ⟨"226", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "Agricult…", false, []⟩,
  ⟨"229", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"230", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"232", "Fodder P…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Police (…", false, []⟩,
  ⟨"235", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"237", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Warble F…", false, []⟩,
  ⟨"239", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"24", "Forestry…", false, []⟩
]
private def catalogueNumbers : List String := ["189", "19", "190", "191", "192", "193", "194", "195", "196", "2", "20", "200", "201", "202", "204", "205", "206", "207", "209", "21", "210", "213", "214", "215", "216", "226", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
