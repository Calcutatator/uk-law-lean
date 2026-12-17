import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"225", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"226", "Superann…", false, []⟩,
  ⟨"227", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"228", "Census o…", true, ["- expired"]⟩,
  ⟨"229", "Sunday B…", true, ["- expired"]⟩,
  ⟨"23", "Roads (S…", false, ["Am.- 196…"]⟩,
  ⟨"230", "Marketin…", true, ["- spent"]⟩,
  ⟨"231", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"232", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Motorway…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Coypus O…", false, []⟩,
  ⟨"235", "Armagh a…", true, ["- spent"]⟩,
  ⟨"236", "National…", true, ["- rev. 196…"]⟩,
  ⟨"237", "National…", true, ["- rev. 196…"]⟩,
  ⟨"238", "Housing …", true, ["- spent"]⟩,
  ⟨"239", "Spring T…", true, ["- expired"]⟩,
  ⟨"24", "Housing …", true, ["- spent"]⟩,
  ⟨"240", "Ulster T…", false, []⟩,
  ⟨"241", "National…", false, []⟩,
  ⟨"242", "Capital …", true, ["- spent"]⟩,
  ⟨"243", "Local", true, []⟩,
  ⟨"244", "Liquid E…", true, ["- rev. 199…"]⟩,
  ⟨"245", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"248", "No Detai…", true, []⟩,
  ⟨"249", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"250", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"251", "Electora…", true, ["- spent"]⟩,
  ⟨"252", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"253", "Housing …", true, ["- expired"]⟩,
  ⟨"26", "Industri…", false, []⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Minister…", false, []⟩,
  ⟨"3", "Subsidy …", false, []⟩,
  ⟨"30", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"31", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"32", "National…", true, ["- rev. 196…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"34", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"35", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"36", "National…", true, ["- spent"]⟩,
  ⟨"37", "National…", true, ["- spent"]⟩,
  ⟨"38", "Pharmace…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["225", "226", "227", "228", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "26", "29", "3", "31", "32", "33", "34", "35", "36", "37", "38"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent] := by decide +kernel
