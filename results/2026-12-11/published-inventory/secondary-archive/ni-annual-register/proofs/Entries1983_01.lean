import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Companie…", false, []⟩,
  ⟨"137", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"14", "County C…", false, []⟩,
  ⟨"140", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Foyle Ar…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"144", "Not prin…", true, []⟩,
  ⟨"145", "Not prin…", true, []⟩,
  ⟨"146", "One-Way …", false, []⟩,
  ⟨"147", "Prohibit…", false, []⟩,
  ⟨"148", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"149", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"15", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"150", "Judgment…", false, []⟩,
  ⟨"151", "Misuse o…", false, ["- rev. 198…"]⟩,
  ⟨"152", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"153", "Nurses, …", true, ["- rev. 198…"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Health a…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"156", "Probatio…", false, []⟩,
  ⟨"157", "Teachers…", false, []⟩,
  ⟨"158", "Industri…", false, []⟩,
  ⟨"159", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"16", "National…", false, []⟩,
  ⟨"160", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"161", "Pharmace…", true, ["- rev. 198…"]⟩,
  ⟨"162", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"164", "County C…", false, []⟩,
  ⟨"165", "Dogs (19…", false, []⟩,
  ⟨"166", "Sex Disc…", false, []⟩,
  ⟨"167", "Secondar…", false, []⟩,
  ⟨"168", "Not prin…", true, []⟩,
  ⟨"169", "Not prin…", true, []⟩,
  ⟨"17", "Industri…", false, []⟩,
  ⟨"170", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

