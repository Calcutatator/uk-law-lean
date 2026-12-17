import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"339", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Children…", false, []⟩,
  ⟨"340", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"341", "Social S…", false, []⟩,
  ⟨"342", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"344", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"345", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"346", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"347", "Great Pa…", false, []⟩,
  ⟨"348", "Hurkleto…", false, []⟩,
  ⟨"349", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"35", "Protecti…", false, []⟩,
  ⟨"350", "Social S…", false, ["Reg. 3 r…", "Reg. 7 r…", "Reg. 9 r…"]⟩,
  ⟨"351", "Building…", false, []⟩,
  ⟨"352", "North an…", true, ["- rev. 200…"]⟩,
  ⟨"353", "South an…", true, ["- rev. 200…"]⟩,
  ⟨"354", "North Do…", true, ["- rev 1998…"]⟩,
  ⟨"355", "Down Lis…", true, ["- rev 2007…"]⟩,
  ⟨"356", "Ards Dri…", false, []⟩,
  ⟨"357", "O'Neill …", false, []⟩,
  ⟨"358", "Criminal…", false, []⟩,
  ⟨"359", "Criminal…", false, []⟩,
  ⟨"36", "Andersto…", false, []⟩,
  ⟨"360", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Road Tra…", false, []⟩,
  ⟨"362", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 r…", "Regs. 3,…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8 r…", "Regs. 9,…", "Schs. 1,…", "Sch. 1 a…"]⟩,
  ⟨"363", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 7 a…", "Schs. 1,…", "Sch. 1 a…"]⟩,
  ⟨"364", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"365", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Lifting …", true, ["- rev. 199…"]⟩,
  ⟨"367", "Medicine…", true, ["- rev.1997…"]⟩,
  ⟨"368", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"369", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"37", "Workplac…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3 s…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 13 …", "Regs. 24…", "Reg. 25A…"]⟩,
  ⟨"370", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"371", "Sales, M…", false, []⟩,
  ⟨"372", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"373", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"374", "Route C9…", false, []⟩,
  ⟨"375", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"376", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"377", "Temporar…", true, []⟩,
  ⟨"378", "Undersiz…", true, ["- rev. 200…"]⟩,
  ⟨"379", "Regulati…", false, []⟩,
  ⟨"38", "Housing …", false, []⟩,
  ⟨"380", "Beef Cat…", false, []⟩,
  ⟨"381", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["339", "34", "340", "341", "342", "343", "344", "345", "346", "349", "35", "350", "351", "352", "353", "354", "355", "358", "359", "360", "361", "362", "363", "364", "365", "366", "368", "369", "37", "370", "371", "372", "373", "375", "376", "378", "379", "38", "380", "381"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
