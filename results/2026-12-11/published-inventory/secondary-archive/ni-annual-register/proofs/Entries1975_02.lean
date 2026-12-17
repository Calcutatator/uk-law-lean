import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Industri…", false, []⟩,
  ⟨"172", "Housing …", false, []⟩,
  ⟨"173", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"174", "Industri…", false, []⟩,
  ⟨"175", "Industri…", false, []⟩,
  ⟨"176", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"177", "Election…", false, []⟩,
  ⟨"178", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"18", "Local Go…", false, ["Reg. 2 s…"]⟩,
  ⟨"180", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"181", "Ulster C…", true, ["- rev. 197…"]⟩,
  ⟨"182", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"183", "Secondar…", false, []⟩,
  ⟨"184", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"185", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"186", "Social S…", false, []⟩,
  ⟨"187", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Planning…", false, []⟩,
  ⟨"189", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"19", "Social S…", false, ["Am.- 197…", "Mod. - S…", "Appl. wi…", "Reg. 1 a…", "Regs. 2,…", "Reg. 3 a…", "Reg. 3A …", "Reg. 3B …", "Regs. 5,…"]⟩,
  ⟨"190", "Shipbuil…", false, ["- rev. wit…"]⟩,
  ⟨"191", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Northern…", false, []⟩,
  ⟨"196", "Game Pre…", true, ["- expired"]⟩,
  ⟨"197", "Medicine…", false, []⟩,
  ⟨"198", "Industri…", false, []⟩,
  ⟨"199", "Industri…", false, []⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Juries (…", false, []⟩,
  ⟨"201", "Juries (…", false, []⟩,
  ⟨"202", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"203", "Chromium…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Exportat…", false, ["Art. 3 r…"]⟩,
  ⟨"206", "County C…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

