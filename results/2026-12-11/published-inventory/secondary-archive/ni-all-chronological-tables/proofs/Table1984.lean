import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Housing …", false, []⟩,
  ⟨"10", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Route B1…", false, []⟩,
  ⟨"101", "Hillsbor…", false, []⟩,
  ⟨"102", "Old Holy…", false, []⟩,
  ⟨"103", "Mountpot…", false, []⟩,
  ⟨"104", "Road Rac…", true, []⟩,
  ⟨"105", "Road Rac…", true, []⟩,
  ⟨"106", "Marriage…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Grasslan…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"11", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"110", "Rules of…", false, []⟩,
  ⟨"111", "Route IN…", false, []⟩,
  ⟨"112", "Taylor's…", false, []⟩,
  ⟨"113", "Clonavon…", false, []⟩,
  ⟨"114", "Raw Brae…", false, []⟩,
  ⟨"115", "Hawthorn…", false, []⟩,
  ⟨"116", "Bryson S…", false, []⟩,
  ⟨"117", "Measurin…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 5 a…", "Reg. 11 …", "Reg. 11A…", "Reg. 16A…", "Reg. 16 …", "Reg. 19A…", "Reg. 20 …", "Reg. 24 …", "Reg. 26 …", "Reg. 26A…", "Regs. 28…", "Reg. 30 …", "Regs. 33…", "Reg. 55A…", "Reg. 57 …", "Reg. 63 …", "Reg. 66 …"]⟩,
  ⟨"118", "Marketin…", false, []⟩,
  ⟨"119", "Road Rac…", true, []⟩,
  ⟨"12", "One-Way …", false, []⟩,
  ⟨"120", "Suppleme…", false, []⟩,
  ⟨"121", "Change o…", false, []⟩,
  ⟨"122", "Homes In…", false, []⟩,
  ⟨"123", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Industri…", false, []⟩,
  ⟨"125", "Restrict…", false, []⟩,
  ⟨"126", "Roads (S…", false, ["Sch. am.…", "Sch. rev…", "Sch. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"127", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"128", "Montrose…", false, []⟩,
  ⟨"129", "Road Rac…", true, []⟩,
  ⟨"13", "Register…", false, []⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Social S…", false, []⟩,
  ⟨"132", "Agricult…", false, []⟩,
  ⟨"133", "Agricult…", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"134", "Rathmore…", false, []⟩,
  ⟨"135", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Suppleme…", false, []⟩,
  ⟨"137", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"140", "Prohibit…", false, []⟩,
  ⟨"141", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"142", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"143", "Social S…", false, []⟩,
  ⟨"144", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Workmen'…", false, ["Regs. 3,…"]⟩,
  ⟨"146", "Springto…", false, []⟩,
  ⟨"147", "Route DR…", false, []⟩,
  ⟨"148", "Old Rout…", false, []⟩,
  ⟨"149", "Norglen …", false, []⟩,
  ⟨"15", "Social S…", false, []⟩,
  ⟨"150", "Restrict…", false, []⟩,
  ⟨"151", "Road Rac…", true, []⟩,
  ⟨"152", "Road Rac…", true, []⟩,
  ⟨"153", "Dogs (Gr…", false, ["Reg. 3 a…", "Reg. 5 a…", "Reg. 8 a…"]⟩,
  ⟨"154", "Roads (T…", false, []⟩,
  ⟨"155", "Restrict…", false, []⟩,
  ⟨"156", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"157", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"158", "One-Way …", true, ["- spent"]⟩,
  ⟨"159", "Road Rac…", true, []⟩,
  ⟨"16", "Equal Pa…", false, ["Reg. 3 a…", "Reg. 3 r…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "106", "107", "108", "109", "11", "110", "117", "118", "12", "120", "121", "122", "123", "124", "126", "127", "13", "131", "132", "133", "135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "15", "153", "156", "157", "158", "16"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel
