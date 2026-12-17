import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"172", "Industri…", false, []⟩,
  ⟨"173", "Electora…", false, []⟩,
  ⟨"174", "College …", true, ["- rev. 197…"]⟩,
  ⟨"175", "National…", false, []⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"178", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"179", "Misuse o…", false, ["Regs. ap…", "Am. - 19…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Sch. 1 a…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Misuse o…", false, ["Am. - 19…", "Reg. 4 a…"]⟩,
  ⟨"181", "Carnloug…", false, []⟩,
  ⟨"182", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"184", "General …", false, []⟩,
  ⟨"185", "Criminal…", false, []⟩,
  ⟨"186", "Butter S…", false, []⟩,
  ⟨"187", "County C…", false, []⟩,
  ⟨"188", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Industri…", false, []⟩,
  ⟨"19", "Grading …", false, []⟩,
  ⟨"190", "Industri…", false, []⟩,
  ⟨"191", "Firearm …", true, ["- rev. 197…"]⟩,
  ⟨"192", "Firearm …", true, ["- rev. 198…"]⟩,
  ⟨"193", "Housing …", false, []⟩,
  ⟨"194", "Housing …", false, []⟩,
  ⟨"195", "Housing …", false, []⟩,
  ⟨"196", "Lead in …", true, ["- rev. 197…"]⟩,
  ⟨"197", "Arsenic …", true, ["- rev. 201…"]⟩,
  ⟨"198", "Registra…", true, ["- spent"]⟩,
  ⟨"199", "Administ…", false, []⟩,
  ⟨"2", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"20", "Game Pre…", true, ["- expired"]⟩,
  ⟨"200", "European…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Health S…", false, ["Reg. 10 …"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"204", "Power Pr…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Blackfac…", false, []⟩,
  ⟨"206", "Schedule…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

