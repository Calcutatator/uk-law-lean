import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "National…", true, ["- spent"]⟩,
  ⟨"186", "Medicine…", false, []⟩,
  ⟨"187", "Game Pre…", true, ["- expired"]⟩,
  ⟨"188", "Game Pre…", true, ["- spent"]⟩,
  ⟨"189", "National…", true, ["- spent"]⟩,
  ⟨"19", "Game Pre…", true, ["- expired"]⟩,
  ⟨"190", "National…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- spent"]⟩,
  ⟨"192", "Processi…", false, []⟩,
  ⟨"193", "Fresh an…", true, ["- rev. 197…"]⟩,
  ⟨"194", "National…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"196", "Industri…", false, []⟩,
  ⟨"197", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"198", "National…", true, ["- spent"]⟩,
  ⟨"199", "Medicine…", false, []⟩,
  ⟨"2", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"20", "Special …", true, ["- rev. 197…"]⟩,
  ⟨"200", "Medicine…", false, []⟩,
  ⟨"201", "Medicine…", false, []⟩,
  ⟨"202", "Medicine…", false, []⟩,
  ⟨"203", "Medicine…", false, []⟩,
  ⟨"204", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"205", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"206", "Electora…", false, ["Am. - 19…"]⟩,
  ⟨"207", "National…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"209", "National…", true, ["- rev. 197…"]⟩,
  ⟨"21", "National…", false, ["Am.- 197…"]⟩,
  ⟨"210", "National…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Housing …", false, []⟩,
  ⟨"213", "Health a…", false, []⟩,
  ⟨"214", "Industri…", false, []⟩,
  ⟨"215", "Wild Bir…", true, ["- rev. 197…"]⟩,
  ⟨"216", "Wild Bir…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Health a…", false, []⟩,
  ⟨"218", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"219", "Local", true, []⟩,
  ⟨"22", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"221", "National…", true, ["- spent"]⟩,
  ⟨"222", "National…", true, ["- spent"]⟩,
  ⟨"223", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "National…", true, ["- spent"]⟩,
  ⟨"227", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["185", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "2", "20", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "22", "220", "221", "222", "223", "224", "225", "226", "227"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .expired, .spent, .spent, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent] := by decide +kernel
