import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "National…", true, ["- spent"]⟩,
  ⟨"389", "Peripate…", false, ["Am. - 19…", "Regs. 4 …"]⟩,
  ⟨"39", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"390", "Handicap…", false, ["Am. - 19…", "Regs. 14…", "Reg. 14D…", "Regs. 23…"]⟩,
  ⟨"391", "Superann…", false, []⟩,
  ⟨"392", "Risk of …", false, ["Order ex…"]⟩,
  ⟨"393", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"394", "National…", true, ["- rev. 197…"]⟩,
  ⟨"395", "National…", true, ["- spent"]⟩,
  ⟨"396", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"397", "Health a…", false, []⟩,
  ⟨"398", "Increase…", false, []⟩,
  ⟨"399", "Fire Ser…", true, ["- rev. 198…"]⟩,
  ⟨"4", "Warrenpo…", false, []⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Nursery …", false, ["Am. - 19…", "Regs. 16…", "Reg. 27 …"]⟩,
  ⟨"401", "Nursery …", false, ["Reg. 11 …"]⟩,
  ⟨"402", "Primary …", false, ["Am. - 19…", "Regs. 23…", "Reg. 23D…", "Regs. 28…"]⟩,
  ⟨"403", "Secondar…", false, ["Am.- 197…", "Regs. 16…", "Regs. 29…", "Reg. 29D…", "Reg. 36 …", "Regs. 37…", "Sch. par…"]⟩,
  ⟨"404", "Employme…", false, ["- rev. 197…"]⟩,
  ⟨"405", "Board an…", false, []⟩,
  ⟨"406", "Universi…", true, ["- rev. 197…"]⟩,
  ⟨"407", "Local", true, []⟩,
  ⟨"408", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"409", "Industri…", false, []⟩,
  ⟨"41", "Local Go…", false, []⟩,
  ⟨"410", "Rates (R…", true, ["- expired"]⟩,
  ⟨"411", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"412", "Mental H…", false, ["Am.- 197…", "Reg. 3 s…"]⟩,
  ⟨"413", "Local", true, []⟩,
  ⟨"414", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"415", "Fire Ser…", false, []⟩,
  ⟨"416", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"417", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"418", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"419", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Coroners…", false, []⟩,
  ⟨"420", "Potato C…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Industri…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

