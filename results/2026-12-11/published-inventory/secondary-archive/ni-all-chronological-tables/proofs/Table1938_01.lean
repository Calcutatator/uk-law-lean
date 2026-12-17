import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"26", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"27", "Unemploy…", true, ["- spent"]⟩,
  ⟨"28", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"29", "National…", true, ["- spent"]⟩,
  ⟨"3", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"30", "King's S…", true, ["- expired"]⟩,
  ⟨"31", "Marketin…", true, ["- spent"]⟩,
  ⟨"32", "Valuatio…", true, ["- spent"]⟩,
  ⟨"33", "Unemploy…", true, ["- spent"]⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Contribu…", true, ["- spent"]⟩,
  ⟨"36", "Foreign …", true, ["- spent"]⟩,
  ⟨"37", "Pharmacy…", true, ["- rev. 194…"]⟩,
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
  ⟨"73", "Sale of …", true, ["- rev. 194…"]⟩,
  ⟨"74", "Marketin…", true, ["- expired"]⟩,
  ⟨"75", "Marketin…", true, ["- expired"]⟩,
  ⟨"76", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"77", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"78", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"79", "Marketin…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"81", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"82", "Intoxica…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["26", "27", "28", "29", "3", "31", "32", "33", "34", "35", "36", "37", "38", "39", "4", "40", "41", "42", "5", "52", "53", "55", "56", "57", "58", "6", "64", "65", "66", "67", "68", "7", "72", "73", "76", "77", "78", "80", "81", "82"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .expired, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
