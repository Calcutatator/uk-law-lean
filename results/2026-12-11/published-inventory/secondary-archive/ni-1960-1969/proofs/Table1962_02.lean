import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"191", "National…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Health S…", true, ["- spent"]⟩,
  ⟨"193", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"194", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"195", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"196", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"198", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"199", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"2", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…"]⟩,
  ⟨"20", "Family A…", true, ["- spent"]⟩,
  ⟨"200", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Food Hyg…", true, ["- spent"]⟩,
  ⟨"203", "Census o…", true, ["- spent"]⟩,
  ⟨"204", "Legitima…", true, ["- rev. 196…"]⟩,
  ⟨"205", "Housing …", true, ["- spent"]⟩,
  ⟨"206", "Local", true, []⟩,
  ⟨"207", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Transit …", false, ["Am. - 19…"]⟩,
  ⟨"209", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"210", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"211", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Local", true, []⟩,
  ⟨"215", "Northern…", true, ["- expired"]⟩,
  ⟨"216", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Housing …", true, ["- spent"]⟩,
  ⟨"218", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"22", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"220", "Sunday B…", true, ["- expired"]⟩,
  ⟨"221", "Increase…", false, []⟩,
  ⟨"222", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"223", "Brucello…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"225", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"226", "Housing …", true, ["- spent"]⟩,
  ⟨"227", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"228", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"229", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"23", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"230", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"231", "Further …", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "202", "203", "205", "207", "208", "209", "21", "210", "211", "212", "213", "216", "217", "218", "219", "22", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
