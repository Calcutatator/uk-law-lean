import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"10", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Social S…", false, []⟩,
  ⟨"101", "Historic…", false, []⟩,
  ⟨"102", "Social S…", false, ["Appl. wi…", "Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Sch. 1 i…", "Sch. ren…"]⟩,
  ⟨"103", "Communit…", false, []⟩,
  ⟨"104", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"105", "Income S…", false, []⟩,
  ⟨"106", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Social S…", false, ["Reg. 2 r…", "Reg. 10 …"]⟩,
  ⟨"109", "Pensions…", false, []⟩,
  ⟨"11", "Strone P…", false, []⟩,
  ⟨"110", "New Deal…", false, ["Sch. 9 a…"]⟩,
  ⟨"111", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"112", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"113", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"114", "Welfare …", false, []⟩,
  ⟨"115", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"116", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"117", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"118", "Occupati…", false, ["Reg. 4 r…"]⟩,
  ⟨"119", "Stakehol…", false, ["Reg. 2 r…", "Reg. 5 r…", "Reg. 10 …", "Reg. 8 r…", "Reg. 13 …", "Regs. 14…", "Reg. 18 …"]⟩,
  ⟨"12", "Child Su…", false, ["Reg. 3 a…"]⟩,
  ⟨"120", "Social S…", false, ["Reg. 6 r…"]⟩,
  ⟨"121", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"122", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"123", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"124", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"125", "Road Tra…", false, ["Reg. 4 s…", "Reg. 4 a…", "Regs. 10…"]⟩,
  ⟨"126", "Avenue R…", false, []⟩,
  ⟨"127", "Extensif…", false, ["- rev. wit…"]⟩,
  ⟨"128", "Health a…", false, []⟩,
  ⟨"129", "Milk and…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Stakehol…", false, ["Reg. 2 r…"]⟩,
  ⟨"130", "Route B1…", false, []⟩,
  ⟨"131", "Route C5…", false, []⟩,
  ⟨"132", "Police (…", false, []⟩,
  ⟨"133", "Optical …", false, []⟩,
  ⟨"134", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

