import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Fisherie…", false, []⟩,
  ⟨"101", "Workmen'…", false, ["Reg. 1 a…", "Reg. 1 r…", "Regs. 2,…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 20 …", "Reg. 22 …", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Sch. 1 s…", "Sch. 2 a…"]⟩,
  ⟨"102", "County C…", false, []⟩,
  ⟨"103", "Social S…", false, []⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"109", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"11", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"110", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"111", "One-Way …", true, ["- spent"]⟩,
  ⟨"112", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"113", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Rules of…", false, []⟩,
  ⟨"115", "Suppleme…", false, []⟩,
  ⟨"116", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"117", "UK Centr…", false, []⟩,
  ⟨"118", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"119", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"12", "Child Be…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"120", "Companie…", false, []⟩,
  ⟨"121", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"122", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"125", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"126", "Not prin…", true, []⟩,
  ⟨"127", "Not prin…", true, []⟩,
  ⟨"128", "Not prin…", true, []⟩,
  ⟨"129", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"13", "Register…", false, []⟩,
  ⟨"130", "Industri…", false, []⟩,
  ⟨"131", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"132", "Local Tr…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Not prin…", true, []⟩,
  ⟨"134", "Not prin…", true, []⟩,
  ⟨"135", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Companie…", false, []⟩,
  ⟨"137", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"14", "County C…", false, []⟩,
  ⟨"140", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Colleges…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "129", "13", "130", "131", "132", "135", "136", "137", "138", "139", "14", "140", "141", "142"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
