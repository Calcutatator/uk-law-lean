import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Route U8…", false, []⟩,
  ⟨"532", "Cashel R…", false, []⟩,
  ⟨"533", "Ballagh …", false, []⟩,
  ⟨"534", "Aghaloug…", false, []⟩,
  ⟨"535", "Lough Ro…", false, []⟩,
  ⟨"536", "Recovery…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 5 a…"]⟩,
  ⟨"537", "Farm Nut…", false, []⟩,
  ⟨"538", "Welfare …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 20 …", "Reg. 24 …", "Reg. 27 …", "Reg. 29 …"]⟩,
  ⟨"54", "Insolven…", false, ["Appl. wi…", "Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"55", "Insolven…", false, ["Art. 4 a…", "Art. 5 a…"]⟩,
  ⟨"56", "Renewabl…", true, ["- rev. 200…"]⟩,
  ⟨"57", "Infected…", false, []⟩,
  ⟨"58", "Register…", false, []⟩,
  ⟨"59", "Road Rac…", true, []⟩,
  ⟨"6", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"60", "Diary Pr…", false, []⟩,
  ⟨"61", "Insolven…", false, []⟩,
  ⟨"62", "Criminal…", false, []⟩,
  ⟨"63", "Criminal…", false, []⟩,
  ⟨"64", "Tax Cred…", false, []⟩,
  ⟨"65", "Occupati…", false, ["Reg. 3 r…", "Reg. 9 r…"]⟩,
  ⟨"66", "Plant He…", false, ["- rev. wit…"]⟩,
  ⟨"67", "Road Tra…", false, ["Sch. am.…"]⟩,
  ⟨"68", "Road Rac…", true, []⟩,
  ⟨"69", "Police (…", false, ["Reg. 2 r…"]⟩,
  ⟨"7", "Rates (R…", false, []⟩,
  ⟨"70", "Social S…", false, []⟩,
  ⟨"71", "Social S…", false, []⟩,
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Taxis (E…", true, ["- rev. 200…"]⟩,
  ⟨"74", "Public S…", false, []⟩,
  ⟨"75", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"76", "Credit U…", true, ["- rev. SI2…"]⟩,
  ⟨"77", "Credit U…", true, ["- rev. SI2…"]⟩,
  ⟨"78", "Credit U…", true, ["- rev. SI2…"]⟩,
  ⟨"79", "Legal Ai…", false, []⟩,
  ⟨"8", "Hulls La…", false, []⟩,
  ⟨"80", "Legal Ai…", false, []⟩,
  ⟨"81", "Organic …", false, []⟩,
  ⟨"82", "Plant He…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

