import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"134", "Rathmore…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

