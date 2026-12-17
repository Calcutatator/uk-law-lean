import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"224", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"225", "Control …", true, ["- spent"]⟩,
  ⟨"226", "Societie…", true, ["- spent"]⟩,
  ⟨"227", "Strabane…", true, ["- spent"]⟩,
  ⟨"228", "National…", true, ["- spent"]⟩,
  ⟨"229", "National…", true, ["- expired"]⟩,
  ⟨"23", "Trade Un…", false, ["- rev. wit…"]⟩,
  ⟨"230", "National…", false, []⟩,
  ⟨"231", "National…", false, ["- rev. 197…"]⟩,
  ⟨"232", "Sea-Fish…", false, ["- rev. 195…"]⟩,
  ⟨"233", "National…", false, ["- rev. 195…"]⟩,
  ⟨"234", "National…", false, ["Am.- 195…"]⟩,
  ⟨"235", "National…", true, ["- rev. 197…"]⟩,
  ⟨"236", "National…", true, ["- rev. 196…"]⟩,
  ⟨"237", "National…", true, ["- spent"]⟩,
  ⟨"238", "National…", true, ["- rev. 195…"]⟩,
  ⟨"239", "National…", true, ["- spent"]⟩,
  ⟨"24", "Local Ed…", true, ["- rev. 196…"]⟩,
  ⟨"240", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"241", "Paper Bo…", true, ["- spent"]⟩,
  ⟨"242", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"243", "National…", true, ["- spent"]⟩,
  ⟨"244", "Mental H…", true, ["- spent"]⟩,
  ⟨"245", "Mental H…", true, ["- spent"]⟩,
  ⟨"246", "National…", true, ["- rev. 197…"]⟩,
  ⟨"247", "National…", true, ["- spent"]⟩,
  ⟨"248", "National…", true, ["- rev. 196…"]⟩,
  ⟨"249", "National…", true, ["- rev. 194…"]⟩,
  ⟨"25", "Industri…", true, ["- spent"]⟩,
  ⟨"250", "National…", true, ["- rev. 196…"]⟩,
  ⟨"251", "National…", true, ["- rev. 196…"]⟩,
  ⟨"252", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"253", "Public H…", true, ["- spent"]⟩,
  ⟨"254", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"255", "Health S…", true, ["- spent"]⟩,
  ⟨"256", "National…", true, ["- rev. 196…"]⟩,
  ⟨"257", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"258", "National…", true, ["- spent"]⟩,
  ⟨"259", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"260", "Health S…", true, ["- rev.1956…"]⟩
]
private def catalogueNumbers : List String := ["224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "254", "255", "256", "257", "258", "259", "26", "260"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel
