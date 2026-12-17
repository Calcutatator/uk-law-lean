import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"189", "Course F…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Quarries…", true, ["- rev. 199…"]⟩,
  ⟨"191", "Industri…", false, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Lough Ne…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Definiti…", true, ["- rev. 198…"]⟩,
  ⟨"198", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"199", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"2", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"20", "Livestoc…", true, ["- rev. 196…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Livestoc…", true, ["- rev. 200…"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"205", "Ulster S…", true, ["- spent"]⟩,
  ⟨"206", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"207", "National…", true, ["- spent"]⟩,
  ⟨"208", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"209", "Roads (T…", true, ["- expired"]⟩,
  ⟨"21", "Electric…", false, []⟩,
  ⟨"210", "General …", true, ["- rev. 197…"]⟩,
  ⟨"211", "Game Pre…", true, ["- expired"]⟩,
  ⟨"212", "Game Pre…", true, ["- expired"]⟩,
  ⟨"213", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Foyle Ar…", true, ["- spent"]⟩,
  ⟨"216", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"217", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"218", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Health S…", true, ["- spent"]⟩,
  ⟨"220", "Children…", false, []⟩,
  ⟨"221", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"222", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Prison (…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"225", "National…", true, ["- rev. 197…"]⟩,
  ⟨"226", "Food (Co…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Measurin…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"229", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Londonde…", false, []⟩,
  ⟨"230", "Ulster S…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["189", "19", "190", "191", "195", "196", "197", "198", "199", "2", "20", "201", "204", "205", "206", "207", "208", "209", "21", "210", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel
