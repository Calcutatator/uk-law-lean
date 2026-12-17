import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Drugs (P…", true, ["- spent"]⟩,
  ⟨"172", "Bread an…", true, ["- rev. 198…"]⟩,
  ⟨"173", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Charitie…", false, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Northern…", true, ["- expired"]⟩,
  ⟨"177", "Housing …", true, ["- spent"]⟩,
  ⟨"178", "Rate of …", true, ["- spent"]⟩,
  ⟨"179", "Lands Tr…", false, []⟩,
  ⟨"18", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"180", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"181", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"182", "Mineral …", true, ["- rev. 196…"]⟩,
  ⟨"183", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Sunday B…", true, ["- expired"]⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"190", "Census o…", true, ["- expired"]⟩,
  ⟨"191", "Lands Tr…", false, ["Am.- 197…", "Mod. - 1…", "Art. 2 a…", "Art. 4 a…", "Art. 9 a…"]⟩,
  ⟨"192", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"193", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"194", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"195", "Premium …", true, ["- rev. 196…"]⟩,
  ⟨"196", "Diseases…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Ulster T…", true, ["- spent"]⟩,
  ⟨"198", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"199", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"2", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"20", "Local", false, []⟩,
  ⟨"200", "Protecti…", true, ["- rev. 197…"]⟩,
  ⟨"201", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Housing …", true, ["- spent"]⟩,
  ⟨"203", "Spring T…", true, ["- expired"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Ministri…", false, []⟩,
  ⟨"206", "Lands Tr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .expired, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .expired, .local, .local, .local, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .expired, .local, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

