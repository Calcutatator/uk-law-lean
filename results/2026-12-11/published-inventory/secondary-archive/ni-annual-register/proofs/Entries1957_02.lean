import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Marketin…", true, ["- expired"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "National…", true, ["- rev. 197…"]⟩,
  ⟨"175", "National…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Marketin…", true, ["- expired"]⟩,
  ⟨"177", "Sea-Fish…", true, ["- rev. 197…"]⟩,
  ⟨"178", "National…", true, ["- rev. 197…"]⟩,
  ⟨"179", "National…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "National…", true, ["- spent"]⟩,
  ⟨"181", "National…", true, ["- spent"]⟩,
  ⟨"182", "National…", true, ["- spent"]⟩,
  ⟨"183", "Local", false, []⟩,
  ⟨"184", "Silage P…", true, ["- expired"]⟩,
  ⟨"185", "Acreage …", true, ["- expired"]⟩,
  ⟨"186", "Health S…", false, ["Am. - 19…"]⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Transpor…", true, ["- spent"]⟩,
  ⟨"191", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"192", "Game Pre…", true, ["- expired"]⟩,
  ⟨"193", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"194", "Extendin…", false, ["- rev. by …"]⟩,
  ⟨"195", "Local", true, []⟩,
  ⟨"196", "Health S…", true, ["- spent"]⟩,
  ⟨"197", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"198", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"199", "Capital …", true, ["- spent"]⟩,
  ⟨"2", "No Detai…", true, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"201", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"202", "Great No…", true, ["- rev. 195…"]⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Heating,…", true, ["- rev. 196…"]⟩,
  ⟨"206", "External…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .spent, .local, .expired, .expired, .noClassifiedEnding, .local, .local, .local, .local, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

