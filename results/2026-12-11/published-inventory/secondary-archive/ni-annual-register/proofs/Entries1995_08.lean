import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Judicial…", false, ["Art. 7 a…"]⟩,
  ⟨"389", "Judicial…", false, ["Arts. 5,…"]⟩,
  ⟨"39", "Pensions…", false, []⟩,
  ⟨"390", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Fishing …", false, []⟩,
  ⟨"392", "Water (T…", true, []⟩,
  ⟨"393", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"394", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"395", "Experime…", false, []⟩,
  ⟨"396", "Poultry …", true, ["- rev. 200…"]⟩,
  ⟨"397", "Northern…", true, ["- rev. 202…"]⟩,
  ⟨"398", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"399", "Traffic …", false, []⟩,
  ⟨"4", "Petty Se…", false, []⟩,
  ⟨"40", "Roads (C…", false, []⟩,
  ⟨"400", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"401", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"402", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"403", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"404", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"405", "Social S…", false, ["Mod. - 1…", "Art. 2 a…", "Sch. 1 m…"]⟩,
  ⟨"406", "Route A2…", false, []⟩,
  ⟨"407", "One-Way …", false, []⟩,
  ⟨"408", "Control …", false, []⟩,
  ⟨"409", "Noise In…", false, []⟩,
  ⟨"41", "Social S…", false, ["Pt. II C…", "Pt. III …", "Reg. 2 a…", "Reg. 2 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 13A…", "Reg. 14 …", "Reg. 16 …", "Reg. 16A…", "Regs. 16…", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Sch. am.…"]⟩,
  ⟨"410", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"411", "Criminal…", false, ["- rev. wit…"]⟩,
  ⟨"412", "Compulso…", false, []⟩,
  ⟨"413", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"415", "Marketin…", false, ["Reg. 2 a…", "Regs. 3,…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"416", "Marketin…", false, ["Sch. 1 s…"]⟩,
  ⟨"417", "Collecti…", true, ["- rev. 199…"]⟩,
  ⟨"418", "One-Way …", false, []⟩,
  ⟨"419", "One-Way …", false, []⟩,
  ⟨"42", "Street L…", false, ["Art. 2 a…"]⟩,
  ⟨"420", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"421", "United H…", true, ["- rev. 200…"]⟩,
  ⟨"422", "Altnagel…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

