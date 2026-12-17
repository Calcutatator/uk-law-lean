import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"172", "National…", true, ["- rev. 197…"]⟩,
  ⟨"173", "National…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Family A…", true, ["- spent"]⟩,
  ⟨"175", "Magistra…", false, ["Rule 2 a…", "Rules 3,…", "Rule 5 a…", "Rules 6,…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"177", "Roads (S…", false, ["Am. - 19…"]⟩,
  ⟨"178", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"179", "Maintain…", true, ["- rev. 197…"]⟩,
  ⟨"18", "Reductio…", true, ["- spent"]⟩,
  ⟨"180", "NI Railw…", true, ["- rev. 201…"]⟩,
  ⟨"181", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"182", "Milk Rec…", true, ["- spent"]⟩,
  ⟨"183", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"184", "Redundan…", true, ["- spent"]⟩,
  ⟨"185", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"186", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Game Pre…", true, ["- expired"]⟩,
  ⟨"188", "Foot and…", true, ["- spent"]⟩,
  ⟨"189", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Dangerou…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"191", "Ulster S…", false, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Control …", false, ["- rev. 197…"]⟩,
  ⟨"196", "Family A…", false, ["Am.- 196…"]⟩,
  ⟨"197", "Silage P…", true, ["- expired"]⟩,
  ⟨"198", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Road Tra…", false, []⟩,
  ⟨"20", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"206", "Local", true, []⟩,
  ⟨"207", "Eel Fish…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .local, .local, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "171" "172" = .lt := by decide +kernel

