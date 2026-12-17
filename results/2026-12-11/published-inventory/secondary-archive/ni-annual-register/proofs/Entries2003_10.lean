import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"460", "Police (…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Moneymor…", false, []⟩,
  ⟨"462", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"463", "Housing …", false, ["Art. 2 a…"]⟩,
  ⟨"464", "Home Rep…", false, ["Reg. 1 a…", "Reg. 2 a…", "Sch. 1 a…"]⟩,
  ⟨"465", "Housing …", false, []⟩,
  ⟨"466", "Marriage…", false, []⟩,
  ⟨"467", "Births, …", true, ["- rev. 200…"]⟩,
  ⟨"468", "Marriage…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 27 …", "Reg. 35 …", "Reg. 36 …", "Sch. 1 s…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 s…", "Sch. 2A,…", "Sch. 3 a…", "Sch. 6 a…", "Sch. 7 s…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 8 s…", "Sch. 8A,…", "Sch. 9 a…", "Sch. 11 …", "Sch. 13 …", "Sch. 13A…", "Sch. 14 …", "Sch. 14A…", "Sch. 15 …", "Sch. 15A…"]⟩,
  ⟨"469", "Child Su…", false, ["Reg. 2 r…", "Regs. 3 …", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Regs. 8,…"]⟩,
  ⟨"47", "Route A6…", false, []⟩,
  ⟨"470", "Electric…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 9 a…", "Sch. 1 s…", "Sch. 2 s…", "Sch. 2 a…"]⟩,
  ⟨"471", "Crown Co…", false, []⟩,
  ⟨"472", "Organic …", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 9 a…"]⟩,
  ⟨"473", "Youth Co…", false, []⟩,
  ⟨"474", "Juries (…", false, []⟩,
  ⟨"475", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"476", "Criminal…", false, []⟩,
  ⟨"477", "Magistra…", false, []⟩,
  ⟨"478", "Magistra…", false, []⟩,
  ⟨"479", "Communit…", false, []⟩,
  ⟨"48", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"480", "Reparati…", false, []⟩,
  ⟨"481", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Election…", false, []⟩,
  ⟨"483", "Election…", false, []⟩,
  ⟨"484", "Food Pro…", false, []⟩,
  ⟨"485", "County C…", false, []⟩,
  ⟨"486", "Social S…", false, []⟩,
  ⟨"487", "Occupati…", false, []⟩,
  ⟨"488", "Justice …", false, []⟩,
  ⟨"489", "Waste an…", false, []⟩,
  ⟨"49", "Environm…", false, []⟩,
  ⟨"490", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"491", "Measurin…", false, ["- rev. wit…"]⟩,
  ⟨"492", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"493", "Waste Ma…", false, ["Mod. - 2…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 s…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 s…", "Reg. 9 a…", "Reg. 11 …", "Reg. 11A…", "Reg. 11B…", "Regs. 11…", "Reg. 11C…", "Reg. 12 …", "Reg. 14 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 20B…", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 26 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 6 i…", "Sch. 6 a…", "Sch. 6 s…"]⟩,
  ⟨"494", "African …", false, ["Art. 12 …", "Sch. 2 a…"]⟩,
  ⟨"495", "Animal B…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

