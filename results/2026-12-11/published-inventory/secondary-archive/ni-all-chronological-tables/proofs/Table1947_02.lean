import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Fishery …", true, ["- rev. 195…"]⟩,
  ⟨"194", "Tillage …", true, ["- spent"]⟩,
  ⟨"195", "Regulati…", true, ["- spent"]⟩,
  ⟨"196", "Permits …", true, ["- expired"]⟩,
  ⟨"197", "County S…", true, ["- spent"]⟩,
  ⟨"198", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"199", "Birth Ce…", true, ["- rev. 196…"]⟩,
  ⟨"2", "Rate of …", true, ["- spent"]⟩,
  ⟨"20", "Health a…", true, ["- spent"]⟩,
  ⟨"200", "Fishery …", true, ["- spent"]⟩,
  ⟨"201", "Intoxica…", false, []⟩,
  ⟨"202", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"203", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"204", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"205", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"206", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"207", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"208", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"209", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Warble F…", true, ["- spent"]⟩,
  ⟨"210", "Safeguar…", true, ["- spent"]⟩,
  ⟨"211", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Assuranc…", true, ["- rev. 196…"]⟩,
  ⟨"23", "Industri…", true, ["- spent"]⟩,
  ⟨"24", "Assuranc…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Electric…", true, ["- spent"]⟩,
  ⟨"26", "Electric…", true, ["- spent"]⟩,
  ⟨"27", "National…", true, ["- spent"]⟩,
  ⟨"28", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"29", "Unemploy…", true, ["- spent"]⟩,
  ⟨"3", "Electric…", true, ["- spent"]⟩,
  ⟨"30", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Wholesal…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"34", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"35", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"36", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"37", "Newtownh…", true, ["- spent"]⟩,
  ⟨"38", "Electric…", true, []⟩,
  ⟨"39", "Ministri…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["193", "194", "195", "196", "197", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "22", "23", "24", "25", "26", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .spent] := by decide +kernel
