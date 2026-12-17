import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"337", "Occupati…", false, []⟩,
  ⟨"338", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"339", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Control …", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …", "Sch. 7 a…"]⟩,
  ⟨"340", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Race Rel…", false, []⟩,
  ⟨"342", "Air Qual…", false, ["Sch. am.…"]⟩,
  ⟨"343", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"344", "Access t…", false, ["Sch. 2. …"]⟩,
  ⟨"345", "Company …", false, []⟩,
  ⟨"346", "Company …", false, []⟩,
  ⟨"347", "Companie…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Health a…", false, []⟩,
  ⟨"349", "Social F…", false, []⟩,
  ⟨"35", "Control …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 8 a…", "Sch. 2 a…"]⟩,
  ⟨"350", "Motor Ha…", true, ["- rev. 200…"]⟩,
  ⟨"351", "Social S…", false, ["Reg. 2. …"]⟩,
  ⟨"352", "Criminal…", false, []⟩,
  ⟨"353", "Food (Br…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"355", "Rehabili…", false, []⟩,
  ⟨"356", "Pharmace…", false, []⟩,
  ⟨"357", "Insolven…", false, ["Appl. wi…", "Rules 4,…"]⟩,
  ⟨"358", "Insolven…", false, ["Appl. wi…", "Rule 1 a…", "Rule 4 a…"]⟩,
  ⟨"359", "Insolven…", false, []⟩,
  ⟨"36", "Notifica…", true, ["- rev. SI …"]⟩,
  ⟨"360", "Food (Pi…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Food (Pe…", true, ["- rev. 201…"]⟩,
  ⟨"362", "Food (Ho…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Food (Fi…", true, ["- rev. 201…"]⟩,
  ⟨"364", "Stiles W…", false, []⟩,
  ⟨"365", "Time Off…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Fishing …", false, []⟩,
  ⟨"367", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 7 r…", "Reg. 8 a…"]⟩,
  ⟨"368", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"369", "Water Su…", false, []⟩,
  ⟨"37", "Public S…", false, ["Reg. 2 a…", "Reg. 5 s…", "Reg. 7 a…"]⟩,
  ⟨"370", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"371", "Motor Ve…", false, []⟩,
  ⟨"372", "Police (…", false, ["Reg. 3 r…"]⟩,
  ⟨"373", "State Pe…", false, []⟩,
  ⟨"374", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"375", "Horse Ra…", true, ["- rev. 200…"]⟩,
  ⟨"376", "Police (…", false, []⟩
]
private def catalogueNumbers : List String := ["337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363", "365", "366", "367", "369", "37", "370", "371", "372", "373", "375", "376"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
