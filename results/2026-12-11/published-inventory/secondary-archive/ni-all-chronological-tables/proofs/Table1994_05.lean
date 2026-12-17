import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"329", "Remand (…", false, []⟩,
  ⟨"33", "Medicine…", false, []⟩,
  ⟨"330", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"331", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"332", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Route B2…", false, []⟩,
  ⟨"334", "Medicine…", false, []⟩,
  ⟨"335", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"336", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"337", "Litter (…", false, []⟩,
  ⟨"338", "Litter (…", false, []⟩,
  ⟨"339", "Air Qual…", false, []⟩,
  ⟨"34", "Medicine…", false, []⟩,
  ⟨"340", "Milk Mar…", false, []⟩,
  ⟨"341", "Milk Mar…", false, []⟩,
  ⟨"342", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"344", "Criminal…", false, []⟩,
  ⟨"345", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"346", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"347", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"348", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"349", "Mental H…", false, []⟩,
  ⟨"35", "Bovine E…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Criminal…", false, []⟩,
  ⟨"351", "Criminal…", false, []⟩,
  ⟨"352", "Litter (…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Route U2…", false, []⟩,
  ⟨"356", "Bus Lane…", false, []⟩,
  ⟨"357", "Medicine…", false, []⟩,
  ⟨"358", "Medicine…", false, []⟩,
  ⟨"359", "Medicine…", false, []⟩,
  ⟨"36", "Ballycol…", false, []⟩,
  ⟨"360", "Deseason…", false, []⟩,
  ⟨"361", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"362", "Chichest…", false, []⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"364", "Motor Ve…", false, ["Art. 2 r…"]⟩,
  ⟨"365", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Gas Supp…", false, []⟩,
  ⟨"368", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"369", "Remand (…", false, []⟩,
  ⟨"37", "Child Su…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Regs. 12…"]⟩,
  ⟨"370", "Social S…", false, ["Reg. 5 r…"]⟩,
  ⟨"371", "Muskett …", false, []⟩,
  ⟨"372", "Wills an…", false, []⟩,
  ⟨"373", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"374", "Roads (S…", false, ["Sch. 1 r…"]⟩
]
private def catalogueNumbers : List String := ["329", "330", "331", "332", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "356", "360", "361", "363", "364", "365", "366", "367", "368", "369", "37", "370", "372", "373", "374"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
