import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"179", "Bacon In…", true, ["- expired"]⟩,
  ⟨"18", "Landlord…", true, ["- spent"]⟩,
  ⟨"180", "Public S…", true, ["- spent"]⟩,
  ⟨"181", "Injury W…", true, ["- rev. 195…"]⟩,
  ⟨"182", "Injury W…", true, ["- rev. 195…"]⟩,
  ⟨"183", "Dyeing a…", true, ["- expired"]⟩,
  ⟨"184", "National…", true, ["- spent"]⟩,
  ⟨"185", "National…", true, ["- expired"]⟩,
  ⟨"186", "Exported…", true, ["- expired"]⟩,
  ⟨"187", "Public S…", true, ["- spent"]⟩,
  ⟨"188", "Factorie…", true, ["- spent"]⟩,
  ⟨"189", "Civil De…", true, ["- expired"]⟩,
  ⟨"19", "Railways…", true, ["- spent"]⟩,
  ⟨"190", "Factorie…", true, ["- spent"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"193", "National…", true, ["- spent"]⟩,
  ⟨"194", "Parliame…", true, ["- expired"]⟩,
  ⟨"195", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"196", "Unemploy…", true, ["- spent"]⟩,
  ⟨"197", "Food (Ho…", true, ["- expired"]⟩,
  ⟨"198", "Public S…", true, ["- spent"]⟩,
  ⟨"199", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Factorie…", true, ["- rev. 194…"]⟩,
  ⟨"201", "Motor Ve…", true, ["- rev. 194…"]⟩,
  ⟨"202", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"203", "Exercise…", true, ["- spent"]⟩,
  ⟨"204", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"205", "Egg Mark…", true, ["- rev. 195…"]⟩,
  ⟨"206", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"207", "Local", true, []⟩,
  ⟨"208", "National…", true, ["- spent"]⟩,
  ⟨"209", "Electric…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "National…", true, ["- spent"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Removal …", true, ["- spent"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Feeding …", true, ["- spent"]⟩,
  ⟨"26", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"27", "Agricult…", true, ["- expired"]⟩,
  ⟨"28", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"29", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Horticul…", true, ["- rev. 194…"]⟩,
  ⟨"30", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "208", "209", "210", "23", "25", "26", "27", "28", "29", "3", "30"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .expired, .expired, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel
