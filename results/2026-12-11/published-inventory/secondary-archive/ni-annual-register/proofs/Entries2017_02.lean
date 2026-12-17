import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Parking …", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"172", "Environm…", true, ["- rev. 201…"]⟩,
  ⟨"173", "Restrict…", false, []⟩,
  ⟨"174", "Loading …", false, []⟩,
  ⟨"175", "Roads (C…", false, []⟩,
  ⟨"176", "Loans fo…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 14A…", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"177", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"178", "Parking …", false, ["Sch. 3 a…"]⟩,
  ⟨"179", "Parking …", false, ["Order am…", "Arts. 1-…", "Schs. 1,…"]⟩,
  ⟨"18", "Income S…", false, []⟩,
  ⟨"180", "Parking …", false, []⟩,
  ⟨"181", "Employer…", false, []⟩,
  ⟨"182", "Parking …", false, []⟩,
  ⟨"183", "Parking …", false, []⟩,
  ⟨"184", "Rate Rel…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …", "Reg. 19 …", "Reg. 24 …", "Reg. 25 …", "Reg. 29 …", "Reg. 38 …"]⟩,
  ⟨"185", "Jobseeke…", false, []⟩,
  ⟨"186", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"187", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"188", "Pharmace…", false, []⟩,
  ⟨"189", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"19", "County C…", false, []⟩,
  ⟨"190", "Welfare …", false, ["Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 8 r…", "Arts. 10…", "Art. 24 …"]⟩,
  ⟨"191", "Motor Ve…", false, []⟩,
  ⟨"192", "Manor, B…", false, []⟩,
  ⟨"193", "Granemor…", false, []⟩,
  ⟨"194", "Dalton S…", false, []⟩,
  ⟨"195", "Meadow L…", false, []⟩,
  ⟨"196", "One-Way …", false, []⟩,
  ⟨"197", "Urban Cl…", false, []⟩,
  ⟨"198", "Environm…", false, []⟩,
  ⟨"199", "Employme…", false, []⟩,
  ⟨"2", "Air Qual…", false, []⟩,
  ⟨"20", "A509 Der…", false, []⟩,
  ⟨"200", "Healthy …", false, []⟩,
  ⟨"201", "Natural …", false, []⟩,
  ⟨"202", "Waste Ma…", false, []⟩,
  ⟨"203", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"204", "Parking …", false, []⟩,
  ⟨"205", "Social S…", false, []⟩,
  ⟨"206", "On-Stree…", false, ["Sch. 2 a…", "Sch. 4 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

