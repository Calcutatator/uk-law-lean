import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"379", "Voluntar…", false, ["- rev. wit…"]⟩,
  ⟨"38", "U.T.A. E…", false, []⟩,
  ⟨"380", "Voluntar…", false, ["- rev. wit…"]⟩,
  ⟨"381", "Local Go…", false, ["- rev. 198…"]⟩,
  ⟨"382", "Local", true, []⟩,
  ⟨"383", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"384", "Recreati…", true, ["- spent"]⟩,
  ⟨"385", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"386", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"387", "Local", true, []⟩,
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
  ⟨"417", "Health a…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["379", "38", "380", "381", "383", "384", "385", "386", "388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "414", "415", "416", "417"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
