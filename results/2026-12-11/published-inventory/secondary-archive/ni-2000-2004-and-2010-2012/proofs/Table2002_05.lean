import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"348", "Route A3…", false, []⟩,
  ⟨"349", "Northern…", false, []⟩,
  ⟨"35", "Notifica…", false, ["- rev. wit…"]⟩,
  ⟨"350", "Children…", false, []⟩,
  ⟨"351", "Social S…", false, []⟩,
  ⟨"352", "Local Go…", false, ["Regs. re…", "Spec. Pr…", "Reg. 4 a…", "Reg. 4B …", "Reg. 9 a…", "Reg. 10 …", "Reg. 19 …", "Reg. 22 …", "Reg. 33 …", "Reg. 41 …", "Reg. 44 …", "Reg. 44A…", "Reg. 46 …", "Reg. 57 …", "Reg. 68 …", "Reg. 76 …", "Reg. 76A…", "Reg. 77 …", "Reg. 78 …", "Reg. 78A…", "Reg. 79 …", "Reg. 84 …", "Reg. 107…", "Regs. 12…", "Reg. 127…", "Reg. 140…", "Reg. 141…", "Sch. 1 a…", "Sch. 3 r…", "Sch. 3 a…", "Sch. 6 a…"]⟩,
  ⟨"353", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Social S…", false, ["Reg. 2 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"355", "Maternit…", false, []⟩,
  ⟨"356", "Employme…", false, []⟩,
  ⟨"357", "Air Qual…", false, []⟩,
  ⟨"358", "Social S…", false, []⟩,
  ⟨"359", "Social S…", false, []⟩,
  ⟨"36", "Weights …", false, []⟩,
  ⟨"360", "Cycle Tr…", false, []⟩,
  ⟨"361", "Traffic …", false, []⟩,
  ⟨"362", "Loading …", false, []⟩,
  ⟨"363", "Social S…", false, ["Reg. 1 a…", "Reg. 4 r…"]⟩,
  ⟨"364", "Electric…", false, []⟩,
  ⟨"365", "Moore's …", false, []⟩,
  ⟨"366", "State Pe…", false, []⟩,
  ⟨"367", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"368", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"369", "Occupati…", false, []⟩,
  ⟨"37", "Coroners…", false, []⟩,
  ⟨"370", "Food Pro…", false, []⟩,
  ⟨"371", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"372", "Fisherie…", false, []⟩,
  ⟨"373", "Road Tra…", false, []⟩,
  ⟨"374", "Driving …", false, []⟩,
  ⟨"375", "Motor Ve…", false, []⟩,
  ⟨"376", "Legal Ai…", false, []⟩,
  ⟨"377", "Paternit…", false, ["Regs. am…", "Reg. 2 m…", "Reg. 2 a…", "Reg. 3 m…", "Reg. 3 a…", "Regs. 4 …", "Reg. 4 a…", "Regs. 8 …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Regs. 15…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21A…", "Reg. 21 …", "Reg. 22 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Regs. 28…", "Reg. 29 …"]⟩,
  ⟨"378", "Statutor…", false, ["Regs. am…", "Appl. wi…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 27A…", "Reg. 29 …", "Reg. 30 …", "Reg. 32 …", "Reg. 34 …", "Reg. 35A…", "Reg. 39 …", "Reg. 40 …", "Reg. 43 …"]⟩,
  ⟨"379", "Statutor…", false, ["Reg. 2 a…", "Reg. 11 …", "Reg. 14 …"]⟩,
  ⟨"38", "Stonard …", false, []⟩,
  ⟨"380", "Statutor…", false, ["Reg. 2 a…", "Reg. 2 s…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"381", "Statutor…", false, []⟩,
  ⟨"382", "Statutor…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 8 r…", "Sch. Ins…"]⟩,
  ⟨"383", "Motor Ve…", false, []⟩,
  ⟨"384", "Public S…", false, []⟩,
  ⟨"385", "Police (…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 7 r…"]⟩,
  ⟨"386", "Northen …", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 10 …"]⟩,
  ⟨"387", "Ballee R…", false, []⟩,
  ⟨"388", "Jobseeke…", false, []⟩,
  ⟨"389", "One-Way …", false, []⟩,
  ⟨"39", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"390", "Cycle Tr…", false, []⟩,
  ⟨"391", "Child Su…", false, []⟩
]
private def catalogueNumbers : List String := ["349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "363", "364", "366", "367", "368", "369", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "380", "381", "382", "383", "384", "385", "386", "388", "39", "391"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
