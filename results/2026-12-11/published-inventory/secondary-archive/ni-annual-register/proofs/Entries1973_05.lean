import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Police C…", false, ["- rev. 197…"]⟩,
  ⟨"280", "National…", true, ["- spent"]⟩,
  ⟨"281", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"282", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Local", true, []⟩,
  ⟨"284", "Local", true, []⟩,
  ⟨"285", "Local Go…", false, ["Am. - SI…"]⟩,
  ⟨"286", "Electora…", true, ["- rev. 197…"]⟩,
  ⟨"287", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"29", "Agricult…", false, []⟩,
  ⟨"290", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"292", "Milk and…", false, ["Am. - 19…"]⟩,
  ⟨"293", "Voluntar…", false, []⟩,
  ⟨"294", "Game Pre…", true, ["- expired"]⟩,
  ⟨"295", "Local Go…", false, []⟩,
  ⟨"296", "Health a…", false, []⟩,
  ⟨"297", "Gas Act …", false, []⟩,
  ⟨"298", "Gas (Dec…", false, ["Am. - 19…"]⟩,
  ⟨"299", "Local", true, []⟩,
  ⟨"3", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"30", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"300", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"301", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"302", "Local Go…", false, ["Am. - SI…"]⟩,
  ⟨"303", "Local Go…", false, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Housing …", false, []⟩,
  ⟨"306", "Housing …", false, []⟩,
  ⟨"307", "National…", true, ["- spent"]⟩,
  ⟨"308", "National…", true, ["- rev. 197…"]⟩,
  ⟨"309", "Local Go…", false, []⟩,
  ⟨"31", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Fire Ser…", false, []⟩,
  ⟨"311", "Enterpri…", false, []⟩,
  ⟨"312", "No Detai…", true, []⟩,
  ⟨"313", "Local Go…", false, ["Am. - 19…", "Art. 5 r…"]⟩,
  ⟨"314", "Royal Ul…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .spent, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

