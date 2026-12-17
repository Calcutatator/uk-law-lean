import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"178", "Judicial…", false, ["- rev. wit…"]⟩,
  ⟨"179", "Fire Aut…", false, []⟩,
  ⟨"18", "National…", true, ["- rev. 197…"]⟩,
  ⟨"180", "Selectiv…", false, []⟩,
  ⟨"181", "Resettle…", false, ["- rev. wit…"]⟩,
  ⟨"182", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Medicine…", false, []⟩,
  ⟨"184", "Medicine…", false, []⟩,
  ⟨"185", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"188", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Game Pre…", true, ["- expired"]⟩,
  ⟨"193", "Calculat…", false, []⟩,
  ⟨"194", "Social S…", false, []⟩,
  ⟨"195", "College …", true, ["- rev. 197…"]⟩,
  ⟨"196", "Miscella…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Antioxid…", true, ["- rev. 197…"]⟩,
  ⟨"198", "Local", true, []⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Sheep He…", false, []⟩,
  ⟨"20", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Rates (M…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Dressmak…", false, ["- rev. 197…"]⟩,
  ⟨"203", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "European…", false, []⟩,
  ⟨"207", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Housing …", false, []⟩,
  ⟨"209", "Housing …", false, []⟩,
  ⟨"21", "Industri…", false, []⟩,
  ⟨"210", "Road Fre…", false, ["Am.- 198…", "Reg. 5 s…"]⟩,
  ⟨"211", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Salaries…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Warrenpo…", false, []⟩,
  ⟨"216", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"218", "National…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Payments…", true, ["- spent"]⟩,
  ⟨"22", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"220", "Institut…", true, ["- spent"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "National…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["178", "179", "18", "180", "181", "182", "185", "187", "188", "19", "192", "193", "194", "195", "196", "197", "2", "20", "200", "201", "202", "203", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "222"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
