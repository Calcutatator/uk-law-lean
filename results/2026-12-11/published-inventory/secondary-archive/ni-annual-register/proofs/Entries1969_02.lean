import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Parliame…", false, []⟩,
  ⟨"172", "Motor Ve…", false, []⟩,
  ⟨"173", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Selectiv…", true, ["- spent"]⟩,
  ⟨"175", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"176", "Premium …", true, ["- rev. 197…"]⟩,
  ⟨"177", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"178", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"179", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"18", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"180", "Removal …", false, []⟩,
  ⟨"181", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"184", "Ulster S…", false, []⟩,
  ⟨"185", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"186", "NI Railw…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"189", "Course F…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Quarries…", true, ["- rev. 199…"]⟩,
  ⟨"191", "Industri…", false, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Lough Ne…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Definiti…", true, ["- rev. 198…"]⟩,
  ⟨"198", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"199", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"2", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"20", "Livestoc…", true, ["- rev. 196…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Livestoc…", true, ["- rev. 200…"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"205", "Ulster S…", true, ["- spent"]⟩,
  ⟨"206", "Motor Ve…", true, ["- rev. SI …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .local, .spent, .spent, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

