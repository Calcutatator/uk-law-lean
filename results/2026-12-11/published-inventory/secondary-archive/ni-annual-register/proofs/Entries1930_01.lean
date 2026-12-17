import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"137", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"138", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"139", "National…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Teachers…", true, ["- spent"]⟩,
  ⟨"140", "Local", true, []⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Heavy Mo…", true, ["- rev. 193…"]⟩,
  ⟨"143", "No Detai…", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Staffing…", true, ["- rev. 193…"]⟩,
  ⟨"147", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"148", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"149", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"15", "Drainage…", true, ["- rev. 193…"]⟩,
  ⟨"150", "County C…", true, ["- spent"]⟩,
  ⟨"151", "Legitima…", false, ["Am. - 19…"]⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Road Veh…", true, ["- rev. 193…"]⟩,
  ⟨"154", "Deposits…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "National…", true, ["- rev. 193…"]⟩,
  ⟨"157", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"158", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"159", "Driver's…", true, ["- spent"]⟩,
  ⟨"16", "Epizooti…", true, ["- rev. 197…"]⟩,
  ⟨"160", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"161", "Marketin…", true, ["- spent"]⟩,
  ⟨"162", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"163", "Census o…", true, ["- spent"]⟩,
  ⟨"164", "Census o…", true, ["- spent"]⟩,
  ⟨"165", "Public H…", true, ["- spent"]⟩,
  ⟨"166", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"169", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"17", "Adoption…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

