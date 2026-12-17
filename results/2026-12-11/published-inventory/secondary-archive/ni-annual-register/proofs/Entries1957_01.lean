import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "School P…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"137", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Coal Dis…", true, ["- rev. 195…"]⟩,
  ⟨"14", "National…", true, ["- rev. 196…"]⟩,
  ⟨"140", "Belfast …", true, ["- rev. 196…"]⟩,
  ⟨"141", "Training…", true, ["- supersed…"]⟩,
  ⟨"142", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"144", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"145", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Betting …", true, ["- spent"]⟩,
  ⟨"147", "Mental H…", true, ["- spent"]⟩,
  ⟨"148", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"149", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Sale of …", true, ["- rev. 196…"]⟩,
  ⟨"151", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"152", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"154", "Local Au…", true, ["- spent"]⟩,
  ⟨"155", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Prison (…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"158", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"159", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Civil Au…", true, ["- spent"]⟩,
  ⟨"160", "National…", true, ["- rev. 197…"]⟩,
  ⟨"161", "National…", true, ["- rev. 197…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "Health S…", true, ["- spent"]⟩,
  ⟨"164", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"165", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"166", "National…", true, ["- spent"]⟩,
  ⟨"167", "Civil Au…", true, ["- spent"]⟩,
  ⟨"168", "National…", true, ["- rev. 196…"]⟩,
  ⟨"169", "National…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Local Go…", true, ["- spent"]⟩,
  ⟨"170", "Criminal…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

