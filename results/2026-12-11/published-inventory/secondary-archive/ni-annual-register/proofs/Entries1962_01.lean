import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"136", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"138", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"139", "National…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"149", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "National…", true, ["- rev. 196…"]⟩,
  ⟨"152", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"153", "General …", true, ["- rev. 196…"]⟩,
  ⟨"154", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"155", "Electora…", true, ["- spent"]⟩,
  ⟨"156", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Superann…", false, []⟩,
  ⟨"158", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"159", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Milk (Pr…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Bovine T…", true, ["- rev. 199…"]⟩,
  ⟨"162", "Milk Mar…", false, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"165", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"166", "Poultry …", false, []⟩,
  ⟨"167", "Roads (S…", false, ["Am. -196…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"17", "Resident…", false, ["Am. - 19…"]⟩,
  ⟨"170", "Belfast …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

