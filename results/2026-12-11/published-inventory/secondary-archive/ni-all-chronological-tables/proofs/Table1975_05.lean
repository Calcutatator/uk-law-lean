import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"309", "Child Be…", true, ["- spent"]⟩,
  ⟨"31", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Heating …", true, ["- rev. SI …"]⟩,
  ⟨"311", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"312", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"313", "Glazed C…", true, ["- rev. SI …"]⟩,
  ⟨"314", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"315", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"316", "Mediterr…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Northern…", true, ["- expired"]⟩,
  ⟨"319", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"320", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"323", "Fuel Con…", true, ["- rev. 197…"]⟩,
  ⟨"324", "Roads (T…", true, ["- expired"]⟩,
  ⟨"325", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"326", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"327", "Judgemen…", true, ["- rev. 197…"]⟩,
  ⟨"328", "Statisti…", false, []⟩,
  ⟨"329", "Sheep Im…", true, ["- spent"]⟩,
  ⟨"33", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"330", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"331", "Local", true, []⟩,
  ⟨"332", "Local", true, []⟩,
  ⟨"333", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"334", "Local", true, []⟩,
  ⟨"335", "Local", true, []⟩,
  ⟨"336", "Local", true, []⟩,
  ⟨"337", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"338", "Administ…", true, ["- spent"]⟩,
  ⟨"339", "Prison (…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Child In…", false, []⟩,
  ⟨"341", "Child In…", false, []⟩,
  ⟨"342", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"343", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"344", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"345", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"346", "Local", true, []⟩,
  ⟨"347", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"348", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"349", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"35", "Mines (E…", true, ["- rev. 201…"]⟩,
  ⟨"350", "Rope, Tw…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["309", "31", "310", "311", "312", "313", "314", "315", "316", "317", "319", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "333", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "347", "348", "349", "35", "350"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
