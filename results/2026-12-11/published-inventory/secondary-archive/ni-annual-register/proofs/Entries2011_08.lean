import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"389", "Insolven…", false, []⟩,
  ⟨"39", "Food Add…", true, ["- rev. 201…"]⟩,
  ⟨"390", "Insolven…", false, ["Art. 5 a…"]⟩,
  ⟨"391", "Insolven…", false, []⟩,
  ⟨"392", "Prohibit…", false, []⟩,
  ⟨"393", "Prohibit…", false, []⟩,
  ⟨"394", "Ballyrob…", false, []⟩,
  ⟨"395", "Rates (P…", false, ["Art. 2 r…"]⟩,
  ⟨"396", "Legal Ai…", false, []⟩,
  ⟨"397", "Fodder P…", true, ["- rev. 201…"]⟩,
  ⟨"398", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"399", "One-Way …", false, []⟩,
  ⟨"4", "Public H…", false, []⟩,
  ⟨"40", "Categori…", false, []⟩,
  ⟨"400", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"401", "Roads (S…", false, []⟩,
  ⟨"402", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"403", "Waste Ma…", false, []⟩,
  ⟨"404", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"405", "Banning …", false, []⟩,
  ⟨"406", "Educatio…", false, []⟩,
  ⟨"407", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"408", "Police S…", false, []⟩,
  ⟨"409", "Damages …", false, []⟩,
  ⟨"41", "Health S…", false, []⟩,
  ⟨"410", "Superann…", false, []⟩,
  ⟨"411", "Labour R…", false, []⟩,
  ⟨"412", "Loading …", false, []⟩,
  ⟨"413", "One-Way …", false, []⟩,
  ⟨"414", "Taxis (E…", false, []⟩,
  ⟨"415", "Occupati…", false, []⟩,
  ⟨"416", "Goods Ve…", false, []⟩,
  ⟨"417", "Magistra…", false, ["Rule 3 a…", "Rule 5 a…", "Sch. am.…"]⟩,
  ⟨"418", "Magistra…", false, []⟩,
  ⟨"419", "Criminal…", false, []⟩,
  ⟨"42", "Rates (C…", false, []⟩,
  ⟨"420", "Crown Co…", false, []⟩,
  ⟨"421", "County C…", false, []⟩,
  ⟨"422", "Rules of…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

