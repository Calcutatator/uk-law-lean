import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"145", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"147", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Equipmen…", false, []⟩,
  ⟨"15", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"150", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Malone T…", true, ["- expired"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Royal Ul…", false, []⟩,
  ⟨"157", "National…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"159", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Injury W…", false, ["- rev. wit…"]⟩,
  ⟨"160", "Factorie…", false, ["Am. - 19…"]⟩,
  ⟨"161", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"162", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Census o…", true, ["- expired"]⟩,
  ⟨"165", "Linen an…", true, ["- rev. No.…"]⟩,
  ⟨"166", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"167", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Superann…", true, ["- spent"]⟩,
  ⟨"169", "Diseases…", false, ["Am. - 19…"]⟩,
  ⟨"17", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"18", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"22", "National…", true, ["- rev. 196…"]⟩,
  ⟨"23", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"24", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"26", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"27", "Superann…", false, []⟩,
  ⟨"28", "Forestry…", true, ["- spent"]⟩,
  ⟨"29", "Housing …", true, ["- expired"]⟩,
  ⟨"3", "Rate of …", true, ["- expired"]⟩,
  ⟨"30", "Housing …", true, ["- spent"]⟩,
  ⟨"31", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Forestry…", false, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Training…", true, ["- expired"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Prisons:…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["145", "146", "147", "149", "15", "150", "151", "152", "156", "157", "158", "159", "16", "160", "161", "162", "164", "165", "166", "167", "168", "169", "17", "170", "18", "19", "20", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "33", "35", "37"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .spent] := by decide +kernel
