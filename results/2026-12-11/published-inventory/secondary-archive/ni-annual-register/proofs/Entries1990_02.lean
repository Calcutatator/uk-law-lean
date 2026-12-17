import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Control …", false, []⟩,
  ⟨"172", "Self-Pro…", true, ["- rev. SI …"]⟩,
  ⟨"173", "Roads (T…", true, []⟩,
  ⟨"174", "Employme…", false, []⟩,
  ⟨"175", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"176", "Companie…", false, []⟩,
  ⟨"177", "Insolven…", false, []⟩,
  ⟨"178", "Roads (T…", true, []⟩,
  ⟨"179", "Roads (T…", true, []⟩,
  ⟨"18", "Rose Bro…", false, []⟩,
  ⟨"180", "Horse Ra…", false, []⟩,
  ⟨"181", "Harbour …", true, ["- rev. 200…"]⟩,
  ⟨"182", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"183", "Roads (T…", true, []⟩,
  ⟨"184", "Roads (T…", true, []⟩,
  ⟨"185", "Roads (T…", true, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Former R…", false, []⟩,
  ⟨"189", "St. Mary…", false, []⟩,
  ⟨"19", "Moyard C…", false, []⟩,
  ⟨"190", "Motor Ve…", false, ["Art. 3 a…", "Art. 4 a…", "Art. 4 r…", "Art. 7 a…"]⟩,
  ⟨"191", "General …", false, []⟩,
  ⟨"192", "One-Way …", false, []⟩,
  ⟨"193", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Preserve…", false, ["Reg. 2 a…", "Regs. 2A…", "Sch. 7 a…"]⟩,
  ⟨"195", "Home Pur…", false, []⟩,
  ⟨"196", "Petty Se…", true, ["- rev. 199…"]⟩,
  ⟨"197", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Divorce …", true, ["- rev. 201…"]⟩,
  ⟨"199", "Industri…", false, []⟩,
  ⟨"2", "Capacity…", true, ["- rev. 199…"]⟩,
  ⟨"20", "Former R…", false, []⟩,
  ⟨"200", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"201", "Public S…", false, []⟩,
  ⟨"202", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"203", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"204", "Personal…", false, ["Reg. 1 a…", "Reg. 2 a…", "Regs. 3,…", "Reg. 4 a…"]⟩,
  ⟨"205", "Personal…", false, ["Reg. 1 a…", "Reg. 3 a…"]⟩,
  ⟨"206", "Weights …", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

