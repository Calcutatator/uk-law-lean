import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"457", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"458", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 7 s…", "Reg. 8 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Sch. 1 a…"]⟩,
  ⟨"460", "Fisherie…", false, []⟩,
  ⟨"461", "Social S…", false, ["Pt. IA i…", "Pt. IV a…", "Pt. V ad…", "Reg. 1A …", "Reg. 1B …", "Reg. 3 a…", "Reg. 3A …", "Reg. 4A …", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 7 a…", "Reg. 7 s…", "Reg. 9 a…", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …"]⟩,
  ⟨"462", "Social S…", false, []⟩,
  ⟨"463", "Farm and…", false, []⟩,
  ⟨"464", "Farm and…", false, []⟩,
  ⟨"465", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"466", "Betting …", false, []⟩,
  ⟨"467", "Lotterie…", false, ["Reg. 5 a…"]⟩,
  ⟨"468", "Social S…", false, ["Reg. 2 a…", "Sch. rev…"]⟩,
  ⟨"469", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Companie…", false, []⟩,
  ⟨"470", "Petty Se…", true, ["- rev. 201…"]⟩,
  ⟨"471", "County C…", true, ["- rev. 201…"]⟩,
  ⟨"472", "County C…", false, []⟩,
  ⟨"473", "Control …", false, []⟩,
  ⟨"474", "Income-R…", false, ["Reg. 3 r…"]⟩,
  ⟨"475", "Prohibit…", false, []⟩,
  ⟨"476", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"477", "Lake Roa…", false, []⟩,
  ⟨"478", "Manageme…", true, ["- rev. 200…"]⟩,
  ⟨"479", "Suspensi…", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"48", "Royal Ul…", false, ["- rev. 200…"]⟩,
  ⟨"480", "Route DR…", false, []⟩,
  ⟨"481", "Housing …", false, []⟩,
  ⟨"482", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"483", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"484", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"485", "Social S…", false, ["Pt. II r…", "Reg. 3 s…", "Reg. 3 a…", "Reg. 5 r…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Pt. V ad…"]⟩,
  ⟨"486", "Beef Car…", true, ["- rev. 200…"]⟩,
  ⟨"487", "Experime…", false, []⟩,
  ⟨"488", "Industri…", false, []⟩,
  ⟨"489", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Royal Ul…", false, ["- rev. 200…"]⟩,
  ⟨"490", "Broad St…", false, []⟩,
  ⟨"491", "Market S…", false, []⟩,
  ⟨"492", "Route U6…", false, []⟩,
  ⟨"493", "Redford …", false, []⟩,
  ⟨"494", "Medicine…", false, []⟩,
  ⟨"495", "Medicine…", false, []⟩,
  ⟨"496", "Medicine…", false, []⟩,
  ⟨"497", "Local Go…", false, []⟩,
  ⟨"498", "Local Go…", false, []⟩,
  ⟨"499", "Medical …", true, ["- rev. 199…"]⟩,
  ⟨"5", "Trunk Ro…", false, []⟩,
  ⟨"50", "Fair Emp…", false, []⟩,
  ⟨"500", "General …", true, ["- rev. 199…"]⟩,
  ⟨"501", "Legahory…", false, []⟩,
  ⟨"502", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"51", "Superann…", false, []⟩,
  ⟨"52", "Quick-Fr…", false, []⟩,
  ⟨"53", "Homes In…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["457", "458", "459", "46", "460", "461", "462", "463", "464", "465", "466", "467", "468", "47", "470", "471", "472", "473", "474", "475", "476", "478", "479", "48", "481", "484", "485", "486", "488", "489", "49", "497", "498", "499", "50", "500", "502", "51", "52", "53"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
