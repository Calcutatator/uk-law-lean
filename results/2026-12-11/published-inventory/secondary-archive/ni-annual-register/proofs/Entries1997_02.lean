import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"172", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"173", "Identifi…", true, ["- rev. 200…"]⟩,
  ⟨"174", "Social S…", false, []⟩,
  ⟨"175", "Supreme …", false, []⟩,
  ⟨"176", "Supreme …", false, []⟩,
  ⟨"177", "Family P…", false, []⟩,
  ⟨"178", "County C…", false, []⟩,
  ⟨"179", "Magistra…", false, []⟩,
  ⟨"18", "Registra…", false, ["Sch. am.…"]⟩,
  ⟨"180", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"181", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Pharmace…", false, []⟩,
  ⟨"183", "Social S…", false, ["Mod. - 2…"]⟩,
  ⟨"184", "Health a…", false, []⟩,
  ⟨"185", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Curricul…", false, []⟩,
  ⟨"188", "Educatio…", false, []⟩,
  ⟨"189", "Curricul…", true, ["- rev. 201…"]⟩,
  ⟨"19", "Licensin…", false, ["Sch. am.…"]⟩,
  ⟨"190", "General …", true, ["- rev. 199…"]⟩,
  ⟨"191", "Health a…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 s…"]⟩,
  ⟨"192", "Pensions…", false, ["Art. 4 a…"]⟩,
  ⟨"193", "Pipeline…", false, ["Reg. 2 a…", "Regs. 20…", "Regs. 25…", "Reg. 29 …", "Reg. 31 …", "Sch. 2 a…", "Sch. 6 r…"]⟩,
  ⟨"194", "Gas Safe…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Gas Safe…", false, ["Regs. 2 …", "Reg, 7 a…", "Regs. 9 …", "Sch. 1 a…"]⟩,
  ⟨"196", "Disabled…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"198", "On-Stree…", false, ["Sch. am.…"]⟩,
  ⟨"199", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Temporar…", true, []⟩,
  ⟨"20", "Licensin…", false, ["Sch. am.…", "Sch. For…"]⟩,
  ⟨"200", "Northern…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"201", "Control …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"202", "Road Rac…", true, []⟩,
  ⟨"203", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Social S…", false, []⟩,
  ⟨"205", "Urban Cl…", false, ["Art. 3 r…"]⟩,
  ⟨"206", "Roads (S…", false, ["Sch. rev…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

