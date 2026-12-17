import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Foyle Ar…", false, []⟩,
  ⟨"172", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"173", "Medicine…", false, []⟩,
  ⟨"174", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 23 …", "Reg. 26 …"]⟩,
  ⟨"175", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"176", "Caroline…", false, []⟩,
  ⟨"177", "Notifica…", true, ["- rev. 201…"]⟩,
  ⟨"178", "Industri…", false, []⟩,
  ⟨"179", "Industri…", false, []⟩,
  ⟨"18", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Judgment…", false, []⟩,
  ⟨"181", "Judgment…", false, []⟩,
  ⟨"182", "Judgment…", false, []⟩,
  ⟨"183", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Industri…", false, []⟩,
  ⟨"186", "Industri…", false, []⟩,
  ⟨"187", "Industri…", false, []⟩,
  ⟨"188", "Measurin…", false, ["Reg. 2 a…", "Reg. 7A …", "Reg. 7 T…", "Reg. 14 …"]⟩,
  ⟨"189", "Rules of…", false, []⟩,
  ⟨"19", "Route No…", false, []⟩,
  ⟨"190", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Industri…", true, ["- rev. SI …"]⟩,
  ⟨"192", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"193", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"194", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"195", "Back Str…", false, []⟩,
  ⟨"196", "Conway S…", false, []⟩,
  ⟨"197", "Chief St…", false, []⟩,
  ⟨"198", "Back Str…", false, []⟩,
  ⟨"199", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "Route No…", false, []⟩,
  ⟨"200", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"201", "Route UR…", false, []⟩,
  ⟨"202", "Bush Roa…", false, []⟩,
  ⟨"203", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Departme…", false, []⟩,
  ⟨"205", "Asbestos…", false, ["- rev. wit…"]⟩,
  ⟨"206", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

