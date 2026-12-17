import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"261", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"262", "Fire Ser…", true, ["- rev. 194…"]⟩,
  ⟨"263", "National…", false, []⟩,
  ⟨"264", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"265", "General …", true, ["- rev. 197…"]⟩,
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"268", "Pigs Mar…", false, []⟩,
  ⟨"269", "Ulster T…", true, ["- spent"]⟩,
  ⟨"27", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"270", "Road Veh…", false, []⟩,
  ⟨"271", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"272", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"273", "Laundry …", true, ["- rev. 194…"]⟩,
  ⟨"274", "General …", true, ["- rev. 194…"]⟩,
  ⟨"275", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Factorie…", true, ["- rev. 195…"]⟩,
  ⟨"278", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"279", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"28", "National…", true, ["- spent"]⟩,
  ⟨"280", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"281", "Public H…", true, ["- spent"]⟩,
  ⟨"282", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"284", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"285", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"286", "Lloyds (…", true, ["- spent"]⟩,
  ⟨"287", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"288", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"289", "Milk and…", true, ["- rev. 195…"]⟩,
  ⟨"29", "Port San…", true, ["- rev. 195…"]⟩,
  ⟨"290", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Rope, Tw…", true, ["- rev. 194…"]⟩,
  ⟨"292", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"293", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"294", "Health S…", true, ["- spent"]⟩,
  ⟨"295", "Shipbuil…", true, ["- rev. 197…"]⟩,
  ⟨"296", "Health S…", true, ["- spent"]⟩,
  ⟨"297", "Mental H…", true, ["- spent"]⟩,
  ⟨"298", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"299", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Superann…", false, []⟩,
  ⟨"300", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"301", "Tillage …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["261", "262", "263", "264", "265", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "30", "301"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .spent] := by decide +kernel
