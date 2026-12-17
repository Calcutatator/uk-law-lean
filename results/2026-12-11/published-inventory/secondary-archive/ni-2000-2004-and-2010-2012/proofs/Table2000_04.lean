import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"319", "Royal Ul…", false, ["Regs. ap…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 4 r…"]⟩,
  ⟨"32", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Royal Ul…", true, ["- rev. 201…"]⟩,
  ⟨"321", "Social F…", false, []⟩,
  ⟨"322", "Disabled…", false, []⟩,
  ⟨"323", "Airfield…", false, []⟩,
  ⟨"324", "Statutor…", false, ["Reg. 3 r…"]⟩,
  ⟨"325", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"326", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"327", "Bus Perm…", false, []⟩,
  ⟨"328", "Public S…", false, []⟩,
  ⟨"329", "Family P…", false, []⟩,
  ⟨"33", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Route U1…", false, []⟩,
  ⟨"331", "Motor Ve…", false, ["Reg. 3 a…"]⟩,
  ⟨"332", "", false, ["Welfare …", "", "Art. 3 a…"]⟩,
  ⟨"333", "Rates Re…", false, ["- rev. wit…"]⟩,
  ⟨"334", "", false, ["Flags (2…"]⟩,
  ⟨"335", "Pension …", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"336", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"337", "Torrens …", false, []⟩,
  ⟨"338", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"339", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"340", "Social F…", false, []⟩,
  ⟨"341", "Health a…", false, []⟩,
  ⟨"342", "New Valu…", false, []⟩,
  ⟨"343", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"344", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"345", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"346", "Common A…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"347", "Flags Re…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Sch. am.…"]⟩,
  ⟨"348", "Medicine…", false, []⟩,
  ⟨"349", "Personal…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 r…", "Reg. 5A …", "Reg. 5 a…", "Reg. 5 s…", "Reg. 6 r…"]⟩,
  ⟨"35", "Planning…", false, []⟩,
  ⟨"350", "Jobseeke…", false, ["Sch. 2 r…"]⟩,
  ⟨"351", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"352", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"353", "Control …", false, ["Arts. 2,…", "Sch. rev…"]⟩,
  ⟨"354", "Route U2…", false, []⟩,
  ⟨"355", "Route C3…", false, []⟩,
  ⟨"356", "Cashel D…", false, []⟩,
  ⟨"357", "Queen's …", false, []⟩,
  ⟨"358", "Child Su…", false, ["Art. 2 a…", "Sch. Pt.…"]⟩,
  ⟨"359", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"36", "Guarante…", false, []⟩,
  ⟨"360", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"361", "Child Be…", false, []⟩,
  ⟨"362", "Sharing …", false, ["Pt. 1 an…", "Pt. 2 an…", "Pt. 3 in…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"363", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"364", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"365", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"366", "Social S…", false, ["Regs. 1,…", "Sch. 3 r…"]⟩,
  ⟨"367", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"368", "Occupati…", false, []⟩,
  ⟨"369", "Social S…", false, ["Reg. 2 a…", "Regs. 11…"]⟩,
  ⟨"37", "Jobseeke…", false, []⟩,
  ⟨"370", "Prohibit…", false, []⟩,
  ⟨"371", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"372", "Back Str…", false, []⟩,
  ⟨"373", "Employme…", false, []⟩
]
private def catalogueNumbers : List String := ["319", "320", "321", "322", "324", "325", "327", "328", "329", "331", "332", "333", "334", "335", "336", "339", "340", "341", "342", "344", "346", "347", "349", "35", "350", "358", "36", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "37", "371", "373"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
