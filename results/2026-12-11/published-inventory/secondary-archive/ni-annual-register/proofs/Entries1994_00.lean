import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Health a…", false, ["Regs. ap…"]⟩,
  ⟨"10", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"101", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"102", "Mill Str…", false, []⟩,
  ⟨"103", "Statutor…", false, ["Reg. 2 r…"]⟩,
  ⟨"104", "Alkali, …", false, []⟩,
  ⟨"105", "Medicine…", false, []⟩,
  ⟨"106", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"107", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"108", "Belfast …", false, []⟩,
  ⟨"109", "Ulster, …", false, []⟩,
  ⟨"11", "Diseases…", false, []⟩,
  ⟨"110", "Down Lis…", false, []⟩,
  ⟨"111", "North Do…", false, []⟩,
  ⟨"112", "North an…", false, []⟩,
  ⟨"113", "South an…", false, []⟩,
  ⟨"114", "Craigavo…", false, []⟩,
  ⟨"115", "Newry an…", false, []⟩,
  ⟨"116", "Mater In…", false, []⟩,
  ⟨"117", "General …", true, ["- rev. 199…"]⟩,
  ⟨"118", "Poultry …", false, ["Sch. rev…"]⟩,
  ⟨"119", "Breeding…", true, ["- rev. 200…"]⟩,
  ⟨"12", "Colleges…", false, []⟩,
  ⟨"120", "Poultry …", false, []⟩,
  ⟨"121", "Temporar…", true, []⟩,
  ⟨"122", "Educatio…", false, []⟩,
  ⟨"123", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"124", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"125", "Medicine…", false, []⟩,
  ⟨"126", "Road Rac…", true, []⟩,
  ⟨"127", "Educatio…", false, []⟩,
  ⟨"128", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"129", "Criminal…", false, []⟩,
  ⟨"13", "Schools …", false, ["Reg. 2 a…", "Sch. 2 a…"]⟩,
  ⟨"130", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Private …", false, ["Reg. 2 a…", "Reg. 4 s…", "Reg. 12 …", "Reg. 15A…", "Regs. 16…", "Reg. 20 …", "Reg. 21 …", "Sch. 1 a…", "Sch. 2 s…", "Schs. 3 …", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"132", "Electric…", false, ["Mod. - 2…"]⟩,
  ⟨"133", "Partners…", false, ["- rev. SI …"]⟩,
  ⟨"134", "Off-Stre…", false, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

