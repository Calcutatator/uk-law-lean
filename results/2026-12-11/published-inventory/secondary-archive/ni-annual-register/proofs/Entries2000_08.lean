import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Manageme…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 16A…", "Reg. 16 …", "Reg. 17A…", "Regs. 18…", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Reg. 27 …", "Sch. 1 a…", "Sch. 3 r…"]⟩,
  ⟨"389", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"39", "Inshore …", true, ["- rev. 200…"]⟩,
  ⟨"390", "Courses …", false, []⟩,
  ⟨"391", "Superann…", false, []⟩,
  ⟨"392", "Superann…", false, []⟩,
  ⟨"393", "Rules of…", false, []⟩,
  ⟨"394", "Control …", false, []⟩,
  ⟨"395", "Courses …", false, []⟩,
  ⟨"396", "Brantwoo…", false, []⟩,
  ⟨"397", "Route B0…", false, []⟩,
  ⟨"398", "Route U1…", false, []⟩,
  ⟨"399", "Police (…", false, []⟩,
  ⟨"4", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"40", "Food Pro…", false, []⟩,
  ⟨"400", "Trunk Ro…", false, []⟩,
  ⟨"401", "Bayhead …", false, []⟩,
  ⟨"402", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"403", "Trunk Ro…", false, []⟩,
  ⟨"404", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"405", "Petshops…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"406", "Child Su…", false, []⟩,
  ⟨"407", "Social S…", false, []⟩,
  ⟨"408", "New Valu…", false, []⟩,
  ⟨"409", "Prescrip…", false, []⟩,
  ⟨"41", "Rates (R…", false, []⟩,
  ⟨"410", "Prescrip…", false, []⟩,
  ⟨"411", "Medicine…", false, []⟩,
  ⟨"412", "Police (…", false, []⟩,
  ⟨"42", "Rules of…", false, []⟩,
  ⟨"43", "Local Go…", false, []⟩,
  ⟨"44", "Control …", false, ["Art. 8 r…"]⟩,
  ⟨"45", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Register…", false, []⟩,
  ⟨"47", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Employme…", false, []⟩,
  ⟨"50", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Optical …", false, ["Reg. 8 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

