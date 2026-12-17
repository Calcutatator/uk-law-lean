import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Rates (R…", false, []⟩,
  ⟨"460", "Export o…", false, []⟩,
  ⟨"461", "Review o…", false, ["Reg. 1 r…", "Reg. 3 s…", "Reg. 7 a…", "Reg. 6 s…", "Reg. 11 …", "Sch. 3 a…"]⟩,
  ⟨"462", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"463", "Placemen…", false, ["Reg. 8 a…", "Reg. 9 a…", "Sch. 1 a…"]⟩,
  ⟨"464", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"465", "Equal Pa…", false, []⟩,
  ⟨"466", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"467", "Foster P…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 15 …"]⟩,
  ⟨"468", "Child Mi…", false, []⟩,
  ⟨"469", "Child Be…", false, []⟩,
  ⟨"47", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"470", "Child Be…", false, []⟩,
  ⟨"471", "Insolven…", false, []⟩,
  ⟨"472", "Insolven…", false, []⟩,
  ⟨"473", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"474", "Roads (S…", false, ["Sch. 1 a…"]⟩,
  ⟨"475", "Employme…", false, []⟩,
  ⟨"476", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 10 …"]⟩,
  ⟨"477", "Employme…", false, ["Reg. 3 s…", "Regs. 4,…", "Reg. 6 s…", "Reg. 8 a…"]⟩,
  ⟨"478", "Disquali…", false, []⟩,
  ⟨"479", "Children…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"480", "Refuges …", false, ["Reg. 1 a…", "Reg. 3 a…"]⟩,
  ⟨"481", "Children…", false, []⟩,
  ⟨"482", "Legal Ai…", false, []⟩,
  ⟨"483", "Legal Ad…", false, []⟩,
  ⟨"484", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"485", "Pneumoco…", false, []⟩,
  ⟨"486", "Medicine…", false, []⟩,
  ⟨"487", "Children…", false, ["Reg. 10 …", "Reg. 13 …"]⟩,
  ⟨"488", "Social F…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"489", "Income S…", false, []⟩,
  ⟨"49", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"490", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"491", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"492", "Child Su…", false, []⟩,
  ⟨"493", "Occupati…", false, ["Pt. 2 mo…", "Pt. 2 ap…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12-…", "Reg. 15 …", "Reg. 16 …", "Reg. 16-…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 20A…", "Reg. 21 …", "Reg. 23 …", "Reg. 26 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 37 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41-…", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Regs. 49…", "Reg. 50 …", "Reg. 50A…", "Reg. 52 …", "Reg. 55 …", "Reg. 55-…", "Reg. 57 …", "Reg. 58 …", "Reg. 59 …", "Reg. 60 …", "Reg. 61 …", "Reg. 62 …", "Reg. 63 …", "Reg. 65-…", "Reg. 68 …", "Regs. 69…", "Reg. 72 …", "Reg. 73 …", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 77A…", "Reg. 77-…", "Reg. 79 …", "Sch. 3 a…"]⟩,
  ⟨"494", "Magistra…", false, []⟩,
  ⟨"495", "Family P…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 5 a…", "Arts. 8,…", "Art. 8 a…", "Art. 10 …", "Sch. sub…", "Sch. am.…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

