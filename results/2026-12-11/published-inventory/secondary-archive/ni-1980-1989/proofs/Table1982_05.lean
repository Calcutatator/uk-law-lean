import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"333", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"334", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"335", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"338", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"339", "Local", true, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"340", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"341", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"342", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"344", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"345", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"346", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"347", "Governme…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Local", true, []⟩,
  ⟨"349", "Cocoa an…", true, ["- rev. 200…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"351", "Police C…", false, []⟩,
  ⟨"352", "Bee Dise…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"355", "Local", true, []⟩,
  ⟨"356", "Road Tra…", false, []⟩,
  ⟨"357", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Fees (In…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Register…", false, []⟩,
  ⟨"360", "Local", true, []⟩,
  ⟨"361", "Foyle Ar…", false, []⟩,
  ⟨"362", "Midwifer…", false, []⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"364", "Freshwat…", false, []⟩,
  ⟨"365", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"366", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"367", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"368", "County C…", false, []⟩,
  ⟨"369", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"37", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"371", "Industri…", false, []⟩,
  ⟨"372", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"373", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"374", "Ulster S…", false, []⟩
]
private def catalogueNumbers : List String := ["333", "334", "335", "336", "337", "338", "340", "341", "342", "343", "344", "345", "346", "347", "349", "350", "351", "352", "353", "354", "356", "357", "358", "359", "36", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
