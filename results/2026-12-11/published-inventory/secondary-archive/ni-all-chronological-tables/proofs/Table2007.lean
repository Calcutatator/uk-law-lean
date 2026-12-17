import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Rates (I…", false, []⟩,
  ⟨"10", "Planning…", false, []⟩,
  ⟨"100", "Fair Emp…", false, []⟩,
  ⟨"101", "Industri…", false, []⟩,
  ⟨"102", "Industri…", false, []⟩,
  ⟨"103", "Race Rel…", false, []⟩,
  ⟨"104", "Renewabl…", true, ["- rev. 200…"]⟩,
  ⟨"105", "One-Way …", false, []⟩,
  ⟨"106", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"107", "Milk (Ce…", false, []⟩,
  ⟨"108", "Meat (Of…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Pneumoco…", false, []⟩,
  ⟨"11", "Trunk Ro…", false, []⟩,
  ⟨"110", "Quick-Fr…", false, ["Reg. 2 a…", "Reg. 5 a…"]⟩,
  ⟨"111", "Motor Ve…", false, []⟩,
  ⟨"112", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"113", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"114", "Road Rac…", true, []⟩,
  ⟨"115", "Cross-Bo…", false, ["Regs. ex…", "Reg. 2 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"116", "Food Sup…", false, []⟩,
  ⟨"117", "Tummery …", false, []⟩,
  ⟨"118", "Smoking …", false, []⟩,
  ⟨"119", "Non-Dome…", true, ["- rev. 201…"]⟩,
  ⟨"12", "Trunk Ro…", false, []⟩,
  ⟨"120", "Rates (E…", false, []⟩,
  ⟨"121", "Housing …", false, []⟩,
  ⟨"122", "Water Ab…", false, []⟩,
  ⟨"123", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"124", "Measurin…", true, ["- rev. 200…"]⟩,
  ⟨"125", "Weights …", true, ["- rev. 200…"]⟩,
  ⟨"126", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"127", "Further …", false, ["Reg. 3 a…", "Reg. 6 a…", "Reg. 7 a…"]⟩,
  ⟨"128", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"129", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Dunganno…", false, []⟩,
  ⟨"130", "Police S…", true, ["- rev. 201…"]⟩,
  ⟨"131", "Private …", false, []⟩,
  ⟨"132", "Health a…", false, []⟩,
  ⟨"133", "Official…", true, ["- rev. 201…"]⟩,
  ⟨"134", "Smoke-Fr…", false, ["Reg. 1 a…", "Reg. 3 a…"]⟩,
  ⟨"135", "Work at …", false, []⟩,
  ⟨"136", "Curd Che…", false, []⟩,
  ⟨"137", "Teachers…", false, ["Reg. 2 r…", "Sch. 2 r…"]⟩,
  ⟨"138", "Smoke-fr…", false, ["Reg. 5 a…", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"139", "Guarante…", false, []⟩,
  ⟨"14", "Health a…", false, ["Art. 3 a…"]⟩,
  ⟨"140", "Charges …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "106", "107", "108", "109", "110", "111", "113", "115", "116", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
