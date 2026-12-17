import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Creggan …", false, []⟩,
  ⟨"389", "Bovine E…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Regs. 9,…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Schs. 1-…", "Sch. 7 a…"]⟩,
  ⟨"39", "Experime…", false, []⟩,
  ⟨"390", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Explosiv…", true, ["- rev. 199…"]⟩,
  ⟨"392", "Traffic …", false, []⟩,
  ⟨"393", "Pharmace…", false, []⟩,
  ⟨"394", "Animal T…", false, []⟩,
  ⟨"395", "Medicine…", false, []⟩,
  ⟨"396", "Medicine…", false, ["- rev. 199…"]⟩,
  ⟨"397", "Medicine…", false, []⟩,
  ⟨"398", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"399", "Diseases…", false, []⟩,
  ⟨"4", "Royal Ul…", false, []⟩,
  ⟨"40", "Criminal…", false, ["Art. 2 a…"]⟩,
  ⟨"400", "Johne's …", false, []⟩,
  ⟨"401", "Jobseeke…", false, []⟩,
  ⟨"402", "Temporar…", true, []⟩,
  ⟨"403", "Beef (Em…", false, []⟩,
  ⟨"404", "Fresh Me…", true, ["- rev. 200…"]⟩,
  ⟨"405", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 8 r…"]⟩,
  ⟨"406", "Temporar…", true, []⟩,
  ⟨"407", "Electric…", false, ["Mod. - 2…"]⟩,
  ⟨"408", "Traffic …", false, []⟩,
  ⟨"409", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Legal Ai…", false, []⟩,
  ⟨"411", "Legal Ad…", false, []⟩,
  ⟨"412", "Medicine…", false, []⟩,
  ⟨"413", "Medicine…", false, []⟩,
  ⟨"414", "Main Str…", false, []⟩,
  ⟨"415", "Holywood…", false, []⟩,
  ⟨"416", "General …", true, ["- rev. 200…"]⟩,
  ⟨"417", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Sex Disc…", false, []⟩,
  ⟨"419", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"42", "Temporar…", true, []⟩,
  ⟨"420", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"421", "Disabili…", false, []⟩,
  ⟨"422", "Child Be…", false, ["Reg. 3 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

