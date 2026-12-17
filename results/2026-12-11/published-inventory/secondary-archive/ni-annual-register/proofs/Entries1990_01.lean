import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Diseases…", false, ["Reg. 2 r…"]⟩,
  ⟨"136", "Housing …", false, ["Reg. 2 r…", "Reg. 7 r…"]⟩,
  ⟨"137", "Income R…", false, ["Reg. 2 r…"]⟩,
  ⟨"138", "Family C…", false, ["Regs. 3,…", "Reg. 12 …"]⟩,
  ⟨"139", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Former R…", false, []⟩,
  ⟨"140", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Medicine…", false, []⟩,
  ⟨"143", "Medicine…", false, []⟩,
  ⟨"144", "Census O…", false, []⟩,
  ⟨"145", "Air Qual…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"146", "Road Rac…", true, []⟩,
  ⟨"147", "Noise at…", true, ["- rev. 200…"]⟩,
  ⟨"148", "Former R…", false, []⟩,
  ⟨"149", "Mountcoo…", false, []⟩,
  ⟨"15", "Former R…", false, []⟩,
  ⟨"150", "Kiln Roa…", false, []⟩,
  ⟨"151", "Meat and…", false, ["- rev. wit…"]⟩,
  ⟨"152", "Fixed Pe…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Road Tra…", false, []⟩,
  ⟨"154", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"156", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"157", "General …", true, ["- rev. 199…"]⟩,
  ⟨"158", "Pharmace…", true, ["- rev. 199…"]⟩,
  ⟨"159", "Road Rac…", true, []⟩,
  ⟨"16", "Irish St…", false, []⟩,
  ⟨"160", "Preferen…", false, []⟩,
  ⟨"161", "Mental H…", false, []⟩,
  ⟨"162", "One-Way …", true, ["- rev. 199…"]⟩,
  ⟨"163", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"164", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"166", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"167", "Ashgrove…", false, []⟩,
  ⟨"168", "Marcus W…", false, []⟩,
  ⟨"169", "Scotch W…", false, []⟩,
  ⟨"17", "Divis Co…", false, []⟩,
  ⟨"170", "Scotch W…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

