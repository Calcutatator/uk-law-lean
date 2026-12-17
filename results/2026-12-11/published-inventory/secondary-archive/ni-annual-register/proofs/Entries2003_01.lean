import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "General …", false, []⟩,
  ⟨"136", "Harbour …", true, ["- rev. 201…"]⟩,
  ⟨"137", "Juvenile…", false, []⟩,
  ⟨"138", "Social C…", false, ["- rev. wit…"]⟩,
  ⟨"139", "Northern…", false, []⟩,
  ⟨"14", "Road Ser…", false, []⟩,
  ⟨"140", "Financia…", false, []⟩,
  ⟨"141", "Proceeds…", false, []⟩,
  ⟨"142", "Police (…", false, []⟩,
  ⟨"143", "Rates (T…", true, ["- rev. 200…"]⟩,
  ⟨"144", "Insolven…", false, []⟩,
  ⟨"145", "Motor Ve…", false, []⟩,
  ⟨"146", "Social S…", false, []⟩,
  ⟨"147", "Teachers…", true, ["- rev. 200…"]⟩,
  ⟨"148", "Desertma…", false, []⟩,
  ⟨"149", "M1/M2 Li…", false, ["Art. 1 a…", "Art. 6 a…", "Sch. am.…"]⟩,
  ⟨"15", "Gaming (…", false, []⟩,
  ⟨"150", "Guarante…", false, []⟩,
  ⟨"151", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"152", "Dangerou…", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 a…", "Sch. 3 a…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"153", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"154", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"155", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"156", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"158", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"159", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"16", "Intercou…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 19 …", "Reg. 23 …", "Reg. 25 …", "Reg. 29 …", "Reg. 30 …"]⟩,
  ⟨"160", "Fish Lab…", true, ["- rev. 201…"]⟩,
  ⟨"161", "Social S…", false, []⟩,
  ⟨"162", "Less Fav…", false, []⟩,
  ⟨"163", "Departme…", false, []⟩,
  ⟨"164", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Marketin…", false, []⟩,
  ⟨"166", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Genetica…", false, ["Reg. 2 a…", "Reg. 9 r…", "Reg. 11 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 17A…", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 31 …", "Reg. 32 …", "Reg. 34 …", "Reg. 35 …", "Reg. 37 …", "Sch. 1 a…", "Sch. 1A …", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"168", "Social S…", false, []⟩,
  ⟨"169", "Pension …", false, []⟩,
  ⟨"17", "Magistra…", false, ["Rule 2 a…", "Rule 4 a…", "Rule 7 a…", "Rule 7A …", "Rule 8 a…", "Rule 10 …", "Rule 11 …", "Sch. am.…"]⟩,
  ⟨"170", "Travelli…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

