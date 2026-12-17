import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"193", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"194", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"195", "Premium …", true, ["- rev. 196…"]⟩,
  ⟨"196", "Diseases…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Ulster T…", true, ["- spent"]⟩,
  ⟨"198", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"199", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"2", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"20", "Local", false, []⟩,
  ⟨"200", "Protecti…", true, ["- rev. 197…"]⟩,
  ⟨"201", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Housing …", true, ["- spent"]⟩,
  ⟨"203", "Spring T…", true, ["- expired"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Ministri…", false, []⟩,
  ⟨"206", "Lands Tr…", false, []⟩,
  ⟨"207", "Census o…", true, ["- spent"]⟩,
  ⟨"208", "Poultry …", false, ["- rev. wit…"]⟩,
  ⟨"209", "Family A…", true, ["- spent"]⟩,
  ⟨"21", "Importat…", false, ["- expired"]⟩,
  ⟨"210", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"211", "National…", true, ["- spent"]⟩,
  ⟨"212", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Health S…", true, ["- spent"]⟩,
  ⟨"215", "Business…", true, ["- rev. 199…"]⟩,
  ⟨"216", "National…", true, ["- supersed…"]⟩,
  ⟨"217", "Housing …", true, ["- spent"]⟩,
  ⟨"218", "Housing …", true, ["- expired"]⟩,
  ⟨"22", "Local", false, []⟩,
  ⟨"23", "Accredit…", false, ["- spent"]⟩,
  ⟨"24", "Health S…", false, ["- rev. 196…"]⟩,
  ⟨"25", "Royal Ul…", false, ["- rev. 196…"]⟩,
  ⟨"26", "Tubercul…", false, ["- rev. 199…"]⟩,
  ⟨"27", "Educatio…", false, ["- rev. 196…"]⟩,
  ⟨"28", "Election…", false, ["Rules 2,…", "Rule 4 s…", "Rule 5 a…", "Rule 5A …", "Rules 6 …", "Schs. A,…"]⟩,
  ⟨"29", "Foyle Ar…", false, ["- expired"]⟩,
  ⟨"3", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"30", "Foyle Ar…", false, ["- rev. 196…"]⟩,
  ⟨"31", "Tubercul…", false, ["- rev. 199…"]⟩,
  ⟨"32", "Laundry …", false, ["- rev. 196…"]⟩,
  ⟨"33", "Milk Rec…", false, ["- rev. 197…"]⟩,
  ⟨"34", "Poisons …", false, ["- spent"]⟩,
  ⟨"35", "Poisons …", false, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["192", "193", "194", "195", "196", "197", "198", "199", "2", "200", "201", "202", "203", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "23", "25", "26", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
