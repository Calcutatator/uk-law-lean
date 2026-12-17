import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"324", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"326", "Road Rac…", true, []⟩,
  ⟨"327", "Industri…", false, []⟩,
  ⟨"328", "Construc…", true, ["- rev. SI …"]⟩,
  ⟨"329", "Ballysil…", false, []⟩,
  ⟨"33", "Dry Clea…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Laragh R…", false, []⟩,
  ⟨"331", "Back Str…", false, []⟩,
  ⟨"332", "Housing …", false, []⟩,
  ⟨"333", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Fire Ser…", false, []⟩,
  ⟨"335", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Electric…", false, []⟩,
  ⟨"338", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"34", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"340", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"341", "Control …", true, ["- rev. SI …"]⟩,
  ⟨"342", "Control …", true, ["- rev. SI …"]⟩,
  ⟨"343", "Road Rac…", true, []⟩,
  ⟨"344", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"345", "Level Cr…", false, []⟩,
  ⟨"346", "General …", true, ["- rev. 199…"]⟩,
  ⟨"347", "Prohibit…", false, []⟩,
  ⟨"348", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"349", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"35", "One-Way …", false, []⟩,
  ⟨"350", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"351", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"352", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"353", "One-Way …", false, []⟩,
  ⟨"354", "Upper Mi…", false, []⟩,
  ⟨"355", "Charlemo…", false, []⟩,
  ⟨"356", "Wheatfie…", false, []⟩,
  ⟨"357", "Milk (Ce…", true, ["- rev. 200…"]⟩,
  ⟨"358", "Control …", false, []⟩,
  ⟨"359", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"360", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Island S…", false, []⟩,
  ⟨"362", "Moyard C…", false, []⟩,
  ⟨"363", "Route A2…", false, []⟩,
  ⟨"364", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"365", "Licensin…", false, []⟩,
  ⟨"366", "Motor Ve…", false, []⟩,
  ⟨"367", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"368", "Mayo Str…", false, []⟩,
  ⟨"369", "Meadowva…", false, []⟩,
  ⟨"37", "Companie…", false, []⟩,
  ⟨"370", "Route DR…", false, []⟩,
  ⟨"371", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"372", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"373", "Welfare …", false, []⟩,
  ⟨"374", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Blood Te…", false, []⟩,
  ⟨"376", "Agricult…", false, []⟩
]
private def catalogueNumbers : List String := ["324", "325", "327", "328", "33", "332", "334", "335", "337", "34", "340", "341", "342", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "357", "358", "359", "36", "360", "364", "365", "366", "367", "37", "371", "372", "373", "374", "375", "376"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
