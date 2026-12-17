import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"389", "Medicine…", false, []⟩,
  ⟨"39", "County C…", false, []⟩,
  ⟨"390", "Medicine…", false, []⟩,
  ⟨"391", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"392", "Local", true, []⟩,
  ⟨"393", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"395", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"396", "Matrimon…", false, []⟩,
  ⟨"397", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"398", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"4", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"40", "Registra…", true, ["- rev. 198…"]⟩,
  ⟨"400", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"401", "Social S…", false, ["Am. - 19…", "Reg. 1 a…", "Reg. 2 r…", "Reg. 5A …", "Sch. 1 r…", "Sch. 1 a…", "Sch. 3 r…", "Sch. 3 a…"]⟩,
  ⟨"402", "Medicine…", false, []⟩,
  ⟨"403", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"404", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"405", "Lough Er…", true, ["- rev. 198…"]⟩,
  ⟨"406", "Industri…", false, []⟩,
  ⟨"407", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"408", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Suppleme…", true, ["- spent"]⟩,
  ⟨"43", "Lough Er…", false, ["Am. - 19…", "Bye-law …", "Bye-laws…", "Bye-Law …", "Sch. A F…", "Sch. B s…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Roads (S…", false, []⟩,
  ⟨"46", "Road Fre…", false, []⟩,
  ⟨"47", "Pigs (Fe…", false, []⟩,
  ⟨"48", "Eggs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"49", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Bacon Cu…", false, []⟩,
  ⟨"53", "Educatio…", true, ["- spent"]⟩,
  ⟨"54", "Employme…", true, ["- expired"]⟩,
  ⟨"55", "Restrict…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .noClassifiedEnding, .spent, .expired, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

