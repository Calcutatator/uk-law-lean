import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Milk and…", true, ["- rev. 195…"]⟩,
  ⟨"188", "Scutch M…", true, ["- spent"]⟩,
  ⟨"189", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"190", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"191", "Landing …", true, ["- rev. 197…"]⟩,
  ⟨"192", "National…", true, ["- rev. 195…"]⟩,
  ⟨"193", "Road Hau…", true, ["- spent"]⟩,
  ⟨"194", "Drainage…", true, ["- spent"]⟩,
  ⟨"195", "Training…", true, ["- spent"]⟩,
  ⟨"196", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"197", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"198", "General …", true, ["- rev. 195…"]⟩,
  ⟨"199", "National…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"202", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"203", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"204", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"206", "Road Veh…", true, ["- rev. 196…"]⟩,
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
  ⟨"224", "Increase…", false, []⟩
]
private def catalogueNumbers : List String := ["187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "211", "212", "213", "214", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
