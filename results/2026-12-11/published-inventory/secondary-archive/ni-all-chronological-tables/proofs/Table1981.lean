import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Controll…", false, []⟩,
  ⟨"100", "North Co…", true, ["- rev. 198…"]⟩,
  ⟨"101", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"102", "Local Go…", false, []⟩,
  ⟨"103", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Registra…", true, ["- rev. 198…"]⟩,
  ⟨"105", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"106", "Sea-Fish…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Animals …", true, ["- rev. 198…"]⟩,
  ⟨"108", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Controll…", false, []⟩,
  ⟨"110", "Retail B…", true, ["- spent"]⟩,
  ⟨"111", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"112", "Primary …", true, ["- rev. 198…"]⟩,
  ⟨"113", "Handicap…", true, ["- rev. 198…"]⟩,
  ⟨"114", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"115", "Not prin…", true, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"118", "Not prin…", true, []⟩,
  ⟨"119", "Milk Mar…", false, []⟩,
  ⟨"12", "One-Way …", false, []⟩,
  ⟨"120", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"121", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"122", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Administ…", false, []⟩,
  ⟨"125", "Not prin…", true, []⟩,
  ⟨"126", "Not prin…", true, []⟩,
  ⟨"127", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"128", "Social S…", false, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"130", "Prohibit…", false, []⟩,
  ⟨"131", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"132", "Firearms…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Not prin…", true, []⟩,
  ⟨"134", "Not prin…", true, []⟩,
  ⟨"135", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"138", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Foyle Ar…", false, ["Reg. 3 a…"]⟩,
  ⟨"14", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"140", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Motor Cy…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Social S…", false, []⟩,
  ⟨"143", "Firemen'…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "11", "110", "111", "112", "113", "114", "117", "119", "12", "120", "121", "122", "123", "124", "127", "128", "13", "130", "131", "132", "135", "137", "138", "139", "14", "140", "141", "142", "143"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
