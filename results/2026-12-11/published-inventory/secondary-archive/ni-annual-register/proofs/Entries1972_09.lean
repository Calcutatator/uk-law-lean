import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Raising …", true, ["- spent"]⟩,
  ⟨"82", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Superann…", false, []⟩,
  ⟨"84", "Housing …", true, ["- spent"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Pigs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"87", "Superann…", false, []⟩,
  ⟨"88", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"89", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"9", "Mollusca…", false, ["Art. 4 s…"]⟩,
  ⟨"90", "Movement…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Training…", false, []⟩,
  ⟨"93", "Teachers…", true, ["- spent"]⟩,
  ⟨"94", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"95", "Sea Fish…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Sea Fish…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Fertilis…", false, []⟩,
  ⟨"98", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "77" "78" = .lt := by decide +kernel

