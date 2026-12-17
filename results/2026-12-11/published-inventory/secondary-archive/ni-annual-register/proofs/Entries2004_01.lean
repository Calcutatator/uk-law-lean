import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Back Str…", false, []⟩,
  ⟨"136", "Prohibit…", false, []⟩,
  ⟨"137", "Aghalun …", false, []⟩,
  ⟨"138", "The Drum…", false, []⟩,
  ⟨"139", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Route A2…", false, []⟩,
  ⟨"140", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 21 …", "Reg. 22 …", "Regs. 24…", "Reg. 29 …", "Reg. 47 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 5 m…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 m…", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"141", "General …", false, []⟩,
  ⟨"142", "Health a…", false, ["Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"143", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"144", "Housing …", false, ["Reg. 1 a…", "Regs. 2 …", "Reg. 31 …", "Sch. 16 …"]⟩,
  ⟨"145", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"146", "Breeding…", true, ["- rev. 200…"]⟩,
  ⟨"147", "Rates (A…", false, []⟩,
  ⟨"148", "Taxis (B…", true, ["- rev. 201…"]⟩,
  ⟨"149", "Health a…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Regs. 6A…", "Reg. 6C …", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 i…", "Reg. 8A …", "Reg. 9 i…", "Reg. 10A…", "Reg. 10 …", "Reg. 12 …", "Reg. 12A…", "Reg. 12B…", "Reg. 13 …", "Reg. 14 …", "Sch. 1 a…"]⟩,
  ⟨"15", "Road Rac…", true, []⟩,
  ⟨"150", "Employme…", false, []⟩,
  ⟨"151", "Non-IACS…", false, []⟩,
  ⟨"152", "Houses i…", false, []⟩,
  ⟨"153", "Non-Dome…", true, ["- rev. 200…"]⟩,
  ⟨"154", "Medicate…", false, []⟩,
  ⟨"155", "Feedings…", false, []⟩,
  ⟨"156", "General …", false, ["Reg. 32 …", "Reg. 85 …", "Reg. 88 …", "Sch. 1 r…"]⟩,
  ⟨"157", "Industri…", false, []⟩,
  ⟨"158", "Fair Emp…", false, []⟩,
  ⟨"159", "Douglas …", false, []⟩,
  ⟨"16", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"160", "Farm Gro…", false, []⟩,
  ⟨"161", "Welfare …", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"162", "Travelli…", false, ["Reg. 3 r…"]⟩,
  ⟨"163", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"164", "Fair Emp…", false, ["- rev. wit…"]⟩,
  ⟨"165", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"166", "Jobseeke…", false, []⟩,
  ⟨"167", "Legal Ai…", false, []⟩,
  ⟨"168", "Legal Ad…", false, []⟩,
  ⟨"169", "Legal Ad…", false, []⟩,
  ⟨"17", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"170", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

