import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"136", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"137", "Coal and…", true, ["- rev. 199…"]⟩,
  ⟨"138", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"139", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"14", "Cheese R…", false, ["Am.- 197…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2 r…", "Reg. 3 r…", "Reg. 11 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …"]⟩,
  ⟨"140", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"141", "Stratifi…", true, ["- rev. 201…"]⟩,
  ⟨"142", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Ulster S…", false, []⟩,
  ⟨"144", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"145", "Landing …", true, ["- rev. 198…"]⟩,
  ⟨"146", "Road Tra…", false, []⟩,
  ⟨"147", "Medicine…", false, []⟩,
  ⟨"148", "Teachers…", true, ["- spent"]⟩,
  ⟨"149", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Family A…", true, ["- spent"]⟩,
  ⟨"150", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Nurses a…", true, ["- spent"]⟩,
  ⟨"152", "Nurses a…", true, ["- spent"]⟩,
  ⟨"153", "Roads (T…", true, ["- expired"]⟩,
  ⟨"154", "Housing …", true, ["- spent"]⟩,
  ⟨"155", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Fertilis…", true, ["- supersed…"]⟩,
  ⟨"157", "Police A…", false, []⟩,
  ⟨"158", "Police A…", false, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Local Go…", true, ["- spent"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"162", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"163", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"164", "Superann…", true, ["- spent"]⟩,
  ⟨"165", "Industri…", false, []⟩,
  ⟨"166", "Prison (…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Legal Ai…", false, []⟩,
  ⟨"168", "Housing …", true, ["- spent"]⟩,
  ⟨"169", "Livestoc…", false, []⟩,
  ⟨"17", "No Recor…", true, []⟩,
  ⟨"170", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .expired, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

