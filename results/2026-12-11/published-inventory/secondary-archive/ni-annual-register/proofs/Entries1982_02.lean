import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"172", "One-Way …", false, ["Sch. 2 a…"]⟩,
  ⟨"173", "Not prin…", true, []⟩,
  ⟨"174", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Forestry…", false, []⟩,
  ⟨"177", "Secondar…", false, []⟩,
  ⟨"178", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"181", "Local", true, []⟩,
  ⟨"182", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"183", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"184", "Erucic A…", true, ["- rev. 201…"]⟩,
  ⟨"185", "Health a…", true, ["- rev. 201…"]⟩,
  ⟨"186", "Industri…", false, []⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Sheep Re…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"192", "Under-Sh…", false, ["Sch. 1 r…"]⟩,
  ⟨"193", "Sea-Fish…", false, []⟩,
  ⟨"194", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"195", "Clothing…", false, []⟩,
  ⟨"196", "Secondar…", false, []⟩,
  ⟨"197", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Eel Fish…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Land Reg…", true, ["- rev. 198…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Pensions…", false, []⟩,
  ⟨"202", "No Recor…", true, []⟩,
  ⟨"203", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "Grasslan…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .expired, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .spent, .local, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

