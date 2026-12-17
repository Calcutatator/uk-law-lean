import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"424", "Northern…", false, []⟩,
  ⟨"425", "Chrysant…", true, ["- expired"]⟩,
  ⟨"426", "Prohibit…", false, []⟩,
  ⟨"427", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"428", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"429", "Home Pur…", false, []⟩,
  ⟨"43", "Petroleu…", false, ["Reg. 7 i…", "Reg. 7 a…", "Reg. 7 r…"]⟩,
  ⟨"430", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"431", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"432", "Social S…", false, ["Am. - 19…", "Mod. - 2…", "Art. 2 a…", "Art. 11 …"]⟩,
  ⟨"433", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"434", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"45", "Local Go…", false, []⟩,
  ⟨"46", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"48", "Fruit Ju…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"5", "Rules of…", false, []⟩,
  ⟨"50", "Companie…", false, []⟩,
  ⟨"51", "Companie…", false, []⟩,
  ⟨"52", "Companie…", false, []⟩,
  ⟨"53", "Not prin…", true, []⟩,
  ⟨"54", "Statutor…", false, ["- rev. wit…"]⟩,
  ⟨"55", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Midwives…", false, []⟩,
  ⟨"57", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"59", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"61", "Suppleme…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Sch. 1 a…", "Schs. 1A…", "Sch. 1A …", "Sch. 1AA…", "Sch. 1B …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"62", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Roads (T…", true, ["- rev. 198…"]⟩,
  ⟨"64", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"65", "Not prin…", true, []⟩,
  ⟨"66", "Prohibit…", false, []⟩,
  ⟨"67", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"68", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .spent, .local] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

