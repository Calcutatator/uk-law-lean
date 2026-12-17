import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Income-R…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"10", "Kava-kav…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"101", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"102", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Administ…", false, []⟩,
  ⟨"104", "Livestoc…", false, []⟩,
  ⟨"105", "Marketin…", false, []⟩,
  ⟨"106", "Marketin…", false, []⟩,
  ⟨"107", "Social S…", false, []⟩,
  ⟨"108", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"109", "Disabili…", false, ["Reg. 1A …", "Reg. 3 r…", "Sch. rev…"]⟩,
  ⟨"11", "Cycle Tr…", false, []⟩,
  ⟨"110", "Further …", false, []⟩,
  ⟨"111", "Adela Pl…", false, []⟩,
  ⟨"112", "M1/A1 (S…", false, []⟩,
  ⟨"113", "Environm…", false, []⟩,
  ⟨"114", "Foyle Ar…", false, []⟩,
  ⟨"115", "Zoos Lic…", false, ["Reg. 23 …"]⟩,
  ⟨"116", "Trunk Ro…", false, []⟩,
  ⟨"117", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"118", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"119", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"12", "Cycle Tr…", false, []⟩,
  ⟨"120", "Strategi…", false, []⟩,
  ⟨"121", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"122", "Magistra…", false, ["Rule 3 a…", "Rule 5 r…", "Sch. am.…"]⟩,
  ⟨"123", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"124", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"125", "Councill…", false, ["- rev. wit…"]⟩,
  ⟨"126", "Parking …", false, ["- rev. 200…"]⟩,
  ⟨"127", "Off-Stre…", false, []⟩,
  ⟨"128", "Prohibit…", false, []⟩,
  ⟨"129", "Valuatio…", false, []⟩,
  ⟨"13", "One-Way …", false, []⟩,
  ⟨"130", "Cycle Tr…", false, []⟩,
  ⟨"131", "Road Rac…", true, []⟩,
  ⟨"132", "Road Rac…", true, []⟩,
  ⟨"133", "General …", true, ["- rev. 200…"]⟩,
  ⟨"134", "Dental C…", false, ["Reg. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

