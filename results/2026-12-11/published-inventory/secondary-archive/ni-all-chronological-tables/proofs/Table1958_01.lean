import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"142", "Regs.res…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Marketin…", true, ["- spent"]⟩,
  ⟨"147", "Petty Se…", true, ["- spent"]⟩,
  ⟨"148", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Road Veh…", false, ["- spent"]⟩,
  ⟨"150", "Fees of …", true, ["- spent"]⟩,
  ⟨"151", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"152", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"153", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"154", "Ulster F…", true, ["- spent"]⟩,
  ⟨"155", "Sligo, L…", true, ["- spent"]⟩,
  ⟨"156", "Road Veh…", false, []⟩,
  ⟨"157", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Petty Se…", true, ["- spent"]⟩,
  ⟨"159", "National…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Poisons …", false, ["- rev. 195…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"162", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"163", "Stormont…", false, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "National…", true, ["- rev. 196…"]⟩,
  ⟨"166", "Northern…", true, ["- expired"]⟩,
  ⟨"167", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"168", "Housing …", true, ["- expired."]⟩,
  ⟨"169", "Conditio…", true, ["- spent"]⟩,
  ⟨"17", "Accredit…", false, ["- rev. 196…"]⟩,
  ⟨"170", "City of …", true, ["- spent"]⟩,
  ⟨"171", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…"]⟩,
  ⟨"176", "Poison R…", true, ["- expired"]⟩,
  ⟨"177", "Public S…", false, ["- rev. wit…"]⟩,
  ⟨"178", "Census o…", true, ["- expired"]⟩,
  ⟨"179", "Lough Ne…", true, ["- spent"]⟩,
  ⟨"18", "Agricult…", false, []⟩,
  ⟨"180", "Lough Ne…", true, ["- spent"]⟩,
  ⟨"181", "Lower Ba…", true, ["- spent"]⟩,
  ⟨"182", "Health S…", true, ["- spent"]⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Royal Ul…", false, ["Am. - 19…"]⟩,
  ⟨"185", "Retail B…", false, ["- rev. 196…"]⟩,
  ⟨"186", "O. appoi…", false, []⟩,
  ⟨"187", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"188", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"189", "Welfare …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["142", "146", "147", "148", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "161", "162", "163", "165", "167", "168", "169", "17", "170", "171", "172", "175", "176", "177", "178", "179", "18", "180", "181", "182", "184", "185", "186", "187", "189"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .spent, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent] := by decide +kernel
