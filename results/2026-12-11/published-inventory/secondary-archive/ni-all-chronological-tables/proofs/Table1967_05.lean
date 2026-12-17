import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"316", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"317", "Toys (Sa…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Metallif…", true, ["- spent"]⟩,
  ⟨"319", "Sunday B…", true, ["- expired"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"320", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"321", "Milk Mar…", true, ["- spent"]⟩,
  ⟨"322", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"323", "Foot and…", true, ["- spent"]⟩,
  ⟨"324", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"325", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Housing …", true, ["- spent"]⟩,
  ⟨"328", "Housing …", true, ["- spent"]⟩,
  ⟨"329", "Reports …", true, ["- rev. 196…"]⟩,
  ⟨"33", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"330", "Spring T…", true, ["- spent"]⟩,
  ⟨"331", "Housing …", true, ["- spent"]⟩,
  ⟨"332", "Criminal…", true, ["- spent"]⟩,
  ⟨"333", "Local", true, []⟩,
  ⟨"334", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"335", "Local", true, []⟩,
  ⟨"336", "Increase…", false, []⟩,
  ⟨"337", "Local Go…", true, ["- spent"]⟩,
  ⟨"338", "Industri…", false, []⟩,
  ⟨"339", "Fishing …", true, ["- rev. 196…"]⟩,
  ⟨"34", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"340", "Local", true, []⟩,
  ⟨"341", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"342", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"343", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"344", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"345", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"346", "Mink O.", false, []⟩,
  ⟨"347", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"348", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"349", "Housing …", true, ["- spent"]⟩,
  ⟨"35", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"36", "County C…", true, ["- spent"]⟩,
  ⟨"37", "Ulster T…", true, ["- rev. 198…"]⟩,
  ⟨"38", "Hire-Pur…", false, []⟩,
  ⟨"39", "Governme…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"40", "Industri…", true, ["- spent"]⟩,
  ⟨"41", "Pedestri…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Civil Au…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["316", "317", "318", "320", "321", "322", "323", "324", "325", "327", "328", "329", "33", "330", "331", "332", "334", "336", "337", "338", "339", "34", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "36", "37", "38", "39", "4", "40", "41", "42"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
