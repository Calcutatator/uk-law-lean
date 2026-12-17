import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"355", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"356", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"357", "Local", true, []⟩,
  ⟨"358", "Mines Ac…", true, ["- spent"]⟩,
  ⟨"359", "Industri…", false, ["Regs. ex…", "Regs. am…"]⟩,
  ⟨"36", "Sheep He…", true, []⟩,
  ⟨"360", "Mineral …", true, ["- spent"]⟩,
  ⟨"361", "Grants a…", true, ["- spent"]⟩,
  ⟨"37", "Traffic …", true, ["- rev. 197…"]⟩,
  ⟨"38", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"39", "Royal Ul…", false, []⟩,
  ⟨"4", "Criminal…", false, []⟩,
  ⟨"40", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"41", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"42", "National…", true, ["- rev. 197…"]⟩,
  ⟨"43", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"44", "National…", true, ["- rev. 197…"]⟩,
  ⟨"45", "National…", true, ["- rev. 197…"]⟩,
  ⟨"46", "Abstract…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"48", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"49", "Horse Br…", true, ["- rev. 197…"]⟩,
  ⟨"5", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"50", "Housing …", true, ["- spent"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Reductio…", false, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Forestry…", false, []⟩,
  ⟨"57", "Clean Ai…", false, []⟩,
  ⟨"58", "Training…", true, ["- expired"]⟩,
  ⟨"59", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"6", "New Buil…", false, []⟩,
  ⟨"60", "Children…", false, []⟩,
  ⟨"61", "Londonde…", false, []⟩,
  ⟨"62", "Londonde…", false, []⟩,
  ⟨"63", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Ulster S…", false, []⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Criminal…", false, []⟩,
  ⟨"67", "Criminal…", false, []⟩,
  ⟨"68", "Magistra…", true, ["- spent"]⟩,
  ⟨"69", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"7", "National…", true, ["- spent"]⟩,
  ⟨"70", "7% Ulste…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["355", "356", "358", "359", "36", "360", "361", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "54", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "66", "67", "68", "69", "7", "70"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
