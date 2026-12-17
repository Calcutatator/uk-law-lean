import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"31", "Electric…", true, ["- rev. SI1…"]⟩,
  ⟨"310", "Float Si…", true, ["- rev. 198…"]⟩,
  ⟨"311", "Pigs Mar…", false, []⟩,
  ⟨"312", "Selectiv…", true, ["- spent"]⟩,
  ⟨"313", "National…", true, ["- rev. 197…"]⟩,
  ⟨"314", "Petty Se…", true, ["- spent"]⟩,
  ⟨"315", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"316", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"317", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"319", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"320", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"321", "Judgment…", false, []⟩,
  ⟨"322", "Poultry …", true, ["- spent"]⟩,
  ⟨"323", "Ministry…", false, []⟩,
  ⟨"324", "Processi…", false, ["Am.- 198…"]⟩,
  ⟨"325", "Public S…", false, []⟩,
  ⟨"326", "Housing …", true, ["- spent"]⟩,
  ⟨"327", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"328", "Electric…", true, ["- spent"]⟩,
  ⟨"329", "Emergenc…", true, ["- spent"]⟩,
  ⟨"33", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"330", "Local", true, []⟩,
  ⟨"331", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"332", "Radioact…", false, []⟩,
  ⟨"333", "Housing …", true, ["- spent"]⟩,
  ⟨"334", "Local", true, []⟩,
  ⟨"335", "Poultry …", false, ["Am.- 197…"]⟩,
  ⟨"336", "Superann…", false, []⟩,
  ⟨"337", "National…", true, ["- rev. 197…"]⟩,
  ⟨"338", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"339", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"34", "Sheep He…", false, []⟩,
  ⟨"340", "County C…", false, []⟩,
  ⟨"341", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"342", "Weights …", false, []⟩,
  ⟨"343", "County C…", true, ["- spent"]⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"346", "Weights …", false, ["Am.- 197…"]⟩,
  ⟨"347", "Electora…", true, ["- spent"]⟩,
  ⟨"348", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"349", "Judgment…", true, ["- rev. 197…"]⟩,
  ⟨"35", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"350", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"351", "Road Ser…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["31", "310", "311", "312", "313", "314", "315", "316", "317", "32", "321", "322", "323", "324", "325", "326", "327", "329", "33", "331", "332", "333", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "345", "346", "347", "348", "349", "35", "350", "351"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
