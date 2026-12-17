import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"322", "Traffic …", false, []⟩,
  ⟨"323", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"324", "Route U4…", false, []⟩,
  ⟨"325", "One-Way …", false, []⟩,
  ⟨"326", "Industri…", false, []⟩,
  ⟨"327", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"328", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"33", "Dogs (Ex…", false, []⟩,
  ⟨"330", "Social S…", false, []⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Imported…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Temporar…", true, []⟩,
  ⟨"335", "Register…", false, ["- rev. wit…"]⟩,
  ⟨"336", "Level Cr…", false, []⟩,
  ⟨"337", "Level Cr…", false, []⟩,
  ⟨"338", "Level Cr…", false, []⟩,
  ⟨"339", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"340", "Child Su…", false, ["Appl. wi…", "Rev. wit…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 8 r…", "Reg. 8D …", "Reg. 10 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 29 …", "Reg. 31 …", "Reg. 31A…", "Regs. 38…", "Reg. 39 …", "Reg. 39Z…", "Reg. 51A…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"341", "Child Su…", false, ["Appl. wi…", "Rev. wit…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10A…", "Reg. 10B…", "Reg. 10C…", "Reg. 11 …", "Reg. 15 …", "Reg. 18 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3B …", "Sch. 4 r…", "Sch. 4 a…"]⟩,
  ⟨"342", "Child Su…", false, ["Ref to -…", "Pt. II h…", "Pt. III …", "Pt. IV r…", "Reg. 1 a…", "Reg. 2 a…", "Regs. 1,…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 10B…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"343", "Carmeen …", false, []⟩,
  ⟨"344", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"346", "Mourne V…", false, []⟩,
  ⟨"347", "Child Su…", false, []⟩,
  ⟨"348", "Temporar…", true, []⟩,
  ⟨"349", "Pinkerto…", false, []⟩,
  ⟨"35", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"350", "Road Rac…", true, []⟩,
  ⟨"351", "Road Rac…", true, []⟩,
  ⟨"352", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Prohibit…", false, []⟩,
  ⟨"355", "Annareag…", false, []⟩,
  ⟨"356", "Roads (C…", false, ["Sch. rev…"]⟩,
  ⟨"357", "Angling …", true, ["- rev. 200…"]⟩,
  ⟨"358", "Housing …", false, []⟩,
  ⟨"359", "Route C3…", false, []⟩,
  ⟨"36", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"360", "Rossnare…", false, []⟩,
  ⟨"361", "Route A2…", false, []⟩,
  ⟨"362", "Ormeau A…", false, []⟩,
  ⟨"363", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"364", "Bruslee …", false, []⟩,
  ⟨"365", "Back Str…", false, []⟩,
  ⟨"366", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Seagoe I…", false, []⟩,
  ⟨"368", "Route A4…", false, []⟩,
  ⟨"369", "Registra…", false, []⟩,
  ⟨"37", "General …", false, ["Whole Re…"]⟩,
  ⟨"370", "Vehicles…", false, []⟩,
  ⟨"371", "Magistra…", false, []⟩,
  ⟨"372", "County C…", false, ["Sch. rev…"]⟩,
  ⟨"373", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"374", "Docks (A…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["322", "323", "325", "326", "327", "328", "329", "33", "330", "332", "333", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "347", "35", "352", "353", "354", "357", "358", "36", "363", "366", "369", "37", "370", "371", "372", "373", "374"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
