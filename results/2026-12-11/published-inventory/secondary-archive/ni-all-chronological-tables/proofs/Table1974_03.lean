import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"223", "Ware Pot…", false, []⟩,
  ⟨"224", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"226", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "Teachers…", true, ["- spent"]⟩,
  ⟨"229", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"231", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"232", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Misuse o…", false, []⟩,
  ⟨"234", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"235", "Universi…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Housing …", false, []⟩,
  ⟨"238", "Local", true, []⟩,
  ⟨"239", "Departme…", false, []⟩,
  ⟨"24", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Medicine…", false, []⟩,
  ⟨"241", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"242", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"243", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"244", "Live Sto…", false, []⟩,
  ⟨"245", "Poisons …", true, ["- spent"]⟩,
  ⟨"246", "Poisons …", true, ["- rev. 198…"]⟩,
  ⟨"247", "Emergenc…", true, ["- spent"]⟩,
  ⟨"248", "Health S…", false, ["Reg. 14 …"]⟩,
  ⟨"249", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"250", "Insuranc…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Insuranc…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"253", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"254", "Roads (S…", false, []⟩,
  ⟨"255", "Statutor…", true, ["- spent"]⟩,
  ⟨"256", "Misuse o…", false, []⟩,
  ⟨"257", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"258", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"259", "Pensions…", false, []⟩,
  ⟨"26", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"260", "Wild Bir…", false, []⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Limited …", false, []⟩
]
private def catalogueNumbers : List String := ["223", "224", "225", "226", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "239", "24", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "263"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
