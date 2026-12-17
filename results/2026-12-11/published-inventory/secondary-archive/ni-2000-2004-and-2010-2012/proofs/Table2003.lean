import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"134", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"135", "General …", false, []⟩,
  ⟨"136", "Harbour …", true, ["- rev. 201…"]⟩,
  ⟨"137", "Juvenile…", false, []⟩,
  ⟨"138", "Social C…", false, ["- rev. wit…"]⟩,
  ⟨"139", "Northern…", false, []⟩,
  ⟨"14", "Road Ser…", false, []⟩,
  ⟨"140", "Financia…", false, []⟩,
  ⟨"141", "Proceeds…", false, []⟩,
  ⟨"142", "Police (…", false, []⟩,
  ⟨"143", "Rates (T…", true, ["- rev. 200…"]⟩,
  ⟨"144", "Insolven…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "112", "113", "114", "115", "117", "118", "119", "120", "121", "122", "123", "124", "125", "129", "133", "134", "135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
