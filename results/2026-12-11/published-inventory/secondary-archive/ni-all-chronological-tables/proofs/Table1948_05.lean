import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"302", "Employer…", true, ["- rev. 196…"]⟩,
  ⟨"303", "Mental H…", true, ["- spent"]⟩,
  ⟨"304", "Civil En…", true, ["- spent"]⟩,
  ⟨"305", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"306", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"307", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"308", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"309", "Health S…", true, ["- spent"]⟩,
  ⟨"31", "Port San…", true, ["- spent"]⟩,
  ⟨"310", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"311", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"312", "Local", true, []⟩,
  ⟨"313", "National…", true, ["- rev. 195…"]⟩,
  ⟨"314", "Malone T…", true, ["- expired"]⟩,
  ⟨"315", "South Ar…", true, ["- spent"]⟩,
  ⟨"316", "Housing …", true, ["- expired"]⟩,
  ⟨"317", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"318", "Wages Co…", true, ["- spent"]⟩,
  ⟨"319", "Mental H…", true, ["- spent"]⟩,
  ⟨"32", "National…", true, ["- spent"]⟩,
  ⟨"320", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"321", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"322", "Mental H…", true, ["- spent"]⟩,
  ⟨"323", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"324", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"325", "Summons …", true, ["- spent"]⟩,
  ⟨"326", "Public H…", true, ["- spent"]⟩,
  ⟨"327", "Mental H…", true, ["- spent"]⟩,
  ⟨"328", "Bacon In…", true, ["- expired"]⟩,
  ⟨"329", "School H…", true, ["- spent"]⟩,
  ⟨"33", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"330", "Registra…", true, ["- spent"]⟩,
  ⟨"331", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"332", "Health S…", true, ["- spent"]⟩,
  ⟨"333", "Public H…", true, ["- spent"]⟩,
  ⟨"334", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"335", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"336", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"337", "Family A…", true, ["- spent"]⟩,
  ⟨"338", "Superann…", false, []⟩,
  ⟨"339", "Superann…", false, []⟩,
  ⟨"34", "Tillage …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "313", "314", "315", "316", "317", "319", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent] := by decide +kernel
