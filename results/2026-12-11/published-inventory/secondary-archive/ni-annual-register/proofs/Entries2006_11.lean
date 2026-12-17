import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Dangerou…", false, []⟩,
  ⟨"497", "Dangerou…", false, []⟩,
  ⟨"498", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"499", "County C…", false, []⟩,
  ⟨"5", "Weighing…", false, ["Applied …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 18 …"]⟩,
  ⟨"50", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"500", "Local Go…", false, ["Order ap…"]⟩,
  ⟨"501", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"502", "Number N…", true, []⟩,
  ⟨"503", "EC Ferti…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"504", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"505", "C91 Vow …", false, []⟩,
  ⟨"506", "Loading …", false, []⟩,
  ⟨"507", "Recovery…", false, ["Reg. 2 a…", "Reg. 2 c…", "Reg. 3A …"]⟩,
  ⟨"508", "Sheep an…", true, ["- rev. 200…"]⟩,
  ⟨"509", "Waste El…", true, ["- rev. 201…"]⟩,
  ⟨"51", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"510", "Social S…", false, []⟩,
  ⟨"511", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"512", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"513", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"514", "Bangor R…", false, []⟩,
  ⟨"515", "Insolven…", false, []⟩,
  ⟨"516", "Rates (A…", true, ["- rev. 201…"]⟩,
  ⟨"517", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"518", "Environm…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 17 …", "Reg. 22 …", "Reg. 29 …", "Reg. 30 …", "Reg. 32 …", "Reg. 33 …", "Reg. 35 …", "Reg. 36 …", "Reg. 38 …", "Reg. 39 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2A …", "Sch. 3 a…", "Sch. 3 s…", "Sch. 4 a…", "Sch. 4 s…"]⟩,
  ⟨"519", "Waste El…", false, []⟩,
  ⟨"52", "Less Fav…", false, []⟩,
  ⟨"520", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"521", "County C…", false, []⟩,
  ⟨"522", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"523", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"524", "Genetica…", true, ["- rev. 201…"]⟩,
  ⟨"525", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"526", "River La…", true, ["- rev. 200…"]⟩,
  ⟨"527", "Lagansid…", false, []⟩,
  ⟨"528", "Medicine…", false, []⟩,
  ⟨"529", "Pension …", false, []⟩,
  ⟨"53", "Insolven…", false, ["Art. 2 a…", "Art. 3 a…", "Sch. 1 a…"]⟩,
  ⟨"530", "Causeway…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

