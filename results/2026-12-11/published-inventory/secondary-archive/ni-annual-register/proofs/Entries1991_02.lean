import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"172", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"173", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"174", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"175", "Food Saf…", false, []⟩,
  ⟨"176", "Housing …", false, []⟩,
  ⟨"177", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"178", "Temporar…", true, []⟩,
  ⟨"179", "Temporar…", true, []⟩,
  ⟨"18", "Seymour …", false, []⟩,
  ⟨"180", "Temporar…", true, []⟩,
  ⟨"181", "Temporar…", true, []⟩,
  ⟨"182", "Temporar…", true, []⟩,
  ⟨"183", "Old Rout…", false, []⟩,
  ⟨"184", "Ormeau A…", false, []⟩,
  ⟨"185", "Back Str…", false, []⟩,
  ⟨"186", "Route A8…", false, []⟩,
  ⟨"187", "Companie…", true, ["- rev. SI …"]⟩,
  ⟨"188", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Social S…", false, []⟩,
  ⟨"19", "Local Go…", false, ["Pt. II r…"]⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"192", "One-Way …", false, []⟩,
  ⟨"193", "Road Rac…", true, []⟩,
  ⟨"194", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Temporar…", true, []⟩,
  ⟨"2", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"20", "Time Off…", false, []⟩,
  ⟨"200", "Temporar…", true, []⟩,
  ⟨"201", "Blood Te…", false, []⟩,
  ⟨"202", "Social S…", false, []⟩,
  ⟨"203", "Food Saf…", false, ["Art. 6 r…", "Art. 7 r…", "Art. 8 r…", "Art. 12 …", "Art. 13 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 P…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…", "Sch. 4 a…", "Sch. 5 r…", "Sch. 6 r…", "Sch. 10 …"]⟩,
  ⟨"204", "Income-R…", false, []⟩,
  ⟨"205", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"206", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

