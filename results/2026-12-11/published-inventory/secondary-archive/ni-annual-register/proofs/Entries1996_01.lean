import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "General …", true, ["- rev. 200…"]⟩,
  ⟨"136", "General …", true, ["- rev. 199…"]⟩,
  ⟨"137", "Health a…", true, ["- rev. 201…"]⟩,
  ⟨"138", "Route B3…", false, []⟩,
  ⟨"139", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"140", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"141", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"144", "Internat…", false, []⟩,
  ⟨"145", "Passenge…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Regs. 3A…", "Reg. 3B …", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 6A…", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 6D …", "Reg. 6E …", "Reg. 6F …", "Reg. 7 s…", "Reg. 7 a…", "Regs. 7A…", "Reg. 7A …", "Reg. 7B …", "Reg. 7E …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 s…", "Reg. 10 …", "Regs. 10…", "Reg. 10A…", "Reg. 10C…", "Reg. 40 …", "Sch. 1 r…", "Schs. 2,…"]⟩,
  ⟨"146", "Motor Ve…", false, []⟩,
  ⟨"147", "Repairs …", false, []⟩,
  ⟨"148", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Children…", false, []⟩,
  ⟨"150", "Social S…", false, ["Art. 2 a…", "Sch. rev…"]⟩,
  ⟨"151", "Social S…", false, ["Art. 2 a…", "Sch. rev…"]⟩,
  ⟨"152", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"153", "Children…", false, ["Sch. rev…"]⟩,
  ⟨"154", "Road Rac…", true, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Land Reg…", true, ["- rev. 200…"]⟩,
  ⟨"158", "Road Rac…", true, []⟩,
  ⟨"159", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"16", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"160", "Health a…", false, []⟩,
  ⟨"161", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"162", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"163", "One-Way …", false, []⟩,
  ⟨"164", "Plastic …", true, ["- rev. 199…"]⟩,
  ⟨"165", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"166", "Lancaste…", false, []⟩,
  ⟨"167", "Medicine…", false, []⟩,
  ⟨"168", "Social S…", false, []⟩,
  ⟨"169", "Temporar…", true, []⟩,
  ⟨"17", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"170", "Urban Cl…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

