import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"389", "Social S…", false, ["Reg. 1 a…", "Regs. 2,…"]⟩,
  ⟨"39", "Tyndale …", false, []⟩,
  ⟨"390", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"391", "Criminal…", false, []⟩,
  ⟨"392", "Criminal…", false, []⟩,
  ⟨"393", "Clearway…", false, []⟩,
  ⟨"394", "Social S…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"395", "Students…", false, ["Reg. 7 r…", "Sch. rev…"]⟩,
  ⟨"396", "Limited …", false, []⟩,
  ⟨"397", "Limited …", false, []⟩,
  ⟨"398", "Limited …", false, []⟩,
  ⟨"399", "Waste an…", false, []⟩,
  ⟨"4", "Prison a…", false, []⟩,
  ⟨"40", "Medicine…", false, []⟩,
  ⟨"400", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"401", "General …", false, []⟩,
  ⟨"402", "Police S…", true, ["- rev. 200…"]⟩,
  ⟨"403", "Police S…", false, []⟩,
  ⟨"404", "Gas (Des…", false, ["Sch. rev…"]⟩,
  ⟨"405", "Common A…", false, []⟩,
  ⟨"406", "Loading …", false, []⟩,
  ⟨"407", "Service …", false, []⟩,
  ⟨"408", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Cinemato…", false, []⟩,
  ⟨"41", "Prescrip…", false, []⟩,
  ⟨"410", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"411", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"412", "Welfare …", false, []⟩,
  ⟨"413", "Public S…", false, []⟩,
  ⟨"414", "Public S…", false, []⟩,
  ⟨"415", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Landfill…", false, ["Regs. mo…", "Reg. 2 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Sch. am.…"]⟩,
  ⟨"417", "European…", false, ["Regs. ce…", "Reg. 3 a…", "Reg. 13 …", "Reg. 77 …", "Reg. 78 …", "Reg. 81 …", "Reg. 86 …", "Reg. 87 …", "Sch. 4 a…"]⟩,
  ⟨"418", "European…", false, ["Regs. ce…"]⟩,
  ⟨"419", "Protecti…", false, ["Reg. 2 a…"]⟩,
  ⟨"42", "Register…", false, []⟩,
  ⟨"420", "Identifi…", false, []⟩,
  ⟨"421", "Ballyear…", false, []⟩,
  ⟨"422", "Granemor…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

