import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"186", "Readymad…", true, ["- rev. 194…"]⟩,
  ⟨"187", "Disabled…", true, ["- rev. 196…"]⟩,
  ⟨"188", "Unemploy…", true, ["- spent"]⟩,
  ⟨"189", "Superann…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Civil En…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- spent"]⟩,
  ⟨"192", "Governme…", true, ["- expired"]⟩,
  ⟨"193", "Document…", true, ["- spent"]⟩,
  ⟨"194", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"195", "Brush an…", true, ["- spent"]⟩,
  ⟨"196", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Intoxica…", false, ["Am. - 19…"]⟩,
  ⟨"198", "Public H…", false, []⟩,
  ⟨"199", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Baking W…", true, ["- spent"]⟩,
  ⟨"202", "Dog Race…", false, []⟩,
  ⟨"203", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"204", "Bacon In…", true, ["- expired"]⟩,
  ⟨"205", "Housing …", true, ["- spent"]⟩,
  ⟨"206", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"207", "Rate of …", true, ["- rev. 194…"]⟩,
  ⟨"208", "Exported…", true, ["- expired"]⟩,
  ⟨"209", "Local Go…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Electora…", true, ["- expired"]⟩,
  ⟨"210", "King's S…", true, ["- expired"]⟩,
  ⟨"211", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"212", "Retail B…", true, []⟩,
  ⟨"213", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"214", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"215", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"216", "Industri…", true, ["- spent"]⟩,
  ⟨"217", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"218", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"219", "Paper Bo…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Road Veh…", true, ["- spent"]⟩,
  ⟨"220", "Essentia…", true, ["- spent"]⟩,
  ⟨"221", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"222", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent] := by decide +kernel
