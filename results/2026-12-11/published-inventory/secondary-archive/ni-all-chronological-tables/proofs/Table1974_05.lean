import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"303", "Animal B…", false, []⟩,
  ⟨"304", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"305", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"306", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"307", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"308", "Housing …", false, []⟩,
  ⟨"309", "Local", true, []⟩,
  ⟨"31", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"310", "Fuel Con…", true, ["- rev. 197…"]⟩,
  ⟨"311", "No Detai…", true, []⟩,
  ⟨"312", "Census o…", false, []⟩,
  ⟨"313", "Nursing …", false, ["Regs. 2,…"]⟩,
  ⟨"314", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"315", "Housing …", false, []⟩,
  ⟨"316", "Friendly…", false, []⟩,
  ⟨"317", "Industri…", true, ["- rev. SI …"]⟩,
  ⟨"318", "Child-Mi…", true, ["- rev. 199…"]⟩,
  ⟨"319", "Teachers…", false, []⟩,
  ⟨"32", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"320", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"321", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"323", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"324", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"325", "Peripate…", true, ["- rev. 198…"]⟩,
  ⟨"326", "County C…", false, []⟩,
  ⟨"327", "Health S…", false, ["Am.- 197…", "Regs. 19…"]⟩,
  ⟨"328", "Youth Em…", true, ["- spent"]⟩,
  ⟨"329", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"330", "Cattle H…", false, []⟩,
  ⟨"331", "Sheep He…", false, []⟩,
  ⟨"332", "Local", true, []⟩,
  ⟨"333", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"334", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"335", "Police (…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Summary …", false, []⟩,
  ⟨"337", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"35", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"36", "Wild Bir…", true, ["- expired."]⟩,
  ⟨"37", "Electric…", true, ["- spent"]⟩,
  ⟨"38", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"4", "Shirtmak…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["303", "304", "305", "306", "307", "308", "31", "310", "312", "313", "314", "315", "316", "317", "318", "319", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "333", "334", "335", "336", "34", "35", "36", "38", "39", "4"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
