import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Suppleme…", false, []⟩,
  ⟨"208", "County C…", false, []⟩,
  ⟨"209", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"210", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"211", "Route C1…", false, []⟩,
  ⟨"212", "Route C2…", false, []⟩,
  ⟨"213", "Child Be…", false, []⟩,
  ⟨"214", "Road Rac…", true, []⟩,
  ⟨"215", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"216", "Industri…", false, []⟩,
  ⟨"217", "Road Rac…", true, []⟩,
  ⟨"218", "Social S…", false, []⟩,
  ⟨"219", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Dogs (Gr…", false, []⟩,
  ⟨"220", "Suffolk …", false, []⟩,
  ⟨"221", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"222", "Portball…", false, []⟩,
  ⟨"223", "Animal H…", false, []⟩,
  ⟨"224", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"225", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"226", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Social S…", false, []⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"23", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"230", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Industri…", false, []⟩,
  ⟨"233", "Industri…", false, []⟩,
  ⟨"234", "Industri…", false, []⟩,
  ⟨"235", "Route A5…", false, []⟩,
  ⟨"236", "Cregagh …", false, []⟩,
  ⟨"237", "Chief St…", false, []⟩,
  ⟨"238", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Roads (T…", true, []⟩,
  ⟨"24", "Traffic …", false, []⟩,
  ⟨"240", "Nature C…", false, []⟩,
  ⟨"241", "Back Str…", false, []⟩,
  ⟨"242", "Route DR…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

