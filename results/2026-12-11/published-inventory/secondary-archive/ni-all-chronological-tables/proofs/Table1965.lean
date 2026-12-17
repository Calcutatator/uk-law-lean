import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"10", "National…", true, ["- spent"]⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Supreme …", true, ["- spent"]⟩,
  ⟨"105", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"106", "Transpor…", true, ["- spent"]⟩,
  ⟨"107", "Intoxica…", true, ["- expired"]⟩,
  ⟨"108", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"11", "National…", true, ["- spent"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Hotel Gr…", true, ["- rev. 201…"]⟩,
  ⟨"112", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Industri…", false, []⟩,
  ⟨"114", "Industri…", false, []⟩,
  ⟨"115", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"118", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"119", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"12", "National…", true, ["- spent"]⟩,
  ⟨"120", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Poor Per…", true, ["- spent"]⟩,
  ⟨"122", "Herbage …", true, ["- spent"]⟩,
  ⟨"123", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"124", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"126", "National…", true, ["- rev. 197…"]⟩,
  ⟨"127", "Cinemato…", true, ["- spent"]⟩,
  ⟨"128", "Cinemato…", false, []⟩,
  ⟨"129", "Cinemato…", false, ["Am.- 197…", "Reg. 8 a…", "Reg. 31 …", "Reg. 36 …", "Reg. 45 …"]⟩,
  ⟨"13", "Ministri…", false, []⟩,
  ⟨"130", "Alkali, …", true, ["- rev. 196…"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"133", "Injury W…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Rules of…", true, ["- rev. 196…"]⟩,
  ⟨"135", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"139", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"14", "Companie…", true, ["- rev. 197…"]⟩,
  ⟨"140", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"141", "Electora…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "104", "105", "106", "107", "108", "109", "11", "111", "112", "113", "114", "115", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "132", "133", "134", "135", "136", "138", "139", "14", "140", "141"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
