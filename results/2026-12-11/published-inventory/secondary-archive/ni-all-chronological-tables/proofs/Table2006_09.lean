import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"530", "Causeway…", false, []⟩,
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
  ⟨"71", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["511", "512", "513", "515", "516", "517", "518", "519", "52", "520", "521", "522", "523", "524", "525", "526", "527", "529", "53", "536", "537", "538", "54", "55", "56", "57", "58", "6", "60", "61", "62", "63", "64", "65", "66", "67", "69", "7", "70", "71"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
