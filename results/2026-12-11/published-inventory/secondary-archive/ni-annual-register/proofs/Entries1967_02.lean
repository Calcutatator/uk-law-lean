import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"176", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"177", "Abstract…", true, ["- rev. 196…"]⟩,
  ⟨"178", "Stands f…", false, []⟩,
  ⟨"179", "Importat…", false, ["Saved. -…"]⟩,
  ⟨"18", "Royal Ul…", false, []⟩,
  ⟨"180", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"181", "Quail O.", true, ["- rev. 197…"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Further …", true, ["- rev. 197…"]⟩,
  ⟨"184", "Warble F…", true, ["- expired"]⟩,
  ⟨"185", "Industri…", false, []⟩,
  ⟨"186", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Further …", true, ["- rev. 197…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"191", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"193", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"194", "Gassing …", true, ["- rev. 198…"]⟩,
  ⟨"195", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"197", "National…", true, ["- rev. 197…"]⟩,
  ⟨"198", "Governme…", true, ["- rev. 197…"]⟩,
  ⟨"199", "Horned C…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"201", "Game Pre…", true, ["- expired"]⟩,
  ⟨"202", "Game Pre…", true, ["- expired"]⟩,
  ⟨"203", "National…", true, ["- rev. 197…"]⟩,
  ⟨"204", "National…", true, ["- spent"]⟩,
  ⟨"205", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"206", "Suppleme…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

