import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"190", "Skimmed …", true, ["- rev. 199…"]⟩,
  ⟨"191", "Milk Mar…", false, []⟩,
  ⟨"192", "Food Sta…", true, ["- rev. 196…"]⟩,
  ⟨"193", "Belfast …", true, ["- spent"]⟩,
  ⟨"194", "Local Au…", true, ["- spent"]⟩,
  ⟨"195", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Local", true, []⟩,
  ⟨"197", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"199", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"2", "National…", false, []⟩,
  ⟨"20", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"200", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"202", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"203", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"204", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"205", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"206", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"207", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Lead in …", true, ["- rev. 197…"]⟩,
  ⟨"209", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Northern…", true, ["- spent"]⟩,
  ⟨"210", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"211", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"215", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"216", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"217", "Housing …", true, ["- spent"]⟩,
  ⟨"218", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"219", "National…", false, []⟩,
  ⟨"22", "Health S…", true, ["- spent"]⟩,
  ⟨"220", "Family A…", false, []⟩,
  ⟨"221", "National…", true, ["- rev. 197…"]⟩,
  ⟨"222", "National…", true, ["- spent"]⟩,
  ⟨"223", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"224", "National…", false, ["Appl. wi…", "Mod. - 1…"]⟩
]
private def catalogueNumbers : List String := ["188", "19", "190", "191", "192", "193", "194", "195", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
