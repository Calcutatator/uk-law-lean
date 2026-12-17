import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"143", "Unemploy…", true, ["- spent"]⟩,
  ⟨"144", "Rates of…", true, ["- rev. 194…"]⟩,
  ⟨"145", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"146", "Parliame…", true, ["- expired"]⟩,
  ⟨"147", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"148", "Milk (Co…", true, ["- rev. 194…"]⟩,
  ⟨"149", "Petty Se…", false, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "National…", true, ["- spent"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Contribu…", true, ["- spent"]⟩,
  ⟨"153", "Unemploy…", true, ["- spent"]⟩,
  ⟨"154", "Vaughan'…", true, ["- spent"]⟩,
  ⟨"155", "Unemploy…", true, ["- spent"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Sea-Fish…", true, ["- spent"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Goods Ve…", true, ["- rev. 195…"]⟩,
  ⟨"163", "Factorie…", true, ["- rev. 192…"]⟩,
  ⟨"164", "Petty Se…", true, ["- spent"]⟩,
  ⟨"165", "Factorie…", true, ["- rev. 198…"]⟩,
  ⟨"166", "Prisons …", true, ["- rev.1940…"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Exported…", true, ["- expired"]⟩,
  ⟨"169", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"171", "Intoxica…", true, ["- rev. 194…"]⟩,
  ⟨"172", "Certific…", false, ["Am. - 19…"]⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"178", "Public H…", true, ["- rev. 194…"]⟩,
  ⟨"179", "Air Raid…", true, ["- susp. by…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"181", "Factorie…", false, []⟩,
  ⟨"182", "Road and…", true, ["- expired"]⟩,
  ⟨"183", "Milk (Eq…", true, ["- expired"]⟩,
  ⟨"184", "Bacon In…", true, ["- spent"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Chrysant…", true, ["- spent"]⟩,
  ⟨"187", "Teachers…", true, ["- spent"]⟩,
  ⟨"188", "National…", true, ["- spent"]⟩,
  ⟨"189", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Local Go…", true, ["- spent"]⟩,
  ⟨"190", "Unemploy…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- spent"]⟩,
  ⟨"192", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"193", "Butter a…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["143", "144", "145", "146", "147", "148", "149", "150", "152", "153", "154", "155", "159", "160", "162", "163", "164", "165", "166", "168", "169", "170", "171", "172", "177", "178", "179", "181", "182", "183", "184", "186", "187", "188", "189", "19", "190", "191", "192", "193"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .expired, .expired, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
