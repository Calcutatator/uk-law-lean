import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"184", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"185", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"186", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"187", "Civil Au…", true, ["- spent"]⟩,
  ⟨"188", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"189", "Milk Reg…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Parliame…", true, ["- supersed…"]⟩,
  ⟨"190", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"191", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"192", "General …", true, ["- spent"]⟩,
  ⟨"193", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"194", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"195", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Health S…", true, ["- spent"]⟩,
  ⟨"197", "Governme…", true, ["- spent"]⟩,
  ⟨"198", "Governme…", true, ["- spent"]⟩,
  ⟨"199", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Milk and…", true, ["- rev. 195…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"203", "Transpor…", true, ["- spent"]⟩,
  ⟨"204", "Public S…", false, ["- rev. wit…"]⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"207", "Malone T…", true, ["- expired"]⟩,
  ⟨"208", "Bakehous…", true, ["- expired."]⟩,
  ⟨"209", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"21", "National…", true, ["- rev. 196…"]⟩,
  ⟨"210", "Training…", true, ["- spent"]⟩,
  ⟨"211", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"213", "Road Veh…", true, ["- spent"]⟩,
  ⟨"214", "Local Go…", true, ["- spent"]⟩,
  ⟨"215", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"216", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"217", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"218", "Trunk Ro…", false, ["- spent"]⟩,
  ⟨"219", "Ulster T…", false, ["- spent"]⟩,
  ⟨"22", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"220", "Bacon In…", false, ["- expired"]⟩,
  ⟨"221", "Road Veh…", false, []⟩,
  ⟨"222", "Census o…", false, ["- expired"]⟩,
  ⟨"223", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"224", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"225", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"226", "South Ar…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["184", "186", "187", "188", "189", "19", "190", "191", "192", "193", "195", "196", "197", "198", "199", "20", "202", "203", "204", "206", "207", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
