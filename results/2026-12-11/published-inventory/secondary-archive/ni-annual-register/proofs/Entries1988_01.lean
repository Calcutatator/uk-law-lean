import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Road Rac…", true, []⟩,
  ⟨"136", "Magistra…", false, ["Rule 4 a…", "Rule 5 a…", "Sch. 1 r…", "Sch. 2 s…", "Sch. 2 r…"]⟩,
  ⟨"137", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"138", "Social S…", false, []⟩,
  ⟨"139", "Social S…", false, []⟩,
  ⟨"14", "Medway S…", false, []⟩,
  ⟨"140", "M1 Motor…", false, []⟩,
  ⟨"141", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 16 …"]⟩,
  ⟨"142", "Social S…", false, ["Appl. wi…", "Mod. - 1…", "Pt. 2 re…", "Pt. VI h…", "Pt. 8A i…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …"]⟩,
  ⟨"143", "Welfare …", false, []⟩,
  ⟨"144", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Railways…", true, ["- rev. 200…"]⟩,
  ⟨"146", "Income S…", false, ["Regs. 6,…", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 31 …", "Reg. 36 …", "Reg. 37 …"]⟩,
  ⟨"147", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Social S…", false, []⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Back Str…", false, []⟩,
  ⟨"150", "Travelli…", true, ["- rev. 198…"]⟩,
  ⟨"151", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"152", "Grasslan…", false, []⟩,
  ⟨"153", "Income S…", false, []⟩,
  ⟨"154", "Back Str…", false, []⟩,
  ⟨"155", "Old Coac…", false, []⟩,
  ⟨"156", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"157", "Parsley …", false, []⟩,
  ⟨"158", "Road (Te…", true, []⟩,
  ⟨"159", "Road Rac…", true, []⟩,
  ⟨"16", "Hill's A…", false, []⟩,
  ⟨"160", "Local Go…", false, []⟩,
  ⟨"161", "Roads (T…", true, []⟩,
  ⟨"162", "Poisons …", false, []⟩,
  ⟨"163", "Pharmace…", true, ["- rev. 199…"]⟩,
  ⟨"164", "Limeston…", false, []⟩,
  ⟨"165", "The Stra…", false, []⟩,
  ⟨"166", "Institut…", false, []⟩,
  ⟨"167", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"168", "Constanc…", false, []⟩,
  ⟨"169", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"17", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"170", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

