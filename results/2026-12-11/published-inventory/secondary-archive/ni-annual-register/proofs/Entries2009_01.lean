import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Social S…", false, []⟩,
  ⟨"136", "Road Rac…", true, []⟩,
  ⟨"137", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"138", "Charitie…", false, []⟩,
  ⟨"139", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"14", "Motor Ve…", false, []⟩,
  ⟨"140", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"141", "Social S…", false, []⟩,
  ⟨"142", "Police a…", false, ["Art. 3 a…", "Sch. 2 a…"]⟩,
  ⟨"143", "Police S…", false, []⟩,
  ⟨"144", "Health a…", false, []⟩,
  ⟨"145", "Establis…", false, []⟩,
  ⟨"146", "Health a…", false, []⟩,
  ⟨"147", "Pensions…", false, []⟩,
  ⟨"148", "Loading …", false, []⟩,
  ⟨"149", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"15", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"150", "Superann…", false, []⟩,
  ⟨"151", "Travelli…", false, []⟩,
  ⟨"152", "General …", false, []⟩,
  ⟨"153", "Optical …", false, []⟩,
  ⟨"154", "Renewabl…", false, ["Regs. mo…", "Art. 2 a…", "Art. 2 r…", "Art. 3 a…", "Art. 4 a…", "Art. 4A …", "Art. 5 a…", "Art. 9 a…", "Art. 10 …", "Art. 11 …", "Art. 12 …", "Art. 13 …", "Art. 15 …", "Art. 18A…", "Art. 21 …", "Arts. 21…", "Art. 21B…", "Art. 21Z…", "Art. 22 …", "Arts. 22…", "Art. 23 …", "Art. 24 …", "Art. 25 …", "Art. 26 …", "Arts. 26…", "Art. 27 …", "Arts. 27…", "Art. 27A…", "Art. 27B…", "Art. 28 …", "Art. 28A…", "Arts. 29…", "Art. 29 …", "Art. 30 …", "Art. 31 …", "Art. 34 …", "Art. 37 …", "Art. 37A…", "Art. 41 …", "Art. 46 …", "Art. 46A…", "Art. 46B…", "Art. 49 …", "Art. 50A…", "Art. 52 …", "Art. 53 …", "Schs. A1…", "Sch. A1A…", "Sch. A1 …", "Sch. A2 …", "Sch. 1 a…", "Sch. 2 a…", "Schs. 3A…", "Sch. 3A …"]⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Waste Ba…", false, []⟩,
  ⟨"158", "Criminal…", false, []⟩,
  ⟨"159", "Waste Ba…", false, ["Regs. mo…", "Reg. 2 a…"]⟩,
  ⟨"16", "General …", false, []⟩,
  ⟨"160", "Moira Ro…", false, []⟩,
  ⟨"161", "Allocati…", false, []⟩,
  ⟨"162", "Road Rac…", true, []⟩,
  ⟨"163", "One-Way …", false, []⟩,
  ⟨"164", "Prohibit…", false, []⟩,
  ⟨"165", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Pharmace…", false, []⟩,
  ⟨"167", "Purity C…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Environm…", false, []⟩,
  ⟨"169", "Criminal…", false, []⟩,
  ⟨"17", "Planning…", false, []⟩,
  ⟨"170", "Loading …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

