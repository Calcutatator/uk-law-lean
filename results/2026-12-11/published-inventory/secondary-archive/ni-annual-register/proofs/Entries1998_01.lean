import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Charges …", false, ["Reg. 1 r…", "Reg. 2 r…", "Regs. 3 …"]⟩,
  ⟨"136", "Social S…", false, []⟩,
  ⟨"137", "Social S…", false, []⟩,
  ⟨"138", "Health a…", false, []⟩,
  ⟨"139", "Resident…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Lakeside…", false, []⟩,
  ⟨"140", "Nursing …", true, ["- rev. 200…"]⟩,
  ⟨"141", "Level Cr…", false, []⟩,
  ⟨"142", "Level Cr…", false, []⟩,
  ⟨"143", "Level Cr…", false, []⟩,
  ⟨"144", "Level Cr…", false, []⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"147", "Planning…", false, []⟩,
  ⟨"148", "Ports (L…", false, []⟩,
  ⟨"149", "One-Way …", false, []⟩,
  ⟨"15", "Springwe…", false, []⟩,
  ⟨"150", "On-Stree…", false, []⟩,
  ⟨"151", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"152", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"153", "Medicine…", false, []⟩,
  ⟨"154", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"155", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"156", "Street W…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 8 a…"]⟩,
  ⟨"157", "McFarlan…", false, []⟩,
  ⟨"158", "Bovine H…", false, []⟩,
  ⟨"159", "Nurses, …", false, []⟩,
  ⟨"16", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"160", "Roads (S…", false, []⟩,
  ⟨"161", "Road Rac…", true, []⟩,
  ⟨"162", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"163", "Bovines …", false, ["- rev. wit…"]⟩,
  ⟨"164", "Social S…", false, []⟩,
  ⟨"165", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"166", "Litter (…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Control …", false, []⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "Register…", false, []⟩,
  ⟨"170", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

