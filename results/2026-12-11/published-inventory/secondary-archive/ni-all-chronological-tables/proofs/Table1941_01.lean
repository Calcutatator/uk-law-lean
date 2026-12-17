import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"15", "Temporar…", true, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"159", "Temporar…", true, []⟩,
  ⟨"16", "Temporar…", true, []⟩,
  ⟨"160", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"161", "Control …", true, ["- spent"]⟩,
  ⟨"162", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"163", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"166", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"167", "Oats (Ex…", true, ["- spent"]⟩,
  ⟨"168", "Tubercul…", true, ["- spent"]⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "Temporar…", true, []⟩,
  ⟨"170", "Tillage …", true, ["- spent"]⟩,
  ⟨"171", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Special …", true, ["- spent"]⟩,
  ⟨"174", "Defence …", true, ["- spent"]⟩,
  ⟨"175", "Temporar…", true, []⟩,
  ⟨"176", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Local", true, []⟩,
  ⟨"179", "Tillage …", true, ["- spent"]⟩,
  ⟨"18", "Temporar…", true, []⟩,
  ⟨"180", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"181", "Agricult…", true, ["- spent"]⟩,
  ⟨"182", "Workmen'…", true, ["- spent"]⟩,
  ⟨"183", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"184", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"185", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"186", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"187", "Bacon In…", true, ["- expired"]⟩,
  ⟨"188", "Fire Pre…", true, ["- spent"]⟩,
  ⟨"189", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Temporar…", true, []⟩,
  ⟨"190", "National…", true, ["- spent"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Roads Ve…", true, ["- rev. 194…"]⟩,
  ⟨"194", "Standing…", true, ["- spent"]⟩,
  ⟨"195", "Public U…", true, ["- rev. 194…"]⟩,
  ⟨"196", "Local", true, []⟩,
  ⟨"197", "Clogher …", true, ["- spent"]⟩,
  ⟨"198", "Methodis…", true, ["- expired"]⟩,
  ⟨"199", "Ministri…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Temporar…", true, []⟩,
  ⟨"200", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"201", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"202", "Restrict…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["149", "154", "156", "158", "160", "161", "162", "163", "165", "166", "167", "168", "169", "170", "171", "173", "174", "176", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "192", "193", "194", "195", "197", "198", "199", "200", "201", "202"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .unmatchedNumber, .spent, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
