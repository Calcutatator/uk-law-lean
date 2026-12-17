import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"389", "Emergenc…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Contract…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8.a…", "Reg. 9 a…"]⟩,
  ⟨"390", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Educatio…", false, ["Art. 3 r…"]⟩,
  ⟨"392", "Primary …", true, ["- rev. 199…"]⟩,
  ⟨"393", "Back Str…", false, []⟩,
  ⟨"394", "Route B3…", false, []⟩,
  ⟨"395", "One-Way …", false, []⟩,
  ⟨"396", "Temporar…", true, []⟩,
  ⟨"397", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Companie…", false, []⟩,
  ⟨"399", "Companie…", false, ["Reg. 2 a…", "Reg. 5 a…", "Sch. 3 a…"]⟩,
  ⟨"4", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"40", "Departme…", true, ["- rev. 199…"]⟩,
  ⟨"400", "Temporar…", true, []⟩,
  ⟨"401", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"402", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"403", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"404", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"405", "Temporar…", false, []⟩,
  ⟨"406", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"407", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"408", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Northern…", false, []⟩,
  ⟨"410", "Companie…", false, []⟩,
  ⟨"411", "Insolven…", false, []⟩,
  ⟨"412", "Companie…", false, ["Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"413", "Companie…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Social S…", false, []⟩,
  ⟨"415", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"416", "Motor Ve…", false, []⟩,
  ⟨"417", "Temporar…", true, []⟩,
  ⟨"418", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"419", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Erskine …", false, []⟩,
  ⟨"420", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"421", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Friendly…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

