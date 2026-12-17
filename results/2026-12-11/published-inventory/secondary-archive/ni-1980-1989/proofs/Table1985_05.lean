import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"340", "Medicine…", false, []⟩,
  ⟨"341", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"342", "Foyle Ar…", false, []⟩,
  ⟨"343", "Curr, Co…", false, []⟩,
  ⟨"344", "Consumer…", false, ["- rev. wit…"]⟩,
  ⟨"345", "Poisons …", false, []⟩,
  ⟨"346", "Transfer…", false, []⟩,
  ⟨"347", "Election…", false, []⟩,
  ⟨"348", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Disabled…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Alkali, …", true, ["- rev. 199…"]⟩,
  ⟨"350", "Fees (In…", false, ["Art. 2 r…"]⟩,
  ⟨"351", "Police A…", true, ["- rev. 199…"]⟩,
  ⟨"352", "Calf Pre…", false, []⟩,
  ⟨"353", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Royal Ul…", false, []⟩,
  ⟨"36", "Ballinto…", false, []⟩,
  ⟨"360", "Motor Ve…", false, []⟩,
  ⟨"361", "Roads (T…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"364", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"365", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"368", "Police C…", false, []⟩,
  ⟨"369", "Medicine…", false, []⟩,
  ⟨"37", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"38", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Rates (R…", true, ["- expired"]⟩,
  ⟨"4", "Calf Pre…", false, []⟩,
  ⟨"40", "Rates (A…", true, ["- Null and…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"43", "Consumer…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Police C…", false, []⟩,
  ⟨"45", "Industri…", false, []⟩,
  ⟨"46", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"48", "Postgrad…", true, ["- spent"]⟩,
  ⟨"49", "Governme…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["341", "342", "344", "345", "346", "347", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "362", "364", "365", "366", "367", "368", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
