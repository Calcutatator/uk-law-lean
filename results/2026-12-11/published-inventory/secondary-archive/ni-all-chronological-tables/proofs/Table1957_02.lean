import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "National…", true, ["- spent"]⟩,
  ⟨"181", "National…", true, ["- spent"]⟩,
  ⟨"182", "National…", true, ["- spent"]⟩,
  ⟨"183", "Local", false, []⟩,
  ⟨"184", "Silage P…", true, ["- expired"]⟩,
  ⟨"185", "Acreage …", true, ["- expired"]⟩,
  ⟨"186", "Health S…", false, ["Am. - 19…"]⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Transpor…", true, ["- spent"]⟩,
  ⟨"191", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"192", "Game Pre…", true, ["- expired"]⟩,
  ⟨"193", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"194", "Extendin…", false, ["- rev. by …"]⟩,
  ⟨"195", "Local", true, []⟩,
  ⟨"196", "Health S…", true, ["- spent"]⟩,
  ⟨"197", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"198", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"199", "Capital …", true, ["- spent"]⟩,
  ⟨"2", "No Detai…", true, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"201", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"202", "Great No…", true, ["- rev. 195…"]⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Heating,…", true, ["- rev. 196…"]⟩,
  ⟨"206", "External…", true, ["- rev. 196…"]⟩,
  ⟨"207", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"209", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Bee Pest…", true, ["- rev. 196…"]⟩,
  ⟨"210", "National…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Health S…", true, ["- spent"]⟩,
  ⟨"212", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"213", "Northern…", true, ["- expired"]⟩,
  ⟨"214", "Royal Ul…", false, []⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Local", true, []⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "National…", true, ["- spent"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "No Detai…", true, []⟩,
  ⟨"223", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"224", "Poison R…", true, ["- expired"]⟩,
  ⟨"225", "National…", true, ["- spent"]⟩,
  ⟨"226", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"228", "General …", true, ["- rev. 195…"]⟩,
  ⟨"229", "Local", true, []⟩,
  ⟨"23", "Civil Au…", true, ["- spent"]⟩,
  ⟨"230", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"231", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"232", "Local", false, []⟩,
  ⟨"233", "Land Law…", false, ["- rev. 195…"]⟩,
  ⟨"234", "National…", false, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["180", "181", "182", "185", "186", "190", "191", "193", "196", "197", "198", "199", "200", "201", "202", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "214", "218", "219", "220", "222", "223", "224", "225", "226", "227", "228", "23", "230", "231", "234"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
