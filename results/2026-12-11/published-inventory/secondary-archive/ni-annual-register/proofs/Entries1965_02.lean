import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Stock Tr…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Local", false, []⟩,
  ⟨"175", "Diseases…", false, ["Am.- 196…", "Saved. -…", "Art. 3 a…", "Art. 4 a…", "Art. 4 r…", "Order ex…"]⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "5% Ulste…", true, ["- spent"]⟩,
  ⟨"178", "Local", true, []⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Local", true, []⟩,
  ⟨"181", "Local", true, []⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Local", true, []⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"187", "Lead Pro…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Census o…", true, ["- spent"]⟩,
  ⟨"190", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Limavady…", true, ["- spent"]⟩,
  ⟨"192", "Ulster S…", false, []⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Ulster S…", false, []⟩,
  ⟨"196", "Local", true, []⟩,
  ⟨"197", "Local", true, []⟩,
  ⟨"198", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"199", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"2", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"200", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"202", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"203", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"204", "Dangerou…", true, ["- spent"]⟩,
  ⟨"205", "Magistra…", false, []⟩,
  ⟨"206", "Magistra…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .local, .spent, .local, .local, .revocationRecorded, .local, .local, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

