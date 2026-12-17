import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Suppleme…", false, []⟩,
  ⟨"137", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"140", "Prohibit…", false, []⟩,
  ⟨"141", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"142", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"143", "Social S…", false, []⟩,
  ⟨"144", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Workmen'…", false, ["Regs. 3,…"]⟩,
  ⟨"146", "Springto…", false, []⟩,
  ⟨"147", "Route DR…", false, []⟩,
  ⟨"148", "Old Rout…", false, []⟩,
  ⟨"149", "Norglen …", false, []⟩,
  ⟨"15", "Social S…", false, []⟩,
  ⟨"150", "Restrict…", false, []⟩,
  ⟨"151", "Road Rac…", true, []⟩,
  ⟨"152", "Road Rac…", true, []⟩,
  ⟨"153", "Dogs (Gr…", false, ["Reg. 3 a…", "Reg. 5 a…", "Reg. 8 a…"]⟩,
  ⟨"154", "Roads (T…", false, []⟩,
  ⟨"155", "Restrict…", false, []⟩,
  ⟨"156", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"157", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"158", "One-Way …", true, ["- spent"]⟩,
  ⟨"159", "Road Rac…", true, []⟩,
  ⟨"16", "Equal Pa…", false, ["Reg. 3 a…", "Reg. 3 r…"]⟩,
  ⟨"160", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"161", "Old Rout…", false, []⟩,
  ⟨"162", "European…", false, []⟩,
  ⟨"163", "Companie…", false, ["Arrangem…", "Rules 7,…", "Rule 181…", "Rule 187…", "Appendix…"]⟩,
  ⟨"164", "Companie…", false, []⟩,
  ⟨"165", "Companie…", false, []⟩,
  ⟨"166", "Road Rac…", true, ["- expired"]⟩,
  ⟨"167", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"168", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"169", "Tower St…", false, []⟩,
  ⟨"17", "Misuse o…", false, []⟩,
  ⟨"170", "Foyle Ar…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

