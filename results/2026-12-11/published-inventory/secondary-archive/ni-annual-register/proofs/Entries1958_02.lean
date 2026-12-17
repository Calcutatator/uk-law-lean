import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…"]⟩,
  ⟨"176", "Poison R…", true, ["- expired"]⟩,
  ⟨"177", "Public S…", false, ["- rev. wit…"]⟩,
  ⟨"178", "Census o…", true, ["- expired"]⟩,
  ⟨"179", "Lough Ne…", true, ["- spent"]⟩,
  ⟨"18", "Agricult…", false, []⟩,
  ⟨"180", "Lough Ne…", true, ["- spent"]⟩,
  ⟨"181", "Lower Ba…", true, ["- spent"]⟩,
  ⟨"182", "Health S…", true, ["- spent"]⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Royal Ul…", false, ["Am. - 19…"]⟩,
  ⟨"185", "Retail B…", false, ["- rev. 196…"]⟩,
  ⟨"186", "O. appoi…", false, []⟩,
  ⟨"187", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"188", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"189", "Welfare …", true, ["- spent"]⟩,
  ⟨"19", "Electora…", false, ["- rev. 196…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Superann…", false, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Registry…", false, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Statutor…", false, ["- rev. wit…"]⟩,
  ⟨"196", "Housing …", true, ["- expired"]⟩,
  ⟨"197", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"198", "Poison L…", true, ["- spent"]⟩,
  ⟨"199", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"2", "Agricult…", false, ["- rev. 196…"]⟩,
  ⟨"20", "Tubercul…", false, ["- rev. 195…"]⟩,
  ⟨"200", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Nurses R…", true, []⟩,
  ⟨"203", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"204", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"206", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .expired, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .spent, .spent, .spent, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

