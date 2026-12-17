import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"16", "Royal Ul…", true, ["- rev. 192…"]⟩,
  ⟨"17", "Importat…", true, ["- rev. 192…"]⟩,
  ⟨"18", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Jury Law…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Jury Law…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Trade Sc…", true, ["- rev. 194…"]⟩,
  ⟨"23", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"24", "Payment …", true, ["- rev. 193…"]⟩,
  ⟨"25", "Technolo…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"27", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"30", "Housing,…", true, ["- expired"]⟩,
  ⟨"31", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"32", "National…", true, ["- spent"]⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Prisons,…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, ["- spent"]⟩,
  ⟨"36", "Local", true, ["- spent"]⟩,
  ⟨"37", "Performi…", true, ["- spent"]⟩,
  ⟨"38", "Transmit…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Salaries…", true, ["- rev. 192…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Ancient …", true, ["- spent"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Poor Law…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "National…", true, ["- rev. 193…"]⟩,
  ⟨"51", "National…", true, ["- spent"]⟩,
  ⟨"52", "Animals …", false, ["Am. - 19…"]⟩,
  ⟨"53", "Salaries…", true, ["- rev. 194…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Acquisit…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Civil Se…", true, ["- rev. 195…"]⟩,
  ⟨"59", "Motor Ca…", true, ["- expired"]⟩,
  ⟨"6", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Compensa…", true, ["- spent"]⟩,
  ⟨"62", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"63", "Land Pur…", false, []⟩,
  ⟨"64", "Woodwork…", true, ["- rev. 199…"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "National…", true, ["- spent"]⟩,
  ⟨"67", "National…", true, ["- expired"]⟩,
  ⟨"68", "Training…", true, ["- spent"]⟩,
  ⟨"69", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Local Au…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["16", "17", "18", "19", "20", "22", "24", "25", "26", "27", "3", "31", "32", "34", "37", "38", "40", "42", "44", "49", "50", "51", "52", "53", "55", "57", "58", "59", "6", "61", "62", "63", "64", "66", "67", "68", "69", "72", "73", "74"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
