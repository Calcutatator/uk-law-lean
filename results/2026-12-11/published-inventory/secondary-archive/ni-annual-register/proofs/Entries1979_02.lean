import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"172", "Industri…", false, []⟩,
  ⟨"173", "Roads (C…", true, ["- rev. 198…"]⟩,
  ⟨"174", "Superann…", false, []⟩,
  ⟨"175", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"176", "Legal Ad…", false, []⟩,
  ⟨"177", "Legal Ad…", true, ["- rev. (SI…"]⟩,
  ⟨"178", "Prohibit…", false, []⟩,
  ⟨"179", "European…", false, ["- rev. 198…", "Art. 3 a…", "Art. 3A …"]⟩,
  ⟨"18", "Coroners…", false, []⟩,
  ⟨"180", "Off Stre…", true, ["- spent"]⟩,
  ⟨"181", "Not prin…", true, []⟩,
  ⟨"182", "Industri…", false, []⟩,
  ⟨"183", "Industri…", false, []⟩,
  ⟨"184", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"185", "Notice o…", false, ["- rev. wit…"]⟩,
  ⟨"186", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"187", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"188", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"189", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"19", "Eel Fish…", true, ["- rev. 201…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Companie…", true, ["- spent"]⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Sch. 1 a…"]⟩,
  ⟨"194", "Rehabili…", false, []⟩,
  ⟨"195", "Rehabili…", false, ["Art. 1 a…", "Art. 1 r…", "Art. 1A …", "Art. 2 a…", "Art. 2 r…", "Art. 2A …", "Art. 3 a…", "Art. 3 r…", "Art. 3A …", "Art. 4 s…", "Art. 4 a…", "Art. 5 a…", "Sch. 1 a…", "Sch. 1 P…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"196", "Dundrod …", true, ["- rev. 200…"]⟩,
  ⟨"197", "Weights …", false, ["Am. - 19…"]⟩,
  ⟨"198", "Local", true, []⟩,
  ⟨"199", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Industri…", false, []⟩,
  ⟨"204", "Industri…", false, []⟩,
  ⟨"205", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"206", "Rules of…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .revocationRecorded, .local, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

