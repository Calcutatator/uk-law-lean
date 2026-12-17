import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Enterpri…", false, []⟩,
  ⟨"389", "Traffic …", false, []⟩,
  ⟨"39", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"390", "Local", true, []⟩,
  ⟨"391", "One-Way …", false, []⟩,
  ⟨"392", "Building…", false, ["Reg. 2 a…", "Reg. 6A …", "Paras. 1…", "Sch. am.…"]⟩,
  ⟨"393", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Police C…", false, []⟩,
  ⟨"395", "Transpla…", false, []⟩,
  ⟨"396", "Probatio…", false, []⟩,
  ⟨"397", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"398", "Food Lab…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Educatio…", false, []⟩,
  ⟨"4", "Paper Bo…", true, ["- rev. w.e…"]⟩,
  ⟨"40", "Medicine…", false, []⟩,
  ⟨"400", "Family I…", false, []⟩,
  ⟨"401", "Communit…", true, ["- rev. SI …"]⟩,
  ⟨"402", "Local", true, []⟩,
  ⟨"403", "Northern…", false, []⟩,
  ⟨"404", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"405", "Forfeitu…", false, []⟩,
  ⟨"406", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"407", "Limitati…", true, ["- spent"]⟩,
  ⟨"408", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"409", "Local", true, []⟩,
  ⟨"41", "Medicine…", false, []⟩,
  ⟨"410", "Roads (S…", true, ["- rev. 198…"]⟩,
  ⟨"411", "Local", true, []⟩,
  ⟨"412", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"413", "Social S…", false, []⟩,
  ⟨"414", "Industri…", false, []⟩,
  ⟨"415", "Local", true, []⟩,
  ⟨"416", "Roads (S…", false, []⟩,
  ⟨"417", "Local", true, []⟩,
  ⟨"418", "Firemen'…", false, []⟩,
  ⟨"419", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"420", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Companie…", false, []⟩,
  ⟨"422", "Road Tra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

