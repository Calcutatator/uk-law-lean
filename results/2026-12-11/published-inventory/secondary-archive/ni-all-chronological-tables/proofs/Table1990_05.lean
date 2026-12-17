import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"34", "Poisons …", false, []⟩,
  ⟨"340", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"341", "Temporar…", true, []⟩,
  ⟨"342", "General …", false, ["Whole Re…"]⟩,
  ⟨"343", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"344", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"345", "Housing …", false, ["Regs. 2,…", "Reg. 5 r…", "Reg. 10 …"]⟩,
  ⟨"346", "Income S…", false, ["Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"347", "Family C…", false, []⟩,
  ⟨"348", "Employme…", false, []⟩,
  ⟨"349", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"35", "Social S…", false, ["Schs. 1,…"]⟩,
  ⟨"350", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"351", "Social S…", false, []⟩,
  ⟨"352", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"353", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Human Or…", false, []⟩,
  ⟨"356", "Human Or…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Human Or…", false, []⟩,
  ⟨"358", "Human Or…", false, ["Regs. 1,…", "Sch. am.…"]⟩,
  ⟨"359", "Former R…", false, []⟩,
  ⟨"36", "Hill Liv…", true, ["- rev. 199…"]⟩,
  ⟨"360", "Street T…", false, []⟩,
  ⟨"361", "General …", true, ["- rev. 199…"]⟩,
  ⟨"362", "Export o…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Welfare …", false, []⟩,
  ⟨"364", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"365", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"366", "Whiteroc…", false, []⟩,
  ⟨"367", "Divis Co…", false, []⟩,
  ⟨"368", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"369", "Olympia …", false, []⟩,
  ⟨"37", "Caseins …", true, ["- rev. 201…"]⟩,
  ⟨"370", "Medway S…", false, []⟩,
  ⟨"371", "Former R…", false, []⟩,
  ⟨"372", "Former R…", false, []⟩,
  ⟨"373", "Park Str…", false, []⟩,
  ⟨"374", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"375", "Income S…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"376", "Betting,…", false, []⟩,
  ⟨"377", "European…", false, []⟩,
  ⟨"378", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"379", "Occupati…", false, ["Reg. 1 a…", "Regs. 2,…", "Reg. 4 a…"]⟩,
  ⟨"38", "Pollutio…", true, ["- rev. 199…"]⟩,
  ⟨"380", "One-Way …", false, []⟩,
  ⟨"381", "General …", false, ["Whole Re…"]⟩,
  ⟨"382", "Company …", false, []⟩,
  ⟨"383", "Companie…", false, ["Sch. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["34", "340", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "36", "360", "361", "362", "363", "364", "365", "368", "37", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
