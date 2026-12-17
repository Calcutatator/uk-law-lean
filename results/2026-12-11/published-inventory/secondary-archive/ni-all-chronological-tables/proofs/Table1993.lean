import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Police a…", false, []⟩,
  ⟨"10", "Kathleen…", false, []⟩,
  ⟨"100", "City Way…", false, []⟩,
  ⟨"101", "Alexande…", false, []⟩,
  ⟨"102", "One-way …", false, []⟩,
  ⟨"103", "Dill Hou…", false, []⟩,
  ⟨"104", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"105", "Motor Ve…", false, []⟩,
  ⟨"106", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"107", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"108", "Motor Ve…", false, []⟩,
  ⟨"109", "Road Rac…", true, []⟩,
  ⟨"11", "Rath Cua…", false, []⟩,
  ⟨"110", "Road Rac…", true, []⟩,
  ⟨"111", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"112", "Road Rac…", true, []⟩,
  ⟨"113", "Road Rac…", true, []⟩,
  ⟨"114", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"115", "National…", false, ["Art. 15 …", "Sch. am.…"]⟩,
  ⟨"116", "Road Rac…", true, []⟩,
  ⟨"117", "Child Su…", false, ["Reg. 2 a…", "Reg. 2 r…", "Sch. 1A …", "Sch. 1B …", "Sch. 1C …", "Sch. 1D …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 i…"]⟩,
  ⟨"118", "Control …", false, []⟩,
  ⟨"119", "Mount Ve…", false, []⟩,
  ⟨"12", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"120", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"121", "Legal Ai…", false, ["Reg. 4 r…"]⟩,
  ⟨"122", "Legal Ai…", false, []⟩,
  ⟨"123", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"124", "Legal Ad…", false, ["Reg. 5 r…"]⟩,
  ⟨"125", "Pensions…", false, []⟩,
  ⟨"126", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Regs. 3,…", "Reg. 6A …", "Reg. 12 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 20 …", "Reg. 22 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Regs. 36…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…"]⟩,
  ⟨"128", "Route U2…", false, []⟩,
  ⟨"129", "Rates (R…", false, []⟩,
  ⟨"13", "Burnaby …", false, []⟩,
  ⟨"130", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"131", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"132", "Magistra…", false, ["Rule 2 a…", "Rule 4 a…", "Sch. am.…"]⟩,
  ⟨"133", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"134", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"135", "County C…", false, []⟩,
  ⟨"136", "Legal Ad…", false, []⟩,
  ⟨"137", "Legal Ai…", false, []⟩,
  ⟨"138", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"14", "Corrile …", false, []⟩,
  ⟨"140", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"141", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"142", "Health a…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 10 …", "Reg. 11 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 24 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"143", "Rules of…", false, []⟩,
  ⟨"144", "Route U1…", false, []⟩,
  ⟨"145", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"146", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"147", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Social S…", false, ["Reg. 3 r…", "Reg. 6 r…"]⟩
]
private def catalogueNumbers : List String := ["1", "102", "104", "105", "106", "107", "108", "111", "114", "115", "117", "118", "12", "120", "121", "122", "123", "124", "125", "126", "127", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "145", "146", "147", "148"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
