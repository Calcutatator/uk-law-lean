import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"10", "Trade Bo…", true, ["- rev. 192…"]⟩,
  ⟨"100", "Estate D…", true, ["- spent"]⟩,
  ⟨"101", "Local", true, ["- spent"]⟩,
  ⟨"102", "Parliame…", true, ["- spent"]⟩,
  ⟨"103", "Civil Se…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Intoxica…", true, ["- rev. 192…"]⟩,
  ⟨"105", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"106", "Ulster L…", true, ["- spent"]⟩,
  ⟨"107", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"108", "Local", true, ["- rev. 195…"]⟩,
  ⟨"109", "Contribu…", true, ["- rev. 195…"]⟩,
  ⟨"11", "District…", true, ["- spent"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Local", true, ["- spent"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Ulster L…", true, []⟩,
  ⟨"114", "Salaries…", true, []⟩,
  ⟨"115", "Elementa…", true, ["- spent"]⟩,
  ⟨"116", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"117", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"118", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"119", "Local", true, ["- rev. 193…"]⟩,
  ⟨"12", "National…", true, ["- rev. 192…"]⟩,
  ⟨"120", "Contribu…", true, ["- spent"]⟩,
  ⟨"121", "Housing …", true, []⟩,
  ⟨"122", "Local", true, ["- rev. 194…"]⟩,
  ⟨"123", "Rule Mak…", true, ["- rev. 192…"]⟩,
  ⟨"124", "National…", true, []⟩,
  ⟨"125", "National…", true, ["- spent"]⟩,
  ⟨"126", "Contribu…", true, ["- spent"]⟩,
  ⟨"127", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"128-150", "Local", true, ["- rev. 193…"]⟩,
  ⟨"13", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"14", "No Detai…", true, []⟩,
  ⟨"15", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"151", "Prolonga…", true, ["- rev. 193…"]⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Land Val…", true, ["- spent"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Contribu…", true, ["- rev. 196…"]⟩,
  ⟨"156", "National…", true, []⟩,
  ⟨"157", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"158", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"159", "Contribu…", true, ["- spent"]⟩,
  ⟨"16", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"160", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"161", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"162", "Local", true, ["- rev.1927…"]⟩,
  ⟨"163", "Local", true, ["- spent"]⟩,
  ⟨"164", "Motor Ca…", false, []⟩,
  ⟨"165", "Colorado…", true, []⟩,
  ⟨"166", "Local", false, []⟩,
  ⟨"167", "Public R…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "102", "103", "104", "105", "106", "107", "109", "11", "113", "114", "115", "116", "117", "118", "12", "120", "121", "123", "124", "125", "126", "127", "13", "15", "151", "153", "155", "156", "157", "158", "159", "16", "160", "161", "164", "165", "167"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel
