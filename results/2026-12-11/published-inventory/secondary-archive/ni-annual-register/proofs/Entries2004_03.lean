import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"208", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"209", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"21", "Control …", false, ["Art. 5 r…"]⟩,
  ⟨"210", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"211", "Restrict…", false, []⟩,
  ⟨"212", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"213", "Social S…", false, ["Regs. 1,…", "Reg. 3 r…", "Reg. 6 r…"]⟩,
  ⟨"214", "Pneumoco…", false, []⟩,
  ⟨"215", "Feeding …", false, ["Regs. re…"]⟩,
  ⟨"216", "County C…", false, []⟩,
  ⟨"217", "Educatio…", false, []⟩,
  ⟨"218", "Route B2…", false, []⟩,
  ⟨"219", "Seagoe R…", false, []⟩,
  ⟨"22", "Companie…", false, []⟩,
  ⟨"220", "Lough Ro…", false, []⟩,
  ⟨"221", "Police (…", true, ["- rev. 200…"]⟩,
  ⟨"222", "Pressure…", false, ["Reg. 2 a…", "Sch. 1 P…", "Sch. 1 a…", "Sch. 4 a…"]⟩,
  ⟨"223", "Social S…", false, []⟩,
  ⟨"224", "Brownsto…", false, []⟩,
  ⟨"225", "Back Str…", false, []⟩,
  ⟨"226", "Footpath…", false, []⟩,
  ⟨"227", "Street W…", false, []⟩,
  ⟨"228", "Roads (C…", false, ["Sch. 1 r…"]⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Unsolici…", false, []⟩,
  ⟨"230", "Code of …", false, ["- rev. wit…"]⟩,
  ⟨"231", "Traffic …", false, ["Art. 1 a…", "Art. 4 s…", "Art. 6 a…", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 3 a…"]⟩,
  ⟨"232", "One-Way …", false, []⟩,
  ⟨"233", "Crown Co…", false, []⟩,
  ⟨"234", "Whole of…", false, []⟩,
  ⟨"235", "Artifici…", false, []⟩,
  ⟨"236", "Pharmace…", false, []⟩,
  ⟨"237", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"238", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"239", "Cullyram…", false, []⟩,
  ⟨"24", "Rates (R…", false, []⟩,
  ⟨"240", "Road Lin…", false, []⟩,
  ⟨"241", "Work in …", false, ["Reg 2. a…", "Reg 3. a…", "Reg. 5 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …"]⟩,
  ⟨"242", "Oxford S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

