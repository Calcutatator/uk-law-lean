import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"138", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Foyle Ar…", false, ["Reg. 3 a…"]⟩,
  ⟨"14", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"140", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Motor Cy…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Social S…", false, []⟩,
  ⟨"143", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"144", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩,
  ⟨"145", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Judgment…", false, ["Am. -198…", "Rule 2 a…", "Rule 7 a…", "Rule 27 …", "Rule 28 …", "Rule 39 …", "Rule 57 …", "Rule 80 …", "Sch. 1 a…", "Pt. 2 an…", "Sch. 3 s…"]⟩,
  ⟨"148", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"149", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Electora…", false, []⟩,
  ⟨"150", "Gas (Met…", false, []⟩,
  ⟨"151", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"152", "Mineral …", true, ["- rev. 198…"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Industri…", false, []⟩,
  ⟨"156", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"157", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"158", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"159", "Welfare …", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 5 s…", "Regs. 9 …", "Reg. 22 …", "Schs. 1,…", "Sch. 4 i…"]⟩,
  ⟨"16", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Not prin…", true, []⟩,
  ⟨"161", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"162", "Prohibit…", false, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Rules of…", false, []⟩,
  ⟨"167", "Not prin…", true, []⟩,
  ⟨"168", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"169", "Foyle Ar…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 4,…", "Regs. 9,…", "Reg. 9 s…", "Reg. 10 …", "Reg. 18 …", "Reg. 13A…", "Reg. 14 …", "Reg. 14A…", "Reg. 17 …"]⟩,
  ⟨"17", "Fertilis…", false, []⟩,
  ⟨"170", "Ulster S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .noClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

