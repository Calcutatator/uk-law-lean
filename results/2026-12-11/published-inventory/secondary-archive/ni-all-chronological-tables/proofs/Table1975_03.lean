import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"221", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"222", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Coroners…", false, ["Am. - 19…"]⟩,
  ⟨"224", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"226", "Pensions…", false, []⟩,
  ⟨"227", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"228", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"229", "Employer…", false, []⟩,
  ⟨"23", "Compensa…", true, ["- spent"]⟩,
  ⟨"230", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"231", "Employer…", false, ["- rev. wit…"]⟩,
  ⟨"232", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Preventi…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Institut…", true, ["- spent"]⟩,
  ⟨"237", "Local", true, []⟩,
  ⟨"238", "Local", true, []⟩,
  ⟨"239", "Local", true, []⟩,
  ⟨"24", "Joint Co…", false, []⟩,
  ⟨"240", "Local", true, []⟩,
  ⟨"241", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"243", "Social S…", false, []⟩,
  ⟨"244", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Medicine…", false, []⟩,
  ⟨"246", "Medicine…", false, []⟩,
  ⟨"247", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"249", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"25", "Road Tra…", true, ["- spent"]⟩,
  ⟨"250", "Local", true, []⟩,
  ⟨"251", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Local", true, []⟩,
  ⟨"253", "Scope of…", false, []⟩,
  ⟨"254", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Firearm …", true, ["- rev. 197…"]⟩,
  ⟨"256", "Highly F…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 7 a…", "Sch. 1 r…"]⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Housing …", false, []⟩,
  ⟨"259", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"260", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"261", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Chief Ad…", false, []⟩,
  ⟨"263", "Chief Bu…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Water (T…", true, ["- spent"]⟩,
  ⟨"265", "College …", true, ["- rev. 198…"]⟩,
  ⟨"266", "Mourne C…", true, ["- rev. 197…"]⟩,
  ⟨"267", "Teachers…", true, ["- spent"]⟩,
  ⟨"268", "Social S…", false, []⟩,
  ⟨"269", "Pensions…", false, []⟩,
  ⟨"27", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"270", "Pensions…", false, []⟩
]
private def catalogueNumbers : List String := ["221", "222", "223", "225", "226", "227", "228", "229", "23", "230", "231", "235", "236", "24", "241", "242", "243", "247", "248", "249", "25", "251", "253", "254", "255", "256", "258", "259", "26", "260", "261", "262", "263", "265", "266", "267", "268", "269", "27", "270"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
