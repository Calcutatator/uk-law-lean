import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"38", "Unemploy…", true, ["- spent"]⟩,
  ⟨"39", "Unemploy…", true, ["- spent"]⟩,
  ⟨"4", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"40", "Unemploy…", true, ["- spent"]⟩,
  ⟨"41", "Unemploy…", true, ["- spent"]⟩,
  ⟨"42", "Unemploy…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Marketin…", true, ["- expired"]⟩,
  ⟨"45", "Marketin…", true, ["- expired"]⟩,
  ⟨"46", "Marketin…", true, ["- expired"]⟩,
  ⟨"47", "Marketin…", true, ["- expired"]⟩,
  ⟨"48", "Marketin…", true, ["- expired"]⟩,
  ⟨"49", "Marketin…", true, ["- expired"]⟩,
  ⟨"5", "Contribu…", true, ["- spent"]⟩,
  ⟨"50", "Marketin…", true, ["- expired"]⟩,
  ⟨"51", "Marketin…", true, ["- expired"]⟩,
  ⟨"52", "Unemploy…", true, ["- spent"]⟩,
  ⟨"53", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"58", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Unemploy…", true, ["- spent"]⟩,
  ⟨"60", "Marketin…", true, ["- expired"]⟩,
  ⟨"61", "Marketin…", true, ["- expired"]⟩,
  ⟨"62", "Marketin…", true, ["- expired"]⟩,
  ⟨"63", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"64", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"66", "Sale of …", true, ["- spent"]⟩,
  ⟨"67", "Sale of …", true, ["- spent"]⟩,
  ⟨"68", "Sale of …", true, ["- spent"]⟩,
  ⟨"69", "Marketin…", true, ["- expired"]⟩,
  ⟨"7", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"70", "Herring …", true, ["- spent"]⟩,
  ⟨"71", "Marketin…", true, ["- expired"]⟩,
  ⟨"72", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"73", "Sale of …", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .expired, .spent, .spent, .spent, .local, .expired, .expired, .expired, .expired, .expired, .expired, .spent, .expired, .expired, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .expired, .expired, .expired, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .expired, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "37" "38" = .lt := by decide +kernel

