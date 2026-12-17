import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Vehicles…", false, []⟩,
  ⟨"172", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"173", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Northern…", false, []⟩,
  ⟨"176", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"177", "National…", true, ["- spent"]⟩,
  ⟨"178", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Civil Au…", true, ["- spent"]⟩,
  ⟨"180", "Smoke Co…", false, ["- rev with…"]⟩,
  ⟨"181", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"182", "National…", true, ["- spent"]⟩,
  ⟨"183", "Housing …", false, []⟩,
  ⟨"184", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"185", "National…", true, ["- spent"]⟩,
  ⟨"186", "Medicine…", false, []⟩,
  ⟨"187", "Game Pre…", true, ["- expired"]⟩,
  ⟨"188", "Game Pre…", true, ["- spent"]⟩,
  ⟨"189", "National…", true, ["- spent"]⟩,
  ⟨"19", "Game Pre…", true, ["- expired"]⟩,
  ⟨"190", "National…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- spent"]⟩,
  ⟨"192", "Processi…", false, []⟩,
  ⟨"193", "Fresh an…", true, ["- rev. 197…"]⟩,
  ⟨"194", "National…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"196", "Industri…", false, []⟩,
  ⟨"197", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"198", "National…", true, ["- spent"]⟩,
  ⟨"199", "Medicine…", false, []⟩,
  ⟨"2", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"20", "Special …", true, ["- rev. 197…"]⟩,
  ⟨"200", "Medicine…", false, []⟩,
  ⟨"201", "Medicine…", false, []⟩,
  ⟨"202", "Medicine…", false, []⟩,
  ⟨"203", "Medicine…", false, []⟩,
  ⟨"204", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"205", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"206", "Electora…", false, ["Am. - 19…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .spent, .spent, .expired, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

