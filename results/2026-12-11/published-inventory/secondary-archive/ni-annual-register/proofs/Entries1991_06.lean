import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"316", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"317", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"318", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"319", "Control …", false, []⟩,
  ⟨"32", "Road Tra…", false, []⟩,
  ⟨"320", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"321", "Queen's …", false, []⟩,
  ⟨"322", "Back Str…", false, []⟩,
  ⟨"323", "Taxis (S…", true, ["- rev. 199…"]⟩,
  ⟨"324", "Fair Emp…", true, ["- rev. wit…"]⟩,
  ⟨"325", "Fair Emp…", true, ["- rev. wit…"]⟩,
  ⟨"326", "Family C…", false, ["Reg. 2 r…", "Reg. 7 r…"]⟩,
  ⟨"327", "Crown Co…", false, []⟩,
  ⟨"328", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Route U8…", false, []⟩,
  ⟨"33", "Road Rac…", true, []⟩,
  ⟨"330", "Rules of…", false, []⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"333", "Social S…", false, []⟩,
  ⟨"334", "Rules of…", false, []⟩,
  ⟨"335", "Rules of…", false, []⟩,
  ⟨"336", "Educatio…", false, []⟩,
  ⟨"337", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"338", "Income S…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 9 r…", "Regs. 11…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …"]⟩,
  ⟨"339", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Road Rac…", true, []⟩,
  ⟨"340", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"341", "Income S…", false, []⟩,
  ⟨"342", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"344", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"345", "Income S…", false, ["Reg. 2 r…"]⟩,
  ⟨"346", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"347", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"348", "Voluntar…", false, ["Sch. rev…"]⟩,
  ⟨"349", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"35", "Road Rac…", true, []⟩,
  ⟨"350", "\"Zebra\" …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

