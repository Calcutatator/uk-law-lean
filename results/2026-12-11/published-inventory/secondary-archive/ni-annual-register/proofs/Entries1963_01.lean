import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"136", "Soft Dri…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"138", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Marketin…", true, ["- spent"]⟩,
  ⟨"14", "Ionising…", false, []⟩,
  ⟨"140", "Milk Mar…", false, []⟩,
  ⟨"142", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"144", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"145", "Local Go…", true, ["- spent"]⟩,
  ⟨"146", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Milk Rec…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"149", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Ionising…", false, []⟩,
  ⟨"150", "Caravans…", false, []⟩,
  ⟨"151", "Caravan …", false, []⟩,
  ⟨"152", "Existing…", false, []⟩,
  ⟨"153", "Existing…", false, []⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Manageme…", true, ["- spent"]⟩,
  ⟨"157", "Petty Se…", true, ["- spent"]⟩,
  ⟨"158", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"159", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"16", "Ionising…", false, []⟩,
  ⟨"160", "Game Pre…", true, ["- expired"]⟩,
  ⟨"161", "Game Pre…", true, ["- expired"]⟩,
  ⟨"162", "Slaughte…", false, ["Am.- 197…", "Reg. 2 a…", "Reg. 6 a…", "Regs. 15…", "Reg. 32 …"]⟩,
  ⟨"163", "Mental H…", false, []⟩,
  ⟨"164", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"167", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Ionising…", false, []⟩,
  ⟨"170", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"171", "Institut…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .noClassifiedEnding, .expired, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

