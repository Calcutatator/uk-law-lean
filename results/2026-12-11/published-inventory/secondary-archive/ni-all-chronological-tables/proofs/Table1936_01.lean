import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"15", "Warble F…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Superann…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"152", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"153", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"154", "Revenue …", false, []⟩,
  ⟨"155", "Educatio…", true, ["- spent"]⟩,
  ⟨"156", "Educatio…", true, ["- spent"]⟩,
  ⟨"157", "Educatio…", true, ["- spent"]⟩,
  ⟨"158", "Educatio…", true, ["- spent"]⟩,
  ⟨"159", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"16", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"163", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Petty Se…", false, ["Am. - 19…"]⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Shift Sy…", false, ["Preamble…", "Sch. I a…"]⟩,
  ⟨"168", "National…", true, ["- rev. 193…"]⟩,
  ⟨"169", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"17", "National…", true, ["- rev. 193…"]⟩,
  ⟨"170", "Urban Di…", true, ["- spent"]⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"174", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"175", "Transit …", false, []⟩,
  ⟨"176", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"177", "National…", true, ["- spent"]⟩,
  ⟨"178", "National…", true, ["- spent"]⟩,
  ⟨"179", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"181", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Local", true, []⟩,
  ⟨"19", "Probatio…", true, ["- spent"]⟩,
  ⟨"2", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"20", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"21", "National…", true, ["- rev. 193…"]⟩,
  ⟨"22", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "National…", true, ["- rev. 193…"]⟩,
  ⟨"25", "Unemploy…", true, ["- spent"]⟩,
  ⟨"26", "Local Au…", true, ["- spent"]⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Pharmacy…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Road Tra…", true, ["- spent"]⟩,
  ⟨"34", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"35", "Urban Di…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "162", "165", "167", "168", "169", "17", "170", "173", "174", "175", "176", "177", "178", "180", "181", "19", "2", "20", "21", "22", "24", "25", "26", "29", "30", "33", "34", "35"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded] := by decide +kernel
