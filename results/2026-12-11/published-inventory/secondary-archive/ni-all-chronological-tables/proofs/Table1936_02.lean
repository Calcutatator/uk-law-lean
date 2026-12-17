import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"36", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"38", "King's S…", true, ["- expired"]⟩,
  ⟨"39", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"4", "Resident…", true, ["- rev. 194…"]⟩,
  ⟨"40", "Sale of …", true, ["- rev. 198…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"47", "Civil Au…", true, ["- spent"]⟩,
  ⟨"48", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"50", "Labourer…", true, ["- spent"]⟩,
  ⟨"51", "Poor Law…", true, ["- spent"]⟩,
  ⟨"52", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Road Veh…", true, ["- expired"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"56", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"58", "Local Go…", true, ["- spent"]⟩,
  ⟨"59", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Unemploy…", true, ["- spent"]⟩,
  ⟨"61", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"62", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"64", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Grey Squ…", false, []⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Goods Ve…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Canals a…", true, ["- spent"]⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Petroleu…", true, ["- rev. 200…"]⟩,
  ⟨"79", "Pig Indu…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Road and…", true, ["- expired"]⟩,
  ⟨"83", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"86", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Petty Se…", true, ["- spent"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Petty Se…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["36", "37", "39", "4", "40", "46", "47", "48", "5", "50", "51", "52", "53", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "70", "71", "72", "73", "75", "78", "79", "80", "82", "83", "85", "86", "87", "88", "89", "90"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel
