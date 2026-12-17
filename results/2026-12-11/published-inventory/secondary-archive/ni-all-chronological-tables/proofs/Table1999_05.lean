import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"336", "Animal F…", true, ["- rev. 199…"]⟩,
  ⟨"337", "Educatio…", false, []⟩,
  ⟨"338", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"339", "Civil Ev…", false, []⟩,
  ⟨"34", "Construc…", false, []⟩,
  ⟨"340", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"342", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"343", "Educatio…", false, ["Reg. 3 r…"]⟩,
  ⟨"344", "Control …", false, ["Art. 6 r…", "Sch. 2 r…"]⟩,
  ⟨"345", "Route U1…", false, []⟩,
  ⟨"346", "Social S…", false, []⟩,
  ⟨"347", "Route A3…", false, []⟩,
  ⟨"348", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Child Be…", false, []⟩,
  ⟨"35", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"350", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"351", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"352", "Electric…", true, ["- rev. 201…"]⟩,
  ⟨"353", "Local Go…", false, []⟩,
  ⟨"354", "Road Tra…", false, []⟩,
  ⟨"355", "Fair Emp…", false, []⟩,
  ⟨"356", "Dunluce …", false, []⟩,
  ⟨"357", "Food (An…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Motor Ve…", false, ["Reg. 6 r…"]⟩,
  ⟨"359", "Roads (S…", false, []⟩,
  ⟨"36", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"360", "Animal F…", true, ["- rev. 199…"]⟩,
  ⟨"361", "Market S…", false, []⟩,
  ⟨"362", "Controll…", false, ["Regs. mo…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 11 …", "Regs. 18…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"363", "Old Creb…", false, []⟩,
  ⟨"364", "Salaries…", false, []⟩,
  ⟨"365", "Social S…", false, []⟩,
  ⟨"366", "Electric…", false, []⟩,
  ⟨"367", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"368", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"369", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"37", "Brooklyn…", false, []⟩,
  ⟨"370", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"371", "Social S…", false, ["Art. 4 a…", "Art. 9 r…", "Arts. 14…", "Art. 18 …"]⟩,
  ⟨"372", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"373", "Waste an…", false, []⟩,
  ⟨"374", "Route U4…", false, []⟩,
  ⟨"375", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"376", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Bantry R…", false, []⟩,
  ⟨"378", "Occupati…", false, ["Reg. 2 a…"]⟩,
  ⟨"379", "Seeds (F…", true, ["- rev. 200…"]⟩,
  ⟨"38", "Route U4…", false, []⟩,
  ⟨"380", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"381", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"382", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"383", "Spreadab…", false, ["- rev. 200…"]⟩,
  ⟨"384", "Registra…", false, []⟩,
  ⟨"385", "Social S…", false, ["Reg. 3 r…", "Reg. 6 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"386", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"387", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["336", "337", "338", "339", "34", "342", "343", "346", "349", "35", "350", "351", "352", "353", "354", "355", "357", "358", "36", "360", "362", "364", "365", "366", "368", "369", "370", "371", "372", "373", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
