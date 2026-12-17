import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Supreme …", false, []⟩,
  ⟨"136", "County C…", false, []⟩,
  ⟨"137", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"138", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"139", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Road Rac…", true, []⟩,
  ⟨"141", "Road Rac…", true, []⟩,
  ⟨"142", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"143", "Food Lab…", false, ["- rev. wit…"]⟩,
  ⟨"144", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"145", "Jobseeke…", false, ["Reg. 2 r…"]⟩,
  ⟨"146", "Protecti…", false, []⟩,
  ⟨"147", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"148", "Fair Emp…", false, ["Reg. 2 r…", "Reg. 15 …", "Sch. 1 s…"]⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Health S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"150", "Health a…", false, ["Sch. rev…"]⟩,
  ⟨"151", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"152", "Child Su…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 7 s…"]⟩,
  ⟨"153", "Control …", false, ["Arts. 4,…"]⟩,
  ⟨"154", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"155", "Northern…", false, []⟩,
  ⟨"156", "Action P…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"158", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"159", "Statutor…", false, []⟩,
  ⟨"16", "Health S…", true, ["- rev. 200…"]⟩,
  ⟨"160", "Measurin…", false, []⟩,
  ⟨"161", "Social S…", false, []⟩,
  ⟨"162", "Social S…", false, ["Appl. wi…", "Appl. - …", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3ZA…", "Reg. 3A …", "Reg. 3B …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 6 r…", "Reg. 6A …", "Reg. 6B …", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 7B …", "Reg. 7C …", "Reg. 8 a…", "Reg. 9A …", "Reg. 9ZA…", "Reg. 9ZB…", "Reg. 11A…", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 13A…", "Reg. 13B…", "Reg. 14 …", "Reg. 14A…", "Reg. 15A…", "Reg. 15B…", "Reg. 15C…", "Reg. 15D…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 30A…", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 36 …", "Reg. 38 …", "Reg. 38A…", "Reg. 39 …", "Regs. 39…", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Regs. 42…", "Reg. 44 …", "Reg. 45 …", "Reg. 45A…", "Reg. 46 …", "Regs. 46…", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Regs. 49…", "Reg. 51 …", "Reg. 53 …", "Regs. 53…", "Reg. 54 …", "Reg. 55 …", "Regs. 55…", "Reg. 56 …", "Reg. 57 …", "Reg. 57A…", "Regs. 57…", "Reg. 58 …", "Reg. 58A…", "Pt. V he…", "Pt. V ap…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …", "Sch. 2B …", "Sch. 2C …", "Sch. 2D …"]⟩,
  ⟨"163", "Road Rac…", true, []⟩,
  ⟨"164", "Road Rac…", true, []⟩,
  ⟨"165", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"166", "Charges …", true, ["- rev. 200…"]⟩,
  ⟨"167", "Child Su…", true, ["- rev. 201…"]⟩,
  ⟨"168", "Social S…", false, []⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "Health S…", false, []⟩,
  ⟨"170", "Motor Cy…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

