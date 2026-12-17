import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Disabili…", false, []⟩,
  ⟨"10", "Judicial…", false, []⟩,
  ⟨"100", "Supreme …", false, ["Art. 2 a…", "Art. 2 s…", "Art. 4 a…", "Art. 5 a…", "Art. 5 r…", "Art. 7 a…", "Arts. 9,…", "Art. 9 a…", "Art. 10A…", "Art. 11 …", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"101", "Judgment…", false, ["Art. 2 a…", "Art. 5 s…", "Art. 7 a…", "Arts. 9,…", "Art. 9 a…", "Art. 11 …", "Sch. 1 a…", "Sch. sub…"]⟩,
  ⟨"102", "Magistra…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 5 a…", "Arts. 9,…", "Art. 10 …", "Art. 12 …", "Sch. sub…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 s…", "Sch. 2 s…"]⟩,
  ⟨"103", "County C…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 5 a…", "Arts. 8,…", "Art. 8 a…", "Art. 10 …", "Sch. sub…", "Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"104", "Supreme …", false, ["Art. 2 a…", "Art. 4 a…", "Art. 6 a…", "Arts. 9,…", "Art. 9 a…", "Art. 11 …", "Sch. sub…", "Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"105", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"106", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"107", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"109", "Health a…", false, []⟩,
  ⟨"11", "Social S…", false, ["Reg. 5 a…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 11 …"]⟩,
  ⟨"110", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"111", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"112", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"113", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"114", "General …", false, []⟩,
  ⟨"115", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"116", "Sperrin …", true, ["- rev. 200…"]⟩,
  ⟨"117", "Foyle He…", false, []⟩,
  ⟨"118", "Roads (S…", false, []⟩,
  ⟨"119", "Health a…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 7 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 3 r…"]⟩,
  ⟨"12", "Motor Ve…", false, []⟩,
  ⟨"120", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Route UR…", false, []⟩,
  ⟨"122", "Children…", false, []⟩,
  ⟨"123", "Health &…", false, []⟩,
  ⟨"124", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"125", "Health &…", false, ["Sch. sub…", "Sch. am.…"]⟩,
  ⟨"126", "Magistra…", false, ["Rule 6 r…", "Rule 7 r…"]⟩,
  ⟨"127", "Magistra…", false, ["Sch. am.…"]⟩,
  ⟨"128", "Guardian…", true, ["- rev. 202…"]⟩,
  ⟨"129", "Road Rac…", true, []⟩,
  ⟨"13", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"130", "East Bre…", false, []⟩,
  ⟨"131", "Health a…", false, []⟩,
  ⟨"132", "Beef (Em…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"134", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"135", "General …", true, ["- rev. 200…"]⟩,
  ⟨"136", "General …", true, ["- rev. 199…"]⟩,
  ⟨"137", "Health a…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "122", "123", "124", "125", "126", "127", "128", "13", "131", "132", "133", "134", "135", "136", "137"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
