import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"172", "Public A…", false, []⟩,
  ⟨"173", "Rehabili…", false, []⟩,
  ⟨"174", "Whole of…", false, []⟩,
  ⟨"175", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"176", "County C…", false, []⟩,
  ⟨"177", "Sea Fish…", false, []⟩,
  ⟨"178", "Waste Ma…", false, []⟩,
  ⟨"179", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"18", "B2 Plant…", false, []⟩,
  ⟨"180", "Henry St…", false, []⟩,
  ⟨"181", "Cycle Ro…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Educatio…", false, []⟩,
  ⟨"184", "Fluorina…", true, ["- rev. 201…"]⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Charges …", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"187", "Taxis (B…", true, ["- rev. 202…"]⟩,
  ⟨"188", "Health a…", false, []⟩,
  ⟨"189", "One-Way …", false, []⟩,
  ⟨"19", "County C…", false, []⟩,
  ⟨"190", "Ridgeway…", false, []⟩,
  ⟨"191", "Pharmace…", false, ["Reg. 3 r…"]⟩,
  ⟨"192", "Health a…", false, []⟩,
  ⟨"193", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"194", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"195", "Domestic…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…"]⟩,
  ⟨"196", "Extingui…", false, []⟩,
  ⟨"197", "Ardnaval…", false, []⟩,
  ⟨"198", "Ballyclo…", false, []⟩,
  ⟨"199", "Parking …", false, ["Art. 2 a…", "Art. 4A …", "Art. 5 a…", "Sch. 2A …", "Sch. 3 a…"]⟩,
  ⟨"2", "Beef and…", true, ["- rev. 201…"]⟩,
  ⟨"20", "Special …", false, []⟩,
  ⟨"200", "Parking …", false, []⟩,
  ⟨"201", "Insolven…", false, []⟩,
  ⟨"202", "Insolven…", false, []⟩,
  ⟨"203", "Insolven…", false, []⟩,
  ⟨"204", "Insolven…", false, []⟩,
  ⟨"205", "Control …", false, ["Sch. am.…"]⟩,
  ⟨"206", "Less Fav…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

