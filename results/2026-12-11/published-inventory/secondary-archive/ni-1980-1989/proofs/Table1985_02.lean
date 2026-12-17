import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"197", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"198", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"199", "Roads (T…", true, []⟩,
  ⟨"2", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"20", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"200", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"201", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"202", "Schools …", true, ["- rev. 199…"]⟩,
  ⟨"203", "Route UR…", false, []⟩,
  ⟨"204", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"205", "Social S…", false, ["Appl. wi…", "Am. - 19…", "Mod. - 1…"]⟩,
  ⟨"206", "Suppleme…", false, []⟩,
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
  ⟨"242", "Route DR…", false, []⟩,
  ⟨"243", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"244", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"245", "Northern…", false, []⟩,
  ⟨"246", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"247", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["197", "198", "2", "20", "200", "201", "202", "204", "205", "206", "207", "208", "209", "21", "210", "213", "216", "218", "219", "22", "221", "222", "225", "226", "227", "229", "23", "230", "231", "232", "233", "234", "238", "24", "240", "243", "244", "245", "246", "247"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
