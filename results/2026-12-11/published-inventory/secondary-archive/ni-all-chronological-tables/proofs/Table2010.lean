import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"10", "Legal Ad…", false, []⟩,
  ⟨"100", "Pensions…", false, []⟩,
  ⟨"101", "Pensions…", false, []⟩,
  ⟨"102", "Pensions…", false, []⟩,
  ⟨"103", "Social S…", false, []⟩,
  ⟨"104", "Valuatio…", false, []⟩,
  ⟨"105", "Retentio…", false, []⟩,
  ⟨"106", "Occupati…", false, []⟩,
  ⟨"107", "Police a…", false, []⟩,
  ⟨"108", "Occupati…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"109", "Social S…", false, []⟩,
  ⟨"11", "Land Reg…", true, ["- rev. 201…"]⟩,
  ⟨"110", "Social S…", false, []⟩,
  ⟨"111", "Occupati…", false, ["Regs. 2,…", "Reg. 22 …"]⟩,
  ⟨"112", "Police (…", false, []⟩,
  ⟨"113", "Justice …", false, []⟩,
  ⟨"114", "Justice …", false, []⟩,
  ⟨"115", "County C…", false, []⟩,
  ⟨"116", "Judgment…", false, []⟩,
  ⟨"117", "Recovery…", false, []⟩,
  ⟨"118", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"119", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"12", "Magistra…", false, []⟩,
  ⟨"120", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"121", "Transfer…", true, ["- rev. 201…"]⟩,
  ⟨"122", "Occupati…", false, ["Regs. mo…", "Pt. 1A i…", "Pt. 1A a…", "Pt. 6. h…", "Pt. 7A i…", "Pt. 7B i…", "Reg. 1 a…", "Reg. 2 s…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 5 s…", "Regs. 5B…", "Reg. 5D …", "Reg. 5E …", "Regs. 5E…", "Reg. 5F …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 14 …", "Reg. 17 …", "Reg. 21 …", "Reg. 23 …", "Reg. 24 …", "Regs. 25…", "Reg. 27 …", "Reg. 29 …", "Reg. 32E…", "Reg. 32G…", "Reg. 32H…", "Reg. 32I…", "Reg. 32J…", "Reg. 32K…", "Reg. 32M…", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 39A…", "Reg. 40 …", "Regs. 41…", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 47A…", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"123", "Employer…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A …", "Regs. 4B…", "Reg. 4B …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…"]⟩,
  ⟨"124", "Charges …", false, ["Reg. 3 a…"]⟩,
  ⟨"125", "Eggs and…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 18 …", "Reg. 21 …", "Reg. 22 …", "Reg. 28 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"126", "River Ba…", false, []⟩,
  ⟨"127", "Natural …", false, ["- rev. wit…"]⟩,
  ⟨"128", "Water Su…", true, ["- rev. 201…"]⟩,
  ⟨"129", "Social S…", false, []⟩,
  ⟨"13", "Magistra…", false, ["Rule 2 a…", "Sch. am.…"]⟩,
  ⟨"130", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"131", "Private …", true, ["- rev. 201…"]⟩,
  ⟨"132", "Train Dr…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 13 …", "Reg. 17 …", "Reg. 21 …", "Reg. 25 …", "Reg. 27 …", "Reg. 29 …", "Reg. 31 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 41 …", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 s…", "Sch. 4 a…"]⟩,
  ⟨"133", "Northern…", false, []⟩,
  ⟨"134", "Renewabl…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
