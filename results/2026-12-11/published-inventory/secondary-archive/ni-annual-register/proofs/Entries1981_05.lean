import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Footways…", true, ["- rev. 201…"]⟩,
  ⟨"281", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"282", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"283", "Packagin…", true, ["- rev. 198…"]⟩,
  ⟨"284", "Employme…", false, []⟩,
  ⟨"285", "Material…", true, ["- rev. 198…"]⟩,
  ⟨"286", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Local", true, []⟩,
  ⟨"288", "Sea-Fish…", true, ["- spent"]⟩,
  ⟨"289", "Industri…", false, []⟩,
  ⟨"29", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"290", "Industri…", false, []⟩,
  ⟨"291", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"292", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"293", "Pig Prod…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Industri…", false, []⟩,
  ⟨"297", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"298", "Sugar Co…", true, ["- rev. by …"]⟩,
  ⟨"299", "Homes In…", false, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"300", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"301", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Ulster S…", false, []⟩,
  ⟨"303", "Not prin…", true, []⟩,
  ⟨"304", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Food Lab…", true, ["- rev. 198…"]⟩,
  ⟨"306", "Not prin…", true, []⟩,
  ⟨"307", "Pensions…", false, []⟩,
  ⟨"308", "Welfare …", false, ["Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"309", "Belfast …", false, []⟩,
  ⟨"31", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"310", "Ulster S…", false, []⟩,
  ⟨"311", "Sheep Sc…", false, []⟩,
  ⟨"312", "Electric…", false, []⟩,
  ⟨"313", "Local", true, []⟩,
  ⟨"314", "Housing …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

