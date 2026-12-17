import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"230", "Social S…", false, []⟩,
  ⟨"231", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"233", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Magistra…", false, ["Rules 2,…", "Rule 4 r…", "Rules. 5…", "Rule 10 …", "Rule 22 …", "Sch. am.…"]⟩,
  ⟨"235", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"236", "One-Way …", false, []⟩,
  ⟨"237", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Prohibit…", false, []⟩,
  ⟨"239", "Poisons …", false, []⟩,
  ⟨"24", "Magistra…", false, ["Rules 2,…", "Sch. am.…"]⟩,
  ⟨"240", "Poisons …", false, []⟩,
  ⟨"241", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"242", "Control …", false, []⟩,
  ⟨"243", "Road Rac…", true, []⟩,
  ⟨"244", "Road Rac…", true, []⟩,
  ⟨"245", "Road Rac…", true, []⟩,
  ⟨"246", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"247", "General …", true, ["- rev. 199…"]⟩,
  ⟨"248", "Statutor…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"249", "Duke Str…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Social S…", false, []⟩,
  ⟨"250", "Foyle Ar…", false, []⟩,
  ⟨"251", "Park Par…", false, []⟩,
  ⟨"252", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"253", "Medicine…", false, []⟩,
  ⟨"254", "Medicine…", false, []⟩,
  ⟨"255", "Arthur S…", false, []⟩,
  ⟨"256", "Ivan Str…", false, []⟩,
  ⟨"257", "Industri…", false, []⟩,
  ⟨"258", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"259", "Industri…", false, []⟩,
  ⟨"26", "Social S…", false, []⟩,
  ⟨"260", "Industri…", false, []⟩,
  ⟨"261", "Route B9…", false, []⟩,
  ⟨"262", "Game Bir…", false, []⟩,
  ⟨"263", "Road Rac…", true, []⟩,
  ⟨"264", "Roads (T…", true, []⟩,
  ⟨"265", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"266", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Teachers…", false, ["Sch. 3 a…"]⟩,
  ⟨"268", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"269", "District…", false, ["Sch. am.…"]⟩,
  ⟨"27", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"270", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"271", "Educatio…", false, []⟩,
  ⟨"272", "Industri…", false, []⟩,
  ⟨"273", "Roads (T…", true, []⟩,
  ⟨"274", "Route C4…", false, []⟩,
  ⟨"275", "Route DR…", false, []⟩,
  ⟨"276", "Edith St…", false, []⟩,
  ⟨"277", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"279", "Money Pu…", true, ["- rev. 199…"]⟩,
  ⟨"28", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"280", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩
]
private def catalogueNumbers : List String := ["230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "246", "247", "248", "25", "250", "252", "257", "258", "259", "26", "260", "262", "265", "266", "267", "268", "269", "27", "270", "271", "272", "277", "278", "279", "28", "280"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
