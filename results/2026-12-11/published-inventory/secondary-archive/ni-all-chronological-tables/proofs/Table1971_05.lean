import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"318", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"320", "Pigs Mar…", false, []⟩,
  ⟨"321", "Training…", true, ["- spent"]⟩,
  ⟨"322", "Medicine…", false, []⟩,
  ⟨"323", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"324", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"325", "Payments…", true, ["- rev. 197…"]⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"328", "Intoxica…", true, ["- spent"]⟩,
  ⟨"329", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"33", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"331", "Road Tra…", true, ["- spent"]⟩,
  ⟨"332", "Explosiv…", false, ["Regs. Co…", "Am.- 197…"]⟩,
  ⟨"333", "Cooking …", false, []⟩,
  ⟨"334", "Premium …", true, ["- rev. 197…"]⟩,
  ⟨"335", "Payments…", false, []⟩,
  ⟨"336", "Catering…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Catering…", true, ["- rev. 197…"]⟩,
  ⟨"338", "Suppleme…", false, []⟩,
  ⟨"339", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Jurors (…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Milk Rec…", true, ["- rev. 197…"]⟩,
  ⟨"341", "National…", true, ["- spent"]⟩,
  ⟨"342", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"343", "Health S…", true, ["- spent"]⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Local", true, []⟩,
  ⟨"347", "Petty Se…", false, []⟩,
  ⟨"348", "Petty Se…", false, ["Am.- 197…"]⟩,
  ⟨"349", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"35", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"350", "National…", false, []⟩,
  ⟨"351", "Injury W…", false, []⟩,
  ⟨"352", "Health S…", false, []⟩,
  ⟨"353", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"355", "County C…", false, []⟩,
  ⟨"356", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"358", "Linen an…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["318", "319", "32", "320", "321", "323", "324", "325", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
