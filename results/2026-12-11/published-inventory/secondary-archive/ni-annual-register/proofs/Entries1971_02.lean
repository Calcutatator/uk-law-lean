import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "County C…", false, []⟩,
  ⟨"174", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Health A…", true, ["- spent"]⟩,
  ⟨"176", "Land Reg…", true, ["- spent"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"179", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"18", "Friendly…", false, []⟩,
  ⟨"180", "Magistra…", false, ["Sch. 2 a…"]⟩,
  ⟨"181", "Ulster M…", false, []⟩,
  ⟨"182", "Public H…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Public H…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Magistra…", false, ["- rev. 197…"]⟩,
  ⟨"185", "Housing …", false, []⟩,
  ⟨"186", "Importat…", false, []⟩,
  ⟨"187", "Solid Pa…", true, ["- rev. 197…"]⟩,
  ⟨"188", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Game Pre…", true, ["- expired"]⟩,
  ⟨"190", "National…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"193", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Superann…", false, []⟩,
  ⟨"195", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"197", "Friendly…", false, []⟩,
  ⟨"198", "Aid to I…", false, ["- rev. wit…"]⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Noxious …", false, []⟩,
  ⟨"20", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Medicine…", false, []⟩,
  ⟨"201", "Medicine…", false, []⟩,
  ⟨"202", "Medicine…", false, []⟩,
  ⟨"203", "\"Pelican…", false, []⟩,
  ⟨"204", "Industri…", false, []⟩,
  ⟨"205", "Miscella…", false, ["Am.- 198…"]⟩,
  ⟨"206", "Coroners…", false, ["Am.- 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

