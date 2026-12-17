import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Street W…", false, []⟩,
  ⟨"532", "Railways…", true, ["- rev. 200…"]⟩,
  ⟨"533", "Packagin…", true, ["- rev. 200…"]⟩,
  ⟨"534", "Game Pre…", false, []⟩,
  ⟨"535", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"536", "Rules of…", false, []⟩,
  ⟨"537", "Motor Ve…", false, []⟩,
  ⟨"538", "Registra…", false, ["Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"539", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"54", "Rules of…", false, []⟩,
  ⟨"540", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"541", "Orchardv…", false, []⟩,
  ⟨"542", "Trunk Ro…", false, []⟩,
  ⟨"543", "Air Qual…", false, []⟩,
  ⟨"544", "Water En…", false, ["- rev. wit…"]⟩,
  ⟨"545", "Insolven…", false, []⟩,
  ⟨"546", "Insolven…", false, ["Appointe…"]⟩,
  ⟨"547", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"548", "Marketin…", false, []⟩,
  ⟨"549", "Insolven…", false, []⟩,
  ⟨"55", "Blue Ton…", true, ["- rev. 200…"]⟩,
  ⟨"550", "Insolven…", false, []⟩,
  ⟨"551", "Home Rep…", false, []⟩,
  ⟨"552", "Justice …", false, []⟩,
  ⟨"553", "Flags Re…", false, []⟩,
  ⟨"554", "Medicine…", false, []⟩,
  ⟨"555", "Animal T…", false, []⟩,
  ⟨"56", "Child Su…", false, []⟩,
  ⟨"57", "Social S…", false, []⟩,
  ⟨"58", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"59", "Sea Fish…", false, ["Art. 13 …"]⟩,
  ⟨"6", "General …", true, ["- rev. 200…"]⟩,
  ⟨"60", "Police S…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 13 …", "Sch. am.…"]⟩,
  ⟨"61", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"62", "Register…", false, []⟩,
  ⟨"63", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"64", "Motor Ve…", false, []⟩,
  ⟨"65", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"66", "Police (…", false, []⟩,
  ⟨"67", "Traffic …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

