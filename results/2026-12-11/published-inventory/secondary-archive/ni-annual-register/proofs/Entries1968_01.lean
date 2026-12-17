import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"136", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"139", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Foot and…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Housing …", true, ["- spent"]⟩,
  ⟨"142", "Tomato (…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Cauliflo…", true, ["- rev. 197…"]⟩,
  ⟨"144", "Public H…", false, []⟩,
  ⟨"145", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Redundan…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Redundan…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Teachers…", true, ["- spent"]⟩,
  ⟨"149", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Fishing …", true, ["- rev. 196…"]⟩,
  ⟨"150", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"151", "Selectiv…", true, ["- spent"]⟩,
  ⟨"152", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"153", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Sunday B…", true, ["- expired"]⟩,
  ⟨"155", "Poisons …", true, ["- spent"]⟩,
  ⟨"156", "Poisons …", false, ["- rev. wit…"]⟩,
  ⟨"157", "Fertilis…", true, ["- supersed…"]⟩,
  ⟨"158", "Industri…", false, []⟩,
  ⟨"159", "Industri…", false, []⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Industri…", false, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Industri…", false, []⟩,
  ⟨"163", "Industri…", true, ["- spent"]⟩,
  ⟨"164", "Industri…", false, []⟩,
  ⟨"165", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"166", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"167", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Maintain…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"17", "Health S…", true, ["- spent"]⟩,
  ⟨"170", "Family A…", true, ["- spent"]⟩,
  ⟨"171", "Health a…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent] := by decide +kernel

example : compare "135" "136" = .lt := by decide +kernel

