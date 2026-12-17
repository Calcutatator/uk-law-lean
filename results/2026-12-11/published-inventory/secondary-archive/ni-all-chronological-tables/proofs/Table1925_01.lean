import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"168", "Public H…", false, []⟩,
  ⟨"169", "Public H…", false, []⟩,
  ⟨"17", "Grants t…", true, ["- expired"]⟩,
  ⟨"170", "Public R…", true, ["- rev. 196…"]⟩,
  ⟨"171", "Local", false, ["- rev. 196…"]⟩,
  ⟨"172", "Local", false, []⟩,
  ⟨"173", "Local", false, []⟩,
  ⟨"174", "Local", false, []⟩,
  ⟨"18", "Royal Ul…", true, ["- rev. 192…"]⟩,
  ⟨"19", "Educatio…", true, ["- spent"]⟩,
  ⟨"2", "National…", true, ["- spent"]⟩,
  ⟨"20", "Industri…", true, ["- spent"]⟩,
  ⟨"21", "No Detai…", true, []⟩,
  ⟨"22", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"23", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"24", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"25", "Illegiti…", false, ["Am. - 19…", "Ext. wit…"]⟩,
  ⟨"26", "Explosiv…", true, ["- spent"]⟩,
  ⟨"27", "Business…", true, ["- rev. 196…"]⟩,
  ⟨"28", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"29", "Teachers…", true, ["- spent"]⟩,
  ⟨"3", "Pupil Te…", true, ["- rev. 192…"]⟩,
  ⟨"30", "Teachers…", true, ["- rev.1926…"]⟩,
  ⟨"31", "Joint Vi…", true, ["- spent"]⟩,
  ⟨"32", "Educatio…", true, ["- spent"]⟩,
  ⟨"33", "Educatio…", true, ["- rev. 195…"]⟩,
  ⟨"34", "Petroleu…", true, ["- spent"]⟩,
  ⟨"35", "Royal Ul…", true, ["- rev.1935…"]⟩,
  ⟨"36", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "National…", true, ["- rev. 193…"]⟩,
  ⟨"40", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"41", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"42", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"43", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"44", "Unemploy…", true, ["- spent"]⟩,
  ⟨"45", "National…", true, ["- spent"]⟩,
  ⟨"46", "Census o…", true, ["- spent"]⟩,
  ⟨"47", "Census o…", true, ["- spent"]⟩,
  ⟨"48", "Census o…", false, ["- spent"]⟩,
  ⟨"49", "Factory …", false, ["- rev. wit…"]⟩,
  ⟨"5", "National…", true, ["- rev. 193…"]⟩,
  ⟨"50", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"51", "Regs. fo…", true, ["- rev. 192…"]⟩,
  ⟨"52", "No Detai…", true, []⟩,
  ⟨"53", "No Detai…", true, []⟩,
  ⟨"54", "No Detai…", true, []⟩,
  ⟨"55", "No Detai…", true, []⟩,
  ⟨"56", "No Detai…", true, []⟩,
  ⟨"57", "No Detai…", true, []⟩,
  ⟨"58", "No Detai…", true, []⟩,
  ⟨"59", "Treasury…", true, ["- rev. 193…"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"61", "Census o…", true, ["- spent"]⟩,
  ⟨"62", "Census o…", true, ["- spent"]⟩,
  ⟨"63", "Census o…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["168", "169", "17", "170", "18", "19", "2", "20", "22", "23", "24", "25", "26", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "38", "4", "40", "41", "42", "43", "44", "45", "46", "49", "5", "50", "51", "59", "60", "63"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel
