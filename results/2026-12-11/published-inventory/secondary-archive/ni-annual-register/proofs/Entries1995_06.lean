import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Landing …", false, []⟩,
  ⟨"316", "One-Way …", false, []⟩,
  ⟨"317", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Sex Disc…", false, []⟩,
  ⟨"319", "One-Way …", false, []⟩,
  ⟨"32", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Fair Hil…", false, []⟩,
  ⟨"321", "The Mead…", false, []⟩,
  ⟨"322", "Wildlife…", false, []⟩,
  ⟨"323", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"324", "Water (T…", false, []⟩,
  ⟨"325", "Change o…", false, []⟩,
  ⟨"326", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"327", "Control …", false, ["Art. 3 a…"]⟩,
  ⟨"328", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Water (T…", false, []⟩,
  ⟨"33", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Road Rac…", true, []⟩,
  ⟨"331", "On-Stree…", false, []⟩,
  ⟨"332", "Disabled…", false, []⟩,
  ⟨"333", "Ballybri…", false, []⟩,
  ⟨"334", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"335", "Colebroo…", false, []⟩,
  ⟨"336", "Control …", false, []⟩,
  ⟨"337", "Back Str…", false, []⟩,
  ⟨"338", "Pneumoco…", false, []⟩,
  ⟨"339", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Fire Ser…", false, []⟩,
  ⟨"340", "Offshore…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 15 …", "Reg. 20 …", "Regs. 21…", "Sch. 1 i…", "Sch. 1A …", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 i…"]⟩,
  ⟨"341", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"342", "Employme…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Betting,…", false, ["Art. 3 r…", "Art. 4 r…", "Art. 5 r…", "Art. 7 r…", "Art. 8 r…", "Art. 10 …"]⟩,
  ⟨"344", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"345", "Offshore…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 17 …", "Reg. 19 …", "Reg. 22 …", "Regs. 22…", "Reg. 24 …", "Reg. 25 …", "Sch. 1 i…", "Sch.1 su…", "Sch. 2 r…"]⟩,
  ⟨"346", "Cushcape…", false, []⟩,
  ⟨"347", "Lough Na…", false, []⟩,
  ⟨"348", "Medicine…", false, []⟩,
  ⟨"349", "Springfi…", false, []⟩,
  ⟨"35", "Social S…", false, ["Regs. ex…", "Reg. 7 r…", "Reg. 11 …", "Reg. 13 …", "Reg. 17 …", "Reg. 17A…", "Reg. 17B…", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Regs. 24…", "Reg. 28 …", "Reg. 28A…", "Reg. 31 …", "Reg. 32 …"]⟩,
  ⟨"350", "Income S…", false, ["Reg. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

