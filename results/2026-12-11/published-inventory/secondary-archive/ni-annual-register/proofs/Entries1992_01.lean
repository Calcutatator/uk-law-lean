import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"136", "Statutor…", true, ["- rev. 201…"]⟩,
  ⟨"137", "Certifie…", false, []⟩,
  ⟨"138", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"139", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Level Cr…", false, []⟩,
  ⟨"140", "Colleges…", false, []⟩,
  ⟨"141", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"142", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"144", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"145", "Licence …", false, []⟩,
  ⟨"146", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"147", "Income S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 11 …"]⟩,
  ⟨"148", "Family C…", false, []⟩,
  ⟨"149", "Categori…", false, ["Reg. 2 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 5 r…", "Schs. 6 …"]⟩,
  ⟨"15", "Gas Cyli…", true, ["- rev. 200…"]⟩,
  ⟨"150", "Tourist …", true, ["- rev. 201…"]⟩,
  ⟨"151", "Social S…", false, ["Mod. - 1…"]⟩,
  ⟨"152", "Control …", false, []⟩,
  ⟨"153", "One-Way …", false, []⟩,
  ⟨"154", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"155", "Optical …", false, ["Rev. (ex…"]⟩,
  ⟨"156", "Dental C…", true, ["- rev. 199…"]⟩,
  ⟨"157", "State Sc…", false, []⟩,
  ⟨"158", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"159", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"16", "Statutor…", false, []⟩,
  ⟨"160", "Route B6…", false, []⟩,
  ⟨"161", "Route A1…", false, []⟩,
  ⟨"162", "Medicine…", false, ["Regs. 6,…", "Sch. 1 a…", "Sch. 2B …"]⟩,
  ⟨"163", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"164", "Medicine…", false, []⟩,
  ⟨"165", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"166", "Tin in F…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Food Pre…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Cinema L…", false, []⟩,
  ⟨"169", "Educatio…", false, ["Art. 5 r…", "Art. 6 r…", "Art. 7 r…"]⟩,
  ⟨"17", "Statutor…", false, ["Reg. 2 a…"]⟩,
  ⟨"170", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

