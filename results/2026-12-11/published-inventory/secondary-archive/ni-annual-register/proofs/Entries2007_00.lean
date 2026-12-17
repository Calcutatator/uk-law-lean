import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"134", "Smoke-Fr…", false, ["Reg. 1 a…", "Reg. 3 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

