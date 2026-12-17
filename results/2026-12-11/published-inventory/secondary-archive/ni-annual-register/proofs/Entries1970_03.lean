import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Emulsifi…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Colourin…", true, ["- rev. 197…"]⟩,
  ⟨"209", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Family A…", true, ["- rev. 198…"]⟩,
  ⟨"210", "Industri…", false, []⟩,
  ⟨"211", "College …", true, ["- rev. 197…"]⟩,
  ⟨"212", "Local", true, []⟩,
  ⟨"213", "Local", true, []⟩,
  ⟨"214", "Civil Au…", true, ["- spent"]⟩,
  ⟨"215", "Game Pre…", true, ["- expired"]⟩,
  ⟨"216", "Game Pre…", true, ["- expired"]⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Local", true, []⟩,
  ⟨"219", "Local", true, []⟩,
  ⟨"22", "National…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"220", "Local", true, []⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Smoke Co…", false, ["- rev with…"]⟩,
  ⟨"223", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Friendly…", false, []⟩,
  ⟨"225", "Industri…", false, []⟩,
  ⟨"226", "Local", true, []⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Family A…", true, ["- spent"]⟩,
  ⟨"230", "Industri…", false, []⟩,
  ⟨"231", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"232", "National…", false, []⟩,
  ⟨"233", "National…", false, []⟩,
  ⟨"234", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"235", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"237", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"238", "Developm…", false, []⟩,
  ⟨"239", "Schedule…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Sheep Sc…", false, ["Am. - 19…", "Art. 3 a…", "Arts. 11…", "Art. 13 …", "Arts. 14…", "Art. 17 …", "Sch. am.…"]⟩,
  ⟨"241", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"242", "Road Hau…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .spent, .expired, .expired, .local, .local, .local, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

