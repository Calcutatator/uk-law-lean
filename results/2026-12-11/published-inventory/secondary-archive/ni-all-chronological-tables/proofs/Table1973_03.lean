import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"220", "Local", true, []⟩,
  ⟨"221", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"222", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"226", "National…", false, ["Am. - 19…"]⟩,
  ⟨"227", "Local Go…", false, ["Am. - 19…"]⟩,
  ⟨"228", "Road Veh…", false, ["- rev. wit…"]⟩,
  ⟨"229", "Local", true, []⟩,
  ⟨"23", "European…", true, ["- rev. 198…"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Roads (S…", false, ["Am. - 19…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"232", "Vegetabl…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"234", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"235", "Electora…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"238", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"239", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"240", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Planning…", true, ["- spent"]⟩,
  ⟨"242", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"243", "Industri…", false, []⟩,
  ⟨"244", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Industri…", false, []⟩,
  ⟨"246", "Industri…", false, []⟩,
  ⟨"247", "Police A…", false, []⟩,
  ⟨"248", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"249", "Order re…", false, ["Art. 25 …"]⟩,
  ⟨"25", "Industri…", false, []⟩,
  ⟨"250", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"253", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"254", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Industri…", false, []⟩,
  ⟨"256", "Transfer…", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"257", "Industri…", false, ["- rev. 199…"]⟩,
  ⟨"258", "Industri…", false, ["- rev. 199…"]⟩,
  ⟨"259", "Health S…", false, []⟩,
  ⟨"26", "Local Go…", false, []⟩,
  ⟨"260", "Pharmace…", false, []⟩
]
private def catalogueNumbers : List String := ["221", "222", "223", "224", "225", "226", "227", "228", "23", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "253", "254", "255", "256", "257", "258", "259", "26", "260"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
