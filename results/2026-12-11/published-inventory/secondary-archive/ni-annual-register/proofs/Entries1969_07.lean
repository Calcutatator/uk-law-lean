import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"352", "Industri…", false, []⟩,
  ⟨"353", "Industri…", false, ["Am.- 197…", "Sch. 2 s…"]⟩,
  ⟨"354", "Industri…", true, ["- rev. SI …"]⟩,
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
  ⟨"61", "Londonde…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

