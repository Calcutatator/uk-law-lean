import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Preserva…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Housing …", true, ["- spent"]⟩,
  ⟨"176", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"178", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Northern…", true, ["- spent"]⟩,
  ⟨"180", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"181", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"183", "Carrickf…", true, ["- spent"]⟩,
  ⟨"184", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"185", "5% Ulste…", false, ["- rev. wit…"]⟩,
  ⟨"186", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Control …", false, ["Am. - 19…"]⟩,
  ⟨"188", "Factorie…", true, ["- spent"]⟩,
  ⟨"189", "Game Pre…", true, ["- expired"]⟩,
  ⟨"19", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"190", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"191", "National…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Health S…", true, ["- spent"]⟩,
  ⟨"193", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"194", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"195", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"196", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"198", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"199", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"2", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…"]⟩,
  ⟨"20", "Family A…", true, ["- spent"]⟩,
  ⟨"200", "Agricult…", false, ["Am. -197…"]⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Food Hyg…", true, ["- spent"]⟩,
  ⟨"203", "Census o…", true, ["- spent"]⟩,
  ⟨"204", "Legitima…", true, ["- rev. 196…"]⟩,
  ⟨"205", "Housing …", true, ["- spent"]⟩,
  ⟨"206", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .local, .spent, .spent, .revocationRecorded, .spent, .local] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

