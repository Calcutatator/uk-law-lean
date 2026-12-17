import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Lower Ro…", false, []⟩,
  ⟨"172", "Control …", false, []⟩,
  ⟨"173", "Health a…", false, []⟩,
  ⟨"174", "Sheep Sc…", false, []⟩,
  ⟨"175", "Conway S…", false, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "Social S…", false, []⟩,
  ⟨"179", "Former R…", false, []⟩,
  ⟨"18", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"180", "Ashmount…", false, []⟩,
  ⟨"181", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"182", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"183", "Blood Te…", false, []⟩,
  ⟨"184", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"185", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"186", "Extingui…", false, []⟩,
  ⟨"187", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Control …", false, []⟩,
  ⟨"189", "Roads (T…", true, []⟩,
  ⟨"19", "Extingui…", false, []⟩,
  ⟨"190", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"191", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Road Rac…", true, []⟩,
  ⟨"193", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"194", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"195", "Road Rac…", true, []⟩,
  ⟨"196", "Road Rac…", true, []⟩,
  ⟨"197", "Health a…", false, []⟩,
  ⟨"198", "Central …", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"199", "New East…", false, []⟩,
  ⟨"2", "Artifici…", false, ["- rev. wit…"]⟩,
  ⟨"20", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"200", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"201", "Harbour …", false, ["Reg. 5 a…"]⟩,
  ⟨"202", "Roads (T…", true, []⟩,
  ⟨"203", "Motor Ve…", false, ["Reg. 1A …", "Reg. 2 s…"]⟩,
  ⟨"204", "Roads (T…", false, []⟩,
  ⟨"205", "Route DR…", false, []⟩,
  ⟨"206", "Former R…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

