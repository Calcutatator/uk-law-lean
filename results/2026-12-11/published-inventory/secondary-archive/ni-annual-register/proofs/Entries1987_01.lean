import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Kilmakev…", false, []⟩,
  ⟨"136", "Hazelfie…", false, []⟩,
  ⟨"137", "Audit (1…", false, []⟩,
  ⟨"138", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"139", "Ulster S…", false, []⟩,
  ⟨"14", "Family I…", false, []⟩,
  ⟨"140", "Armagh D…", false, []⟩,
  ⟨"141", "Authoris…", false, []⟩,
  ⟨"142", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"143", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"144", "Road Rac…", true, []⟩,
  ⟨"145", "Old Rout…", false, []⟩,
  ⟨"146", "Route B4…", false, []⟩,
  ⟨"147", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"149", "Suppleme…", false, []⟩,
  ⟨"15", "Suppleme…", false, []⟩,
  ⟨"150", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"151", "Social S…", false, ["Reg. 1 r…", "Reg. 2 a…"]⟩,
  ⟨"152", "Workmens…", false, []⟩,
  ⟨"153", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"154", "Agricult…", false, []⟩,
  ⟨"155", "Farm and…", false, []⟩,
  ⟨"156", "Agricult…", false, ["Saved. -…", "Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 12 …", "Sch. am.…"]⟩,
  ⟨"157", "Agricult…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 4A …", "Art. 5 a…", "Art. 7 a…", "Art. 7A …", "Sch. 1 a…"]⟩,
  ⟨"158", "Agricult…", false, []⟩,
  ⟨"159", "Control …", false, ["Art. 2 r…", "Arts. 5,…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"16", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"160", "Judicial…", false, []⟩,
  ⟨"161", "Social S…", false, []⟩,
  ⟨"162", "Housing …", false, []⟩,
  ⟨"163", "Maternit…", false, []⟩,
  ⟨"164", "Roads (S…", false, ["Art. 233…", "Art. 259…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"165", "Roads (S…", false, ["Reg. 2 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"166", "Road Rac…", true, []⟩,
  ⟨"167", "Roads (T…", true, []⟩,
  ⟨"168", "Roads (T…", true, []⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "One-Way …", false, []⟩,
  ⟨"170", "Social S…", false, ["Reg. 1A …", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

