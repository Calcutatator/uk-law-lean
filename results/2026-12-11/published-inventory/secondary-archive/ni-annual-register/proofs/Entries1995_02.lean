import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Newtowna…", false, []⟩,
  ⟨"172", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"173", "Welfare …", false, []⟩,
  ⟨"174", "Fish Hea…", true, ["- rev. 199…"]⟩,
  ⟨"175", "Neill's …", false, []⟩,
  ⟨"176", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"177", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"178", "Main Str…", false, []⟩,
  ⟨"179", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"18", "Litter (…", false, []⟩,
  ⟨"180", "Back Str…", false, []⟩,
  ⟨"181", "Route U6…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"184", "Litter (…", false, []⟩,
  ⟨"185", "Belfast …", false, []⟩,
  ⟨"186", "Medicine…", false, []⟩,
  ⟨"187", "Farm and…", false, []⟩,
  ⟨"188", "Judicial…", false, []⟩,
  ⟨"189", "Judicial…", false, ["Pts. 3. …", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2.2…", "Reg. 2.3…", "Reg. 2.6…", "Reg. 2.1…", "Reg. 3.1…", "Reg. 4 a…", "Reg. 4.3…", "Reg. 4.6…", "Reg. 4.7…"]⟩,
  ⟨"19", "Child Su…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"190", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"191", "Road Rac…", true, []⟩,
  ⟨"192", "Cinemato…", false, []⟩,
  ⟨"193", "Route C1…", false, []⟩,
  ⟨"194", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"195", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"196", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"198", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Rules of…", false, []⟩,
  ⟨"20", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"200", "Control …", false, ["Sch. rev…"]⟩,
  ⟨"201", "Dairy Pr…", true, ["- rev. 199…"]⟩,
  ⟨"202", "Departme…", false, []⟩,
  ⟨"203", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Educatio…", false, []⟩,
  ⟨"205", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Curricul…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

