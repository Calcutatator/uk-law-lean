import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"332", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"333", "T4 Lisbu…", false, []⟩,
  ⟨"334", "T5 Craig…", false, []⟩,
  ⟨"335", "Electric…", false, ["Reg. 15 …"]⟩,
  ⟨"336", "Special …", false, ["Sch. am.…"]⟩,
  ⟨"337", "Special …", false, []⟩,
  ⟨"338", "Dunhill …", false, []⟩,
  ⟨"339", "Special …", false, []⟩,
  ⟨"34", "Social S…", false, []⟩,
  ⟨"340", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Police S…", false, ["Sch. rev…"]⟩,
  ⟨"342", "Pension …", false, []⟩,
  ⟨"343", "Pension …", false, []⟩,
  ⟨"344", "Pension …", false, ["Reg. 3 a…"]⟩,
  ⟨"345", "Employme…", false, []⟩,
  ⟨"346", "Off-Stre…", false, []⟩,
  ⟨"347", "Prohibit…", false, []⟩,
  ⟨"348", "Road Rac…", true, []⟩,
  ⟨"349", "Shrimp F…", false, ["Art. 2 a…"]⟩,
  ⟨"35", "Poultry …", true, ["- rev. 201…"]⟩,
  ⟨"350", "Sea Fish…", false, ["Art. 24 …"]⟩,
  ⟨"351", "Educatio…", false, ["Reg. 4 r…"]⟩,
  ⟨"352", "Planning…", false, []⟩,
  ⟨"353", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"354", "Medicine…", false, []⟩,
  ⟨"355", "Medicine…", false, []⟩,
  ⟨"356", "Food Hyg…", true, ["- rev. 200…"]⟩,
  ⟨"357", "Occupati…", false, []⟩,
  ⟨"358", "Clowney …", false, []⟩,
  ⟨"359", "Misuse o…", false, []⟩,
  ⟨"36", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"360", "Misuse o…", false, []⟩,
  ⟨"361", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"362", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"364", "Pension …", false, ["Reg. 2 r…"]⟩,
  ⟨"365", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Moneymor…", false, []⟩,
  ⟨"367", "Educatio…", false, []⟩,
  ⟨"368", "Health a…", false, []⟩,
  ⟨"369", "General …", false, []⟩,
  ⟨"37", "Social S…", false, []⟩,
  ⟨"370", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"371", "Special …", false, []⟩,
  ⟨"372", "Marketin…", true, ["- rev. 201…"]⟩,
  ⟨"373", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"374", "Income-r…", true, ["- rev. 200…"]⟩,
  ⟨"375", "Pensions…", false, []⟩,
  ⟨"376", "Industri…", true, ["- rev. 202…"]⟩,
  ⟨"377", "Occupati…", false, []⟩,
  ⟨"378", "Pensions…", false, ["Reg. 5 s…", "Reg. 15 …"]⟩
]
private def catalogueNumbers : List String := ["332", "335", "336", "337", "339", "34", "340", "341", "342", "343", "344", "345", "349", "35", "350", "351", "352", "353", "356", "357", "359", "36", "360", "361", "362", "363", "364", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
