import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Magistra…", false, ["Rule 1 a…"]⟩,
  ⟨"532", "Magistra…", false, ["Rule 1 a…", "Rules 2,…", "Rule 5 a…"]⟩,
  ⟨"533", "Magistra…", false, []⟩,
  ⟨"534", "Genetica…", false, ["Reg. 2 r…"]⟩,
  ⟨"535", "Springfi…", false, []⟩,
  ⟨"536", "Central …", false, []⟩,
  ⟨"537", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"538", "Magistra…", false, []⟩,
  ⟨"539", "Medicine…", false, []⟩,
  ⟨"54", "Prohibit…", false, []⟩,
  ⟨"540", "Beef Bon…", true, ["- rev. 200…"]⟩,
  ⟨"541", "Social S…", false, ["Reg. 1 a…", "Reg. 17 …"]⟩,
  ⟨"542", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"543", "Rules of…", false, []⟩,
  ⟨"544", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"545", "Company …", false, []⟩,
  ⟨"546", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"547", "Pharmace…", false, []⟩,
  ⟨"548", "Zoonoses…", false, []⟩,
  ⟨"549", "Amblesid…", false, []⟩,
  ⟨"55", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"550", "Route C2…", false, []⟩,
  ⟨"551", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"552", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"553", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"554", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"555", "Construc…", false, ["Reg. 2 a…", "Reg. 5 s…"]⟩,
  ⟨"556", "Medicine…", false, []⟩,
  ⟨"56", "Personal…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 s…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 s…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9 m…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"57", "Road Tra…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 s…"]⟩,
  ⟨"58", "Roads (S…", false, []⟩,
  ⟨"59", "Route U2…", false, []⟩,
  ⟨"6", "Rates (M…", true, ["- rev. 199…"]⟩,
  ⟨"60", "Route A2…", false, []⟩,
  ⟨"61", "County C…", false, []⟩,
  ⟨"62", "Magistra…", false, ["Pt. 8 am…", "Pt. 10 s…", "Pt. 10A …", "Rule 3 a…", "Rule 4 a…", "Rule. 5 …", "Rule 11 …", "Rule 11A…", "Rule 14A…", "Rule 17 …", "Sch. For…", "Sch. 10 …"]⟩,
  ⟨"63", "Magistra…", false, ["Rule 2 a…", "Sch. For…"]⟩,
  ⟨"64", "Road Rac…", true, []⟩,
  ⟨"65", "Level Cr…", false, []⟩,
  ⟨"66", "Level Cr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

