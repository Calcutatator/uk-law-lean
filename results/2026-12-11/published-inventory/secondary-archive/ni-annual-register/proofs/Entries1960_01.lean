import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Poison L…", true, ["- spent"]⟩,
  ⟨"136", "Poisons …", false, ["- rev. wit…"]⟩,
  ⟨"137", "Trade Sc…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "National…", true, ["- rev. 196…"]⟩,
  ⟨"142", "National…", true, ["- rev. 196…"]⟩,
  ⟨"143", "National…", true, ["- rev. 197…"]⟩,
  ⟨"144", "National…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Fertilis…", true, ["- rev. 196…"]⟩,
  ⟨"146", "National…", true, ["- spent"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "National…", true, ["- spent"]⟩,
  ⟨"15", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"150", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "National…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"158", "National…", true, ["- rev. 197…"]⟩,
  ⟨"159", "Marketin…", true, ["- spent"]⟩,
  ⟨"16", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"160", "Food Sta…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 2A…", "Reg. 6 a…", "Reg. 7 a…", "Sch. am.…"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Road Veh…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Offals i…", true, ["- rev. 198…"]⟩,
  ⟨"166", "National…", false, []⟩,
  ⟨"167", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Factorie…", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Tubercul…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

