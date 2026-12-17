import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Domestic…", true, ["- rev. 197…"]⟩,
  ⟨"280", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"281", "Weights …", true, ["- rev 1989…"]⟩,
  ⟨"282", "Weights …", true, ["- rev 1994…"]⟩,
  ⟨"283", "Weights …", true, ["- rev.1977…"]⟩,
  ⟨"284", "Pensions…", false, []⟩,
  ⟨"285", "Pensions…", false, []⟩,
  ⟨"286", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"287", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"288", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"289", "Livestoc…", false, []⟩,
  ⟨"29", "Domestic…", true, ["- rev. 197…"]⟩,
  ⟨"290", "No Detai…", true, []⟩,
  ⟨"291", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"292", "Ulster S…", false, []⟩,
  ⟨"293", "Royal Ul…", false, []⟩,
  ⟨"294", "Institut…", true, ["- spent"]⟩,
  ⟨"295", "Social S…", true, ["- expired"]⟩,
  ⟨"296", "Pensions…", false, ["Mod. - 1…"]⟩,
  ⟨"297", "Increase…", false, []⟩,
  ⟨"298", "Beef Sub…", false, []⟩,
  ⟨"299", "Northern…", true, ["- rev. SI …"]⟩,
  ⟨"3", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"30", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"300", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"301", "Firearm …", true, ["- rev. SI …"]⟩,
  ⟨"302", "Secondar…", true, ["- rev. 198…"]⟩,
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
  ⟨"314", "Motor Ve…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

