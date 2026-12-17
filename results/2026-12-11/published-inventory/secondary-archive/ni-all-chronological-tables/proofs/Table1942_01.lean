import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "Contribu…", true, ["- spent"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Unemploy…", true, ["- spent"]⟩,
  ⟨"144", "National…", true, ["- rev. 194…"]⟩,
  ⟨"145", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"146", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Emergenc…", true, ["- spent"]⟩,
  ⟨"148", "Tillage …", true, ["- spent"]⟩,
  ⟨"149", "Restrict…", true, ["- rev. 195…"]⟩,
  ⟨"15", "Emergenc…", true, ["- rev.1946…"]⟩,
  ⟨"150", "Emergenc…", true, ["- spent"]⟩,
  ⟨"151", "Fire Pre…", true, ["- expired"]⟩,
  ⟨"152", "Oats (Co…", true, ["- spent"]⟩,
  ⟨"153", "Public S…", true, ["- spent"]⟩,
  ⟨"154", "Clearanc…", true, ["- expired"]⟩,
  ⟨"155", "Horticul…", true, ["- rev. 194…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "National…", true, ["- spent"]⟩,
  ⟨"158", "Essentia…", true, ["- rev. 194…"]⟩,
  ⟨"159", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"16", "Unemploy…", true, ["- spent"]⟩,
  ⟨"160", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"161", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"162", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"163", "National…", true, ["- expired"]⟩,
  ⟨"164", "Laundry …", true, ["- expired"]⟩,
  ⟨"165", "Location…", true, ["- rev. 194…"]⟩,
  ⟨"166", "Civil De…", true, ["- spent"]⟩,
  ⟨"167", "Housing …", true, ["- spent"]⟩,
  ⟨"168", "Rent and…", true, ["- spent"]⟩,
  ⟨"169", "Feeding …", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Prisons …", true, ["- rev. 194…"]⟩,
  ⟨"171", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"172", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"173", "National…", true, ["- spent"]⟩,
  ⟨"174", "Motor Ve…", true, ["- rev. 194…"]⟩,
  ⟨"175", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"176", "Workmen'…", true, ["- spent"]⟩,
  ⟨"177", "Fire Pre…", true, ["- spent"]⟩,
  ⟨"178", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .expired, .spent, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent] := by decide +kernel
