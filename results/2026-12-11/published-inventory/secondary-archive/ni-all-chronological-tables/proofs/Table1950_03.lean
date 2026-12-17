import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"31", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Road Tar…", true, ["- spent"]⟩,
  ⟨"33", "Excheque…", true, ["- expired"]⟩,
  ⟨"34", "Packing …", true, ["- rev. 199…"]⟩,
  ⟨"35", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"36", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Juvenile…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"39", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Bee Pest…", true, ["- spent"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"44", "Adoption…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Northern…", false, []⟩,
  ⟨"46", "Public H…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Order in…", true, ["- expired"]⟩,
  ⟨"5", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"50", "Milk and…", true, ["- rev.1952…"]⟩,
  ⟨"51", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Parliame…", true, ["susperse…"]⟩,
  ⟨"53", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"57", "Children…", true, ["- spent"]⟩,
  ⟨"58", "Probatio…", false, []⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"60", "National…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["227", "228", "229", "230", "231", "232", "233", "234", "24", "25", "26", "27", "28", "31", "32", "33", "34", "35", "36", "37", "38", "39", "4", "41", "43", "44", "45", "47", "48", "49", "5", "50", "51", "52", "53", "56", "57", "58", "6", "60"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .expired, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
