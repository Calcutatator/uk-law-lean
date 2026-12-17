import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"333", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"335", "Old Rout…", false, []⟩,
  ⟨"336", "Fire Ser…", false, []⟩,
  ⟨"337", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"338", "Nursing …", true, ["- rev. 200…"]⟩,
  ⟨"339", "Social S…", false, []⟩,
  ⟨"34", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"340", "Social S…", false, ["Reg. 5 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 13 …"]⟩,
  ⟨"341", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"342", "Contract…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"343", "Sorella …", false, []⟩,
  ⟨"344", "Teeavan …", false, []⟩,
  ⟨"345", "Suppleme…", false, []⟩,
  ⟨"346", "Legal Ai…", false, []⟩,
  ⟨"347", "County C…", false, []⟩,
  ⟨"348", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Fire Ser…", false, []⟩,
  ⟨"351", "Fire Ser…", false, []⟩,
  ⟨"352", "Fire Ser…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Fire Ser…", false, []⟩,
  ⟨"354", "Fire Ser…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Fire Ser…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Occupati…", false, []⟩,
  ⟨"357", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"358", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Magistra…", false, ["Rule 2 a…", "Rule 2 r…", "Rule 3 a…", "Rule 3 r…", "Rule 3A …", "Rule 4 a…", "Rule 5 a…", "Rule 6 a…", "Rule 7 a…", "Rule 7 r…", "Rule 8 a…", "Rule 9 a…", "Rule 9 r…", "Rule 10 …", "Rule 11 …", "Rule 12 …", "Rule 13 …", "Rule 14 …", "Rule 16 …", "Rule 17 …", "Rule 18 …", "Rule 19 …", "Rules 16…", "Rule 20 …"]⟩,
  ⟨"36", "Control …", true, ["- rev. 199…"]⟩,
  ⟨"360", "Judgment…", false, []⟩,
  ⟨"361", "Judgment…", false, []⟩,
  ⟨"362", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Social S…", false, []⟩,
  ⟨"364", "Animals …", false, []⟩,
  ⟨"365", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"366", "Medicine…", false, []⟩,
  ⟨"367", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"369", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Perambul…", false, []⟩,
  ⟨"370", "Little K…", false, []⟩,
  ⟨"38", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"39", "Sealing …", true, ["- rev. 199…"]⟩,
  ⟨"4", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"40", "Caseins …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["333", "334", "336", "337", "338", "339", "34", "340", "341", "342", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "368", "369", "37", "38", "39", "4", "40"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
