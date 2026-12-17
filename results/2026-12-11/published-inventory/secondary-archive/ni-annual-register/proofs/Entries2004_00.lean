import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Police (…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"10", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"101", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"102", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Health a…", false, []⟩,
  ⟨"104", "Health a…", false, []⟩,
  ⟨"105", "Food for…", true, ["- rev. 200…"]⟩,
  ⟨"106", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Health a…", false, []⟩,
  ⟨"108", "Rules of…", false, []⟩,
  ⟨"109", "Fisherie…", false, ["- rev. wit…"]⟩,
  ⟨"11", "On-Stree…", false, []⟩,
  ⟨"110", "State Pe…", false, []⟩,
  ⟨"111", "Statutor…", false, []⟩,
  ⟨"112", "Lake Str…", false, []⟩,
  ⟨"113", "Optical …", false, ["Reg. 3 r…"]⟩,
  ⟨"114", "Police (…", false, []⟩,
  ⟨"115", "Natural …", true, ["- rev. 200…"]⟩,
  ⟨"116", "Paternit…", false, []⟩,
  ⟨"117", "Castle V…", false, []⟩,
  ⟨"118", "Pensions…", false, []⟩,
  ⟨"119", "Carers a…", false, []⟩,
  ⟨"12", "Off-Stre…", false, []⟩,
  ⟨"120", "Personal…", false, ["Reg. 2 a…"]⟩,
  ⟨"121", "Health a…", false, []⟩,
  ⟨"122", "Police S…", false, ["Reg. 4 i…"]⟩,
  ⟨"123", "Primary …", false, []⟩,
  ⟨"124", "Pneumoco…", false, []⟩,
  ⟨"125", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Road Rac…", true, []⟩,
  ⟨"128", "Road Rac…", true, []⟩,
  ⟨"129", "Road Rac…", true, []⟩,
  ⟨"13", "Meat Pro…", true, ["- rev. 201…"]⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"132", "Statutor…", false, []⟩,
  ⟨"133", "Health S…", false, []⟩,
  ⟨"134", "Route B5…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

