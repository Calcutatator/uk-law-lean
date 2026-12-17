import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "General …", true, ["- rev. 199…"]⟩,
  ⟨"10", "M1 (Dunm…", false, []⟩,
  ⟨"100", "Social F…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Judicial…", false, ["Reg. 2 a…", "Reg. 3 a…", "Regs. 4,…", "Reg. 6A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Regs. 10…", "Reg. 13 …", "Reg. 15 …"]⟩,
  ⟨"102", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"103", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"105", "Departme…", false, []⟩,
  ⟨"106", "Judicial…", false, ["- rev. wit…"]⟩,
  ⟨"107", "Judicial…", false, ["- rev. wit…"]⟩,
  ⟨"108", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"109", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Glen Roa…", false, []⟩,
  ⟨"110", "One-Way …", false, []⟩,
  ⟨"111", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"112", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Fishing …", false, []⟩,
  ⟨"114", "Milk (Co…", true, ["- rev. SI …"]⟩,
  ⟨"115", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"116", "Social S…", false, ["Reg. 2 r…", "Regs. 4,…"]⟩,
  ⟨"117", "Social S…", false, []⟩,
  ⟨"118", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"119", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"12", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"121", "Social S…", false, ["Sch. 1 a…"]⟩,
  ⟨"122", "Social S…", false, ["Regs. 2 …"]⟩,
  ⟨"123", "Alkali &…", true, ["- rev. 199…"]⟩,
  ⟨"124", "County C…", false, []⟩,
  ⟨"125", "Industri…", false, []⟩,
  ⟨"126", "Public O…", false, []⟩,
  ⟨"127", "Payment …", false, []⟩,
  ⟨"128", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Social S…", false, []⟩,
  ⟨"13", "Suppleme…", false, []⟩,
  ⟨"130", "Child Be…", false, []⟩,
  ⟨"131", "Statutor…", false, []⟩,
  ⟨"132", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"133", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"134", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"135", "Kilmakev…", false, []⟩,
  ⟨"136", "Hazelfie…", false, []⟩,
  ⟨"137", "Audit (1…", false, []⟩,
  ⟨"138", "Social S…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["1", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "137", "138"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
