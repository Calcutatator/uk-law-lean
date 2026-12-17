import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"10", "Social S…", false, []⟩,
  ⟨"100", "Sex Disc…", false, []⟩,
  ⟨"101", "Social S…", false, []⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Supreme …", true, ["- supersed…"]⟩,
  ⟨"104", "Land Reg…", false, []⟩,
  ⟨"105", "Medicine…", false, []⟩,
  ⟨"106", "Medicine…", false, ["Art. 2 s…", "Art. 2 r…"]⟩,
  ⟨"107", "Compensa…", false, []⟩,
  ⟨"108", "Escallop…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Rabies (…", false, ["- saved 19…"]⟩,
  ⟨"110", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"111", "No Detai…", true, []⟩,
  ⟨"112", "Northern…", true, ["- spent"]⟩,
  ⟨"113", "Rabies (…", false, ["Am. - 19…", "Art. 3 a…", "Art. 4 i…", "Art. 4C …", "Arts. 4B…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 12 …", "Art. 13 …", "Art. 14 …", "Sch. 2 a…", "Order ex…"]⟩,
  ⟨"114", "Fermanag…", false, []⟩,
  ⟨"115", "Londonde…", false, []⟩,
  ⟨"116", "Medicine…", false, []⟩,
  ⟨"117", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"119", "Social S…", false, []⟩,
  ⟨"12", "Child Be…", false, ["Sch. 1 a…"]⟩,
  ⟨"120", "Medicine…", false, []⟩,
  ⟨"121", "Industri…", false, []⟩,
  ⟨"122", "Northern…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"124", "Cattle (…", false, []⟩,
  ⟨"125", "Fire Ser…", false, ["- rev. wit…"]⟩,
  ⟨"126", "Training…", false, ["Art. 2 a…", "Art. 4 s…", "Sch. sub…"]⟩,
  ⟨"127", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"128", "Explosiv…", false, ["Regs. Co…", "Regs. 3,…", "Sch. 1 a…", "Sch. 2, …"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"132", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"133", "House-Bu…", false, []⟩,
  ⟨"134", "Local", true, []⟩,
  ⟨"135", "Erucic A…", true, ["- rev. 201…"]⟩,
  ⟨"136", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"137", "Electric…", true, ["- rev. SI …"]⟩,
  ⟨"138", "Transpor…", false, []⟩,
  ⟨"139", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Pensions…", false, []⟩,
  ⟨"140", "Teachers…", false, []⟩,
  ⟨"141", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "103", "104", "107", "108", "109", "11", "110", "112", "113", "114", "115", "117", "118", "119", "12", "121", "122", "123", "124", "125", "126", "127", "128", "13", "131", "132", "133", "135", "136", "137", "138", "139", "14", "140", "141", "144"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
