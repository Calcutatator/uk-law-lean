import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"389", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"39", "Personal…", false, ["Reg. 1 a…", "Reg. 1A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…"]⟩,
  ⟨"390", "Health a…", false, ["Regs. 22…"]⟩,
  ⟨"391", "Departme…", false, []⟩,
  ⟨"392", "Route C3…", false, []⟩,
  ⟨"393", "Ballymon…", false, []⟩,
  ⟨"394", "Route U5…", false, []⟩,
  ⟨"395", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"396", "Transpor…", true, ["- rev. 199…"]⟩,
  ⟨"397", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"399", "Educatio…", false, []⟩,
  ⟨"4", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"40", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"400", "Social S…", false, []⟩,
  ⟨"401", "Explosiv…", true, ["- rev. 199…"]⟩,
  ⟨"402", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"403", "Proceeds…", false, []⟩,
  ⟨"404", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"405", "Roads (S…", false, []⟩,
  ⟨"406", "Road Rac…", true, []⟩,
  ⟨"407", "Coates R…", false, []⟩,
  ⟨"408", "High Str…", false, []⟩,
  ⟨"409", "Pneumoco…", false, []⟩,
  ⟨"41", "Airports…", false, []⟩,
  ⟨"410", "Road Tra…", false, []⟩,
  ⟨"411", "Control …", false, []⟩,
  ⟨"412", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 7 r…"]⟩,
  ⟨"413", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"414", "Route B4…", false, []⟩,
  ⟨"415", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"416", "Roads (S…", false, ["Sch. rev…", "Sch. am.…"]⟩,
  ⟨"417", "Social S…", false, ["Regs. 3,…"]⟩,
  ⟨"418", "Medicine…", false, []⟩,
  ⟨"419", "Prescrip…", false, []⟩,
  ⟨"42", "Royal Ul…", false, []⟩,
  ⟨"420", "Medicine…", false, []⟩,
  ⟨"421", "Food (Pi…", true, ["- rev. 200…"]⟩,
  ⟨"422", "Educatio…", false, ["Reg. 4 a…", "Regs. 5,…", "Sch. sub…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

