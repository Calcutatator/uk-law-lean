import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"136", "Teachers…", false, []⟩,
  ⟨"137", "Teachers…", false, []⟩,
  ⟨"138", "Mesothel…", false, []⟩,
  ⟨"139", "Road Rac…", true, []⟩,
  ⟨"14", "Magistra…", false, []⟩,
  ⟨"140", "Roads (S…", false, ["Sch. 3 r…"]⟩,
  ⟨"141", "Donaghad…", false, ["- rev. wit…"]⟩,
  ⟨"142", "Criminal…", false, []⟩,
  ⟨"143", "Identifi…", true, ["- rev. 201…"]⟩,
  ⟨"144", "Jobseeke…", false, []⟩,
  ⟨"145", "Safeguar…", false, []⟩,
  ⟨"146", "Legal Ai…", false, []⟩,
  ⟨"147", "Departme…", false, []⟩,
  ⟨"148", "Misuse o…", false, ["Reg. 4 a…"]⟩,
  ⟨"149", "Misuse o…", false, ["Art. 3 a…"]⟩,
  ⟨"15", "Magistra…", false, []⟩,
  ⟨"150", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"151", "Greenhou…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"152", "Medicine…", false, []⟩,
  ⟨"153", "Foyle Ar…", false, []⟩,
  ⟨"154", "Foyle Ar…", false, []⟩,
  ⟨"155", "Beef and…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 7 a…"]⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Water Su…", false, ["Reg. 1 a…"]⟩,
  ⟨"158", "Road Rac…", true, []⟩,
  ⟨"159", "Whole of…", false, []⟩,
  ⟨"16", "Magistra…", false, []⟩,
  ⟨"160", "Carriage…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 9 a…", "Reg. 15 …", "Regs. 15…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 21 …", "Reg. 25 …", "Reg. 28 …", "Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"161", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"162", "Gangmast…", true, ["- rev. 201…"]⟩,
  ⟨"163", "Biocidal…", false, ["- rev. wit…"]⟩,
  ⟨"164", "Local Go…", false, []⟩,
  ⟨"165", "Solvent …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Eel Fish…", false, ["Reg. 2 a…"]⟩,
  ⟨"167", "Eel Fish…", false, []⟩,
  ⟨"168", "Sea Fish…", false, []⟩,
  ⟨"169", "Petroleu…", false, []⟩,
  ⟨"17", "Rates (E…", true, ["- rev. 201…"]⟩,
  ⟨"170", "Hydrocar…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

