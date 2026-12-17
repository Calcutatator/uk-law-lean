import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"18", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"180", "Electric…", true, ["- rev. SI …"]⟩,
  ⟨"181", "Health S…", false, []⟩,
  ⟨"182", "Census o…", true, ["- rev. 198…"]⟩,
  ⟨"183", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"184", "Legal Ad…", false, ["Am.- 197…"]⟩,
  ⟨"185", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"186", "Health S…", true, ["- spent"]⟩,
  ⟨"187", "Family A…", true, ["- spent"]⟩,
  ⟨"188", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"191", "Industri…", false, []⟩,
  ⟨"192", "Industri…", false, []⟩,
  ⟨"193", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"194", "Cream Re…", false, ["Am.- 197…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 r…", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …"]⟩,
  ⟨"195", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"198", "Civil Au…", true, ["- spent"]⟩,
  ⟨"199", "Foul Hoo…", true, ["- rev. 197…"]⟩,
  ⟨"2", "Costs in…", true, ["- spent"]⟩,
  ⟨"20", "Mineral …", false, ["Am.- 197…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"200", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Legal Ai…", false, []⟩,
  ⟨"202", "Industri…", false, []⟩,
  ⟨"203", "Royal Ul…", false, []⟩,
  ⟨"204", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"205", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"206", "Diseases…", true, ["- spent"]⟩,
  ⟨"207", "Emulsifi…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Colourin…", true, ["- rev. 197…"]⟩,
  ⟨"209", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Family A…", true, ["- rev. 198…"]⟩,
  ⟨"210", "Industri…", false, []⟩,
  ⟨"211", "College …", true, ["- rev. 197…"]⟩,
  ⟨"212", "Local", true, []⟩,
  ⟨"213", "Local", true, []⟩,
  ⟨"214", "Civil Au…", true, ["- spent"]⟩,
  ⟨"215", "Game Pre…", true, ["- expired"]⟩,
  ⟨"216", "Game Pre…", true, ["- expired"]⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Local", true, []⟩,
  ⟨"219", "Local", true, []⟩,
  ⟨"22", "National…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"220", "Local", true, []⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Smoke Co…", false, ["- rev with…"]⟩
]
private def catalogueNumbers : List String := ["18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "214", "22", "222"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
