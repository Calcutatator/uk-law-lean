import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Marketin…", true, ["- spent"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Black Sc…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Roads (S…", false, ["Am. - 19…", "Sch. 2 r…"]⟩,
  ⟨"176", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Northern…", true, ["- expired"]⟩,
  ⟨"178", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"18", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"181", "Census o…", true, ["- expired"]⟩,
  ⟨"182", "Public H…", true, ["- spent"]⟩,
  ⟨"183", "Housing …", true, ["- spent"]⟩,
  ⟨"184", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Sunday B…", true, ["- expired"]⟩,
  ⟨"186", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"188", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"190", "Health S…", true, ["- spent"]⟩,
  ⟨"191", "Health S…", true, ["- spent"]⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"194", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"195", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"199", "Flax (Ge…", true, ["- spent"]⟩,
  ⟨"2", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"200", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Developm…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Importat…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .expired] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

