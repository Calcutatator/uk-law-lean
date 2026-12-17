import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Lough Er…", false, []⟩,
  ⟨"10", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"100", "Route UR…", false, []⟩,
  ⟨"101", "Belfast …", false, []⟩,
  ⟨"102", "One-Way …", false, []⟩,
  ⟨"103", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Route DR…", false, []⟩,
  ⟨"105", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"106", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"107", "Mental H…", false, []⟩,
  ⟨"108", "Credit U…", false, []⟩,
  ⟨"109", "Holywood…", false, []⟩,
  ⟨"11", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"110", "Coarse F…", true, ["- rev. 198…"]⟩,
  ⟨"111", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"112", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"113", "Grasslan…", false, ["Arts. 2,…", "Arts. 5A…", "Sch. 2 s…"]⟩,
  ⟨"114", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"115", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Animals …", false, []⟩,
  ⟨"117", "One-Way …", false, []⟩,
  ⟨"118", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"12", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"120", "Industri…", false, []⟩,
  ⟨"121", "Road Rac…", true, []⟩,
  ⟨"122", "Road Rac…", true, []⟩,
  ⟨"123", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Betting,…", false, []⟩,
  ⟨"125", "Gaming M…", false, ["Reg. 2 a…", "Sch. For…"]⟩,
  ⟨"126", "Amusemen…", false, []⟩,
  ⟨"127", "Gaming M…", true, ["- rev. 200…"]⟩,
  ⟨"128", "Rules of…", false, []⟩,
  ⟨"129", "Credit U…", false, ["- rev with…"]⟩,
  ⟨"13", "Control …", false, []⟩,
  ⟨"130", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"131", "Welfare …", false, []⟩,
  ⟨"132", "Companie…", false, []⟩,
  ⟨"133", "Magistra…", false, ["Rule 2 a…", "Rule 3 a…", "Rule 5 s…", "Rule 9 a…", "Sch. am.…"]⟩,
  ⟨"134", "Glen Vie…", false, []⟩,
  ⟨"135", "Upper Be…", false, []⟩,
  ⟨"136", "Road Rac…", true, []⟩,
  ⟨"137", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"138", "Credit U…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Social S…", false, []⟩,
  ⟨"14", "Route DR…", false, []⟩,
  ⟨"140", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Industri…", false, []⟩,
  ⟨"142", "Industri…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "101", "102", "103", "105", "106", "107", "108", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "137", "138", "139", "140", "141", "142"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
